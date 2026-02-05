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
         statusToState: function (sStatus) {
            switch (sStatus) {
                case "Pending":
                    return "Indication12";
                case "Partial":
                    return "Indication13";
                case "Submitted":
                    return "Indication14";
                default:
                    return "None";
            }
        }
    };
});
