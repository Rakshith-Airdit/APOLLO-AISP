const cds = require("@sap/cds");
const {
  connectToPO,
  connectToCC,
  connectToVH,
} = require("./library/connectS4");
const {
  ExecuteGenericBatch,
  ExecuteGeneric,
} = require("./library/GenericFuntions");
const POCONFIRM = cds.log("PO-Confirm");
const SCHEDULECONFIRM = cds.log("Schedule-Confirm");
const POUPDATE = cds.log("PO-Update");
const SapCfMailer = require("sap-cf-mailer").default;
const { applyGenericSearch } = require("./library/GenericFuntions");

const axios = require("axios");

module.exports = class POConfirmationService extends cds.ApplicationService {
  init() {
    const {
      POHeaders,
      POItems,
      POScheduleItems,
      POConfirmationHeader,
      POConfirmationItems,
      // ValueHelp Entities
      VHPaymentTerms,
      VHPurchaseContractItems,
      VHPurchasingGroups,
      VHPurchasingOrganizations,
      VHIncotermsClassifications,
      VHCountryRegions,
      VHCompanyCodes,
      Status,
      purchaseCategoryType,
      VHSuppliers,
      VHCurrencies,
      VHBuyer,
    } = cds.entities("AISP.srv.POConfirm.POConfirmationService");

    this.on("READ", POHeaders, connectToPO);

    this.on(
      "READ",
      [
        VHCurrencies,
        VHPaymentTerms,
        VHSuppliers,
        VHPurchaseContractItems,
        VHIncotermsClassifications,
        VHCountryRegions,
        VHCompanyCodes,
        VHPurchasingGroups,
        VHPurchasingOrganizations,
      ],
      connectToCC,
    );

    this.on("READ", VHBuyer, connectToVH);

    this.on("READ", Status, async (req) => {
      let result = [
        { Status: "Pending" },
        { Status: "Partial" },
        { Status: "Confirmed" },
      ];
      return result;
    });

    this.on("READ", purchaseCategoryType, async (req) => {
      let result = [
        { type: "Scheduling Agreement" },
        { type: "Purchase Order" },
      ];
      return result;
    });

    this.on("READ", [POItems, POScheduleItems], async (req) => {
      // if (req.query.SELECT && req.query.SELECT.columns) {
      //   req.query.SELECT.columns = req.query.SELECT.columns.filter(col => {
      //     const colName = col.ref ? col.ref[0] : col;
      //     return !['isConfirmed', 'isMaterial'].includes(colName);
      //   });
      // }

      if (req.query.SELECT?.columns) {
        req.query.SELECT.columns = req.query.SELECT.columns.filter((col) => {
          const name = col.ref ? col.ref[0] : col;
          const element = req.target.elements[name];
          return element ? !element.virtual : true;
        });
      }

      // 2. Apply the Generic Search Logic (handles substringof and excludes virtuals)
      // applyGenericSearch(req.query.SELECT, req.target);
      // applyGenericSearch(req.query.SELECT, req.target)

      const externalService = await cds.connect.to("ZP_MM_SP_PO_HEADER_BND");
      const transaction = externalService.tx(req);
      let result = await transaction.run(req.query);
      if (Array.isArray(result)) {
        result = result.map((item, ind) => ({
          ...item,
          isMaterial: item?.ProductType == 1,
          isConfirmed: item.Status === "Confirmed",
          isRejected: item.Status === "Rejected",
          isPartial: item.Status === "Partial",
          isSchedule:
            item?.PurchasingDocumentCategory === "Scheduling Agreement",
          DeliverQuantity: item?.RemainingQty,
          DeliverDate: item?.DeliveryDate || item?.ScheduleLineDeliveryDate,
          ServicePeriodStartDt: null,
          ServicePeriodEndDt: null,
        }));
      } else if (result && typeof result === "object") {
        result.isConfirmed = result.Status === "Confirmed";
        result.isMaterial = result.ProductType == 1;
      }
      result["$count"] = result.length;
      return result;
    });

    this.on(
      "PUT",
      [POItems, POScheduleItems, POConfirmationItems],
      async (req, next) => {
        return true;
      },
    );

    this.before("READ", POConfirmationHeader, async (req) => {
      const userEmail = req.user.id || req.user.user_name;
      const userRecord = await SELECT.from("suppliercode")
      .columns("code").where({ supplieremail: userEmail })
    console.log(userRecord,'UserRecords');
   
 
  const sSupplier = userRecord?.code || userRecord[0]?.code;
 

      req.query.SELECT ? req.query.where({ Status: "Success", Supplier: sSupplier })
        : req.query.where({ Status: "Success", Supplier: sSupplier });

      let aOrderBy = req.query.SELECT.orderBy;

      if (aOrderBy && aOrderBy.length > 0) {
        const bHasIdSort = aOrderBy.some((o) => o.ref && o.ref.includes("ID"));

        if (bHasIdSort) {
          req.query.SELECT.orderBy = aOrderBy.filter(
            (o) => !o.ref.includes("ID"),
          );
          req.query.SELECT.orderBy.push({ ref: ["modifiedAt"], sort: "desc" });
        }
      } else {
        req.query.SELECT.orderBy = [{ ref: ["modifiedAt"], sort: "desc" }];
      }
    });

    this.on("READ", POConfirmationHeader, async (req, next) => {
      if (req.params && req.params.length > 0) {
        // const userSupplier = req.user.attr.supplierCode;
        const userEmail = req.user.id;
        const userRecord = await SELECT.one
          .from("supplierCode")
          .where({ supplierEmail: userEmail });

        const sSupplier = userRecord.code;
        const { PurchasingDocument } = req.params[0];
        const { ID } = req.params[1];

        console.log(`Fetching specific record: ${PurchasingDocument} (${ID})`);

        let result = await SELECT.one.from(POConfirmationHeader).where({
          ID: ID,
          PurchasingDocument: PurchasingDocument,
          Status: "Success",
          Supplier: sSupplier,
        });

        if (!result) {
          return req.reject(404, `Not found or Unauthorized`);
        }

        return result;
      }
      return next();
    });

    this.before("READ", POConfirmationItems, async (req) => {
      let aOrderBy = req.query.SELECT.orderBy;

      if (aOrderBy && aOrderBy.length > 0) {
        const bHasIdSort = aOrderBy.some((o) => o.ref && o.ref.includes("ID"));

        if (bHasIdSort) {
          req.query.SELECT.orderBy = aOrderBy.filter(
            (o) => !o.ref.includes("ID"),
          );
          req.query.SELECT.orderBy.push({
            ref: ["PurchasingDocumentItem"],
            sort: "asc",
          });
        }
      } else {
        req.query.SELECT.orderBy = [
          { ref: ["PurchasingDocumentItem"], sort: "asc" },
        ];
      }
    });

    this.on("READ", POConfirmationItems, async (req, next) => {
      if (req.params && req.params.length > 0) {
        // const userSupplier = req.user.attr.supplierCode;
        const { PurchasingDocument } = req.params[0];
        const { ID } = req.params[1];

        console.log(`Fetching specific record: ${PurchasingDocument} (${ID})`);

        const headerRecord = await SELECT.one
          .from(POConfirmationHeader)
          .columns("ConfirmationID")
          .where({
            ID: ID,
            PurchasingDocument: PurchasingDocument,
            // Supplier: userSupplier
          });

        if (!headerRecord)
          return req.reject(403, "Unauthorized access to these items.");
        if (headerRecord && headerRecord.ConfirmationID) {
          const s4Id = headerRecord.ConfirmationID;
          console.log(`Step 2: Fetching Items associated with S4 ID: ${s4Id}`);
          let query = SELECT.from(POConfirmationItems).where({ parent_ID: ID });

          if (req.query.SELECT.limit) query.limit(req.query.SELECT.limit);
          if (req.query.SELECT.orderBy) query.orderBy(req.query.SELECT.orderBy);

          let items = await query;

          items = items.map((item) => ({
            ...item,
            isService: item.ProductType == "2",
            fromDate: item?.ServicePeriodStartDt,
            toDate: item?.ServicePeriodEndDt,
            DeliverDate: item?.DeliveryDate,
            isSchedule:
              headerRecord?.PurchasingDocumentCategory ===
              "Scheduling Agreement",
          }));

          // Handle $count for the UI table
          if (req.query.SELECT.count) {
            const countResult = await SELECT.from(POConfirmationItems).where({
              parent_ID: ID,
            });
            items.$count = countResult.length;
          }

          return items;
        }
      }
      return next();
    });

    this.on("confirmAll", async (req) => {
      try {
        const { Items, PurchasingDocument } = req.data || {};
        const S4PO = await cds.connect.to("ZP_MM_SP_PO_HEADER_BND");
        const { POConfirmationHeader } = this.entities;

        const requests = Items.map((item) => {
          const sMenge = parseFloat(item.DeliverQuantity);
          const DeliveryDate =
            item.ProductType == "2"
              ? item.ServicePeriodStartDt
              : item?.DeliveryDate;
          const startDate = item?.ServicePeriodStartDt || item.DeliveryDate;
          const endDate = item?.ServicePeriodEndDt || item.DeliveryDate;

          return {
            path:
              `confirm?PurchasingDocument='${PurchasingDocument}'` +
              `&Ebelp='${item.PurchasingDocumentItem}'` +
              `&Menge=${sMenge}` +
              `&Eindt=datetime'${DeliveryDate}T00:00:00'` +
              `&Enddate=datetime'${endDate}T00:00:00'` +
              `&Startdate=datetime'${startDate}T00:00:00'` +
              `&Confirmationid=''`,
            data: item,
          };
        });

        POCONFIRM.info(
          `Initiating Bulk Confirmation for PO: ${PurchasingDocument}`,
        );
        const { results, overallErrors, response } = await ExecuteGenericBatch(
          S4PO,
          requests,
        );

        POCONFIRM.debug(
          `S4 Response Payload for ${PurchasingDocument}: ${response}`,
        );

        if (overallErrors.length > 0) {
          POCONFIRM.error(`S4 Batch Failure: ${overallErrors.join(" | ")}`);
          return req.error(400, "S4_ERROR", [overallErrors.join(" | ")]);
        }
        const allMessages = [];
        let extractedS4ID = "N/A";

        results.forEach((res) => {
          if (res.message) allMessages.push(res.message);
          if (res.sapMessage?.details) {
            res.sapMessage.details.forEach((d) => allMessages.push(d.message));
          }
          if (extractedS4ID === "N/A" && res.message) {
            const idMatch = res.message.match(/ID-(\d+)/);
            if (idMatch) extractedS4ID = idMatch[1];
          }
        });

        const uniqueMessages = [...new Set(allMessages)];
        let finalDisplayMessage = uniqueMessages
          .map((msg) => `• ${msg}`)
          .join("\n");

        const s4Header = await S4PO.run(
          SELECT.one.from("ZP_MM_SP_PO_HEADER").where({ PurchasingDocument }),
        );

        const headerEntry = {
          ...(s4Header || {}),
          PurchasingDocument: PurchasingDocument,
          ConfirmationID: extractedS4ID,
          Status: "Success",
          Items: Items.map((item) => ({
            PurchasingDocumentItem: item.PurchasingDocumentItem,
            MaterialCode: item.MaterialCode,
            ItemType: item.ItemType,
            UOM: item.UOM,
            ScheduleLine: item?.ScheduleLine,
            ProductType: item?.ProductType,
            DeliverQuantity: parseFloat(item.DeliverQuantity),
            OrderedQuantity: parseFloat(item.OrderedQuantity),
            DeliveryDate: item.DeliveryDate,
            ServicePeriodStartDt: item?.ServicePeriodStartDt,
            ServicePeriodEndDt: item?.ServicePeriodEndDt,
          })),
        };

        await INSERT.into(POConfirmationHeader).entries(headerEntry);
        POCONFIRM.info(
          `Successfully saved Confirmation Log ${extractedS4ID} for PO ${PurchasingDocument}`,
        );
        sendPOConfirmationMail(
          s4Header?.BuyerEmail,
          s4Header?.EmailAddress,
          PurchasingDocument,
          Items,
          "Confirmation",
        );
        return {
          status: "Success",
          message: finalDisplayMessage,
        };
      } catch (error) {
        POCONFIRM.error("Unexpected error in confirmAll:", error);
        return req.reject(error.statusCode || 500, error.message);
      }
    });

    this.on("confirmAllSchedule", async (req) => {
      try {
        const { Items, PurchasingDocument } = req.data;
        const S4PO = await cds.connect.to("ZP_MM_SP_PO_HEADER_BND");

        const requests = Items.map((item) => ({
          path: `confirm_sch?PurchasingDocument='${PurchasingDocument}'&PurchasingDocumentItem='${item.PurchasingDocumentItem}'&Etenr='${item.ScheduleLine}'&Menge=${parseFloat(item.DeliverQuantity)}&Eindt=datetime'${item.DeliveryDate}T00:00:00'&Startdate=datetime'${item.DeliveryDate}T00:00:00'&Enddate=datetime'${item.DeliveryDate}T00:00:00'&Confirmationid=''`,
          data: item,
        }));

        SCHEDULECONFIRM.info(`Starting Batch for PO: ${PurchasingDocument}`);
        const { results, overallErrors, response } = await ExecuteGenericBatch(
          S4PO,
          requests,
        );

        SCHEDULECONFIRM.debug(
          `S4 Response Payload for ${PurchasingDocument}: ${response}`,
        );

        if (overallErrors.length > 0) {
          SCHEDULECONFIRM.error(
            `S4 Batch Failure: ${overallErrors.join(" | ")}`,
          );
          return req.error(400, "S4_ERROR", [overallErrors.join(" | ")]);
        }
        const allMessages = [];
        let extractedS4ID = "N/A";

        results.forEach((res) => {
          if (res.message) allMessages.push(res.message);
          if (res.sapMessage?.details) {
            res.sapMessage.details.forEach((d) => allMessages.push(d.message));
          }
          if (extractedS4ID === "N/A" && res.message) {
            const idMatch = res.message.match(/ID-(\d+)/);
            if (idMatch) extractedS4ID = idMatch[1];
          }
        });

        const uniqueMessages = [...new Set(allMessages)];
        let finalDisplayMessage = uniqueMessages
          .map((msg) => `• ${msg}`)
          .join("\n");

        const s4Header = await S4PO.run(
          SELECT.one.from("ZP_MM_SP_PO_HEADER").where({ PurchasingDocument }),
        );
        await INSERT.into(POConfirmationHeader).entries({
          ...(s4Header || {}),
          PurchasingDocument,
          ConfirmationID: extractedS4ID,
          Status: "Success",
          Items: results.map((res) => ({
            ...res.input,
          })),
        });

        SCHEDULECONFIRM.info(
          `Successfully logged confirmation ${extractedS4ID} to database.`,
        );

        sendPOConfirmationMail(
          s4Header?.BuyerEmail,
          s4Header?.EmailAddress,
          PurchasingDocument,
          Items,
          "Confirmation",
        );

        return {
          status: "Success",
          message: finalDisplayMessage,
        };
      } catch (error) {
        SCHEDULECONFIRM.error("Unexpected Error in confirmAllSchedule:", error);
        return req.reject(error.statusCode || 500, error.message);
      }
    });

    this.on("updateConfirmation", async (req) => {
      try {
        const { Items, PurchasingDocument } = req.data || {};
        const S4PO = await cds.connect.to("ZP_MM_SP_PO_HEADER_BND");
        const { POConfirmationHeader, POConfirmationItems } = this.entities;

        const requests = Items.map((item) => ({
          path:
            `confirm_sch?PurchasingDocument='${PurchasingDocument}'` +
            `&PurchasingDocumentItem='${item.PurchasingDocumentItem}'` +
            `&Etenr='${item.ScheduleLine}'` +
            `&Menge=${parseFloat(item.DeliverQuantity)}` +
            `&Eindt=datetime'${item.DeliveryDate}T00:00:00'` +
            `&Startdate=datetime'${item.DeliveryDate}T00:00:00'` +
            `&Enddate=datetime'${item.DeliveryDate}T00:00:00'` +
            `&Confirmationid='${item.Confirmationid}'`,
          data: item,
        }));

        POUPDATE.info(`Triggering Update Batch for PO: ${PurchasingDocument}`);
        const { results, overallErrors, response } = await ExecuteGenericBatch(
          S4PO,
          requests,
        );

        POCONFIRM.debug(
          `S4 Response Payload for ${PurchasingDocument}: ${response}`,
        );

        if (overallErrors.length > 0) {
          POCONFIRM.error(`S4 Batch Failure: ${overallErrors.join(" | ")}`);
          return req.error(400, "S4_ERROR", [overallErrors.join(" | ")]);
        }
        const allMessages = [];
        let extractedS4ID = "N/A";

        results.forEach((res) => {
          if (res.message) allMessages.push(res.message);
          if (res.sapMessage?.details) {
            res.sapMessage.details.forEach((d) => allMessages.push(d.message));
          }
          if (extractedS4ID === "N/A" && res.message) {
            const idMatch = res.message.match(/ID-(\d+)/);
            if (idMatch) extractedS4ID = idMatch[1];
          }
        });

        const uniqueMessages = [...new Set(allMessages)];
        let finalDisplayMessage = uniqueMessages
          .map((msg) => `• ${msg}`)
          .join("\n");

        for (const res of results) {
          const item = res.input;
          const affectedRows = await UPDATE(POConfirmationItems)
            .set({
              DeliverQuantity: parseFloat(item.DeliverQuantity),
              DeliveryDate: item.DeliveryDate,
              ServicePeriodStartDt: item?.ServicePeriodStartDt,
              ServicePeriodEndDt: item?.ServicePeriodEndDt,
            })
            .where({
              PurchasingDocumentItem: item.PurchasingDocumentItem,
              parent_ID: SELECT("ID").from(POConfirmationHeader).where({
                PurchasingDocument: PurchasingDocument,
                ConfirmationID: item.Confirmationid,
              }),
            });

          if (affectedRows === 0) {
            POUPDATE.warn(
              `No local rows updated for Item ${item.PurchasingDocumentItem} and ConfID ${item.Confirmationid}`,
            );
          }
        }

        POUPDATE.info(
          `Successfully synchronized updates for PO ${PurchasingDocument}`,
        );
        const s4Header = await S4PO.run(
          SELECT.one.from("ZP_MM_SP_PO_HEADER").where({ PurchasingDocument }),
        );
        sendPOConfirmationMail(
          s4Header?.BuyerEmail,
          s4Header?.EmailAddress,
          PurchasingDocument,
          Items,
          "Updation",
        );
        return {
          status: "Success",
          message: finalDisplayMessage,
        };
      } catch (error) {
        POUPDATE.error("Error in updateConfirmation handler:", error);
        return req.reject(error.statusCode || 500, error.message);
      }
    });

    // this.on('rejectItems', async (req) => {
    //   try {
    //     const { Items, PurchasingDocument } = req.data || {};
    //     const S4Service = await cds.connect.to('OP_PURCHASEORDER_0001');
    //     const { POConfirmationHeader, POConfirmationItems } = this.entities;
    //     const requests = [];

    //     Items.forEach(item => {
    //       const itemPath = `PurchaseOrderItem/${PurchasingDocument}/${item.PurchasingDocumentItem}`;
    //       requests.push({
    //         method: 'PATCH',
    //         path: itemPath,
    //         data: {
    //           "ItemIsRejectedBySupplier": true
    //         },
    //       });

    //       requests.push({
    //         method: 'POST',
    //         path: `PurchaseOrderItem/${PurchasingDocument}/${item.PurchasingDocumentItem}/_PurchaseOrderItemNote`,
    //         data: {
    //           "PurchaseOrder": PurchasingDocument,
    //           "PurchaseOrderItem": item.PurchasingDocumentItem,
    //           "TextObjectType": "F11",
    //           "Language": "EN",
    //           "PlainLongText": item.Comments
    //         }
    //       });
    //     });

    //     // 2. Execute the Batch
    //     // Ensure your ExecuteGenericBatch handles 'method' (PATCH/POST)
    //     const { results, overallErrors } = await ExecuteGeneric(S4Service, requests);

    //     if (overallErrors.length > 0) {
    //       return req.error(400, 'S4_REJECTION_ERROR', [overallErrors.join(" | ")]);
    //     }

    //     // 3. Extract Messages & Update Local DB
    //     const allMessages = [];
    //     for (const res of results) {
    //       if (res.message) allMessages.push(res.message);

    //       // Only update local DB if the specific item PATCH was successful
    //       if (res.success && res.method === 'PATCH') {
    //         const item = res.inputData;
    //         await UPDATE(POConfirmationItems)
    //           .set({
    //             DeliverQuantity: 0,
    //             RejectionReason: item.RejectionReason // Assuming you added this field
    //           })
    //           .where({
    //             PurchasingDocumentItem: item.PurchasingDocumentItem,
    //             parent_ID: SELECT('ID').from(POConfirmationHeader).where({
    //               PurchasingDocument: PurchasingDocument
    //             })
    //           });
    //       }
    //     }

    //     return {
    //       status: "Success",
    //       message: [...new Set(allMessages)].map(m => `• ${m}`).join("\n") || "Items Rejected Successfully"
    //     };

    //   } catch (error) {
    //     console.error('Error in rejection batch:', error);
    //     return req.reject(error.statusCode || 500, error.message);
    //   }
    // });

    this.on("rejectItems", async (req) => {
      try {
        const { Items, PurchasingDocument } = req.data || {};
        const S4Service = await cds.connect.to("OP_PURCHASEORDER_0001");
        const { POConfirmationHeader, POConfirmationItems } = this.entities;
        const requests = [];

        Items.forEach((item) => {
          const itemPath = `PurchaseOrderItem(PurchaseOrder='${PurchasingDocument}',PurchaseOrderItem='${item.PurchasingDocumentItem}')`;

          requests.push({
            method: "PATCH",
            path: itemPath,
            data: { ItemIsRejectedBySupplier: true },
            type: "UPDATE_STATUS",
          });
          requests.push({
            method: "POST",
            path: `${itemPath}/_PurchaseOrderItemNote`,
            data: {
              PurchaseOrder: PurchasingDocument,
              PurchaseOrderItem: item.PurchasingDocumentItem,
              TextObjectType: "F11",
              Language: "EN",
              PlainLongText: `${new Date().toUTCString()}:${item.Comments}`,
            },
            type: "ADD_NOTE",
          });
        });

        const { results, overallErrors } = await ExecuteGeneric(
          S4Service,
          requests,
        );

        if (overallErrors.length > 0) {
          return req.error(400, overallErrors.join(" | "));
        }

        const S4PO = await cds.connect.to("ZP_MM_SP_PO_HEADER_BND");
        const s4Header = await S4PO.run(
          SELECT.one.from("ZP_MM_SP_PO_HEADER").where({ PurchasingDocument }),
        );
        await INSERT.into(POConfirmationHeader).entries({
          ...(s4Header || {}),
          PurchasingDocument,
          ConfirmationID: "N/A",
          Status: "Rejected",
          Items: Items.map((item) => ({
            ...item,
            PurchasingDocument,
          })),
        });

        sendPOConfirmationMail(
          s4Header?.BuyerEmail,
          s4Header?.EmailAddress,
          PurchasingDocument,
          Items,
          "Rejection",
        );
        return {
          status: "Success",
          message: "Items Rejected Successfully",
        };
      } catch (error) {
        console.error("Error in rejection batch:", error);
        return req.reject(error.statusCode || 500, error.message);
      }
    });

    this.on("updateFlags", async (req) => {
      let Items = [
        {
          MaterialCode: "MAT-1391-Rubber package",
          DeliverQuantity: 100,
          UOM: "KG",
        },
        {
          MaterialCode: "MAT-1392-Wheel Polish",
          DeliverQuantity: 200,
          UOM: "LTR",
        },
        {
          MaterialCode: "MAT-1393-Rubber Grade 123",
          DeliverQuantity: 150,
          UOM: "KG",
        },
      ];
      return await sendPOConfirmationMail(
        "kalaikovan936@gmail.com",
        "cc",
        "100001",
        Items,
        "Confirmation",
      );
      // 1. Fetch all countries from the DB
      const aCountries = await SELECT.from("Country");

      console.log(`Processing ${aCountries.length} countries...`);

      for (const country of aCountries) {
        try {
          // 2. Convert Country Code to lowercase (e.g., "UA" -> "ua")
          const sCodeLower = country.code.toLowerCase();
          const sUrl = `https://flagcdn.com/${sCodeLower}.svg`;

          // 3. Fetch image as an ArrayBuffer
          const response = await axios.get(sUrl, {
            responseType: "arraybuffer",
          });

          // 4. Convert Buffer to Base64 Data URI
          const sBase64 = Buffer.from(response.data, "binary").toString(
            "base64",
          );
          const sDataUri = `data:image/svg+xml;base64,${sBase64}`;

          // 5. Update the specific record in the database
          await UPDATE("Country")
            .set({ dataUri: sDataUri })
            .where({ code: country.code });

          console.log(`Successfully updated flag for: ${country.code}`);
        } catch (error) {
          console.error(
            `Failed to fetch flag for ${country.code}:`,
            error.message,
          );
        }
      }
      return "Flags updated successfully.";
    });

    // async function sendPOConfirmationMail(
    //   recipient,
    //   cc,
    //   poId,
    //   items,
    //   type
    // ) {
    //   const processText = type == 'Confirmation' ? 'Confirmed' : type == 'Updation' ? 'Updated' : 'Rejected';
    //   const confirmedQty = type == 'Confirmation' ? 'Confirmed Quantity' : type == 'Updation' ? 'Updated Quantity' : 'Rejected Quantity';
    //   const confirmedDate = type == 'Confirmation' ? 'Confirmed Date' : type == 'Updation' ? 'Updated Date' : 'Rejected Date';
    //   // const confirmedDate = ''
    //   const statusStyles = {
    //     Confirmation: { color: "#2e7d32", bg: "#f1f8e9" },
    //     Rejection: { color: "#d32f2f", bg: "#ffebee" },
    //     Updation: { color: "#fbc02d", bg: "#fffde7" },
    //   };
    //   const selectedStyle = statusStyles[type] || {
    //     color: "#757575",
    //     bg: "#f5f5f5",
    //   };

    //   const transporter = new SapCfMailer("Gmail_Destination");

    //   const tableRows = items
    //     .map((item, index) => {
    //       let deliveryDateDisplay = "";
    //       if (item?.ProductType == "2") {
    //         deliveryDateDisplay = `${item.ServicePeriodStartDt || item.startDate|| ""} - ${item.ServicePeriodEndDt || item.endDate || ""}`;
    //       } else {
    //         deliveryDateDisplay = item.DeliveryDate || "N/A";
    //       }

    //       return `
    //     <tr style="border-bottom: 1px solid #eee;">
    //         <td style="padding: 10px; border: 1px solid #ddd;">${index + 1}</td>
    //         <td style="padding: 10px; border: 1px solid #ddd;">${item.MaterialCode || "N/A"}</td>
    //         <td style="padding: 10px; border: 1px solid #ddd;">${item.DeliverQuantity} ${item.UOM || ""}</td>
    //         <td style="padding: 10px; border: 1px solid #ddd;">${deliveryDateDisplay}</td>
    //         <td style="padding: 10px; border: 1px solid #ddd; color: ${selectedStyle.color}; font-weight: bold;">${processText}</td>
    //     </tr>
    // `;
    //     })
    //     .join("");

    //   const htmlBody = `
    //     <div style="font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; max-width: 600px; border: 1px solid #e0e0e0; padding: 20px;">
    //         <h2 style="color: #2c3e50;">Apollo Tyres Limited - PO ${type} - ${poId}</h2>
    //         <p>Dear Supplier,</p>
    //         <p>We are pleased to inform you that a <strong>Purchase Order (${poId})</strong> has been processed for you.</p>

    //         <div style="background-color: ${selectedStyle.bg}; padding: 10px; margin: 15px 0; border-left: 4px solid ${selectedStyle.color};">
    //     <strong style="color: ${selectedStyle.color};">PO Details:</strong><br/>
    //     • <strong>${processText} Date:</strong> [${new Date().toLocaleDateString()}]<br/>
    //     • <strong>Status:</strong> <span style="color: ${selectedStyle.color}; font-weight: bold;">${type}</span>
    // </div>

    //         <table style="width: 100%; border-collapse: collapse; margin-bottom: 20px;">
    //             <thead>
    //                 <tr style="background-color: #f2f2f2;">
    //                     <th style="padding: 10px; border: 1px solid #ddd; text-align: left;">Item No</th>
    //                     <th style="padding: 10px; border: 1px solid #ddd; text-align: left;">Material Description</th>
    //                     <th style="padding: 10px; border: 1px solid #ddd; text-align: left;">${confirmedQty}</th>
    //                     <th style="padding: 10px; border: 1px solid #ddd; text-align: left;">${confirmedDate}</th>
    //                     <th style="padding: 10px; border: 1px solid #ddd; text-align: left;">Status</th>
    //                 </tr>
    //             </thead>
    //             <tbody>
    //                 ${tableRows}
    //             </tbody>
    //         </table>

    //         <p style="font-size: 13px; color: #666; font-style: italic;">
    //             Please review the order details and confirm the quantities as soon as possible on the Supplier Portal.
    //         </p>

    //         <hr style="border: 0; border-top: 1px solid #eee; margin: 20px 0;"/>
    //         <p style="margin: 0;">Regards,</p>
    //         <p style="margin: 0; font-weight: bold;">Direct Buyer</p>
    //         <p style="margin: 0;">Apollo Tyres Ltd.</p>
    //     </div>
    // `;

    //   try {
    //     await transporter.sendMail({
    //       to: "kalaikovanb143@gmail.com",
    //       cc: "shiva@airditsoftware.com",
    //       subject: `Apollo Tyres Limited - PO ${processText || type} - ${poId}`,
    //       html: htmlBody,
    //       attachments: [],
    //     });
    //     console.log(`Email successfully sent for PO: ${poId}`);
    //     return `Email sent successfully`;
    //   } catch (error) {
    //     console.error("Failed to send SAP CF Mail:", error);
    //     throw error;
    //   }
    // }
    async function sendPOConfirmationMail(recipient, cc, poId, items, type) {
      const processText =
        type === "Confirmation"
          ? "Confirmed"
          : type === "Updation"
            ? "Updated"
            : "Rejected";
      const confirmedQty =
        type === "Confirmation"
          ? "Confirmed Quantity"
          : type === "Updation"
            ? "Updated Quantity"
            : "Rejected Quantity";
      const confirmedDate =
        type === "Confirmation"
          ? "Confirmed Date"
          : type === "Updation"
            ? "Updated Date"
            : "Rejected Date";

      const statusStyles = {
        Confirmation: { color: "#2e7d32", bg: "#f1f8e9" },
        Rejection: { color: "#d32f2f", bg: "#ffebee" },
        Updation: { color: "#fbc02d", bg: "#fffde7" },
      };
      const selectedStyle = statusStyles[type] || {
        color: "#757575",
        bg: "#f5f5f5",
      };

      const transporter = new SapCfMailer("Gmail_Destination");

      const tableRows = items
        .map((item, index) => {
          let deliveryDateDisplay = "";
          if (item?.ProductType == "2") {
            deliveryDateDisplay = `${item.ServicePeriodStartDt || item.startDate || ""} - ${item.ServicePeriodEndDt || item.endDate || ""}`;
          } else {
            deliveryDateDisplay = item.DeliveryDate || "N/A";
          }

          const commentCell =
            type === "Rejection"
              ? `<td style="padding: 10px; border: 1px solid #ddd;">${item.Comments || "-"}</td>`
              : "";

          return `
            <tr style="border-bottom: 1px solid #eee;">
                <td style="padding: 10px; border: 1px solid #ddd; text-align: center;">${index + 1}</td>
                <td style="padding: 10px; border: 1px solid #ddd;">${item.MaterialCode || "N/A"}</td>
                <td style="padding: 10px; border: 1px solid #ddd;">${item.DeliverQuantity} ${item.UOM || ""}</td>
                <td style="padding: 10px; border: 1px solid #ddd;">${deliveryDateDisplay}</td>
                ${commentCell}
                <td style="padding: 10px; border: 1px solid #ddd; color: ${selectedStyle.color}; font-weight: bold;">${processText}</td>
            </tr>
        `;
        })
        .join("");

      const htmlBody = `
        <div style="font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; max-width: 800px; border: 1px solid #e0e0e0; padding: 20px;">
            <h2 style="color: #2c3e50;">Apollo Tyres Limited - PO ${type} - ${poId}</h2>
            <p>Dear Supplier,</p>
            <p>We are pleased to inform you that a <strong>Purchase Order (${poId})</strong> has been processed for you.</p>
            
            <div style="background-color: ${selectedStyle.bg}; padding: 10px; margin: 15px 0; border-left: 4px solid ${selectedStyle.color};">
                <strong style="color: ${selectedStyle.color};">PO Details:</strong><br/>
                • <strong>${processText} Date:</strong> [${new Date().toLocaleDateString()}]<br/>
                • <strong>Status:</strong> <span style="color: ${selectedStyle.color}; font-weight: bold;">${type}</span>
            </div>

            <table style="width: 100%; border-collapse: collapse; margin-bottom: 20px; font-size: 13px;">
                <thead>
                    <tr style="background-color: #f2f2f2;">
                        <th style="padding: 10px; border: 1px solid #ddd; text-align: left;">Item No</th>
                        <th style="padding: 10px; border: 1px solid #ddd; text-align: left;">Material Description</th>
                        <th style="padding: 10px; border: 1px solid #ddd; text-align: left;">${confirmedQty}</th>
                        <th style="padding: 10px; border: 1px solid #ddd; text-align: left;">${confirmedDate}</th>
                        ${type === "Rejection" ? '<th style="padding: 10px; border: 1px solid #ddd; text-align: left;">Reason/Comments</th>' : ""}
                        <th style="padding: 10px; border: 1px solid #ddd; text-align: left;">Status</th>
                    </tr>
                </thead>
                <tbody>
                    ${tableRows}
                </tbody>
            </table>

            <p style="font-size: 13px; color: #666; font-style: italic;">
                Please review the order details on the Supplier Portal.
            </p>
            
            <hr style="border: 0; border-top: 1px solid #eee; margin: 20px 0;"/>
            <p style="margin: 0;">Regards,</p>
            <p style="margin: 0; font-weight: bold;">Direct Buyer</p>
            <p style="margin: 0;">Apollo Tyres Ltd.</p>
        </div>
    `;

      try {
        await transporter.sendMail({
          to: recipient || "kalaikovanb143@gmail.com",
          cc: cc || "shiva@airditsoftware.com",
          subject: `Apollo Tyres Limited - PO ${processText} - ${poId}`,
          html: htmlBody,
          attachments: [],
        });
        console.log(`Email successfully sent for PO: ${poId}`);
        return `Email sent successfully`;
      } catch (error) {
        console.error("Failed to send SAP CF Mail:", error);
        throw error;
      }
    }
    return super.init();
  }
};
