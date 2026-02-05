sap.ui.define(["sap/m/MessageToast"], function (MessageToast) {
  "use strict";

  return {
    onPressCreateInvoice: function (oContext, aSelectedContexts) {
      const oController = this._controller;
      const oView = this._view;
      const oRouter = this._routing;
      MessageToast.show("Custom handler invoked.");
    },
  };
});
