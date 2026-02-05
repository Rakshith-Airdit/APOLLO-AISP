sap.ui.define([
    "sap/m/MessageToast"
], function (MessageToast) {
    'use strict';

    return {
        onFormatDeliveryDateText: function (status) {
            
            if (status === 'Confirmed') {
                return true
            }
            return false

        },
        onFormatDeliveryDate: function (status) {
            if (status === 'Confirmed') {
                return false
            }
            return true

        },
        onQuantityChange: function (oEvent) {
            const oInput = oEvent.getSource();
            const oContext = oInput.getBindingContext();
            const sRawValue = oEvent.getParameter("value"); // This will be ".000"
            const fEnteredQty = parseFloat(sRawValue);
            const fRemainingQty = parseFloat(oContext.getProperty("OrderedQuantity"));

            

            // 2. Check if it's zero or negative
            

            // 3. Check against Remaining Quantity

            if (sRawValue === "" || isNaN(fEnteredQty)) {
                oInput.setValueState("Error");
                oInput.setValueStateText("Please enter a valid numeric quantity.");
                // oContext.setProperty("DeliverQuantity", fEnteredQty);
            }
            else if (fEnteredQty <= 0) {
                oInput.setValueState("Error");
                oInput.setValueStateText("Quantity must be greater than zero.");
                oContext.setProperty("DeliverQuantity", fEnteredQty);
            }
            else if (fEnteredQty > fRemainingQty) {
                oInput.setValueState("Error");
                oInput.setValueStateText("Quantity exceeds Ordered (" + fRemainingQty + ")");

                oContext.setProperty("DeliverQuantity", fEnteredQty);
            } 
            else {
                oInput.setValueState("None");
            }
        },
        
         onDateChange: function (oEvent) {
            
            const oDP = oEvent.getSource();
            const bValid = oEvent.getParameter("valid");
            const oNewDate = oDP.getDateValue();
            const Ddate = oDP.getBindingContext().getObject().DeliveryDate || oDP.getBindingContext().getObject().ScheduleLineDeliveryDate

            const oToday = new Date(Ddate);
            oToday.setHours(0, 0, 0, 0);

            if (!bValid || !oNewDate) {
                oDP.setValueState("Error");
                oDP.setValueStateText("Invalid date format");
                return;
            }

            if (oNewDate < oToday) {
                oDP.setValueState("Error");
                oDP.setValueStateText("Selected date cannot be in the past of P.O Date");
            } else {
                oDP.setValueState("None");
            }
        },
        onRangeChange: function (oEvent) {
            const oDRS = oEvent.getSource();
            const bValid = oEvent.getParameter("valid");
            const oDateStart = oDRS.getDateValue();
            const oDateEnd = oDRS.getSecondDateValue();

            const dDelDate = new Date(oDRS.getBindingContext().getObject().DeliveryDate);
            dDelDate.setHours(0, 0, 0, 0);

            if (!bValid || !oDateStart || !oDateEnd) {
                oDRS.setValueState("Error");
                oDRS.setValueStateText("Please select a valid date range");
                return;
            }

            // Requirement: Must start from or after Today (or your baseline DeliveryDate)
            if (oDateStart < dDelDate) {
                oDRS.setValueState("Error");
                oDRS.setValueStateText("Service period must greater than Delivery Date");
            } else if (oDateEnd < oDateStart) {
                oDRS.setValueState("Error");
                oDRS.setValueStateText("End date cannot be before start date");
            } else {
                oDRS.setValueState("None");
            }
        }
    };
});
