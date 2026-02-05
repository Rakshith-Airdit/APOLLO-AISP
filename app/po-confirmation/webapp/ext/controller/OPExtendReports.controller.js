sap.ui.define(['sap/ui/core/mvc/ControllerExtension', "sap/m/Link"], function (ControllerExtension, Link) {
	'use strict';

	return ControllerExtension.extend('com.apollo.poconfirmation.poconfirmation.ext.controller.OPExtendReports', {
		// this section allows to extend lifecycle hooks or hooks provided by Fiori elements
		override: {
			/**
			 * Called when a controller is instantiated and its View controls (if available) are already created.
			 * Can be used to modify the View before it is displayed, to bind event handlers and do other one-time initialization.
			 * @memberOf com.apollo.poconfirmation.poconfirmation.ext.controller.OPExtendReports
			 */
			onInit: function () {
				// you can access the Fiori elements extensionAPI via this.base.getExtensionAPI
				var oModel = this.base.getExtensionAPI().getModel();
				const oConfirmModel = new sap.ui.model.json.JSONModel({
					isEditable: false
				});
				this.getView().setModel(oConfirmModel, "uiModel");
			},
			onAfterRendering: function (oEvent) {
				const oView = this.getView();
				const oBreadcrumbs = oView.byId("com.apollo.poconfirmation.poconfirmation::POHeaders_to_reportsObjectPage--fe::Breadcrumbs");

				if (oBreadcrumbs) {
					oBreadcrumbs.removeAllLinks();

					oBreadcrumbs.addLink(new Link({
						text: "Home",
						icon: "sap-icon://home",
						press: function () {
							this.base.getExtensionAPI().navigateToRoute("POHeadersList");
						}.bind(this)
					}));
				}
			},
			routing: {
				/**
				 * Standard Fiori Elements hook called after the view is bound to a context
				 * @param {sap.ui.model.Context} oBindingContext The context of the Object Page
				 */
				onAfterBinding: function (oBindingContext) {
					this?.onSelectCancel()
					oBindingContext.requestObject().then(function (oData) {
						let oVisible = false
						if (oData?.PurchasingDocumentCategory === 'Scheduling Agreement') {
							oVisible = true
						}
						let oEditVisible;
						if (oData?.Status === 'Rejected') {
							oEditVisible = false
						} else {
							oEditVisible = true
						}

						this.getView().byId('com.apollo.poconfirmation.poconfirmation::POHeaders_to_reportsObjectPage--fe::table::Items::LineItem::Confirmed::C::ScheduleLine-innerColumn').setVisible(oVisible);
						this.getView().byId('com.apollo.poconfirmation.poconfirmation::POHeaders_to_reportsObjectPage--fe::table::Items::LineItem::Confirmed::CustomAction::idShowMulti').setVisible(false);
						this.getView().byId('com.apollo.poconfirmation.poconfirmation::POHeaders_to_reportsObjectPage--fe::table::Items::LineItem::Confirmed::C::ServicePeriodStartDt-innerColumn').setVisible(!oVisible)
						this.getView().byId('com.apollo.poconfirmation.poconfirmation::POHeaders_to_reportsObjectPage--fe::table::Items::LineItem::Confirmed::C::ServicePeriodEndDt-innerColumn').setVisible(!oVisible)



						this.getView().byId('com.apollo.poconfirmation.poconfirmation::POHeaders_to_reportsObjectPage--fe::CustomAction::idEditUI')?.setType('Emphasized');
						this.getView().byId('com.apollo.poconfirmation.poconfirmation::POHeaders_to_reportsObjectPage--fe::FooterBar::CustomAction::idCancelEdit')?.setType('Accept')
						this.getView().byId('com.apollo.poconfirmation.poconfirmation::POHeaders_to_reportsObjectPage--fe::FooterBar::CustomAction::idShowAccept')?.setType('Reject')


						this.getView().byId('com.apollo.poconfirmation.poconfirmation::POHeaders_to_reportsObjectPage--fe::CustomAction::idEditUI')?.setVisible(oEditVisible);
						const oView = this.getView();
						const oBreadcrumbs = oView.byId("com.apollo.poconfirmation.poconfirmation::POHeaders_to_reportsObjectPage--fe::Breadcrumbs");

						if (oBreadcrumbs) {
							oBreadcrumbs.removeAllLinks();

							oBreadcrumbs.addLink(new Link({
								text: "Home",
								icon: "sap-icon://home",
								press: function () {
									this.base.getExtensionAPI().routing.navigateToRoute("POHeadersList");
								}.bind(this)
							}));
							const sPONumber = oBindingContext.getProperty("PurchasingDocument");
							if (sPONumber) {
								oBreadcrumbs.addLink(new Link({
									text: sPONumber,
									press: function () {
										this.base.getExtensionAPI().routing.navigateToRoute("POHeadersObjectPagePage", {
											"POHeadersKey": sPONumber
										});
									}.bind(this)
								}));
							}
						}

					}.bind(this));
				}
			},
		},
		onSelectEdit: function () {
			var oUIModel = this.base.getModel("uiModel");
			oUIModel.setProperty("/isEditable", true);
		},
		onSelectCancel: function () {
			var oUIModel = this.base.getModel("uiModel");
			oUIModel.setProperty("/isEditable", false);
		},
		onPressUpdate: function () {
			let oTable = this.getView().byId("com.apollo.poconfirmation.poconfirmation::POHeaders_to_reportsObjectPage--fe::table::Items::LineItem::Confirmed-innerTable");
			const aSelectedContexts = oTable ? oTable.getSelectedContexts() : [];
			const rawDeliveryDate = this.base.getView().getBindingContext().getObject()?.PurchasingDocumentOrderDate || oCtx.getProperty("DeliveryDate") || oCtx.getProperty("ScheduleLineDeliveryDate");
			let dDate = new Date(rawDeliveryDate);

			if (aSelectedContexts.length === 0) {
				sap.m.MessageToast.show("Please select items to update.");
				return;
			}
			const sPurchasingDocument = this.getView().getBindingContext().getObject().PurchasingDocument;

			const aErrorStrips = [];
			const today = new Date();
			today.setHours(0, 0, 0, 0);
			const aItemsToConfirm = aSelectedContexts.map(oCtx => {

				const formatDate = (v) => {
					if (!v) return null;
					const d = new Date(v);
					return !isNaN(d.getTime()) ? d.toISOString().split('T')[0] : null;
				};

				const sItemNo = oCtx.getProperty("PurchasingDocumentItem");
				const sProductType = String(oCtx.getProperty("ProductType"));
				const aItemErrors = [];

				const fQty = parseFloat(oCtx.getProperty("DeliverQuantity") || 0);
				const fRem = parseFloat(oCtx.getProperty("OrderedQuantity") || 0);

				let DeliverDate = oCtx.getProperty("DeliverDate") || oCtx.getProperty("ScheduleLineDeliveryDate");
				DeliverDate = new Date(DeliverDate);

				const sFormattedDeliveryDate = formatDate(rawDeliveryDate);
				const dStart = new Date(oCtx.getProperty("fromDate"));
				const dEnd = new Date(oCtx.getProperty("toDate"));

				if (isNaN(fQty) || fQty <= 0) aItemErrors.push("Quantity must be > 0.");
				if (fQty > fRem) aItemErrors.push(`Quantity (${fQty}) > Remaining (${fRem}).`);

				if (!rawDeliveryDate || isNaN(DeliverDate.getTime())) {
					aItemErrors.push("Invalid delivery date.");
				} else {
					if (sProductType === "2") {
						if (isNaN(dStart.getTime()) || isNaN(dEnd.getTime())) {
							aItemErrors.push("Service Period dates are missing.");
						} else if (dDate > dStart || dDate > dEnd) {
							aItemErrors.push(`Delivery Date must be greater than Delivery Date.`);
						}
					} else {
						if (isNaN(DeliverDate.getTime())) aItemErrors.push("Invalid delivery date.");
						else if (dDate > DeliverDate) aItemErrors.push("Date cannot be in the past.");
					}
				}

				if (aItemErrors.length > 0) {
					aErrorStrips.push(new sap.m.MessageStrip({
						text: `Item ${sItemNo}:\n• ` + aItemErrors.join("\n• "),
						type: "Error",
						showIcon: true,
						enableFormattedText: false
					}).addStyleClass("sapUiSmallMarginBottom"));
				}

				return {
					PurchasingDocumentItem: oCtx.getProperty("PurchasingDocumentItem"),
					ScheduleLine: oCtx.getProperty("ScheduleLine") || '',
					DeliverQuantity: parseFloat(oCtx.getProperty("DeliverQuantity")),
					ProductType: sProductType,
					UOM: oCtx.getProperty("UOM") || oCtx.getProperty("MaterialBaseUnit"),
					DeliveryDate: rawDeliveryDate,
					fromDate:formatDate(oCtx.getProperty("fromDate")),					
					DeliverDate:formatDate(oCtx.getProperty("DeliverDate")),
					toDate:formatDate(oCtx.getProperty("toDate")),
					ServicePeriodStartDt: sProductType === "1" ? sFormattedDeliveryDate : formatDate(oCtx.getProperty("ServicePeriodStartDt")),
					ServicePeriodEndDt: sProductType === "1" ? sFormattedDeliveryDate : formatDate(oCtx.getProperty("ServicePeriodEndDt"))
				};
			})

			if (aErrorStrips.length > 0) {
				const oErrorDialog = new sap.m.Dialog({
					title: "Validation Errors",
					type: "Message",
					state: "Error",
					contentWidth: "400px",
					content: new sap.m.VBox({
						items: aErrorStrips,
						renderType: "Bare"
					}).addStyleClass("sapUiContentPadding"),
					beginButton: new sap.m.Button({
						text: "Close",
						press: function () {
							oErrorDialog.close();
						}
					}),
					afterClose: function () {
						oErrorDialog.destroy();
					}
				});

				this.getView().addDependent(oErrorDialog);
				oErrorDialog.open();
				return;
			}
			const oConfirmModel = new sap.ui.model.json.JSONModel({
				items: aItemsToConfirm,
				count: aItemsToConfirm.length + ' Item(s)',
				PurchasingDocument: sPurchasingDocument
			});
			this.getView().setModel(oConfirmModel, "confirmModel");

			if (!this._oConfirmDialog) {
				this._oConfirmDialog = sap.ui.xmlfragment(
					this.getView().getId(),
					"com.apollo.poconfirmation.poconfirmation.ext.fragment.UpdatePopupItems", // Adjust your path
					this
				);
				this.getView().addDependent(this._oConfirmDialog);
			}
			this._oConfirmDialog.open();
		},

		onCloseDialog: function () {
			this._oConfirmDialog.close()
		},
		onConfirmAccept: function () {
			let oTable = this.getView().byId("com.apollo.poconfirmation.poconfirmation::POHeaders_to_reportsObjectPage--fe::table::Items::LineItem::Confirmed-innerTable");
			const aSelectedContexts = oTable ? oTable.getSelectedContexts() : [];

			if (aSelectedContexts.length === 0) {
				sap.m.MessageToast.show("Please select items to confirm.");
				return;
			}
			const oBindingObject = this.getView().getBindingContext().getObject();
			const sPurchasingDocument = oBindingObject.PurchasingDocument
			const aItemsToConfirm = aSelectedContexts.map(oCtx => {
				const sProductType = String(oCtx.getProperty("ProductType"));
				const sDeliveryDate = oCtx.getProperty("DeliverDate") || oCtx.getProperty("ScheduleLineDeliveryDate");

				return {
					PurchasingDocumentItem: oCtx.getProperty("PurchasingDocumentItem"),
					ScheduleLine: oCtx.getProperty("ScheduleLine"),
					DeliverQuantity: parseFloat(oCtx.getProperty("DeliverQuantity")),
					DeliveryDate: sDeliveryDate,
					Confirmationid: oBindingObject.ConfirmationID,
					MaterialCode: oCtx.getProperty("MaterialCode") || oCtx.getProperty(""),
					ProductType: oCtx.getProperty("ProductType"),
					ServicePeriodStartDt: sProductType == "2" ? oCtx.getProperty("fromDate") : sDeliveryDate,
					ServicePeriodEndDt: sProductType == "2" ? oCtx.getProperty("toDate") : sDeliveryDate
				};
			});

			let oModel = this.base.getModel();

			this._oConfirmDialog.close()
			this.base.editFlow.invokeAction("updateConfirmation", {
				model: oModel,
				invocationGrouping: true,
				parameterValues: [
					{ name: "PurchasingDocument", value: sPurchasingDocument },
					{ name: "Items", value: aItemsToConfirm }
				],
				skipParameterDialog: true,
				label: 'Confirm All'
			})
				.then((oResponse) => {
					this.getView().setBusy(false);
					const oData = oResponse.getObject();
					const sMessage = oData.message || "Items confirmed successfully.";
					this.getView().getModel().refresh()

					sap.m.MessageBox.success("Successfully updated all items.\n\n" + sMessage, {
						title: "Updation Successful",
						onClose: function () {
							if (oTable) {
								oTable.getBinding("items").refresh();
								oTable.removeSelections();
							}
							this.onSelectCancel()
						}.bind(this)
					});
				})
				.catch((oError) => {
					this.getView().setBusy(false);
					console.error("Action failed", oError);
				});


		},
		onPressBack: function () {
			this.base.getExtensionAPI().routing.navigateToRoute("POHeadersList");

		}
	});
});
