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
        onPress: function(oEvent) {
            MessageToast.show("Custom handler invoked.");
        },
          openUnitHelp: async function (oEvent) {
            this._oUOMInput = oEvent.getSource();

            if (!this.valueHelpFragment) {
                this.valueHelpFragment = await sap.ui.core.Fragment.load({
                    id: this._view.getId(),
                    name: "com.apollo.asn.asn.ext.fragment.UnitValueHelp",
                    controller: this
                });
                this._view.addDependent(this.valueHelpFragment);

                // 1. DIRECT FUNCTION FOR CONFIRM
                this.valueHelpFragment.attachConfirm(function (oEvent) {
                    var oSelectedItem = oEvent.getParameter("selectedItem");
                    if (oSelectedItem) {
                        const sUnit = oSelectedItem.getBindingContext().getObject().Text
                        this._oUOMInput.setValue(sUnit);
                        this._view.getModel('deliveryDetails').setProperty('/unit', sUnit);

                    }
                }.bind(this)); // .bind(this) is required to use 'this._oUOMInput'

                // 2. DIRECT FUNCTION FOR SEARCH
                this.valueHelpFragment.attachSearch(function (oEvent) {
                    var sValue = oEvent.getParameter("value");
                    var oFilter = new sap.ui.model.Filter("Text", sap.ui.model.FilterOperator.Contains, sValue);
                    oEvent.getSource().getBinding("items").filter([oFilter]);
                }.bind(this));
            }

            this.valueHelpFragment.open();
        },
        notEmptyField: function (sValue) {
            return sValue ? sValue : "-";
        }
    };
});
