sap.ui.define([
    "sap/m/MessageToast"
], function (MessageToast) {
    'use strict';

    return {
        /**
         * Generated event handler.
         *
         * @param oEvent the event object provided by the event provider.
         */
        onPress: function (oEvent) {
            MessageToast.show("Custom handler invoked.");
        },
        statusToState: function (sStatus) {
            switch (sStatus) {
                case "Pending":
                    return "Indication12";
                case "Partial":
                    return "Indication13";
                case "Partially Delivered":
                    return "Indication13";
                case "Submitted":
                    return "Indication14";
                case "Completed":
                    return "Indication14";
                default:
                    return "None";
            }
        },
        pendingValue: function (Status) {
            if (Status === 'Partially Delivered') return 'Partial'
            else return Status
        }
    };
});
