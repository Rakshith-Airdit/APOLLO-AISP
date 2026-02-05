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
           changeDateFormate: function (oDate) {
            if (!oDate) {
                return "";
            }

            const oDateObj = new Date(oDate);

            return oDateObj.toLocaleDateString(undefined, {
                year: "numeric",
                month: "short",
                day: "2-digit"
            });
        },
        onPress: function(oEvent) {
            MessageToast.show("Custom handler invoked.");
        },
            onChooseDate: function (oEvent) {
            const oDatePicker = oEvent.getSource();

            // Input date from DatePicker (string yyyy-MM-dd)
            const sInputDate = oDatePicker.getValue();
            if (!sInputDate) return;

            // Get bound object and creation date (Bedat)
            const oContextObj = oDatePicker.getBindingContext().getObject();
            const sCreationDate = oContextObj.Bedat; // 👈 adjust if property name differs

            if (!sCreationDate) return;

            // Convert to Date objects
            const oInputDate = new Date(sInputDate + "T00:00:00");
            const oCreationDate = new Date(sCreationDate + "T00:00:00");

            // Normalize time
            oInputDate.setHours(0, 0, 0, 0);
            oCreationDate.setHours(0, 0, 0, 0);

            // Validation
            if (oInputDate < oCreationDate) {
                oDatePicker.setValueState(sap.ui.core.ValueState.Warning);
                oDatePicker.setValueStateText("Please choose a valid date");
            } else {
                oDatePicker.setValueState(sap.ui.core.ValueState.None);
            }
        }
    };
});
