sap.ui.define([
    "sap/m/MessageToast"
], function (MessageToast) {
    'use strict';

    return {
		onPressAction: async function (oEvent) {
			const oButton = oEvent.getSource();
			const oView = this.editFlow.getView();

			try {
				if (!this._pActionSheet) {
					this._pActionSheet = sap.ui.core.Fragment.load({
						id: oView.getId(),
						name: "com.apollo.poconfirmation.poconfirmation.ext.fragment.Action",
						controller: this
					}).then(function (oFragment) {
						oView.addDependent(oFragment);
						return oFragment;
					});
				}

				const oActionSheet = await this._pActionSheet;
				oActionSheet.openBy(oButton);

			} catch (err) {
				console.error("Error opening ActionSheet:", err);
				sap.m.MessageToast.show("Failed to open project options.");
			}
		},        
         onPressLogs: async function (oEvent) {
            
                const oSource = oEvent.getSource();
                const oView = this.getView();
                const oModel = oView.getModel();
                const sPO = oView.getBindingContext().getProperty("PurchasingDocument");

                sap.ui.core.BusyIndicator.show(0);

                try {
                    const oListBinding = oModel.bindList("/POConfirmationHeader", undefined, undefined, [], {
                        "$filter": `PurchasingDocument eq '${sPO}' and Status eq 'Success'`,
                        "$orderby": "createdAt desc"
                    });

                    const aContexts = await oListBinding.requestContexts();
                    const aData = aContexts.map(oCtx => oCtx.getObject());

                    if (!this._pLogsPopover) {
                        this._pLogsPopover = sap.ui.core.Fragment.load({
                            id: oView.getId(),
                            name: "com.apollo.poconfirmation.poconfirmation.ext.fragment.Logs",
                            controller: this
                        }).then(oPopover => {
                            oView.addDependent(oPopover);
                            return oPopover;
                        });
                    }

                    const oPopover = await this._pLogsPopover;
                    const oLogModel = new sap.ui.model.json.JSONModel(aData);
                    oPopover.setModel(oLogModel, "logs");
                    oPopover.openBy(oSource);

                } catch (oError) {
                    sap.m.MessageToast.show("Error loading logs");
                } finally {
                    sap.ui.core.BusyIndicator.hide();
                }
            },
    };
});
