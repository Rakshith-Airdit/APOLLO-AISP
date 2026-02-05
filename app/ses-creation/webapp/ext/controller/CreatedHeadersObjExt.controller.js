sap.ui.define(
  [
    "sap/ui/core/mvc/ControllerExtension",
    "sap/ui/core/Fragment",
    "sap/ui/model/json/JSONModel",
    "sap/ui/model/Filter",
    "sap/ui/model/FilterOperator",
    "sap/m/MessageToast",
    "sap/m/MessageBox",
  ],
  function (
    ControllerExtension,
    Fragment,
    JSONModel,
    Filter,
    FilterOperator,
    MessageToast,
    MessageBox,
  ) {
    "use strict";

    return ControllerExtension.extend(
      "com.apollo.sescreation.sescreation.ext.controller.CreatedHeadersObjExt",
      {
        override: {
          onInit: function () {
            var oModel = this.base.getExtensionAPI().getModel();
          },

          routing: {
            onAfterBinding: async function (oBindingContext) {
              if (!oBindingContext) {
                return;
              }
              const oHeaderData = await oBindingContext.requestObject();
              const sStatus = await oBindingContext.requestProperty("Status");

              this.oExtensionAPI = this.base.getExtensionAPI();
              this.oModel = this.oExtensionAPI.getModel();
              this.oEditModel = this.oExtensionAPI.getModel("ui");
              this.oView = this.base.getView();
              this.sPath = decodeURIComponent(oBindingContext.getPath());
              this.sSESID = this.sPath
                .match(/\(([^)]+)\)/)?.[1]
                .replace(/['"]/g, "");

              let oEditBtn = sap.ui
                .getCore()
                .getElementById(
                  this.oView.createId("fe::FooterBar::CustomAction::idEditSES"),
                );

              let oSaveBtn = sap.ui
                .getCore()
                .getElementById(
                  this.oView.createId("fe::FooterBar::CustomAction::idSaveSES"),
                );

              if (sStatus === "Rejected") {
                oEditBtn.setVisible(true);
              }

              let oEditState = this.oEditModel.getProperty("/isEditable");

              if (!oEditState) {
                oSaveBtn.setVisible(false);
              }

              this.oAttachmentsModel = new JSONModel({
                attachments: [],
              });

              // this.oCommentsModel = new JSONModel({
              //   comments: [],
              // });

              this.oRejectionCommentsModel = new JSONModel({
                comments: [],
              });

              this.oView.setModel(this.oAttachmentsModel, "AttachmentsModel");
              // this.oView.setModel(this.oCommentsModel, "CommentsModel");
              this.oView.setModel(
                this.oRejectionCommentsModel,
                "RejectionCommentsModel",
              );

              // this.fecthHeaderData();
              this.loadSESAttachments();
              // this.loadSESComments();
              this.loadSESRejectionComments();
            },
          },
        },

        fecthHeaderData: async function () {
          let oHeaderData = await this.oView
            .getBindingContext()
            .requestObject();
          this.oHeader = oHeaderData;
        },

        loadSESAttachments: async function () {
          try {
            const oListBinding = this.oModel.bindList(
              "/SESAttachments",
              undefined,
              null,
              [
                new Filter(
                  "applicationPrimaryKey",
                  FilterOperator.EQ,
                  this.sSESID,
                ),
              ],
            );

            const aContexts = await oListBinding.requestContexts(0, 100);

            const aAttachments = aContexts.map((oContext) => {
              const oData = oContext.getObject();
              return oData;
            });

            this.oAttachmentsModel.setProperty("/attachments", aAttachments);
          } catch (oError) {
            console.log("Error reading logs:", oError);
            this.oAttachmentsModel.setProperty("/attachments", []);
          }
        },

        // loadSESComments: async function () {
        //   try {
        //     const oListBinding = this.oModel.bindList(
        //       "/SESComments",
        //       undefined,
        //       null,
        //       [new Filter("SESHeaderID", FilterOperator.EQ, this.sSESID)],
        //     );

        //     const aContexts = await oListBinding.requestContexts(0, 100);

        //     const aComments = aContexts.map((oContext) => {
        //       const oData = oContext.getObject();
        //       return oData;
        //     });

        //     this.oCommentsModel.setProperty("/comments", aComments);
        //   } catch (oError) {
        //     console.log("Error reading logs:", oError);
        //     this.oCommentsModel.setProperty("/comments", []);
        //   }
        // },

        loadSESRejectionComments: async function () {
          const oView = this.getView();
          const oContext = oView.getBindingContext();
          const oModel = this.oModel; // Ensure this.oModel is initialized correctly

          try {
            // 1. Correctly request and await the property from the header context
            const sSESNumber =
              await oContext.requestProperty("ServiceEntrySheet");
            console.log("The requested SES Number is: " + sSESNumber);

            // 2. Create a filter for the RejectionComments collection
            // Note: Ensure property names match your backend (e.g., 'Serviceentrysheet')
            const oFilter = new sap.ui.model.Filter({
              path: "Serviceentrysheet",
              operator: sap.ui.model.FilterOperator.EQ,
              value1: sSESNumber,
            });

            // 3. Bind the list with the filter and request the data
            const oListBinding = oModel.bindList(
              "/RejectionComments",
              undefined,
              undefined,
              [oFilter],
            );
            const aContexts = await oListBinding.requestContexts(0, 100);

            // Map the results to actual data objects
            const aComments = aContexts.map((oCtx) => oCtx.getObject());
            console.log("Filtered Rejection Comments:", aComments);
            this.oRejectionCommentsModel.setProperty("/comments", aComments);
            return aComments;
          } catch (oError) {
            console.error("Error loading rejection comments:", oError);
          }
        },

        // onSaveSES: async function () {
        //   const oView = this.base.getView();
        //   const oHeaderContext = oView.getBindingContext();
        //   const oModel = oView.getModel();

        //   // 1. Double check the Context
        //   if (!oHeaderContext) {
        //     sap.m.MessageBox.error("No SES context found");
        //     return;
        //   }

        //   // 1. Create a "Clean" Header (Only the fields in your CDS SESHeaderData)
        //   const oCleanHeader = {
        //     PurchasingDocument: oHeaderContext.getObject().PurchasingDocument,
        //     TotalServiceEntrySheetValue:
        //       oHeaderContext.getObject().TotalServiceEntrySheetValue,
        //   };

        //   const sHeaderID = oHeaderContext.getProperty("ID"); // Verify if it's 'ID' or 'headerID' in your schema
        //   console.log("Captured Header ID:", sHeaderID);

        //   if (!sHeaderID) {
        //     sap.m.MessageBox.error(
        //       "Header ID is missing from the current context.",
        //     );
        //     return;
        //   }

        //   oView.setBusy(true);

        //   try {
        //     const oTable = oView.byId(
        //       this.getView().createId(
        //         "fe::table::to_sesitem::LineItem::ItemDetailsPlannedSection",
        //       ),
        //     );
        //     const aSelectedContexts = oTable.getSelectedContexts();

        //     if (aSelectedContexts.length === 0) {
        //       oView.setBusy(false);
        //       MessageBox.error("Please select at least one item to save.");
        //       return;
        //     };

        //     // 2. Map Items (Ensure the fields match your action's expected 'items' structure)
        //     const aCleanItems = aSelectedContexts.map((oCtx) => {
        //       const oItem = oCtx.getObject();
        //       return {
        //         PurchasingDocumentItem: oItem.PurchasingDocumentItem,
        //         CurrentQuantity: parseFloat(oItem.CurrentQuantity || 0),
        //         NetPriceAmount: parseFloat(oItem.NetPriceAmount || 0),
        //         ServicePeriodStartDate: oItem.ServicePeriodStartDate,
        //         ServicePeriodEndDate: oItem.ServicePeriodEndDate,
        //         QuantityRequestedForApproval:
        //           oItem.QuantityRequestedForApproval,
        //       };
        //     });

        //     // 3. Bind and Execute the Action
        //     // NOTE: Parameters must match your CDS definition exactly (case-sensitive)
        //     const oUpdateAction = oModel.bindContext("/updateSES(...)");

        //     oUpdateAction.setParameter("headerID", sHeaderID); // Matching backend 'headerID'
        //     oUpdateAction.setParameter("header", oCleanHeader);
        //     oUpdateAction.setParameter("items", aCleanItems);

        //     await oUpdateAction.execute();

        //     const oResult = oUpdateAction.getBoundContext().getObject();

        //     if (oResult.status === "SUCCESS") {
        //       // 4. --- STREAM ATTACHMENTS (Only after successful DB update) ---
        //       const aFiles =
        //         this.oAttachmentsModel.getProperty("/attachments") || [];
        //       const aNewFiles = aFiles.filter((f) =>
        //         String(f.ID).startsWith("temp_"),
        //       );

        //       for (const oFile of aNewFiles) {
        //         await this._streamFileViaAxios(sHeaderID, oFile);
        //       }

        //       oView.setBusy(false);
        //       MessageBox.success(oResult.message, {
        //         onClose: () => {
        //           oView.getModel("ui").setProperty("/isEditable", false);
        //           oTable.removeSelections(true);
        //           oModel.refresh(); // Refresh to show updated backend state
        //           this.base.routing.navigateToRoute("SESHeadersList");
        //         },
        //       });
        //     } else {
        //       throw new Error(oResult.message);
        //     }
        //   } catch (error) {
        //     oView.setBusy(false);
        //     sap.m.MessageBox.error("Save failed: " + error.message);
        //   }
        // },

        onSaveSES: async function () {
          const oView = this.base.getView();
          const oHeaderContext = oView.getBindingContext();
          const oModel = oView.getModel();

          if (!oHeaderContext) {
            sap.m.MessageBox.error("No SES context found");
            return;
          }

          oView.setBusy(true);

          try {
            const oTable = oView.byId(this.getView().createId("fe::table::to_sesitem::LineItem::ItemDetailsPlannedSection"));
            const aSelectedContexts = oTable.getSelectedContexts();

            if (aSelectedContexts.length === 0) {
              oView.setBusy(false);
              sap.m.MessageBox.error("Please select at least one item to save.");
              return;
            }

            // 1. Map Items AND Calculate Total Value locally
            let fCalculatedTotal = 0;
            const aCleanItems = aSelectedContexts.map((oCtx) => {
              const oItem = oCtx.getObject();
              const fQty = parseFloat(oItem.CurrentQuantity || 0);
              const fPrice = parseFloat(oItem.NetPriceAmount || 0);

              fCalculatedTotal += (fQty * fPrice);

              return {
                PurchasingDocumentItem: oItem.PurchasingDocumentItem,
                CurrentQuantity: fQty,
                NetPriceAmount: fPrice,
                ServicePeriodStartDate: oItem.ServicePeriodStartDate,
                ServicePeriodEndDate: oItem.ServicePeriodEndDate,
                QuantityRequestedForApproval: oItem.QuantityRequestedForApproval
              };
            });

            // 2. Prepare Clean Header with the local calculation
            const oCleanHeader = {
              PurchasingDocument: oHeaderContext.getObject().PurchasingDocument,
              // TotalServiceEntrySheetValue: fCalculatedTotal // Sending the freshly calculated sum
            };

            const sHeaderID = oHeaderContext.getProperty("ID");

            // 3. Bind and Execute the Action
            // Explicitly set the update group if you want to force batching, 
            // but standalone POST is standard for V4 actions.
            const oUpdateAction = oModel.bindContext("/updateSES(...)");

            oUpdateAction.setParameter("headerID", sHeaderID);
            oUpdateAction.setParameter("header", oCleanHeader);
            oUpdateAction.setParameter("items", aCleanItems);

            await oUpdateAction.execute();

            const oResult = oUpdateAction.getBoundContext().getObject();

            if (oResult.success) {
              // 4. Stream Attachments (using the same Parent ID)
              const aFiles = this.oAttachmentsModel.getProperty("/attachments") || [];
              const aNewFiles = aFiles.filter(f => String(f.ID).startsWith("temp_"));

              for (const oFile of aNewFiles) {
                await this._streamFileViaAxios(sHeaderID, oFile);
              }

              oView.setBusy(false);
              MessageBox.success(oResult.message, {
                actions: [MessageBox.Action.OK],
                onClose: function (sAction) {
                  if (sAction === MessageBox.Action.OK) {
                    oView.getModel("ui").setProperty("/isEditable", false);
                    // oTable.removeSelections(true);
                    oModel.refresh();
                    this.base.routing.navigateToRoute("SESHeadersList");
                  }
                }.bind(this)
              });
            } else {
              throw new Error(oResult.message);
            }
          } catch (error) {
            oView.setBusy(false);
            MessageBox.error("Save failed: " + error.message);
          }
        },

        _streamFileViaAxios: async function (sHeaderID, oFileObj) {
          const oModel = this.oModel;
          const sServiceUrl = oModel.getServiceUrl();

          try {
            // STEP 1: Create Metadata record first (This gets us the ID)
            const oBindList = oModel.bindList("/SESAttachments");
            const oContext = oBindList.create({
              applicationPrimaryKey: sHeaderID,
              filename: oFileObj.filename || oFileObj.fileName,
              mimeType: oFileObj.mimeType,
              application: "SES",
              status: "pending",
            });

            // Wait for the backend to create the row and return the UUID
            await oContext.created();
            const sAttachID = oContext.getProperty("ID");

            // STEP 2: Stream Binary content via Axios PUT
            // We target the 'content' property of the newly created record
            const sUrl = `${sServiceUrl}SESAttachments(${sAttachID})/content`;

            // IMPORTANT: Ensure we use the raw File object/Blob
            const oBinaryData = oFileObj.fileObject || oFileObj.content;

            await axios.put(sUrl, oBinaryData, {
              headers: {
                "Content-Type": oFileObj.mimeType,
                "X-CSRF-Token": oModel.getHttpHeaders()["X-CSRF-Token"]
              },
              onUploadProgress: (progressEvent) => {
                const iPercent = Math.round(
                  (progressEvent.loaded * 100) / progressEvent.total,
                );
                oFileObj.status = `Uploading ${iPercent}%`;
                this.oAttachmentsModel.refresh(true);
              },
            });

            // STEP 3: Update status on success
            oFileObj.status = "uploaded";
            this.oAttachmentsModel.refresh(true);
          } catch (error) {
            console.error("Axios Stream Error:", error);
            oFileObj.status = "Upload Failed";
            this.oAttachmentsModel.refresh(true);
            throw error;
          }
        },

        onEditSES: function name() {
          let oEditModel = this.oEditModel;
          let oEditBtn = sap.ui
            .getCore()
            .getElementById(
              this.oView.createId("fe::FooterBar::CustomAction::idEditSES"),
            );
          let oSaveBtn = sap.ui
            .getCore()
            .getElementById(
              this.oView.createId("fe::FooterBar::CustomAction::idSaveSES"),
            );
          oEditModel.setProperty("/isEditable", true);
          oEditBtn.setVisible(false);
          oSaveBtn.setVisible(true);
        },

        onPressCancel: function () {
          let oEditModel = this.oEditModel;
          let oEditState = oEditModel.getProperty("/isEditable");
          let oRouter = this.base.routing;
          let oView = this.oView;
          let that = this;
          let oEditBtn = sap.ui
            .getCore()
            .getElementById(
              oView.createId("fe::FooterBar::CustomAction::idEditSES"),
            );
          let oSaveBtn = sap.ui
            .getCore()
            .getElementById(
              oView.createId("fe::FooterBar::CustomAction::idSaveSES"),
            );
          if (oEditState) {
            MessageBox.confirm("Are you sure you want to cancel editing?", {
              onClose: async function (sAction) {
                if (sAction === MessageBox.Action.OK) {
                  oEditModel.setProperty("/isEditable", false);
                  oEditBtn.setVisible(true);
                  oSaveBtn.setVisible(false);
                  oView.getBindingContext().refresh();
                  await that.loadSESAttachments();
                }
              },
            });
          } else {
            oRouter.navigateToRoute("SESHeadersList");
          }
        },
      },
    );
  },
);
