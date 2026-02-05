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
         onLiveInput: function (oEvent) {
            const oInput = oEvent.getSource();

            // Entered delivery quantity
            const fDeliveryQty = parseFloat(oInput.getValue());

            if (isNaN(fDeliveryQty)) {
                oInput.setValueState(sap.ui.core.ValueState.None);
                return;
            }

            // Get bound row object
            const oCtxObj = oInput.getBindingContext().getObject();

            // Pending quantity from model
            const fPendingQty = parseFloat(oCtxObj.ConfirmedQty);

            if (isNaN(fPendingQty)) {
                return;
            }

            // 🔴 Validation: Delivery qty must be <= Pending qty
            if (fDeliveryQty > fPendingQty) {
                oInput.setValueState(sap.ui.core.ValueState.Warning);
                oInput.setValueStateText(
                    `Delivery quantity cannot exceed pending quantity (${fPendingQty})`
                );
            } else {
                oInput.setValueState(sap.ui.core.ValueState.None);
            }
        }
    };
});
