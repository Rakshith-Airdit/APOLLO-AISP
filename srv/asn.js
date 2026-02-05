const cds = require("@sap/cds");
const { connectToASN, connectToASNStandard, fetchPOHeaderFromS4, fetchPOItemsFromS4 } = require("./library/connectS4");
const axios = require("axios"); 
function toSapDate(date) {
  const iso =
    typeof date === 'string'
      ? `${date}T00:00:00Z`
      : date.toISOString();

  return `/Date(${new Date(iso).getTime()})/`;
}
function mapFrontendItems(items = []) {
  const map = new Map();

  for (const item of items) {
    map.set(
      item.PurchasingDocumentItem,
      Number(item.CreatedASNQty || 0)
    );
  }

  return map;
}
function formatDecimalString(value) {
  // force 3 decimal places and convert to string
  const num = Number(value);
  if (isNaN(num)) return "0.000"; // fallback
  return num.toFixed(3); // always returns string, e.g., "1.000"
}
const formatQty = (qty) =>
  Number(qty).toFixed(3)
module.exports = class ASNService extends cds.ApplicationService {
  init() {
    const {
      ASNHeaders,
      ASNItems,
      ASNStandardHeaders,
      ASNStandardItems,
      BuyerVH,
      IntcotermVH,
      DeliveryDetails,
      TransportDetails,
      ShippingData,
      ItemPrice,
      UnitOfMeasures,
      ConfirmedASNHeaders,
      ConfirmedASNItems,
      GenratedASNNumber
    } = cds.entities("AISP.srv.ASNService.ASN");




    module.exports = cds.service.impl(async function () {



    });

    this.on("createASN", async (req) => {

      const {
        PONumber,
        Items,
        DeliveryDetails: feDelivery,
        ActualDeliveryDate
      } = req.data;

      const tx = cds.tx(req);

      // ===============================
      // 1️⃣ Generate ASN Number
      // ===============================
      let asnNumber;

      const seq = await tx.run(
        SELECT.one.from(GenratedASNNumber)
          .where({ identifier: "A" })
          .forUpdate()
      );

      if (!seq) {
        asnNumber = "1000000000";
        await tx.run(
          INSERT.into(GenratedASNNumber).entries({
            identifier: "A",
            ASNNumber: asnNumber
          })
        );
      } else {
        asnNumber = (BigInt(seq.ASNNumber) + 1n).toString().padStart(10, "0");
        await tx.run(
          UPDATE(GenratedASNNumber)
            .set({ ASNNumber: asnNumber })
            .where({ identifier: "A" })
        );
      }

      // ===============================
      // 1.5️⃣ Call S/4 Create ASN Action (FE Items Only)
      // ===============================
      const s4 = await cds.connect.to("ZP_MM_SP_PO_ASN_HEAD_BND");

      for (const feItem of Items || []) {

        const poItem = String(feItem.PurchasingDocumentItem).padStart(5, "0");

        const formattedDate = ActualDeliveryDate
          ? `${ActualDeliveryDate}T00:00:00`
          : null;

        await s4.send({
          method: "POST",
          path:
            `create_asn` +
            `?PurchasingDocument='${PONumber}'` +
            `&PurchasingDocumentItem='${poItem}'` +
            `&Etenr=''` +
            `&Menge=${feItem.CreatedASNQty}` +
            `&Eindt=datetime'${formattedDate}'` +
            `&Asnid='${asnNumber}'`,
          headers: {
            Accept: "application/json",
            "Content-Type": "application/json"
          }
        });
      }

  
      const poHeader = await fetchPOHeaderFromS4(PONumber);
      if (!poHeader) req.error(404, "PO not found in S/4");

      const asnHeader = {
        ...poHeader,
        ASNNumber: asnNumber,
        ActualDeliveryDate
      };

      // ===============================
      // 3️⃣ Fetch ALL PO Items
      // ===============================
      const poItems = await fetchPOItemsFromS4(PONumber);

      const feItemMap = mapFrontendItems(Items);

      let allConfirmed = true;
      const asnItems = [];

      for (const item of poItems) {

        const poItemNo = String(
          item.PurchasingDocumentItem ||
          item.PurchaseOrderItem ||
          item.Ebelp
        ).padStart(5, "0");

        let asnItem = {
          ...item,
          ASNNumber: asnNumber,
          PONumber,
          PurchasingDocumentItem: poItemNo
        };

        if (feItemMap.has(poItemNo)) {

          const createdQty = feItemMap.get(poItemNo);
          const pendingQty = item.ConfirmedQty - createdQty;

          asnItem = {
            ...asnItem,
            CreatedASNQty: createdQty
          };

          if (pendingQty !== 0) allConfirmed = false;

        } else {
          allConfirmed = false;
        }

        asnItems.push(asnItem);
      }

      asnHeader.Status = allConfirmed ? "Confirmed" : "Partial";

      // ===============================
      // 4️⃣ Persist Data
      // ===============================
      await tx.run(
        INSERT.into(ConfirmedASNHeaders).entries(asnHeader)
      );

      await tx.run(
        INSERT.into(ConfirmedASNItems).entries(asnItems)
      );

      // ===============================
      // 5️⃣ Header Delivery Details
      // ===============================
      await tx.run(
        INSERT.into(DeliveryDetails).entries({
          Vbeln: asnNumber,
          ebeln: PONumber,
          aSNHeader_PONumber: PONumber,
          aSNHeader_ASNNumber: asnNumber,

          to_shipmentDetails: {
            ...feDelivery?.to_shipmentDetails,
            Vbeln: asnNumber,
            ebeln: PONumber
          },

          to_transportDetails: {
            ...feDelivery?.to_transportDetails,
            Vbeln: asnNumber,
            ebeln: PONumber
          }
        })
      );

      return asnHeader;
    });



    this.on('updateASN', async (req) => {
  const { ASNNumber, Items, DeliveryDetails, ActualDeliveryDate, PONumber } = req.data;

  const tx = cds.tx(req);

  // ===============================
  // 1️⃣ Update ASN Header
  // ===============================
  if (ActualDeliveryDate) {
    await tx.run(
      UPDATE(ConfirmedASNHeaders)
        .set({ ActualDeliveryDate })
        .where({ ASNNumber })
    );
  }

  // ===============================
  // 2️⃣ Update ASN Items (Local DB)
  // ===============================
  if (Array.isArray(Items) && Items.length) {
    for (const item of Items) {
      await tx.run(
        UPDATE(ConfirmedASNItems)
          .set({
            CreatedASNQty: item.CreatedASNQty
          })
          .where({
            ASNNumber,
            PurchasingDocumentItem: item.PurchasingDocumentItem
          })
      );
    }
  }

  // ===============================
  // ⭐ 3️⃣ S4 UPDATE ASN CALL
  // ===============================
  const s4 = await cds.connect.to("ZP_MM_SP_PO_ASN_HEAD_BND");

  const formattedDate = ActualDeliveryDate
    ? `${ActualDeliveryDate}`
    : null;

  for (const item of Items || []) {

    const poItem = String(item.PurchasingDocumentItem).padStart(5, "0");

    await s4.send({
      method: "POST",
      path:
        `update_asn` +
        `?PurchasingDocument='${PONumber}'` +
        `&PurchasingDocumentItem='${poItem}'` +
        `&Etenr=''` +
        `&Menge=${item.CreatedASNQty}` +
        `&Eindt=datetime'${formattedDate}'` +
        `&Asnid='${ASNNumber}'`
    });
  }

  // ===============================
  // 4️⃣ Delivery Details Update
  // ===============================
  if (DeliveryDetails?.to_shipmentDetails) {
    await tx.run(
      UPDATE(ShippingData)
        .set({
          trackingNumber: DeliveryDetails.to_shipmentDetails.trackingNumber,
          shipmentWeight: DeliveryDetails.to_shipmentDetails.shipmentWeight,
          measurementText: DeliveryDetails.to_shipmentDetails.measurementText
        })
        .where({ Vbeln: ASNNumber })
    );
  }

  // ===============================
  // 5️⃣ Transport Details Update
  // ===============================
  if (DeliveryDetails?.to_transportDetails) {
    await tx.run(
      UPDATE(TransportDetails)
        .set({
          carrierName: DeliveryDetails.to_transportDetails.carrierName,
          transportMode: DeliveryDetails.to_transportDetails.transportMode,
          driverName: DeliveryDetails.to_transportDetails.driverName,
          driverWhatsappNumber: DeliveryDetails.to_transportDetails.driverWhatsappNumber,
          vehicleNumber: DeliveryDetails.to_transportDetails.vehicleNumber
        })
        .where({ Vbeln: ASNNumber })
    );
  }

  return 'ASN updated successfully';
});




    this.on('READ', ASNHeaders, async (req) => {
      const ASNHeaders = await connectToASN(req);
      if (!ASNHeaders) return null;
      return ASNHeaders;
    })

    this.on('READ', UnitOfMeasures, async (req) => {
      const UnitOfMeasures = await connectToASN(req);
      if (!UnitOfMeasures) return null;
      return UnitOfMeasures;
    });
    this.on('READ', BuyerVH, async (req) => {
      const BuyerVH = await connectToASN(req);
      if (!BuyerVH) return null;
      return BuyerVH;
    })

    this.on('READ', IntcotermVH, async (req) => {
      const IntcotermVH = await connectToASN(req);
      if (!IntcotermVH) return null;
      return IntcotermVH;
    })

    this.on('READ', ASNStandardHeaders, async (req) => {

      const result = await connectToASNStandard(req);
      if (!result) return result;

      const headers = Array.isArray(result) ? result : [result];
      const tx = cds.tx(req);

      for (const header of headers) {

        // 👉 ASN / Delivery Document
        const vbeln = header.DeliveryDocument || header.vbeln;
        if (!vbeln) continue;

        // 🔹 Shipping details (ASN-based)
        const shipment = await tx.run(
          SELECT.one.from(ShippingData)
            .where({ Vbeln: vbeln })
        );

        // 🔹 Transport details (ASN-based)
        const transport = await tx.run(
          SELECT.one.from(TransportDetails)
            .where({ Vbeln: vbeln })
        );

        if (shipment) {
          header.trackingNumber = shipment.trackingNumber;
          header.originLocation = shipment.originLocation;
          header.destinationLocation = shipment.destinationLocation;
          header.scheduledDate = shipment.scheduledDate;
          header.expectedDate = shipment.expectedDate;
          header.shipmentWeight = shipment.shipmentWeight;
          header.measurementText = shipment.measurementText;
        }

        if (transport) {
          header.carrierName = transport.carrierName;
          header.transportMode = transport.transportMode;
          header.driverName = transport.driverName;
          header.driverWhatsappNumber = transport.driverWhatsappNumber;
          header.vehicleNumber = transport.vehicleNumber;
        }
      }

      return Array.isArray(result) ? headers : headers[0];
    });


    this.on('READ', ASNStandardItems, async (req) => {
      // 1. Fetch the primary data from the external service
      const externalData = await connectToASNStandard(req);
      if (!externalData) return null;

      // Ensure we are dealing with an array
      const items = Array.isArray(externalData) ? externalData : [externalData];

      // 2. Connect to the external services for lookups
      // Based on your previous messages, these projections belong to this service
      const extSrv = await cds.connect.to("ZP_MM_SP_PO_ASN_HEAD_BND");
      // const { ASNItems, ItemPrice } = extSrv.entities;

      // 3. Enrich each record (Max 30 items)
      await Promise.all(items.map(async (item) => {
        // Fetch Quantity data using the external service connection
        const formattedItemNum = item.DeliveryDocumentItem?.length > 5
          ? item.DeliveryDocumentItem.substring(item.DeliveryDocumentItem.length - 5)
          : item.DeliveryDocumentItem;

        // Fetch Quantity data
        const asnData = await extSrv.run(
          SELECT.one.from("ZP_MM_SP_PO_ASN_ITEM").where({
            PurchasingDocument: item.ReferenceSDDocument,
            PurchasingDocumentItem: formattedItemNum // Use the 5-digit version
          })
        );
        const priceData = await SELECT.one.from(ItemPrice).where({
          Ebeln: item.ReferenceSDDocument,
          Ebelp: formattedItemNum
        });
        // Fetch Price data
        // const priceData = await extSrv.run(
        //     SELECT.one.from(ItemPrice).where({
        //         Ebeln: item.ReferenceSDDocument,
        //         Ebelp: formattedItemNum // Use the 5-digit version
        //     })
        // );

        // 4. Map the results to your virtual fields
        item.ConfirmedQuantity = asnData?.ConfirmedQty || "0";
        item.AsnQuantity = asnData?.CreatedASNQty || "0";
        item.Price = priceData?.price || "0.00";
      }));

      return externalData;
    });
    this.on('READ', ASNItems, async (req) => {
      // Fetch all items from your S/4 service or DB
      const items = await connectToASN(req);
      if (!items) return null;

      // Calculate PendingQuantity dynamically
      const result = items.map(item => {
        const confirmedQty = Number(item.ConfirmedQty || 0);
        const createdASNQty = Number(item.CreatedASNQty || 0);

        return {
          ...item,
          PendingQuantity: confirmedQty - createdASNQty
        };
      });

      return result;
    });

    this.on('UPDATE', ASNItems, async (req) => {
      return true
    })

    this.on('UPDATE', ASNStandardHeaders, async (req) => {
      return true
    })

    this.on('UPDATE', ASNStandardItems, async (req) => {
      return true
    })
    // this.on('createAsn', async (req) => {
    //   const { items, deliveryDetails, deliveryDate } = req.data;

    //   /* -------------------- 1. Validation -------------------- */

    //   if (!items?.length) {
    //     return req.error(400, 'At least one ASN item is required');
    //   }

    //   if (!deliveryDetails?.length) {
    //     return req.error(400, 'Delivery details per item are mandatory');
    //   }

    //   /* -------------------- 2. Build SINGLE S/4 ASN Payload -------------------- */


    //   const asnPayload = {
    //     DeliveryDate: toSapDate(deliveryDate),
    //     to_DeliveryDocumentItem: {
    //       results: items.map(item => ({
    //         ReferenceSDDocument: item.Ebeln,
    //         ReferenceSDDocumentItem: item.Ebelp, // keep as-is (since it worked before)
    //         ActualDeliveryQuantity: formatQty(item.Deliveryqty)
    //       }))
    //     }
    //   };


    //   let inboundDelivery;
    //   try {
    //     const s4 = await cds.connect.to('ZAPI_INBOUND_DELIVERY_SRV');

    //     const response = await s4.send({
    //       method: 'POST',
    //       path: '/A_InbDeliveryHeader',
    //       headers: {
    //         'Content-Type': 'application/json',
    //         'sap-client': '200'
    //       },
    //       data: asnPayload
    //     });

    //     inboundDelivery = response.DeliveryDocument


    //   } catch (err) {
    //     console.error(err);
    //     return req.error(500, 'Failed to create ASN in S/4');
    //   }

    //   if (!inboundDelivery) {
    //     return req.error(500, 'Inbound Delivery not returned by S/4');
    //   }

    //   /* -------------------- 4. Persist Delivery Details PER ITEM -------------------- */

    //   const tx = cds.tx(req);

    //   for (const item of items) {

    //     const itemDelivery = deliveryDetails[0]; // UI sends one set for all items

    //     /* -------------------- Delivery Details -------------------- */

    //     const deepInsertPayload = {
    //       Vbeln: inboundDelivery,
    //       ebeln: item.Ebeln,
    //       ebelp: item.Ebelp,

    //       to_shipmentDetails: {
    //         Vbeln: inboundDelivery,
    //         ebeln: item.Ebeln,
    //         ebelp: item.Ebelp,

    //         trackingNumber: itemDelivery.to_shipmentDetails.trackingNumber,
    //         originLocation: itemDelivery.to_shipmentDetails.originLocation,
    //         destinationLocation: itemDelivery.to_shipmentDetails.destinationLocation,
    //         scheduledDate: itemDelivery.to_shipmentDetails.scheduledDate,
    //         expectedDate: itemDelivery.to_shipmentDetails.expectedDate,
    //         shipmentWeight: itemDelivery.to_shipmentDetails.shipmentWeight,
    //         measurementText: itemDelivery.to_shipmentDetails.measurementText
    //       },

    //       to_transportDetails: {
    //         Vbeln: inboundDelivery,
    //         ebeln: item.Ebeln,
    //         ebelp: item.Ebelp,

    //         carrierName: itemDelivery.to_transportDetails.carrierName,
    //         transportMode: itemDelivery.to_transportDetails.transportMode,
    //         driverName: itemDelivery.to_transportDetails.driverName,
    //         driverWhatsappNumber: itemDelivery.to_transportDetails.driverWhatsappNumber,
    //         vehicleNumber: itemDelivery.to_transportDetails.vehicleNumber
    //       }
    //     };

    //     await tx.run(
    //       INSERT.into(DeliveryDetails).entries(deepInsertPayload)
    //     );

    //     /* -------------------- Item Price -------------------- */

    //     if (item.price !== undefined && item.price !== null) {
    //       await tx.run(
    //         INSERT.into(ItemPrice).entries({
    //           Ebelp: item.Ebeln,
    //           Vbeln: inboundDelivery,
    //           price: item.price
    //         })
    //       );
    //     }
    //   }


    //   /* -------------------- 5. Response -------------------- */

    //   return {
    //     inboundDelivery,
    //     message: 'ASN created successfully with item-level delivery details'
    //   };
    // });

    this.on('getASN', async (req) => {
      const { poNumber } = req.data;

      if (!poNumber) {
        return req.error(400, 'PO number is required');
      }

      const s4 = await cds.connect.to('ZAPI_INBOUND_DELIVERY_SRV');

      const result = await s4.run(
        SELECT.from('A_InbDeliveryItem')
          .columns('DeliveryDocument')
          .where({ ReferenceSDDocument: poNumber })
      );

      // Return unique ASN / Inbound Delivery numbers
      return [...new Set(result.map(r => r.DeliveryDocument))];
    });

    // this.on('updateASN', async (req) => {
    //   const { deliveryDocument, items, deliveryDetails, deliveryDate } = req.data;

    //   if (!deliveryDocument) {
    //     return req.error(400, 'DeliveryDocument is mandatory');
    //   }

    //   if (!Array.isArray(items) || items.length === 0) {
    //     return req.error(400, 'At least one ASN item is required');
    //   }

    //   const s4 = await cds.connect.to('ZAPI_INBOUND_DELIVERY_SRV');

    //   try {

    //     if (deliveryDate) {
    //       await s4.send({
    //         method: 'PATCH',
    //         path: `/A_InbDeliveryHeader(DeliveryDocument='${deliveryDocument}')`,
    //         headers: { 'If-Match': '*' },
    //         data: { DeliveryDate: toSapDate(deliveryDate) }
    //       });
    //     }

    //     /* ===============================
    //        2️⃣ Update Items (sequentially)
    //        =============================== */
    //     /* ===============================
    // 2️⃣ Update Items (sequentially)
    // =============================== */
    //     for (const item of items) {
    //       // FIX: Trim '000010' (6 chars) to '00010' (5 chars) to satisfy S4 OData facet maxlength=5
    //       const sSapItemNo = item.Ebelp?.length > 5
    //         ? item.Ebelp.substring(item.Ebelp.length - 5)
    //         : item.Ebelp;

    //       await s4.send({
    //         method: 'PATCH',
    //         path: `/A_InbDeliveryItem(` +
    //           `DeliveryDocument='${deliveryDocument}',` +
    //           `DeliveryDocumentItem='${sSapItemNo}')`, // Use the 5-digit version here
    //         headers: { 'If-Match': '*' },
    //         data: {
    //           ActualDeliveryQuantity: formatDecimalString(item.Deliveryqty)
    //         }
    //       });
    //     }

    //     /* ===============================
    //        3️⃣ Persist DeliveryDetails locally
    //        =============================== */
    //     const tx = cds.tx(req);

    //     for (const item of items) {

    //       // Map the deliveryDetails data for this item
    //       const itemDeliveryDetails = Array.isArray(deliveryDetails) && deliveryDetails.length
    //         ? deliveryDetails[0] // Assuming one set per document; adjust if multiple per item
    //         : {};

    //       const deepInsertPayload = {
    //         Vbeln: deliveryDocument,
    //         ebeln: item.Ebeln,
    //         ebelp: item.Ebelp,
    //         to_shipmentDetails: {
    //           Vbeln: deliveryDocument,
    //           ebeln: item.Ebeln,
    //           ebelp: item.Ebelp,
    //           trackingNumber: itemDeliveryDetails.to_shipmentDetails?.trackingNumber || "",
    //           originLocation: itemDeliveryDetails.to_shipmentDetails?.originLocation || "",
    //           destinationLocation: itemDeliveryDetails.to_shipmentDetails?.destinationLocation || "",
    //           scheduledDate: itemDeliveryDetails.to_shipmentDetails?.scheduledDate || null,
    //           expectedDate: itemDeliveryDetails.to_shipmentDetails?.expectedDate || null,
    //           shipmentWeight: Number(itemDeliveryDetails.to_shipmentDetails?.shipmentWeight) || 0,
    //           measurementText: itemDeliveryDetails.to_shipmentDetails?.measurementText || null,
    //         },
    //         to_transportDetails: {
    //           Vbeln: deliveryDocument,
    //           ebeln: item.Ebeln,
    //           ebelp: item.Ebelp,
    //           carrierName: itemDeliveryDetails.to_transportDetails?.carrierName || "",
    //           transportMode: itemDeliveryDetails.to_transportDetails?.transportMode || "",
    //           driverName: itemDeliveryDetails.to_transportDetails?.driverName || "",
    //           driverWhatsappNumber: itemDeliveryDetails.to_transportDetails?.driverWhatsappNumber || "",
    //           vehicleNumber: itemDeliveryDetails.to_transportDetails?.vehicleNumber || ""
    //         }
    //       };

    //       // Insert or update — CAP will cascade automatically
    //       const existing = await tx.run(
    //         SELECT.from(DeliveryDetails)
    //           .where({ Vbeln: deliveryDocument, ebeln: item.Ebeln, ebelp: item.Ebelp })
    //       );

    //       if (existing && existing.length > 0) {
    //         await tx.run(
    //           UPDATE(DeliveryDetails)
    //             .set(deepInsertPayload)
    //             .where({ Vbeln: deliveryDocument, ebeln: item.Ebeln, ebelp: item.Ebelp })
    //         );
    //       } else {
    //         await tx.run(
    //           INSERT.into(DeliveryDetails).entries(deepInsertPayload)
    //         );
    //       }
    //     }


    //     /* ===============================
    //        4️⃣ Return success
    //        =============================== */
    //     return {
    //       deliveryDocument,
    //       message: 'ASN updated successfully with item-level delivery details'
    //     };

    //   } catch (error) {
    //     console.error('ASN update failed:', error);
    //     const message =
    //       error?.reason?.response?.data?.error?.message?.value ||
    //       error?.message ||
    //       'Unknown error during ASN update';
    //     return req.error(502, message);
    //   }
    // });


    this.on('deleteASN', async (req) => {
      const { asnNos } = req.data;
      const s4 = await cds.connect.to('ZAPI_INBOUND_DELIVERY_SRV');

      for (const asnNumber of asnNos) {
        await s4.send({
          method: 'DELETE',
          path: `/A_InbDeliveryHeader('${asnNumber}')`,
          headers: { 'If-Match': '*' }
        });
      }

      return `${asnNos.length} ASN(s) deleted`;
    });


    this.on('deleteASNItems', async (req) => {
      const { asnNo, items } = req.data;

      console.log(req.data)

      if (!asnNo || !items) {
        req.reject(400, 'ASN number and items are required');
      }

      const s4 = await cds.connect.to('ZAPI_INBOUND_DELIVERY_SRV');

      for (const item of items) {
        try {
          await s4.send({
            method: 'DELETE',
            path:
              `/A_InbDeliveryItem(` +
              `DeliveryDocument='${asnNo}',` +
              `DeliveryDocumentItem='${item.Ebelp}')`,
            headers: {
              'If-Match': '*',
              'Content-Type': 'application/json'
            }
          });
        } catch (err) {
          req.reject(
            502,
            `Failed to delete ASN item ${item.Ebelp}: ${err.message}`
          );
        }
      }

      return `ASN items deleted successfully for ASN ${asnNo}`;
    });

    return super.init();
  }
};
