const cds = require("@sap/cds");
const {
  connectToSES,
  connectToServiceEntrySheet,
} = require("./library/connectS4");
const crypto = require("crypto");
const { PassThrough } = require("stream");
const {
  createSESInS4,
  submitSESForApproval,
} = require("./library/S4SESAction");
const { formatISODateForS4 } = require("./library/S4Helper");

module.exports = class SESCreationService extends cds.ApplicationService {
  async init() {
    const {
      RejectionComments,
      SESHeaders,
      SESItems,
      SESAttachments,
      SESStatusValueHelp,
      SESPOTypeValueHelp,
      SESCreatedHeaders,
      SESCreatedItems,
      SESCreationLogs,
      SESComments,
      ServiceEntrySheet,
      ServiceEntrySheetItem,
    } = this.entities;

    // --- Value Help Handlers ---
    this.on("READ", SESStatusValueHelp, () => [
      { code: "Pending", description: "Pending" },
      { code: "Partial", description: "In Process" },
    ]);

    this.on("READ", SESPOTypeValueHelp, () => [
      { code: "Lean", description: "Lean Service" },
      { code: "Composite", description: "Composite Service" },
      { code: "Material", description: "Material Service" },
    ]);

    // --- Read Operations (Connect to S4) ---
    this.on("READ", SESHeaders, connectToSES);
    this.on("READ", SESItems, connectToSES);
    this.on("READ", RejectionComments, connectToSES);
    this.on("READ", ServiceEntrySheet, connectToServiceEntrySheet);
    this.on("READ", ServiceEntrySheetItem, connectToServiceEntrySheet);
    this.on("UPDATE", ServiceEntrySheetItem, connectToServiceEntrySheet);

    // --- Attachment Media Upload Handler ---
    this.on("UPDATE", SESAttachments, async (req) => {
      const attachmentID = req.data.ID;
      const reqPath = req._.req.path;
      const tx = cds.tx(req);

      // Only handle content updates
      if (!reqPath?.includes("content")) {
        return this.next();
      }

      const attachment = await tx.run(
        SELECT.one.from(SESAttachments).where({ ID: attachmentID }),
      );

      if (!attachment) {
        return req.reject(404, "Attachment not found");
      }

      try {
        // Process the content stream
        await new Promise((resolve, reject) => {
          const stream = new PassThrough();
          const chunks = [];

          stream.on("data", (chunk) => chunks.push(chunk));
          stream.on("error", reject);

          stream.on("end", async () => {
            try {
              const buffer = Buffer.concat(chunks);
              const content = buffer.toString("base64");
              const mimeType =
                req.headers["content-type"] || "application/octet-stream";
              const hash = crypto
                .createHash("sha256")
                .update(buffer)
                .digest("hex");
              const url = `SESAttachments(${attachmentID})/content`;

              await tx.run(
                UPDATE(SESAttachments)
                  .set({
                    content,
                    mimeType,
                    url,
                    hash,
                    status: "uploaded",
                  })
                  .where({ ID: attachmentID }),
              );

              resolve();
            } catch (error) {
              reject(error);
            }
          });

          req.data.content.pipe(stream);
        });

        return req.reply(); // 204 No Content
      } catch (error) {
        console.error("Attachment update failed:", error);
        return req.reject(500, "Failed to update attachment content");
      }
    });

    // --- SES Creation Handler ---
    // this.on("createSES", async (req) => {
    //   const tx = cds.tx(req);
    //   const { header, items, attachments = [], comment } = req.data;

    //   // Validate input
    //   if (!header) {
    //     return req.error(400, "Header data is required");
    //   }

    //   if (!items?.length) {
    //     return req.error(400, "At least one item is required");
    //   }

    //   const totalValue = items.reduce((acc, item) => {
    //     const qty = parseFloat(item.CurrentQuantity || 0);
    //     const price = parseFloat(item.NetPriceAmount || 0);
    //     return acc + qty * price;
    //   }, 0);

    //   // Update the header object before persistence
    //   header.TotalServiceEntrySheetValue = totalValue;

    //   console.log("=== SES Creation Started ===");
    //   console.log(`Header: ${JSON.stringify(header)}`);
    //   console.log(`Items count: ${items.length} ${items[0]}`);
    //   console.log(`Attachments count: ${attachments.length}`);
    //   console.log(`Comment: ${comment}`);

    //   try {
    //     const payloadForS4 = {
    //       ServiceEntrySheetName: header?.PurchasingDocument
    //         ? `SES for PO ${header.PurchasingDocument}`
    //         : "ServiceEntrySheetName",
    //       ApprovalStatus: "10",
    //       IsDeleted: "",
    //       PostingDate: formatISODateForS4(),
    //       PurchaseOrder: header?.PurchasingDocument,
    //       OriginObjectType: "EX",
    //       to_ServiceEntrySheetItem: items.map((item) => {
    //         return {
    //           ServicePerformanceDate: item.ServicePeriodStartDate
    //             ? formatISODateForS4(item.ServicePeriodStartDate)
    //             : formatISODateForS4(),
    //           ServicePerformanceEndDate: item.ServicePeriodEndDate
    //             ? formatISODateForS4(item.ServicePeriodEndDate)
    //             : formatISODateForS4(),
    //           ServiceEntrySheetItem: item.PurchasingDocumentItem,
    //           PurchaseOrder: item?.PurchasingDocument,
    //           PurchaseOrderItem: item.PurchasingDocumentItem,
    //           ConfirmedQuantity: String(item?.CurrentQuantity),
    //           QuantityUnit: item.OrderQuantityUnit || "AU",
    //           NetPriceAmount: String(item.NetPriceAmount),
    //           IsDeleted: "",
    //           ServicePerformer: "",
    //           ServiceEntrySheetItemDesc: "Test",
    //         };
    //       }),
    //     };

    //     console.log(payloadForS4);

    //     // let S4CreationResponse = await createSESInS4(payloadForS4);
    //     // let SESNumber = S4CreationResponse.ServiceEntrySheet;

    //     // let S4ApprovalResponse = await submitSESForApproval(SESNumber);
    //     // let { Approvalstatus } = S4ApprovalResponse;

    //     let statusMap = {
    //       10: "In-Process",
    //       20: "In-Approval",
    //       25: "Approval-Pending",
    //       30: "Approved",
    //       40: "Rejected",
    //     };

    //     // let headerStatus = statusMap[Approvalstatus];
    //     // header.Status = headerStatus;
    //     // header.ServiceEntrySheet = SESNumber;
    //     header.Status = "Rejected";
    //     header.ServiceEntrySheet = 15;

    //     // 1. Create SES Header
    //     const headerResult = await tx.run(
    //       INSERT.into(SESCreatedHeaders).entries(header),
    //     );

    //     // Extract ID properly
    //     const resultArray = Array.from(headerResult || []);
    //     const createdHeaderID = resultArray[0]?.ID;

    //     if (!createdHeaderID) {
    //       throw new Error("Failed to create SES header - no ID returned");
    //     }

    //     console.log(`[SES] Created header ID: ${createdHeaderID}`);

    //     const itemsWithHeaderRef = items.map((item) => ({
    //       ...item,
    //       SESHeaderID: createdHeaderID,
    //     }));

    //     // 2. Create SES Items
    //     await tx.run(INSERT.into(SESCreatedItems).entries(itemsWithHeaderRef));
    //     console.log(`Created items count: ${items.length}`);

    //     // 3. Process Attachments
    //     if (attachments.length > 0) {
    //       for (const attachment of attachments) {
    //         try {
    //           console.log(`[Attachment] Processing: ${attachment.filename}`);

    //           // Create attachment container
    //           const attachmentResult = await tx.run(
    //             INSERT.into(SESAttachments).entries([
    //               {
    //                 filename: attachment.filename,
    //                 mimeType: attachment.mimeType || "application/octet-stream",
    //                 application: "SES",
    //                 applicationPrimaryKey: createdHeaderID,
    //                 url: null,
    //                 hash: null,
    //                 status: "pending",
    //               },
    //             ]),
    //           );

    //           // Extract attachment ID
    //           const attachmentResultArray = Array.from(attachmentResult || []);
    //           const attachmentID = attachmentResultArray[0]?.ID;

    //           if (!attachmentID) {
    //             console.error(
    //               `[Attachment] Failed to create container for ${attachment.filename}`,
    //             );
    //             continue;
    //           }

    //           console.log(`[Attachment] Container created: ${attachmentID}`);

    //           // Process attachment content if available
    //           if (attachment.content) {
    //             const buffer = Buffer.from(attachment.content, "base64");
    //             const hash = crypto
    //               .createHash("sha256")
    //               .update(buffer)
    //               .digest("hex");
    //             const url = `SESAttachments(${attachmentID})/content`;

    //             await tx.run(
    //               UPDATE(SESAttachments)
    //                 .set({
    //                   content: attachment.content,
    //                   mimeType:
    //                     attachment.mimeType || "application/octet-stream",
    //                   url,
    //                   hash,
    //                   status: "linked",
    //                 })
    //                 .where({ ID: attachmentID }),
    //             );

    //             console.log(`[Attachment] Content stored: ${attachmentID}`);
    //           }
    //         } catch (attError) {
    //           console.error(
    //             `[Attachment] Error processing ${attachment.filename}:`,
    //             attError,
    //           );
    //           // Continue with other attachments
    //         }
    //       }
    //     }

    //     // 4. Create SES Comments
    //     await tx.run(
    //       INSERT.into(SESComments).entries({
    //         SESHeaderID: createdHeaderID,
    //         PurchasingDocument: header.PurchasingDocument,
    //         CommentMessage: comment,
    //       }),
    //     );

    //     // 5. Log the creation
    //     await tx.run(
    //       INSERT.into(SESCreationLogs).entries([
    //         {
    //           SESHeaderID: createdHeaderID,
    //           PurchasingDocument: header.PurchasingDocument,
    //           Action: "CREATE",
    //           Comment: `SES created with ${items.length} items`,
    //           Status: "SUCCESS",
    //           Amount: header.TotalOrderQty,
    //         },
    //       ]),
    //     );

    //     console.log("=== SES Creation Completed Successfully ===");

    //     return {
    //       message: `SES successfully created with ID: ${createdHeaderID}`,
    //       status: "SUCCESS",
    //       createdID: createdHeaderID,
    //       itemsCount: items.length,
    //       attachmentsCount: attachments.length,
    //     };
    //   } catch (error) {
    //     console.error("=== SES Creation Error ===", error);

    //     // Log the error
    //     try {
    //       await tx.run(
    //         INSERT.into(SESCreationLogs).entries([
    //           {
    //             RequestNumber: `ERR-${Date.now()}`,
    //             PurchasingDocument: header?.PurchasingDocument || "UNKNOWN",
    //             Action: "CREATE_FAILED",
    //             Comment: error.message || "Unknown error occurred",
    //             Status: "FAILED",
    //             Amount: 0,
    //           },
    //         ]),
    //       );
    //     } catch (logError) {
    //       console.error("Failed to log error:", logError);
    //     }

    //     return req.error(500, {
    //       message: `Failed to create SES: ${error.message}`,
    //       status: "ERROR",
    //       details:
    //         process.env.NODE_ENV === "development" ? error.stack : undefined,
    //     });
    //   }
    // });

    this.on("createSES", async (req) => {
      const tx = cds.tx(req);
      const { header, items, comment } = req.data;

      // Validate input
      if (!header) {
        return req.error(400, "Header data is required");
      }

      if (!items?.length) {
        return req.error(400, "At least one item is required");
      }

      const totalValue = items.reduce((acc, item) => {
        const qty = parseFloat(item.CurrentQuantity || 0);
        const price = parseFloat(item.NetPriceAmount || 0);
        return acc + qty * price;
      }, 0);

      // Update the header object before persistence
      header.TotalServiceEntrySheetValue = totalValue;

      console.log("=== SES Creation Started ===");
      console.log(`Header: ${JSON.stringify(header)}`);
      console.log(`Items count: ${items.length} ${items[0]}`);
      // console.log(`Attachments count: ${attachments.length}`);
      console.log(`Comment: ${comment}`);

      try {
        const payloadForS4 = {
          ServiceEntrySheetName: header?.PurchasingDocument
            ? `SES for PO ${header.PurchasingDocument}`
            : "ServiceEntrySheetName",
          ApprovalStatus: "10",
          IsDeleted: "",
          PostingDate: formatISODateForS4(),
          PurchaseOrder: header?.PurchasingDocument,
          OriginObjectType: "EX",
          to_ServiceEntrySheetItem: items.map((item) => {
            return {
              ServicePerformanceDate: item.ServicePeriodStartDate
                ? formatISODateForS4(item.ServicePeriodStartDate)
                : formatISODateForS4(),
              ServicePerformanceEndDate: item.ServicePeriodEndDate
                ? formatISODateForS4(item.ServicePeriodEndDate)
                : formatISODateForS4(),
              ServiceEntrySheetItem: item.PurchasingDocumentItem,
              PurchaseOrder: item?.PurchasingDocument,
              PurchaseOrderItem: item.PurchasingDocumentItem,
              ConfirmedQuantity: String(item?.CurrentQuantity),
              QuantityUnit: item.OrderQuantityUnit || "AU",
              NetPriceAmount: String(item.NetPriceAmount),
              IsDeleted: "",
              ServicePerformer: "",
              ServiceEntrySheetItemDesc: "Test",
            };
          }),
        };

        console.log(payloadForS4);

        // let S4CreationResponse = await createSESInS4(payloadForS4);
        // let SESNumber = S4CreationResponse.ServiceEntrySheet;

        // let S4ApprovalResponse = await submitSESForApproval(SESNumber);
        // let { Approvalstatus } = S4ApprovalResponse;

        let statusMap = {
          10: "In-Process",
          20: "In-Approval",
          25: "Approval-Pending",
          30: "Approved",
          40: "Rejected",
        };

        // let headerStatus = statusMap[Approvalstatus];
        // header.Status = headerStatus;
        // header.ServiceEntrySheet = SESNumber;
        header.Status = "Rejected";
        header.ServiceEntrySheet = 15;

        // 1. Create SES Header
        const headerResult = await tx.run(
          INSERT.into(SESCreatedHeaders).entries(header),
        );

        // Extract ID properly
        const resultArray = Array.from(headerResult || []);
        const createdHeaderID = resultArray[0]?.ID;

        if (!createdHeaderID) {
          throw new Error("Failed to create SES header - no ID returned");
        }

        console.log(`[SES] Created header ID: ${createdHeaderID}`);

        const itemsWithHeaderRef = items.map((item) => ({
          ...item,
          SESHeaderID: createdHeaderID,
        }));

        // 2. Create SES Items
        await tx.run(INSERT.into(SESCreatedItems).entries(itemsWithHeaderRef));
        console.log(`Created items count: ${items.length}`);

        // 3. Create SES Comments
        await tx.run(
          INSERT.into(SESComments).entries({
            SESHeaderID: createdHeaderID,
            PurchasingDocument: header.PurchasingDocument,
            CommentMessage: comment,
          }),
        );

        // 4. Log the creation
        await tx.run(
          INSERT.into(SESCreationLogs).entries([
            {
              SESHeaderID: createdHeaderID,
              PurchasingDocument: header.PurchasingDocument,
              Action: "CREATE",
              Comment: `SES created with ${items.length} items`,
              Status: "SUCCESS",
              Amount: header.TotalOrderQty,
            },
          ]),
        );

        console.log("=== SES Creation Completed Successfully ===");

        return {
          message: `SES successfully created with ID: ${createdHeaderID}`,
          status: "SUCCESS",
          createdID: createdHeaderID,
          itemsCount: items.length,
        };
      } catch (error) {
        console.error("=== SES Creation Error ===", error);

        // Log the error
        try {
          await tx.run(
            INSERT.into(SESCreationLogs).entries([
              {
                RequestNumber: `ERR-${Date.now()}`,
                PurchasingDocument: header?.PurchasingDocument || "UNKNOWN",
                Action: "CREATE_FAILED",
                Comment: error.message || "Unknown error occurred",
                Status: "FAILED",
                Amount: 0,
              },
            ]),
          );
        } catch (logError) {
          console.error("Failed to log error:", logError);
        }

        return req.error(500, {
          message: `Failed to create SES: ${error.message}`,
          status: "ERROR",
          details:
            process.env.NODE_ENV === "development" ? error.stack : undefined,
        });
      }
    });

    this.on("updateSES", async (req) => {
      const tx = cds.tx(req);
      const { headerID, header, items } = req.data;

      if (!headerID) {
        return req.error(400, "Header ID is required");
      }

      // Validate input
      if (!header) {
        return req.error(400, "Header data is required");
      }

      // Check if SES exists and can be edited
      const existingHeader = await tx.run(
        SELECT.one.from(SESCreatedHeaders).where({ ID: headerID }),
      );

      // Check if SES can be edited (based on status)
      // const editableStatuses = ["In-Process", "Rejected"];

      // if (!editableStatuses.includes(existingHeader.Status)) {
      //   return req.error(
      //     400,
      //     `Cannot edit SES with status: ${existingHeader.Status}`,
      //   );
      // }

      if (!existingHeader) {
        return req.error(404, "SES not found");
      }

      if (!items?.length) {
        return req.error(400, "At least one item is required");
      }

      console.log("=== SES Creation Started ===");
      console.log(`Header: ${JSON.stringify(header)}`);
      console.log(`Items count: ${items.length} ${items[0]}`);
      // console.log(`Attachments count: ${attachments.length}`);
      console.log(`Comment: ${comment}`);

      console.log("=== SES Update Started ===");
      console.log(`Header ID: ${headerID}`);

      try {
        const totalValue =
          items?.reduce((acc, item) => {
            const qty = parseFloat(item.CurrentQuantity || 0);
            const price = parseFloat(item.NetPriceAmount || 0);
            return acc + qty * price;
          }, 0) || existingHeader.TotalServiceEntrySheetValue;

        const payloadForS4 = {
          ServiceEntrySheetName: header?.PurchasingDocument
            ? `SES for PO ${header.PurchasingDocument}`
            : "ServiceEntrySheetName",
          ApprovalStatus: "10",
          IsDeleted: "",
          PostingDate: formatISODateForS4(),
          PurchaseOrder: header?.PurchasingDocument,
          OriginObjectType: "EX",
          to_ServiceEntrySheetItem: items.map((item) => {
            return {
              ServicePerformanceDate: item.ServicePeriodStartDate
                ? formatISODateForS4(item.ServicePeriodStartDate)
                : formatISODateForS4(),
              ServicePerformanceEndDate: item.ServicePeriodEndDate
                ? formatISODateForS4(item.ServicePeriodEndDate)
                : formatISODateForS4(),
              ServiceEntrySheetItem: item.PurchasingDocumentItem,
              PurchaseOrder: item?.PurchasingDocument,
              PurchaseOrderItem: item.PurchasingDocumentItem,
              ConfirmedQuantity: String(item?.CurrentQuantity),
              QuantityUnit: item.OrderQuantityUnit || "AU",
              NetPriceAmount: String(item.NetPriceAmount),
              IsDeleted: "",
              ServicePerformer: "",
              ServiceEntrySheetItemDesc: "Test",
            };
          }),
        };

        console.log(payloadForS4);

        // let S4UpdateResponse = await editSESInS4(payloadForS4);
        // let SESNumber = S4UpdateResponse.ServiceEntrySheet;

        // let S4ApprovalResponse = await submitSESForApproval(SESNumber);
        // let { Approvalstatus } = S4ApprovalResponse;

        // 2. Update header if provided
        await tx.run(
          UPDATE(SESCreatedHeaders)
            .set({
              ...header,
              TotalServiceEntrySheetValue: totalValue,
            })
            .where({ ID: headerID }),
        );
        console.log("[SES] Header updated");

        // 3. Update items if provided
        for (const item of items) {
          await tx.run(
            UPDATE(SESCreatedItems)
              .set({
                CurrentQuantity: item.CurrentQuantity,
                ServicePeriodStartDate: item.ServicePeriodStartDate,
                ServicePeriodEndDate: item.ServicePeriodEndDate,
                QuantityRequestedForApproval: item.QuantityRequestedForApproval,
              })
              .where({
                SESHeaderID: headerID,
                PurchasingDocumentItem: item.PurchasingDocumentItem,
              }),
          );
        }

        // 4. Log the update
        await tx.run(
          INSERT.into(SESCreationLogs).entries([
            {
              SESHeaderID: headerID,
              PurchasingDocument: existingHeader.PurchasingDocument,
              Action: "UPDATE",
              Comment: `SES updated with ${items?.length || 0} items`,
              Status: "SUCCESS",
              Amount: header?.TotalOrderQty || existingHeader.TotalOrderQty,
            },
          ]),
        );

        console.log("=== SES Update Completed Successfully ===");

        return {
          message: `SES successfully updated: ${headerID}`,
          status: "SUCCESS",
          updatedID: headerID,
        };
      } catch (error) {
        console.error("=== SES Update Error ===", error);

        return req.error(500, {
          message: `Failed to update SES: ${error.message}`,
          status: "ERROR",
        });
      }
    });

    this.on("uploadFile", async (req) => {
      const { content, fileName, mimeType, parentID } = req.data;
      const tx = cds.tx(req);

      // content is a Readable Stream. We pipe it to a Buffer to save to DB.
      const buffer = await new Promise((resolve, reject) => {
        const chunks = [];
        content.on("data", (chunk) => chunks.push(chunk));
        content.on("end", () => resolve(Buffer.concat(chunks)));
        content.on("error", reject);
      });

      console.log(buffer);

      await tx.run(
        INSERT.into("AISP.srv.CommonDefinitions.Attachments").entries({
          applicationPrimaryKey: parentID,
          filename: fileName,
          mimeType: mimeType,
          content: buffer,
          status: "uploaded",
        }),
      );

      return "File uploaded";
    });

    return super.init();
  }
};

// this.before("READ", SESCreatedHeaders, async (req) => {
//   const sesService = await cds.connect.to("ZAPI_SERVICE_ENTRY_SHEET_SRV");
//   const transaction = sesService.tx(req);

//   // Modify to fetch data from A_ServiceEntrySheet entity
//   let result = await transaction.run(
//     SELECT.from("A_ServiceEntrySheet").where(req.query.SELECT.where),
//   );

//   console.log(result);

//   return result;
// });
// this.on('test', async (req) => {
//   const tx = cds.tx(req)
//   const { payload } = req.data

//   try {
//     let S4Response = await createSESInS4(payload);
//     let SESNumber = S4Response.ServiceEntrySheet;

//     return {
//       message: `SES successfully created with ID: ${SESNumber}`,
//       status: 'SUCCESS',
//       createdID: SESNumber
//     }
//   } catch (error) {
//     console.error(error)
//   }
// });

// this.on('approve', async (req) => {
//   const tx = cds.tx(req)
//   const { ServiceEntrySheetNum } = req.data

//   try {
//     let S4Response = await submitSESForApproval(ServiceEntrySheetNum);

//     return {
//       message: `SES successfully created with ID: ${SESNumber}`,
//       status: 'SUCCESS',
//       createdID: S4Response
//     }
//   } catch (error) {

//   }
// });
