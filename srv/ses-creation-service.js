const cds = require("@sap/cds");
const {
  connectToSES,
  connectToServiceEntrySheet,
  connectToCC,
} = require("./library/connectS4");
const crypto = require("crypto");
const { PassThrough } = require("stream");
const {
  createSESInS4,
  submitSESForApproval,
  editSESInS4,
  updateSESItemsInS4,
} = require("./library/S4SESAction");
const {
  formatISODateForS4,
  formatSAPDateString,
} = require("./library/S4Helper");
const { getSignedUrl } = require("@aws-sdk/s3-request-presigner");
const {
  S3Client,
  GetObjectCommand,
  PutObjectCommand,
} = require("@aws-sdk/client-s3");
const { Upload } = require("@aws-sdk/lib-storage");
require("dotenv").config();

module.exports = class SESCreationService extends cds.ApplicationService {
  // --- HELPER METHODS ---
  async getBulkStatusFromS4(aSESNumbers) {
    try {
      console.log("getting bulk status for :", aSESNumbers);
      // 1. Connect to the S4 Service
      const s4Service = await cds.connect.to("ZAPI_SERVICE_ENTRY_SHEET_SRV");

      let data = await s4Service.run(
        SELECT.from("A_ServiceEntrySheet")
          .where({ ServiceEntrySheet: { in: aSESNumbers } }) // <--- The Fix
          .columns("ServiceEntrySheet", "ApprovalStatus"),
      );

      console.log(data);

      // 2. Use the 'in' operator instead of building a string with 'eq' and 'or'
      // This is much cleaner and avoids compilation errors.
      return data;
    } catch (error) {
      // Detailed logging to help you see if it's a connection or syntax issue
      console.error("Error fetching bulk status from S/4:", error.message);
      return [];
    }
  }

  _mapS4StatusToLocal(sS4Status) {
    const mStatusMap = {
      10: "In-Process",
      20: "In-Approval",
      25: "Approval-Pending",
      30: "Approved",
      40: "Rejected",
    };
    // Fallback to the code itself if not in map
    return mStatusMap[sS4Status] || sS4Status;
  }

  // Add helper methods for descriptions
  _getStatusDescription(statusValue) {
    const statusMap = {
      Pending: "Pending",
      Partial: "In Process",
      Approved: "Approved",
      Rejected: "Rejected",
      Completed: "Completed",
    };
    return statusMap[statusValue] || statusValue;
  }

  _getPOTypeDescription(poType) {
    const poTypeMap = {
      Lean: "Lean Service",
      Composite: "Composite Service",
      Material: "Material Service",
    };
    return poTypeMap[poType] || poType;
  }

  _getFieldDescription(field, value) {
    // Add custom descriptions for specific fields
    switch (field) {
      case "Status":
        return this._getStatusDescription(value);
      case "POType":
        return this._getPOTypeDescription(value);
      default:
        return value;
    }
  }

  async init() {
    const {
      SESHeaders,
      SESItems,
      RejectionComments,
      SESCreatedHeaders,
      SESCreatedItems,
      SESAttachments,
      SESCreationLogs,
      ServiceEntrySheet,
      ServiceEntrySheetItem,
      SESStatusValueHelp,
      SESPOTypeValueHelp,
      SESCreatedByUsersValueHelp,
      VHPaymentTerms,
      VHCurrencies,
      VHPurchaseContractItems,
      VHPurchasingGroups,
      VHPurchasingOrganizations,
      VHIncotermsClassifications,
      VHCountryRegions,
      VHCompanyCodes,
      VHSuppliers,
    } = this.entities;

    this.on(
      "READ",
      [
        VHPaymentTerms,
        VHCurrencies,
        VHPurchaseContractItems,
        VHPurchasingGroups,
        VHPurchasingOrganizations,
        VHIncotermsClassifications,
        VHCountryRegions,
        VHCompanyCodes,
        VHSuppliers,
      ],
      connectToCC,
    );

    this.on("READ", [SESHeaders, SESItems, RejectionComments], connectToSES);

    this.on(
      "READ",
      [ServiceEntrySheet, ServiceEntrySheetItem],
      connectToServiceEntrySheet,
    );

    // --- Value Help Handlers ---

    // Status Value Help - Get unique Status values from SESHeaders
    this.on("READ", SESStatusValueHelp, async (req) => {
      try {
        const tx = cds.tx(req);

        // Fetch distinct Status values from SESHeaders
        const statusResults = await tx.run(
          SELECT.distinct
            .from(SESHeaders)
            .columns("Status")
            .where("Status IS NOT NULL")
            .orderBy("Status"),
        );

        // Map to value help format
        const valueHelpData = statusResults.map((item) => ({
          code: item.Status,
          description: this._getStatusDescription(item.Status),
        }));

        // Add default values if no data found
        if (valueHelpData.length === 0) {
          return [
            { code: "Pending", description: "Pending" },
            { code: "Partial", description: "In Process" },
          ];
        }

        return valueHelpData;
      } catch (error) {
        console.error("Error fetching status value help:", error);
        // Return fallback values
        return [
          { code: "Pending", description: "Pending" },
          { code: "Partial", description: "In Process" },
        ];
      }
    });

    this.on("READ", SESPOTypeValueHelp, async (req) => {
      try {
        const tx = cds.tx(req);

        const poTypeResults = await tx.run(
          SELECT.distinct
            .from(SESHeaders)
            .columns("POType")
            // Updated filter: Remove NULLs AND Material
            .where({
              POType: {
                "<>": "Material",
                "is not": null,
              },
            })
            .orderBy("POType"),
        );

        const valueHelpData = poTypeResults.map((item) => ({
          code: item.POType,
          description: this._getPOTypeDescription(item.POType),
        }));

        // If external service returns nothing, use filtered fallback
        if (valueHelpData.length === 0) {
          return [
            { code: "Lean", description: "Lean Service" },
            { code: "Composite", description: "Composite Service" },
            // "Material" removed from fallback
          ];
        }

        return valueHelpData;
      } catch (error) {
        console.error("Error fetching PO Type value help:", error);
        // Return filtered fallback on error
        return [
          { code: "Lean", description: "Lean Service" },
          { code: "Composite", description: "Composite Service" },
          // "Material" removed from fallback
        ];
      }
    });

    this.on("READ", SESCreatedByUsersValueHelp, async (req) => {
      try {
        const externalService = await cds.connect.to("ZP_MM_SP_SES_HEADER_BND");

        const results = await externalService.run(
          SELECT.columns("CreatedByUser", "EmailAddress")
            .from("ZP_MM_SP_SES_HEADER")
            // FIX: Use object syntax instead of string "IS NOT NULL"
            .where({ CreatedByUser: { "!=": null } }),
        );

        const uniqueUsersMap = new Map();

        results.forEach((item) => {
          if (item.CreatedByUser && !uniqueUsersMap.has(item.CreatedByUser)) {
            uniqueUsersMap.set(item.CreatedByUser, {
              username: item.CreatedByUser,
              useremail: item.EmailAddress,
            });
          }
        });

        return Array.from(uniqueUsersMap.values());
      } catch (error) {
        console.error("Error fetching Created By value help:", error);
        return [];
      }
    });

    this.on("READ", "SESHeaders/to_seslogs", async (req) => {
      const { PurchasingDocument } = req.params[0];

      return SELECT.from(SESCreationLogs).where({ PurchasingDocument });
    });

    this.after("READ", "SESCreatedHeaders", async (results, req) => {
      // 1. Skip if no results, or if it's a $count request
      if (!results || results.length === 0 || req.query.SELECT?.count) return;

      // Normalize results to an array (READ can return a single object or an array)
      const aRecords = Array.isArray(results) ? results : [results];
      const tx = cds.tx(req);

      // 2. Identify records that have an S/4 SES number
      const aSESNumbers = aRecords
        .map((r) => r.ServiceEntrySheet)
        .filter((n) => n && n !== "");

      if (aSESNumbers.length === 0) return;

      try {
        // 3. Fetch current status from S/4HANA
        // PRO TIP: Use a bulk query with $filter to avoid multiple API calls
        const aS4Truth = await this.getBulkStatusFromS4(aSESNumbers);

        // 4. Update memory and database
        for (const record of aRecords) {
          const oS4Match = aS4Truth.find(
            (s) => s.ServiceEntrySheet === record.ServiceEntrySheet,
          );

          if (oS4Match) {
            // Map numeric S/4 status (e.g., '40') to your UI string ('Rejected')
            const sNewStatus = this._mapS4StatusToLocal(
              oS4Match.ApprovalStatus,
            );

            if (record.Status !== sNewStatus) {
              console.log(
                `[Sync] SES ${record.ServiceEntrySheet}: ${record.Status} -> ${sNewStatus}`,
              );

              // Update Local Database for future consistency
              await tx.run(
                UPDATE(SESCreatedHeaders)
                  .set({ Status: sNewStatus })
                  .where({ ID: record.ID }),
              );

              // Update the result object so the UI gets the updated status NOW
              record.Status = sNewStatus;
            }
          }
        }
      } catch (error) {
        console.error(
          "Status Sync failed, continuing with local data...",
          error.message,
        );
      }
    });

    this.on("READ", "SESCreatedHeaders/to_serviceEntrySheet", async (req) => {
      const { ServiceEntrySheet } = req.params[0];

      const results = await externalService.run(
        SELECT.from("ZAPI_SERVICE_ENTRY_SHEET_SRV").where({
          ServiceEntrySheet,
        }),
      );

      return results;
    });

    this.on("UPDATE", SESCreatedItems, async (req) => {
      console.log("Update Called");
      return {
        message: "Updated",
      };
    });

    // this.on("UPDATE", "SESAttachments", async (req) => {
    //   const attachmentID = req.data.ID;
    //   const reqPath = req._.req.path;
    //   const tx = cds.tx(req);

    //   // 1. Only handle content updates
    //   if (!reqPath?.includes("content")) return this.next();

    //   try {
    //     const mimeType =
    //       req.headers["content-type"] || "application/octet-stream";
    //     const contentDisposition = req.headers["content-disposition"] || "";

    //     // 2. Extract Filename from headers
    //     let filename = `attachment_${attachmentID}`;
    //     const filenameMatch = contentDisposition.match(/filename="([^"]+)"/);
    //     if (filenameMatch?.[1]) filename = filenameMatch[1];

    //     // 3. S3 Client setup
    //     const s3Client = new S3Client({
    //       region: process.env.AWS_REGION,
    //       credentials: {
    //         accessKeyId: process.env.AWS_ACCESS_KEY_ID,
    //         secretAccessKey: process.env.AWS_SECRET_ACCESS_KEY,
    //       },
    //     });

    //     // 4. Direct Stream Upload
    //     const upload = new Upload({
    //       client: s3Client,
    //       params: {
    //         Bucket: process.env.AWS_BUCKET_NAME,
    //         Key: `attachments/${attachmentID}`,
    //         Body: req.data.content, // Pass the Readable Stream directly
    //         ContentType: mimeType,
    //         ContentDisposition: `inline; filename="${filename}"`,
    //       },
    //       // Optional: Adjust part size for very large files
    //       queueSize: 4,
    //       partSize: 1024 * 1024 * 5, // 5MB parts
    //     });

    //     const s3Response = await upload.done();

    //     // 5. Update Database Metadata
    //     await tx.run(
    //       UPDATE(SESAttachments)
    //         .set({
    //           url: s3Response.Location,
    //           mimeType: mimeType,
    //           filename: filename,
    //           status: "uploaded",
    //           content: null,
    //         })
    //         .where({ ID: attachmentID }),
    //     );

    //     return req.reply();
    //   } catch (error) {
    //     console.error("Streaming S3 Upload failed:", error);
    //     return req.reject(500, "Upload failed: " + error.message);
    //   }
    // });

    this.on("UPDATE", "SESAttachments", async (req) => {
      const attachmentID = req.data.ID;
      const reqPath = req._.req.path;
      const tx = cds.tx(req);

      if (!reqPath?.includes("content")) return this.next();

      try {
        // Pick mimeType from every possible source in priority order
        const mimeType =
          req._.req.headers["content-type"] ||
          req.headers["content-type"] ||
          req.data.mimeType ||
          "application/octet-stream";

        const contentDisposition =
          req._.req.headers["content-disposition"] ||
          req.headers["content-disposition"] ||
          "";

        // ============================================================
        // MIME to Extension map
        // ============================================================
        const MIME_TO_EXT = {
          "image/jpeg": ".jpg",
          "image/png": ".png",
          " image/gif": ".gif",
          "image/webp": ".webp",
          "application/pdf": ".pdf",
          "text/plain": ".txt",
          "text/csv": ".csv",
          "application/zip": ".zip",
          "application/vnd.openxmlformats-officedocument.wordprocessingml.document":
            ".docx",
          "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet":
            ".xlsx",
          "application/vnd.openxmlformats-officedocument.presentationml.presentation":
            ".pptx",
        };

        // Types that should open inline in the browser (images + PDF)
        // Everything else (xlsx, docx, pptx, csv, zip etc.) forces a download
        const INLINE_TYPES = [
          "image/jpeg",
          "image/png",
          "image/gif",
          "image/webp",
          "application/pdf",
        ];

        const extension = MIME_TO_EXT[mimeType] || "";
        const s3Key = `attachments/${attachmentID}${extension}`;

        // ============================================================
        // Resolve filename — ensure it always has the correct extension
        // ============================================================
        let filename;
        const filenameMatch = contentDisposition.match(/filename="([^"]+)"/);

        if (filenameMatch?.[1]) {
          // Client sent a filename — use it, but ensure extension is present
          filename = filenameMatch[1];
          if (!filename.includes(".") && extension) {
            filename = filename + extension;
          }
        } else {
          // No filename from client — build one with extension
          filename = `attachment_${attachmentID}${extension}`;
        }

        // ============================================================
        // Resolve ContentDisposition — inline for images/PDF, attachment for rest
        // ============================================================
        const disposition = INLINE_TYPES.includes(mimeType)
          ? "inline"
          : "attachment";

        // ============================================================
        // Collect stream into buffer
        // ============================================================
        const buffer = await new Promise((resolve, reject) => {
          const stream = new PassThrough();
          const chunks = [];

          stream.on("data", (chunk) => chunks.push(chunk));
          stream.on("error", reject);
          stream.on("end", () => resolve(Buffer.concat(chunks)));

          req.data.content.pipe(stream);
        });

        const hash = crypto.createHash("sha256").update(buffer).digest("hex");

        // ============================================================
        // S3 Client
        // ============================================================
        const s3Client = new S3Client({
          region: process.env.AWS_REGION,
          credentials: {
            accessKeyId: process.env.AWS_ACCESS_KEY_ID,
            secretAccessKey: process.env.AWS_SECRET_ACCESS_KEY,
          },
        });

        // ============================================================
        // Upload to S3
        // ============================================================
        console.log("=== S3 UPLOAD PARAMS ===");
        console.log("Key               :", s3Key);
        console.log("ContentType       :", mimeType);
        console.log("Filename          :", filename);
        console.log(
          "ContentDisposition:",
          `${disposition}; filename="${filename}"`,
        );
        console.log("Buffer size       :", buffer.length);
        console.log("========================");

        await s3Client.send(
          new PutObjectCommand({
            Bucket: process.env.AWS_BUCKET_NAME,
            Key: s3Key,
            Body: buffer,
            ContentType: mimeType,
            ContentDisposition: `${disposition}; filename="${filename}"`,
          }),
        );

        // ============================================================
        // Verify what S3 actually stored
        // ============================================================
        const { HeadObjectCommand } = require("@aws-sdk/client-s3");
        const head = await s3Client.send(
          new HeadObjectCommand({
            Bucket: process.env.AWS_BUCKET_NAME,
            Key: s3Key,
          }),
        );
        console.log("=== S3 HEAD VERIFICATION ===");
        console.log("Stored ContentType         :", head.ContentType);
        console.log("Stored ContentDisposition  :", head.ContentDisposition);
        console.log("Stored Size                :", head.ContentLength);
        console.log("============================");

        // ============================================================
        // Update DB — store s3Key so after READ can use it directly
        // ============================================================
        const s3Url = `https://${process.env.AWS_BUCKET_NAME}.s3.${process.env.AWS_REGION}.amazonaws.com/${s3Key}`;

        await tx.run(
          UPDATE(SESAttachments)
            .set({
              url: s3Url,
              mimeType: mimeType,
              filename: filename,
              hash: hash,
              status: "uploaded",
              content: null,
            })
            .where({ ID: attachmentID }),
        );

        return req.reply();
      } catch (error) {
        console.error("S3 Upload failed:", error);
        return req.reject(500, "Upload failed: " + error.message);
      }
    });

    this.on("createSES", async (req) => {
      const tx = cds.tx(req);
      const { header, items } = req.data;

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
      // console.log(`Comment: ${comment}`);

      try {
        const payloadForS4 = {
          ServiceEntrySheetName: header?.PurchasingDocument
            ? `SES for PO ${header.PurchasingDocument}`
            : "ServiceEntrySheetName",
          ApprovalStatus: "10",
          IsDeleted: "",
          // PostingDate: formatSAPDateString(items[0].ServicePeriodEndDate),
          // PostingDate: "2025-02-24T00:00:00",
          PurchaseOrder: header?.PurchasingDocument,
          OriginObjectType: "EX",
          to_ServiceEntrySheetItem: items.map((item) => {
            return {
              // ServicePerformanceDate: '2025-10-01T00:00:00',
              // ServicePerformanceEndDate: '2025-10-01T00:00:00',
              ServicePerformanceDate: item.ServicePeriodStartDate
                ? formatSAPDateString(item.ServicePeriodStartDate)
                : formatSAPDateString(),
              ServicePerformanceEndDate: item.ServicePeriodEndDate
                ? formatSAPDateString(item.ServicePeriodEndDate)
                : formatSAPDateString(),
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

        let S4CreationResponse = await createSESInS4(payloadForS4);
        let SESNumber = S4CreationResponse.ServiceEntrySheet;
        // let SESNumber = "18";

        let S4ApprovalResponse = await submitSESForApproval(SESNumber);
        let { Approvalstatus } = S4ApprovalResponse;
        // let Approvalstatus = "10";

        let statusMap = {
          10: "In-Process",
          20: "In-Approval",
          25: "Approval-Pending",
          30: "Approved",
          40: "Rejected",
        };

        let headerStatus = statusMap[Approvalstatus];
        header.Status = headerStatus;
        header.ServiceEntrySheet = SESNumber;
        // header.Status = "Rejected";
        // header.ServiceEntrySheet = 15;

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
        // await tx.run(
        //   INSERT.into(SESComments).entries({
        //     SESHeaderID: createdHeaderID,
        //     PurchasingDocument: header.PurchasingDocument,
        //     CommentMessage: comment,
        //   }),
        // );

        // 4. Log the creation
        await tx.run(
          INSERT.into(SESCreationLogs).entries([
            {
              ServiceEntrySheet: SESNumber,
              SESHeaderID: createdHeaderID,
              PurchasingDocument: header.PurchasingDocument,
              Action: "CREATE",
              Comment: `SES created with ${items.length} items`,
              Status: "SUCCESS",
              Amount: totalValue,
            },
          ]),
        );

        console.log("=== SES Creation Completed Successfully ===");

        return {
          message: `SES successfully created with ID: ${SESNumber}`,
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
                ServiceEntrySheet: -1,
                SESHeaderID: -1,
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

      if (!header) {
        return req.error(400, "Header data is required");
      }

      const existingHeader = await tx.run(
        SELECT.one.from(SESCreatedHeaders).where({ ID: headerID }),
      );

      if (!existingHeader) {
        return req.error(404, "SES not found");
      }

      if (!items?.length) {
        return req.error(400, "At least one item is required");
      }

      console.log("=== SES Update Started ===");
      console.log(`SES Number: ${existingHeader.ServiceEntrySheet}`);
      console.log(`Items to update: ${items.length}`);

      try {
        // Calculate total value
        const totalValue = items.reduce((acc, item) => {
          const qty = parseFloat(item.CurrentQuantity || 0);
          const price = parseFloat(item.NetPriceAmount || 0);
          return acc + qty * price;
        }, 0);

        // 1. Update SES header in S/4
        const headerPayloadForS4 = {
          d: {
            ServiceEntrySheetName: header?.PurchasingDocument
              ? `SES for PO ${header.PurchasingDocument}`
              : `SES ${existingHeader.ServiceEntrySheet}`,
            ApprovalStatus: "10",
            IsDeleted: "",
            PostingDate: formatISODateForS4(),
            PurchaseOrder:
              header?.PurchasingDocument || existingHeader.PurchasingDocument,
            OriginObjectType: "EX",
          },
        };

        console.log("Updating header in S/4...");
        console.log(
          "Header payload:",
          JSON.stringify(headerPayloadForS4, null, 2),
        );

        let S4UpdateResponse = await editSESInS4(
          headerPayloadForS4,
          existingHeader.ServiceEntrySheet,
        );

        let SESNumber = existingHeader.ServiceEntrySheet;
        console.log("Header updated successfully");

        // 2. Prepare items for S/4 update
        const itemPayloadsForS4 = items.map((item) => {
          return {
            ServicePerformanceDate: item.ServicePeriodStartDate
              ? formatISODateForS4(item.ServicePeriodStartDate)
              : formatISODateForS4(),
            ServicePerformanceEndDate: item.ServicePeriodEndDate
              ? formatISODateForS4(item.ServicePeriodEndDate)
              : formatISODateForS4(),
            ServiceEntrySheetItem: item.PurchasingDocumentItem, // Required for path
            PurchaseOrderItem: item.PurchasingDocumentItem,
            ConfirmedQuantity: String(item.CurrentQuantity),
            QuantityUnit: item.OrderQuantityUnit || "AU",
            NetPriceAmount: String(item.NetPriceAmount),
            IsDeleted: "",
            ServicePerformer: item.ServicePerformer || "",
            ServiceEntrySheetItemDesc:
              item.ServiceEntrySheetItemDesc ||
              item.ShortText ||
              "Service Item",
          };
        });

        // 3. Update items in S/4
        console.log("Updating items in S/4...");
        await updateSESItemsInS4(itemPayloadsForS4, SESNumber);

        // 4. Submit for approval
        console.log("Submitting for approval...");
        let S4ApprovalResponse = await submitSESForApproval(SESNumber);
        let Approvalstatus = S4ApprovalResponse?.Approvalstatus || "10";
        const sNewStatus = this._mapS4StatusToLocal(Approvalstatus);

        // 5. Update local database
        // Update header
        await tx.run(
          UPDATE(SESCreatedHeaders)
            .set({
              ...header,
              TotalServiceEntrySheetValue: totalValue,
              Status: sNewStatus,
            })
            .where({ ID: headerID }),
        );

        // Update items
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

        // Log the update
        await tx.run(
          INSERT.into(SESCreationLogs).entries([
            {
              ServiceEntrySheet: SESNumber,
              SESHeaderID: headerID,
              PurchasingDocument: existingHeader.PurchasingDocument,
              Action: "UPDATE",
              Comment: `SES updated with ${items.length} items. Total value: ${totalValue}`,
              Status: "SUCCESS",
              Amount: totalValue,
            },
          ]),
        );

        console.log("=== SES Update Completed Successfully ===");

        return {
          success: true,
          message: `SES ${SESNumber} successfully updated`,
          s4Reference: SESNumber,
          totalValue: totalValue,
          itemsUpdated: items.length,
        };
      } catch (error) {
        console.error("=== SES Update Error ===", error);

        // Log the error
        await tx.run(
          INSERT.into(SESCreationLogs).entries([
            {
              SESHeaderID: headerID,
              PurchasingDocument: existingHeader.PurchasingDocument,
              Action: "UPDATE",
              Comment: `Update failed: ${error.message}`,
              Status: "ERROR",
              Amount: 0,
              ServiceEntrySheet: -1,
            },
          ]),
        );

        return req.error(500, {
          message: `Failed to update SES: ${error.message}`,
          error: error.response?.data || error.message,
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
// this.on("updateSES", async (req) => {
//   const tx = cds.tx(req);
//   const { headerID, header, items } = req.data;

//   if (!headerID) {
//     return req.error(400, "Header ID is required");
//   }

//   // Validate input
//   if (!header) {
//     return req.error(400, "Header data is required");
//   }

//   // Check if SES exists and can be edited
//   const existingHeader = await tx.run(
//     SELECT.one.from(SESCreatedHeaders).where({ ID: headerID }),
//   );

//   console.log(existingHeader);

//   // Check if SES can be edited (based on status)
//   // const editableStatuses = ["In-Process", "Rejected"];

//   // if (!editableStatuses.includes(existingHeader.Status)) {
//   //   return req.error(
//   //     400,
//   //     `Cannot edit SES with status: ${existingHeader.Status}`,
//   //   );
//   // }

//   if (!existingHeader) {
//     return req.error(404, "SES not found");
//   }

//   if (!items?.length) {
//     return req.error(400, "At least one item is required");
//   }

//   console.log("=== SES Update Started ===");
//   console.log(`Header: ${JSON.stringify(header)}`);
//   console.log(`Items count: ${items.length} ${items[0]}`);
//   // console.log(`Attachments count: ${attachments.length}`);
//   // console.log(`Comment: ${comment}`);
//   console.log(`Header ID: ${headerID}`);

//   try {
//     const totalValue =
//       items?.reduce((acc, item) => {
//         const qty = parseFloat(item.CurrentQuantity || 0);
//         const price = parseFloat(item.NetPriceAmount || 0);
//         return acc + qty * price;
//       }, 0) || existingHeader.TotalServiceEntrySheetValue;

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

//     let S4UpdateResponse = await editSESInS4(payloadForS4, existingHeader.ServiceEntrySheet);
//     let SESNumber = S4UpdateResponse.ServiceEntrySheet;

//     let S4ApprovalResponse = await submitSESForApproval(SESNumber);
//     let { Approvalstatus } = S4ApprovalResponse;

//     // 2. Update header if provided
//     await tx.run(
//       UPDATE(SESCreatedHeaders)
//         .set({
//           ...header,
//           TotalServiceEntrySheetValue: totalValue,
//           Status: Approvalstatus,
//         })
//         .where({ ID: headerID }),
//     );
//     console.log("[SES] Header updated");

//     // 3. Update items if provided
//     for (const item of items) {
//       await tx.run(
//         UPDATE(SESCreatedItems)
//           .set({
//             CurrentQuantity: item.CurrentQuantity,
//             ServicePeriodStartDate: item.ServicePeriodStartDate,
//             ServicePeriodEndDate: item.ServicePeriodEndDate,
//             QuantityRequestedForApproval: item.QuantityRequestedForApproval,
//           })
//           .where({
//             SESHeaderID: headerID,
//             PurchasingDocumentItem: item.PurchasingDocumentItem,
//           }),
//       );
//     }

//     // 4. Log the update
//     await tx.run(
//       INSERT.into(SESCreationLogs).entries([
//         {
//           SESHeaderID: headerID,
//           PurchasingDocument: existingHeader.PurchasingDocument,
//           Action: "UPDATE",
//           Comment: `SES updated with ${items?.length || 0} items`,
//           Status: "SUCCESS",
//           Amount: header?.TotalOrderQty || existingHeader.TotalOrderQty,
//         },
//       ]),
//     );

//     console.log("=== SES Update Completed Successfully ===");

//     return {
//       message: `SES successfully updated: ${headerID}`,
//       status: "SUCCESS",
//       updatedID: headerID,
//     };
//   } catch (error) {
//     console.error("=== SES Update Error ===", error);

//     return req.error(500, {
//       message: `Failed to update SES: ${error.message}`,
//       status: "ERROR",
//     });
//   }
// });
// --- Attachment Media Upload Handler ---

// this.on("UPDATE", SESAttachments, async (req) => {
//   const attachmentID = req.data.ID;
//   const reqPath = req._.req.path;
//   const tx = cds.tx(req);

//   // Only handle content updates
//   if (!reqPath?.includes("content")) {
//     return this.next();
//   }

//   const attachment = await tx.run(
//     SELECT.one.from(SESAttachments).where({ ID: attachmentID }),
//   );

//   if (!attachment) {
//     return req.reject(404, "Attachment not found");
//   }

//   try {
//     // Process the content stream
//     await new Promise((resolve, reject) => {
//       const stream = new PassThrough();
//       const chunks = [];

//       stream.on("data", (chunk) => chunks.push(chunk));
//       stream.on("error", reject);

//       stream.on("end", async () => {
//         try {
//           const buffer = Buffer.concat(chunks);
//           const content = buffer.toString("base64");
//           const mimeType =
//             req.headers["content-type"] || "application/octet-stream";
//           const hash = crypto
//             .createHash("sha256")
//             .update(buffer)
//             .digest("hex");
//           const url = `SESAttachments(${attachmentID})/content`;

//           await tx.run(
//             UPDATE(SESAttachments)
//               .set({
//                 content,
//                 mimeType,
//                 url,
//                 hash,
//                 status: "uploaded",
//               })
//               .where({ ID: attachmentID }),
//           );

//           resolve();
//         } catch (error) {
//           reject(error);
//         }
//       });

//       req.data.content.pipe(stream);
//     });

//     return req.reply(); // 204 No Content
//   } catch (error) {
//     console.error("Attachment update failed:", error);
//     return req.reject(500, "Failed to update attachment content");
//   }
// });

// this.on("READ", "SESAttachments/url", async (req) => {
//   const s3Client = new S3Client({
//     region: process.env.AWS_REGION,
//     credentials: {
//       accessKeyId: "process.env.AWS_ACCESS_KEY_ID",
//       secretAccessKey: "process.env.AWS_SECRET_ACCESS_KEY",
//     },
//   });

//   // 1. Get the metadata to find the filename
//   const { ID } = req.data;
//   const attachment = await SELECT.one.from("SESAttachments").where({ ID });

//   console.log(attachment);

//   // 2. Request the stream from S3
//   const command = new GetObjectCommand({
//     Bucket: "process.env.AWS_BUCKET_NAME",
//     Key: `attachments/${ID}/${attachment.filename}`,
//   });

//   console.log(command);

//   try {
//     const response = await s3Client.send(command);
//     // 3. Return a CAP-friendly stream object
//     return {
//       value: response.Body, // This is the S3 readable stream
//       $mediaContentType: attachment.mimeType,
//     };
//   } catch (err) {
//     req.error(404, "File not found in S3");
//   }
// });

// this.on("UPDATE", SESAttachments, async (req) => {
//   const attachmentID = req.data.ID;
//   const reqPath = req._.req.path;
//   const tx = cds.tx(req);

//   // Only handle content updates
//   if (!reqPath?.includes("content")) {
//     return this.next();
//   }

//   const attachment = await tx.run(
//     SELECT.one.from(SESAttachments).where({ ID: attachmentID }),
//   );

//   if (!attachment) {
//     return req.reject(404, "Attachment not found");
//   }

//   try {
//     // Process the content stream and upload to S3
//     await new Promise((resolve, reject) => {
//       const stream = new PassThrough();
//       const chunks = [];
//       let totalSize = 0;

//       stream.on("data", (chunk) => {
//         chunks.push(chunk);
//         totalSize += chunk.length;
//       });
//       stream.on("error", reject);

//       stream.on("end", async () => {
//         try {
//           const buffer = Buffer.concat(chunks);
//           const mimeType =
//             req.headers["content-type"] || "application/octet-stream";

//           // Extract filename from headers
//           const contentDisposition =
//             req.headers["content-disposition"] || "";
//           let filename = `attachment_${attachmentID}`;
//           const filenameMatch =
//             contentDisposition.match(/filename="([^"]+)"/);
//           if (filenameMatch && filenameMatch[1]) {
//             filename = filenameMatch[1];
//           }

//           // Upload to S3
//           const s3Client = new S3Client({
//             region: process.env.AWS_REGION,
//             credentials: {
//               accessKeyId: process.env.AWS_ACCESS_KEY_ID,
//               secretAccessKey: process.env.AWS_SECRET_ACCESS_KEY,
//             },
//           });

//           const upload = new Upload({
//             client: s3Client,
//             params: {
//               Bucket: process.env.AWS_BUCKET_NAME,
//               Key: `attachments/${filename}`,
//               Body: buffer,
//               ContentType: mimeType,
//               ContentDisposition: `attachment; filename="${filename}"`,
//               Metadata: {
//                 "attachment-id": attachmentID,
//                 "original-filename": filename,
//                 "uploaded-at": new Date().toISOString(),
//               },
//             },
//           });

//           const s3Response = await upload.done();
//           console.log("S3 Upload successful:", s3Response.Location);

//           // Optional: Calculate hash if needed
//           const hash = crypto
//             .createHash("sha256")
//             .update(buffer)
//             .digest("hex");

//           // Update entity - store S3 URL instead of base64 content
//           await tx.run(
//             UPDATE(SESAttachments)
//               .set({
//                 url: s3Response.Location, // Store S3 URL
//                 mimeType: mimeType,
//                 fileName: filename,
//                 fileSize: totalSize,
//                 hash: hash, // Optional: keep hash for verification
//                 status: "uploaded",
//                 uploadedAt: new Date().toISOString(),
//                 // Don't store base64 content in DB since it's in S3
//                 content: null,
//               })
//               .where({ ID: attachmentID }),
//           );

//           resolve();
//         } catch (error) {
//           reject(error);
//         }
//       });

//       // Pipe the content stream
//       req.data.content.pipe(stream);
//     });

//     return req.reply({
//       message: "File uploaded successfully to S3",
//       status: "uploaded",
//     });
//   } catch (error) {
//     console.error("Attachment update failed:", error);

//     // Update status to failed
//     await tx.run(
//       UPDATE(SESAttachments)
//         .set({
//           status: "failed",
//           errorMessage: error.message.substring(0, 255),
//         })
//         .where({ ID: attachmentID }),
//     );

//     return req.reject(
//       500,
//       "Failed to upload attachment to S3: " + error.message,
//     );
//   }
// });

// this.on("UPDATE", SESAttachments, async (req) => {
//   const attachmentID = req.data.ID;
//   const reqPath = req._.req.path;
//   const tx = cds.tx(req);

//   // Only handle content updates
//   if (!reqPath?.includes("content")) return this.next();

//   try {
//     // 1. Process the stream into a Buffer
//     const buffer = await new Promise((resolve, reject) => {
//       const chunks = [];
//       req.data.content.on("data", (chunk) => chunks.push(chunk));
//       req.data.content.on("error", reject);
//       req.data.content.on("end", () => resolve(Buffer.concat(chunks)));
//     });

//     const mimeType =
//       req.headers["content-type"] || "application/octet-stream";
//     const contentDisposition = req.headers["content-disposition"] || "";

//     // 2. Extract Filename
//     let filename = `attachment_${attachmentID}`;
//     const filenameMatch = contentDisposition.match(/filename="([^"]+)"/);
//     if (filenameMatch?.[1]) filename = filenameMatch[1];

//     // 3. S3 Client setup
//     const s3Client = new S3Client({
//       region: process.env.AWS_REGION,
//       credentials: {
//         accessKeyId: process.env.AWS_ACCESS_KEY_ID,
//         secretAccessKey: process.env.AWS_SECRET_ACCESS_KEY,
//       },
//     });

//     // 4. Upload to S3
//     const upload = new Upload({
//       client: s3Client,
//       params: {
//         Bucket: process.env.AWS_BUCKET_NAME,
//         Key: `attachments/${attachmentID}/${filename}`, // Using ID as folder for uniqueness
//         Body: buffer,
//         ContentType: mimeType, // Crucial for browser preview
//         ContentDisposition: `inline; filename="${filename}"`, // 'inline' allows preview
//       },
//     });

//     const s3Response = await upload.done();

//     // 5. Update Database Metadata
//     await tx.run(
//       UPDATE(SESAttachments)
//         .set({
//           url: s3Response.Location,
//           mimeType: mimeType,
//           filename: filename,
//           status: "uploaded",
//           content: null, // Clear binary data from DB
//         })
//         .where({ ID: attachmentID }),
//     );

//     return req.reply();
//   } catch (error) {
//     console.error("S3 Upload failed:", error);
//     return req.reject(500, "Upload failed: " + error.message);
//   }
// });
