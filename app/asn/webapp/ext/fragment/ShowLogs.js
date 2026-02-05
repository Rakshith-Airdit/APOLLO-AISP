sap.ui.define([
    "sap/m/MessageToast"
], function(MessageToast) {
    'use strict';

    return {
        /**
         * Generated event handler.
         *
         * @param oEvent the event object provided by the event provider.
         */
                onPress: async function (oEvent) {
            const oView = this._view;
            const oODataModel = oView.getModel();
            const oContext = oView.getBindingContext();

            const poNumber = oContext.getObject().PurchasingDocument

            // 👉 Call action via EditFlow
            const oActionResult = await this.editFlow.invokeAction("getASN", {
                model: oODataModel,
                skipParameterDialog: true,
                skipSave: true,
                parameterValues: [
                    { name: "poNumber", value: poNumber }
                ]
            });

            // 🔑 OData V4 action return handling
            const asnArray = oActionResult?.getObject()?.value || [];

            // 👉 JSON Model for UI
            const oJsonModel = new sap.ui.model.json.JSONModel({
                asns: asnArray.map(asn => ({ asn }))
            });

            oView.setModel(oJsonModel, "asn");

           
            if (!this._oAsnPopover) {
                this._oAsnPopover = await sap.ui.core.Fragment.load({
                    id: oView.getId(),
                    name: "com.apollo.asn.asn.ext.fragment.LogPopover",
                    controller: this
                });
                oView.addDependent(this._oAsnPopover);
            }

           
            this._oAsnPopover.openBy(oEvent.getSource());
        },


        onCloseAsnDialog: function () {
            if (this._oAsnPopover) {
                this._oAsnPopover.close();
            }
        },

       onAsnPress: function (oEvent) {
    const asnNumber =
        oEvent.getSource().getBindingContext('asn').getObject().asn;

    // Key must match entity key exactly
    const routingKey = `'${asnNumber}'`;

    this.routing.navigateToRoute(
        "ASNStandardHeadersObjectPage",
        {
            ASNStandardHeadersKey: routingKey
        }
    );

    if (this._oAsnPopover) {
        this._oAsnPopover.close();
    }
}

    };
});
