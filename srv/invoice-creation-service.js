const cds = require("@sap/cds");
const { connectToInvoiceCreation } = require("./library/connectS4");

module.exports = class InvoiceCreationService extends cds.ApplicationService {
  init() {
    const { GRNList, InvoiceHeaders, InvoiceItems, FreightItems } =
      cds.entities("AISP.srv.InvoiceCreation.InvoiceCreationService");

    this.before(["CREATE", "UPDATE"], GRNList, async (req) => {
      console.log("Before CREATE/UPDATE GRNList", req.data);
    });
    this.after("READ", GRNList, async (gRNList, req) => {
      console.log("After READ GRNList", gRNList);
    });
    this.before(["CREATE", "UPDATE"], FreightItems, async (req) => {
      console.log("Before CREATE/UPDATE FreightItems", req.data);
    });
    this.after("READ", FreightItems, async (frieghtItems, req) => {
      console.log("After READ GRNList", frieghtItems);
    });
    this.before(["CREATE", "UPDATE"], InvoiceHeaders, async (req) => {
      console.log("Before CREATE/UPDATE InvoiceHeaders", req.data);
    });
    this.after("READ", InvoiceHeaders, async (invoiceHeaders, req) => {
      console.log("After READ InvoiceHeaders", invoiceHeaders);
    });
    this.before(["CREATE", "UPDATE"], InvoiceItems, async (req) => {
      console.log("Before CREATE/UPDATE InvoiceItems", req.data);
    });
    this.after("READ", InvoiceItems, async (invoiceItems, req) => {
      console.log("After READ InvoiceItems", invoiceItems);
    });

    this.on("READ", GRNList, connectToInvoiceCreation);
    this.on("READ", FreightItems, connectToInvoiceCreation);
    this.on("READ", InvoiceHeaders, connectToInvoiceCreation);
    this.on("READ", InvoiceItems, connectToInvoiceCreation);

    return super.init();
  }
};
