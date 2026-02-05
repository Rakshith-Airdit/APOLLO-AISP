sap.ui.define(['sap/ui/core/mvc/ControllerExtension'], function (ControllerExtension) {
    'use strict';

    return ControllerExtension.extend('com.apollo.asn.asn.ext.controller.UpdateASNObject', {
        // this section allows to extend lifecycle hooks or hooks provided by Fiori elements
        override: {
            /**
             * Called when a controller is instantiated and its View controls (if available) are already created.
             * Can be used to modify the View before it is displayed, to bind event handlers and do other one-time initialization.
             * @memberOf com.apollo.asn.asn.ext.controller.UpdateASNObject
             */
            onInit: function () {
                // you can access the Fiori elements extensionAPI via this.base.getExtensionAPI
                var oModel = this.base.getExtensionAPI().getModel();
                const deliveryDetailsModel = new sap.ui.model.json.JSONModel({
                    deliveryDate: "",
                    trackingNumber: "",
                    originLocation: "",
                    destinationLocation: "",
                    scheduledDate: "",
                    expectedDate: "",
                    shipmentWeight: "",
                    unit: "",
                    carrerName: "",
                    transportMode: "",
                    driverName: "",
                    driverWhatsappNumber: "",
                    vehicleNumber: "",
                    controlVisibility: "",
                    isEditable: false,
                    updateQuantity: ""
                });
                if (this.getView().getId() === 'com.apollo.asn.asn::ConfirmedASNHeadersObjectPage') {
                    this.getView().setModel(deliveryDetailsModel, "updateDetails");
                    this.getView().byId('com.apollo.asn.asn::ConfirmedASNHeadersObjectPage--fe::FooterBar::CustomAction::idSubmitButton').setType('Accept')
                    this.getView().byId('com.apollo.asn.asn::ConfirmedASNHeadersObjectPage--fe::FooterBar::CustomAction::idDelete').setType('Reject')
                }
            },
            routing: {
                onAfterBinding: function (oBindingContext) {
                    // if (this.getView().getId() === 'com.apollo.asn.asn::ConfirmedASNHeadersObjectPage') {
                    // 	this.base.getView().byId('com.apollo.asn.asn::ConfirmedASNHeadersObjectPage--fe::table::to_DeliveryDocumentItem::LineItem::ItemsOverview::CustomAction::idItemDelete').setVisible(false)
                    // }
                }
            },
            onAfterRendering: function () {


            }
        },
        onPressDeleteItems: function () {

        },
        onPressEdit: function (oEvent) {
            const data = oEvent.getObject();
            const oUpdateModel = this.getView().getModel("updateDetails");

            oUpdateModel.setProperty("/isEditable", true);

            oUpdateModel.setProperty("/trackingNumber", data.to_deliveryDetail.to_shipmentDetails.trackingNumber);
            oUpdateModel.setProperty("/originLocation", data.originLocation || "");
            oUpdateModel.setProperty("/destinationLocation", data.destinationLocation || "");
            oUpdateModel.setProperty("/scheduledDate", data.scheduledDate);
            oUpdateModel.setProperty("/expectedDate", data.expectedDate);
            oUpdateModel.setProperty("/shipmentWeight", data.to_deliveryDetail.to_shipmentDetails.shipmentWeight);
            oUpdateModel.setProperty("/measurementText", data.to_deliveryDetail.to_shipmentDetails.measurementText);
            oUpdateModel.setProperty("/carrierName", data.to_deliveryDetail.to_transportDetails.carrierName);
            oUpdateModel.setProperty("/transportMode", data.to_deliveryDetail.to_transportDetails.transportMode);
            oUpdateModel.setProperty("/driverName", data.to_deliveryDetail.to_transportDetails.driverName);
            oUpdateModel.setProperty("/driverWhatsappNumber", data.to_deliveryDetail.to_transportDetails.driverWhatsappNumber);
            oUpdateModel.setProperty("/vehicleNumber", data.to_deliveryDetail.to_transportDetails.vehicleNumber);
            oUpdateModel.setProperty("/deliveryDate", data.ActualDeliveryDate);
        },
        onPressCancel: function () {
            this.getView().getModel('updateDetails').setProperty('/isEditable', false);

        },
        onPressDelete: function () {
            const oExtensionAPI = this.base.getExtensionAPI();
            const oEditFlow = oExtensionAPI.getEditFlow();
            const oModel = this.base.getView().getModel();
            const oRouter = oExtensionAPI.getRouting();

            const itemsTable = this.getView().byId('com.apollo.asn.asn::ConfirmedASNHeadersObjectPage--fe::table::to_DeliveryDocumentItem::LineItem::ItemsOverview-innerTable');
            const aTableItems = itemsTable.getItems();

            if (aTableItems.length === 0) return;

            const asnNumber = aTableItems[0].getBindingContext().getObject().DeliveryDocument;
            const aItemsToDelete = [];

            // 1. Collect Items
            for (let i = 0; i < aTableItems.length; i++) {
                aItemsToDelete.push({
                    Ebelp: aTableItems[i].getBindingContext().getObject().DeliveryDocumentItem
                });
            }

            // Determine if we should route or refresh after the call
            const bWillBeEmpty = aTableItems.length === aItemsToDelete.length;

            sap.ui.core.BusyIndicator.show();

            // 2. Invoke Action
            oEditFlow.invokeAction("deleteASNItems", {
                model: oModel,
                skipParameterDialog: true,
                skipSave: true,
                parameterValues: [
                    { name: "asnNo", value: asnNumber },
                    { name: "items", value: aItemsToDelete }
                ]
            })
                .then((oResult) => {
                    const sMessage = `ASN ${asnNumber} items deleted successfully.`;

                    // 3. Construct Detailed Message List
                    const sDetails = "<ul>" + aItemsToDelete.map(item =>
                        `<li>Item <strong>${item.Ebelp}</strong>: Deleted successfully.</li>`
                    ).join("") + "</ul>";

                    sap.ui.core.BusyIndicator.hide();

                    // 4. Show MessageBox like in Submit
                    sap.m.MessageBox.success(sMessage, {
                        title: "Deletion Complete",
                        details: sDetails,
                        onClose: () => {
                            if (bWillBeEmpty) {
                                // Route to List Page if no items remain
                                oRouter.navigateToRoute("ASNHeadersList");
                            } else {
                                // Refresh current context if items still exist
                                oExtensionAPI.getBindingContext().refresh();
                            }
                        }
                    });
                })
                .catch((oError) => {
                    sap.ui.core.BusyIndicator.hide();
                    console.error("ASN Item deletion failed", oError);

                    sap.m.MessageBox.error("Deletion Failed", {
                        title: "Error while deleting ASN Items",
                        details: oError.message || "Unknown error occurred during deletion."
                    });
                });
        },
        onPressSubmit: async function () {

            const oExtensionAPI = this.base.getExtensionAPI();
            const oEditFlow = oExtensionAPI.getEditFlow();
            const oModel = this.base.getView().getModel();

            const oHeaderObj = oExtensionAPI.getBindingContext().getObject();

            const sASNNumber = oHeaderObj.ASNNumber;
            const sPONumber = oHeaderObj.PONumber;   // ⭐ IMPORTANT

            const dCreationDate = new Date(oHeaderObj.CreationDate);
            dCreationDate.setHours(0, 0, 0, 0);

            const oDeliveryData = this.base.getView().getModel("updateDetails").getData();

            const dActualDeliveryDate = oDeliveryData.deliveryDate
                ? new Date(oDeliveryData.deliveryDate)
                : null;

            if (dActualDeliveryDate) dActualDeliveryDate.setHours(0, 0, 0, 0);

            const aItems = [];
            const aValidationErrors = [];

            if (!dActualDeliveryDate) {
                aValidationErrors.push({ msg: "Actual Delivery Date is mandatory." });
            } else if (dActualDeliveryDate < dCreationDate) {
                aValidationErrors.push({
                    msg: "Actual Delivery Date cannot be earlier than ASN Creation Date."
                });
            }

            const aTableItems = this.getView()
                .byId("com.apollo.asn.asn::ConfirmedASNHeadersObjectPage--fe::table::to_asnItems::LineItem::ItemsOverview-innerTable")
                .getItems();

            aTableItems.forEach(oItem => {

                const oObj = oItem.getBindingContext().getObject();

                const fCreatedQty = Number(oObj.CreatedASNQty || 0);
                const fConfirmedQty = Number(oObj.ConfirmedQty || 0);

                if (fCreatedQty > fConfirmedQty) {
                    aValidationErrors.push({
                        msg: `Item ${oObj.PurchasingDocumentItem}: Created Qty exceeds Confirmed Qty`
                    });
                }

                aItems.push({
                    PurchasingDocument: oObj.PurchasingDocument,
                    PurchasingDocumentItem: oObj.PurchasingDocumentItem,
                    CreatedASNQty: fCreatedQty
                });

            });

            if (aValidationErrors.length > 0) {

                sap.m.MessageBox.warning("Validation Failed", {
                    details:
                        "<ul>" +
                        aValidationErrors.map(e => `<li>${e.msg}</li>`).join("") +
                        "</ul>",
                    contentWidth: "450px"
                });

                return;
            }

            const oDeliveryDetails = {

                to_shipmentDetails: {
                    trackingNumber: oDeliveryData.trackingNumber,
                    shipmentWeight: Number(oDeliveryData.shipmentWeight || 0),
                    measurementText: oDeliveryData.unit
                },

                to_transportDetails: {
                    carrierName: oDeliveryData.carrierName,
                    transportMode: oDeliveryData.transportMode,
                    driverName: oDeliveryData.driverName,
                    driverWhatsappNumber: oDeliveryData.driverWhatsappNumber,
                    vehicleNumber: oDeliveryData.vehicleNumber
                }

            };


            const sFormattedDate = oDeliveryData.deliveryDate
                ? new Date(oDeliveryData.deliveryDate).toISOString().split("T")[0]
                : null;
            try {

                await oEditFlow.invokeAction("updateASN", {

                    model: oModel,
                    skipParameterDialog: true,
                    skipSave: true,

                    parameterValues: [

                        { name: "ASNNumber", value: sASNNumber },
                        { name: "PONumber", value: sPONumber }, // ⭐ IMPORTANT
                        { name: "Items", value: aItems },
                        { name: "DeliveryDetails", value: oDeliveryDetails },
                        { name: "ActualDeliveryDate", value: sFormattedDate }

                    ]

                });

                sap.m.MessageBox.success(`ASN ${sASNNumber} updated successfully`, {
                    onClose: () => oExtensionAPI.getBindingContext().refresh()
                });

            } catch (oError) {

                sap.m.MessageBox.error(oError.message || "ASN update failed");

            }

        }


    });
});
