sap.ui.define([
    "sap/m/MessageToast"
], function (MessageToast) {
    'use strict';

    return {
        onPress: function (oEvent) {
            MessageToast.show("Custom handler invoked.");
        },
        onFormatStatusIcon: function (status) {
            if (status == 'Pending') {
                return 'sap-icon://pending'
            } else if (status == 'Partial') {
                return 'sap-icon://pending'
            } else if (status == 'Confirmed') {
                return 'sap-icon://verified'
            } else if (status == 'Rejected') {
                return 'sap-icon://error'
            }
        },
        onFormatStatusState: function (status) {
            if (status == 'Pending') {
                return 'Indication12'
            } else if (status == 'Partial') {
                return 'Indication13'
            } else if (status == 'Confirmed') {
                return 'Indication14'
            } else if (status == 'Rejected') {
                return 'Indication11'
            }
        },
        onPressRejectStatus: async function (oEvent) {
            const oSource = oEvent.getSource();
            const Status = oSource.getBindingContext().getObject()?.Status;
            if (Status !== 'Rejected') return
            const oView = this.getView();
            const oModel = oView.getModel();
            sap.ui.core.BusyIndicator.show(0);

            try {
                const oBindingContext = oSource.getBindingContext();
                const sPO = oBindingContext.getObject().PurchasingDocument;
                const sItem = oBindingContext.getObject().PurchasingDocumentItem;
                const oListBinding = oModel.bindList("/POConfirmationItems", undefined, undefined, [], {
                    "$filter": `PurchasingDocument eq '${sPO}' and PurchasingDocumentItem eq '${sItem}'`,
                    "$orderby": "createdAt desc"
                });

                const aContexts = await oListBinding.requestContexts();
                const aData = aContexts.map(oCtx => {
                    const oData = oCtx.getObject();
                    if (oData.createdAt) oData.createdAt = new Date(oData.createdAt);
                    return oData;
                });

                if (!this._pHistoryPopover) {
                    this._pHistoryPopover = sap.ui.core.Fragment.load({
                        id: oView.getId(),
                        name: "com.apollo.poconfirmation.poconfirmation.ext.fragment.RejectionHistory",
                        controller: this
                    }).then(oPopover => {
                        oView.addDependent(oPopover);
                        return oPopover;
                    });
                }

                const oPopover = await this._pHistoryPopover;
                const oHistoryModel = new sap.ui.model.json.JSONModel(aData);
                oPopover.setModel(oHistoryModel, "history");

                oPopover.openBy(oSource);

            } catch (oError) {
                sap.m.MessageBox.error("Error: " + oError.message);
            } finally {
                sap.ui.core.BusyIndicator.hide();
            }
        },
        // onQuantityChange: function (oEvent) {

        //     const oInput = oEvent.getSource();
        //     const oContext = oInput.getBindingContext();
        //     const fEnteredQty = parseFloat(oEvent.getParameter("value"));
        //     const fRemainingQty = parseFloat(oContext.getObject().RemainingQty);

        //     if (fEnteredQty > fRemainingQty) {
        //         oInput.setValueState("Error");
        //         oInput.setValueStateText("Quantity cannot exceed the remaining quantity (" + fRemainingQty + ")");
        //         // sap.m.MessageBox.error("The delivery quantity (" + fEnteredQty + ") is greater than the available remaining quantity (" + fRemainingQty + "). Please correct your entry.");
        //         // oContext.resetChanges();

        //     } else {
        //         oInput.setValueState("None");
        //     }
        //     // oInput.setValue(parseFloat(oEvent.getParameter("value")));
        // },
        onQuantityChange: function (oEvent) {
            const oInput = oEvent.getSource();
            const oContext = oInput.getBindingContext();
            const sRawValue = oEvent.getParameter("value"); // This will be ".000"
            const fEnteredQty = parseFloat(sRawValue);
            const fRemainingQty = parseFloat(oContext.getProperty("RemainingQty"));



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
                oInput.setValueStateText("Quantity exceeds remaining amount (" + fRemainingQty + ")");

                oContext.setProperty("DeliverQuantity", fEnteredQty);
            }
            else {
                oInput.setValueState("None");
            }
        },
        formatDate: function (sDate) {
            if (!sDate) {
                return "";
            }
            var oDate = new Date(sDate);
            var oDateFormat = sap.ui.core.format.DateFormat.getDateTimeInstance({
                style: "medium"
            });
            return oDateFormat.format(oDate);
        }

    };
});
