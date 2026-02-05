const cds = require("@sap/cds");
const { applyGenericSearch } = require("./GenericFuntions");

const SEARCHABLE_FIELDS = [
  'PurchasingDocument',
  'PurchaseContract',
  'CompanyCode',
  'Supplier',
  'SupplierName',
  'CreatedByUser',
  'Plant',
  'PurchasingOrganization'
];

function applyGenericSearch2(query, entity) {
  const searchTerm = query?.search?.[0]?.val;
  if (!searchTerm) return;

  // We are going to try ONLY the most basic ID fields first.
  // Sometimes S/4 fails on fields like 'SupplierName' if it's a joined field.
  const searchFields = ['PurchasingDocument'].filter(f => entity.elements[f]);

  const orExpr = [];
  searchFields.forEach((field, idx) => {
    if (idx > 0) orExpr.push('or');

    // Some S/4 systems prefer 'contains(field, value)' 
    // but for V2, CAP translates this. 
    // Let's try the direct approach:
    orExpr.push({
      func: 'substringof',
      args: [{ val: searchTerm }, { ref: [field] }]
    });
    // Remove the " = true" part - some Gateway versions find it redundant
  });

  if (query.where?.length) {
    query.where = ['(', ...query.where, ')', 'and', '(', ...orExpr, ')'];
  } else {
    query.where = [...orExpr];
  }

  delete query.search;
}

async function fetchPOHeaderFromS4(poNumber) {
  const s4 = await cds.connect.to('ZP_MM_SP_PO_ASN_HEAD_BND');
  const [header] = await s4.run(
    SELECT.from('ZP_MM_SP_PO_ASN_HEAD').where({ PurchasingDocument: poNumber })
  );
  return header;
}
async function fetchPOItemsFromS4(poNumber) {
  const s4 = await cds.connect.to('ZP_MM_SP_PO_ASN_HEAD_BND');

  const items = await s4.run(
    SELECT.from('ZP_MM_SP_PO_ASN_ITEM')
      .where({ PurchasingDocument: poNumber })
  );

  if (!items) return [];

  return items.map(item => {
    const confirmedQty = Number(item.ConfirmedQty || 0);
    const createdASNQty = Number(item.CreatedASNQty || 0);

    return {
      ...item,
      PendingQuantity: confirmedQty - createdASNQty
    };
  });
}

async function callS4CreateASN({
  PurchasingDocument,
  PurchasingDocumentItem,
  Menge,
  Eindt,
  Asnid
}) {
  const s4 = await cds.connect.to('ZP_MM_SP_PO_ASN_HEAD_BND');

  const formattedDate = ActualDeliveryDate
    ? `${ActualDeliveryDate}T00:00:00`
    : null;

  await s4.run({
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


// async function connectToPO(req) {
//     const externalService = await cds.connect.to('ZP_MM_SP_PO_HEADER_BND');
//     applyGenericSearch(req.query.SELECT, req.target);
//     const transaction = externalService.tx(req);
//     let result = await transaction.run(req.query);
//     if (Array.isArray(result)) {
//         result = result.map((item, ind) => ({
//             ...item,
//             flag: 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHhtbG5zOnhsaW5rPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5L3hsaW5rIiB3aWR0aD0iOTAwIiBoZWlnaHQ9IjYwMCIgZmlsbD0iIzA3MDM4RCIgdmlld0JveD0iLTQ1IC0zMCA5MCA2MCI+PHBhdGggZmlsbD0iI0ZGRiIgZD0iTS00NS0zMGg5MHY2MGgtOTB6Ii8+PHBhdGggZmlsbD0iI0ZGNjgyMCIgZD0iTS00NS0zMGg5MHYyMGgtOTB6Ii8+PHBhdGggZmlsbD0iIzA0NkEzOCIgZD0iTS00NSAxMGg5MHYyMGgtOTB6Ii8+PGNpcmNsZSByPSI5LjI1Ii8+PGNpcmNsZSByPSI4IiBmaWxsPSIjRkZGIi8+PGNpcmNsZSByPSIxLjYiLz48ZyBpZD0iZCI+PGcgaWQ9ImMiPjxnIGlkPSJiIj48ZyBpZD0iYSI+PHBhdGggZD0ibTAtOCAuMyA0LjgxNEwwLS44MDJsLS4zLTIuMzg0eiIvPjxjaXJjbGUgY3k9Ii04IiByPSIuMzUiIHRyYW5zZm9ybT0icm90YXRlKDcuNSkiLz48L2c+PHVzZSB4bGluazpocmVmPSIjYSIgdHJhbnNmb3JtPSJzY2FsZSgtMSkiLz48L2c+PHVzZSB4bGluazpocmVmPSIjYiIgdHJhbnNmb3JtPSJyb3RhdGUoMTUpIi8+PC9nPjx1c2UgeGxpbms6aHJlZj0iI2MiIHRyYW5zZm9ybT0icm90YXRlKDMwKSIvPjwvZz48dXNlIHhsaW5rOmhyZWY9IiNkIiB0cmFuc2Zvcm09InJvdGF0ZSg2MCkiLz48dXNlIHhsaW5rOmhyZWY9IiNkIiB0cmFuc2Zvcm09InJvdGF0ZSgxMjApIi8+PC9zdmc+'
//         }));
//     } else if (result && typeof result === 'object') {
//         result.flag = result.Status === 'Confirmed'
//     }
//     return result;
// }

async function connectToPO(req) {
  console.log("--- CDS User Object ---");
  console.log(req.user);
  console.log("--- Auth Info (Decoded JWT) ---");
  console.log(req.user.authInfo);

  console.log("--- END ---");
  const userEmail = req.user.id || req.user.user_name;
  console.log(userEmail, "userMails");

  const userRecord = await SELECT.from("suppliercode")
      .columns("code").where({ supplieremail: userEmail })
    console.log(userRecord,'UserRecords');
   
 
  const sSupplier = userRecord?.code || userRecord[0]?.code;
 
  console.log(sSupplier, "SupplierCode");

  if (!req.query.SELECT.where) {
    req.query.SELECT.where = [{ ref: ["Supplier"] }, "=", { val: sSupplier }];
  } else {
    req.query.SELECT.where = [
      "(",
      ...req.query.SELECT.where,
      ")",
      "and",
      { ref: ["Supplier"] },
      "=",
      { val: sSupplier },
    ];
  }
  applyGenericSearch(req.query.SELECT, req.target);

  if (req.query.SELECT?.columns) {
    req.query.SELECT.columns = req.query.SELECT.columns.filter((col) => {
      const name = col.ref ? col.ref[0] : col;
      const element = req.target.elements[name];
      return element ? !element.virtual : true;
    });
  }
  const externalService = await cds.connect.to("ZP_MM_SP_PO_HEADER_BND");

  const transaction = externalService.tx(req);
  let result = await transaction.run(req.query);

  if (!result) return result;
  const isArray = Array.isArray(result);
  const aItems = isArray ? result : [result];

  const aCountryCodes = [
    ...new Set(aItems.map((item) => item.Country).filter(Boolean)),
  ];
  if (aCountryCodes.length > 0) {
    const aLocalFlags = await SELECT.from("Country")
      .columns("code", "datauri")
      .where({ code: aCountryCodes });
    const flagMap = new Map(aLocalFlags.map((f) => [f.code, f.datauri]));
    aItems.forEach((item) => {
      item.flag = flagMap.get(item.Country) || null;
    });
  }

  return isArray ? aItems : aItems[0];
}

async function connectToCC(req) {
  const externalService = await cds.connect.to("ZMM_PUR_PO_MAINTAIN");
  applyGenericSearch(req.query.SELECT, req.target);
  const transaction = externalService.tx(req);
  let result = await transaction.run(req.query);
  return result;
}

async function connectToVH(req) {
  const externalService = await cds.connect.to("ZP_MM_SP_PO_HEADER_BND");
  applyGenericSearch(req.query.SELECT, req.target);
  const transaction = externalService.tx(req);
  let result = await transaction.run(req.query);
  return result;
}

async function connectToASN(req) {
  const externalService = await cds.connect.to("ZP_MM_SP_PO_ASN_HEAD_BND");
  applyGenericSearch2(req.query.SELECT, req.target);

  const transaction = externalService.tx(req);
  let result = await transaction.run(req.query);

  if (!result) return result;

  const isArray = Array.isArray(result);
  const aItems = isArray ? result : [result];

  const aCountryCodes = [
    ...new Set(aItems.map(item => item.Country).filter(Boolean))
  ];

  if (aCountryCodes.length) {
    const aLocalFlags = await SELECT
      .from("Country")
      .columns("code", "dataURI")
      .where({ code: aCountryCodes });

    const flagMap = new Map(aLocalFlags.map(f => [f.code, f.dataURI]));

    aItems.forEach(item => {
      item.flag = flagMap.get(item.Country) || null;
    });
  }

  return isArray ? aItems : aItems[0];
}

async function connectToASNStandard(req) {
  const externalService = await cds.connect.to("ZAPI_INBOUND_DELIVERY_SRV");
  applyGenericSearch(req.query.SELECT, req.target);

  const transaction = externalService.tx(req);
  let result = await transaction.run(req.query);

  if (!result) return result;
  else return result

  // const isArray = Array.isArray(result);
  // const aItems = isArray ? result : [result];

  // const aCountryCodes = [
  //   ...new Set(aItems.map(item => item.Country).filter(Boolean))
  // ];

  // if (aCountryCodes.length) {
  //   const aLocalFlags = await SELECT
  //     .from("Country")
  //     .columns("code", "dataURI")
  //     .where({ code: aCountryCodes });

  //   const flagMap = new Map(aLocalFlags.map(f => [f.code, f.dataURI]));

  //   aItems.forEach(item => {
  //     item.flag = flagMap.get(item.Country) || null;
  //   });
  // }

  // return isArray ? aItems : aItems[0];
}


async function connectToSES(req) {
  const externalService = await cds.connect.to("ZP_MM_SP_SES_HEADER_BND");
  applyGenericSearch(req.query.SELECT, req.target);
  const transaction = externalService.tx(req);
  let result = await transaction.run(req.query);
  return result;
}

async function connectToServiceEntrySheet(req) {
  const externalService = await cds.connect.to("ZAPI_SERVICE_ENTRY_SHEET_SRV");
  applyGenericSearch(req.query.SELECT, req.target);
  const transaction = externalService.tx(req);
  let result = await transaction.run(req.query);
  return result;
}

async function connectToInvoiceCreation(req) {
  const externalService = await cds.connect.to("ZC_MM_SP_PO_INV_HEAD_BND");
  applyGenericSearch(req.query.SELECT, req.target);
  const transaction = externalService.tx(req);
  let result = await transaction.run(req.query);
  return result;
}

module.exports = {
  connectToPO,
  connectToCC,
  connectToSES,
  connectToServiceEntrySheet,
  connectToVH,
  connectToInvoiceCreation,
  connectToASN,
  connectToASNStandard,
  fetchPOHeaderFromS4,
  fetchPOItemsFromS4,
  callS4CreateASN
};
