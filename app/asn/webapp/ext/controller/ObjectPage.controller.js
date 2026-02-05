sap.ui.define(['sap/ui/core/mvc/ControllerExtension', 'sap/m/MessageBox'], function (ControllerExtension, MessageBox) {
    'use strict';

    return ControllerExtension.extend('com.apollo.asn.asn.ext.controller.ObjectPage', {
        // this section allows to extend lifecycle hooks or hooks provided by Fiori elements
        override: {
            /**
             * Called when a controller is instantiated and its View controls (if available) are already created.
             * Can be used to modify the View before it is displayed, to bind event handlers and do other one-time initialization.
             * @memberOf com.apollo.asn.asn.ext.controller.ObjectPage
             */
            onInit: function () {
                // you can access the Fiori elements extensionAPI via this.base.getExtensionAPI
                var oModel = this.base.getExtensionAPI().getModel();
                this.getView().setModel(
                    new sap.ui.model.json.JSONModel({
                        deliveryDate: "",
                        trackingNumber: "",
                        originLocation: "",
                        destinationLocation: "",
                        scheduledDate: "",
                        expectedDate: "",
                        shipmentWeight: "",
                        unit: "",
                        carrierName: "",
                        transportMode: "",
                        driverName: "",
                        driverWhatsappNumber: "",
                        vehicleNumber: ""
                    }),
                    "deliveryDetails"
                );

                this.getView().getId() ===
                    'com.apollo.asn.asn::ASNHeadersObjectPage'
                    ? this.getView()
                        .byId(
                            'com.apollo.asn.asn::ASNHeadersObjectPage--fe::FooterBar::CustomAction::idCreateASN'
                        )
                        .setType('Accept')
                    : null;
            }
        },
        onPressCreateAsn: async function () {
            const oEditFlow = this.base.getExtensionAPI().getEditFlow();
            const oModel = this.getView().getModel();
            const oExtensionAPI = this.base.getExtensionAPI();
            const oRouter = oExtensionAPI.getRouting();
            const aItems = [];
            const aErrors = [];
            let bSuccess = false;
            let asnNumber = "";
            let sMessage = "";

            /* ================= HEADER DATA ================= */
            const oHeaderCtx = this.getView().getBindingContext();
            if (!oHeaderCtx) {
                MessageBox.error("Header data not loaded yet. Please try again.");
                return;
            }

            const oHeaderObj = oHeaderCtx.getObject();
            const PONumber = oHeaderObj.PurchasingDocument;

            const poCreationDateRaw = oHeaderObj.PurchasingDocumentOrderDate;
            const poCreationDate = poCreationDateRaw
                ? new Date(poCreationDateRaw)
                : null;

            /* ================= ITEM COLLECTION ================= */
            this.getView()
                .byId(
                    'com.apollo.asn.asn::ASNHeadersObjectPage--fe::table::to_asnitem::LineItem::ItemOverview-innerTable'
                )
                .getItems()
                .forEach(oItem => {
                    const oObj = oItem.getBindingContext().getObject();

                    const qty = Number(oObj.CreatedASNQty || 0);
                    const confirmedQty = Number(oObj.ConfirmedQty || 0);

                    if (qty > confirmedQty) {
                        aErrors.push(
                            `Entered ASN Qty (${qty}) exceeds Confirmed Qty (${confirmedQty}) for item ${oObj.PurchasingDocumentItem}`
                        );
                    }


                    aItems.push({
                        PurchasingDocumentItem: oObj.PurchasingDocumentItem, // exactly matches CDS
                        CreatedASNQty: qty                                 // exactly matches CDS
                    });
                });

            /* ================= DELIVERY DETAILS ================= */
            const oDeliveryData = this.getView()
                .getModel("deliveryDetails")
                .getData();

            if (
                !oDeliveryData.trackingNumber ||
                !oDeliveryData.carrierName ||
                !oDeliveryData.shipmentWeight
            ) {
                aErrors.push("Please fill all mandatory delivery details");
            }

            if (!oDeliveryData.deliveryDate) {
                aErrors.push("Actual delivery date is mandatory");
            } else if (
                poCreationDate &&
                new Date(oDeliveryData.deliveryDate) <= poCreationDate
            ) {
                aErrors.push(
                    "Actual delivery date must be greater than PO creation date"
                );
            }

            if (aErrors.length) {
                MessageBox.warning("Please correct the following issues:", {
                    title: "Validation Error",
                    details:
                        "<ul>" +
                        aErrors.map(e => `<li>${e}</li>`).join("") +
                        "</ul>"
                });
                return;
            }

            /* ================= BACKEND CALL ================= */
            try {


                const response = await oEditFlow.invokeAction("createASN", {
                    model: oModel,
                    skipParameterDialog: true,  // prevents the popup
                    skipSave: true,
                    parameterValues: [
                        { name: "PONumber", value: PONumber },
                        { name: "ASNNumber", value: "" },  // backend can ignore / overwrite this
                        { name: "Items", value: aItems },
                        {
                            name: "DeliveryDetails", value: {
                                to_shipmentDetails: {
                                    trackingNumber: oDeliveryData.trackingNumber,
                                    shipmentWeight: Number(oDeliveryData.shipmentWeight),
                                    measurementText: oDeliveryData.unit
                                },
                                to_transportDetails: {
                                    carrierName: oDeliveryData.carrierName,
                                    transportMode: oDeliveryData.transportMode,
                                    driverName: oDeliveryData.driverName,
                                    driverWhatsappNumber: oDeliveryData.driverWhatsappNumber,
                                    vehicleNumber: oDeliveryData.vehicleNumber
                                }
                            }
                        },
                        { name: "ActualDeliveryDate", value: oDeliveryData.deliveryDate }
                    ]
                });


                asnNumber = response.getObject().ASNNumber;
                sMessage = "ASN created successfully";
                bSuccess = true;


            } catch (oError) {
                console.error("ASN creation failed", oError);
                sMessage = oError.message || "ASN creation failed";
            }

            /* ================= RESULT ================= */
            MessageBox[bSuccess ? "success" : "error"](sMessage, {
                title: bSuccess
                    ? `Success`
                    : "Error",

                onClose: () => {
                    if (bSuccess) {
                        this.getView().getBindingContext().refresh();
                        oRouter.navigateToRoute("ASNHeadersList");
                    }
                }
            });


            this._resetDeliveryDetailsModel();
        }



        ,

        _resetDeliveryDetailsModel: function () {
            this.getView()
                .getModel("deliveryDetails")
                .setData({
                    deliveryDate: "",
                    trackingNumber: "",
                    originLocation: "",
                    destinationLocation: "",
                    scheduledDate: "",
                    expectedDate: "",
                    shipmentWeight: "",
                    unit: "",
                    carrierName: "",
                    transportMode: "",
                    driverName: "",
                    driverWhatsappNumber: "",
                    vehicleNumber: ""
                });
        },
        onPressDeleteItems: function () {
            console.log("onPressDeleteItems");
        }
    });
});
