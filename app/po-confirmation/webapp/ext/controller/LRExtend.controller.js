sap.ui.define(['sap/ui/core/mvc/ControllerExtension'], function (ControllerExtension) {
	'use strict';

	return ControllerExtension.extend('com.apollo.poconfirmation.poconfirmation.ext.controller.LRExtend', {
		// this section allows to extend lifecycle hooks or hooks provided by Fiori elements
		override: {
			/**
			 * Called when a controller is instantiated and its View controls (if available) are already created.
			 * Can be used to modify the View before it is displayed, to bind event handlers and do other one-time initialization.
			 * @memberOf com.apollo.poconfirmation.poconfirmation.ext.controller.LRExtend
			 */
			onInit: function () {
				// you can access the Fiori elements extensionAPI via this.base.getExtensionAPI
				var oModel = this.base.getExtensionAPI().getModel();
			},
			routing: {
				onBeforeNavigation: function (navigationParameters) {
					const bindingContext = navigationParameters.bindingContext;
					const objectInformation = bindingContext.getObject();
					
					// if (objectInformation.PurchasingDocumentCategory === "Scheduling Agreement") {
					// 	const oTargetParameters = {
					// 		key: objectInformation.PurchasingDocument,
					// 		key2: objectInformation.PurchasingDocumentItem
					// 	};
					// 	this.base.getExtensionAPI().routing.navigateToRoute("POItemsObjectPage", oTargetParameters);
					// 	return true;
					// } else {
					// 	return false; // Continue with default routing behaviour
					// }

				}
			},
			onAfterRendering: function () {
				this.getView().byId('com.apollo.poconfirmation.poconfirmation::POHeadersList--fe::table::tableView::LineItem::StandardAction::Delete')?.setVisible(false)
				this.getView().byId('com.apollo.poconfirmation.poconfirmation::POHeadersList--fe::CustomTab::keyReports--fe::table::POConfirmationHeader::LineItem::ConfirmedHeaders::StandardAction::Delete')?.setVisible(false)
				this.getView().byId('com.apollo.poconfirmation.poconfirmation::POHeadersList--fe::table::tableView::LineItem-innerTable')?.setMode('None')
			}

		},
		onPressRowConfirmed: function (oEvent) {
			const oContext = oEvent.getParameters().bindingContext;
			const oData = oContext.getObject();
			const oTargetParameters = {
				POHeadersKey: oData.PurchasingDocument,
				to_reportsKey: oData.ID
			};

			this.base.getExtensionAPI().routing.navigateToRoute("POHeaders_to_reportsObjectPage", oTargetParameters);
		},
	});
});
