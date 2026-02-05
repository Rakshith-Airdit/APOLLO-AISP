sap.ui.define(
  [
    "sap/fe/core/PageController",
    "sap/m/MessageToast",
    "sap/m/MessageBox",
    "sap/ui/model/json/JSONModel",
  ],
  function (PageController, MessageToast, MessageBox, JSONModel) {
    "use strict";

    return PageController.extend(
      "com.apollo.poconfirmation.poconfirmation.ext.view.ObjectPage",
      {
        /**
         * Called when a controller is instantiated and its View controls (if available) are already created.
         * Can be used to modify the View before it is displayed, to bind event handlers and do other one-time initialization.
         * @memberOf com.apollo.poconfirmation.poconfirmation.ext.view.ObjectPage
         */
        onInit: function () {
          const oRouter = this.getAppComponent().getRouter();
          oRouter
            .getRoute("POHeadersObjectPagePage")
            .attachPatternMatched(this._onRouteMatched, this);
          var oView = this.getView();
          oView.attachModelContextChange(
            function () {
              var oContext = oView.getBindingContext();
              if (oContext) {
                oContext
                  .requestObject()
                  .then(
                    function (oData) {
                      if (oData) {
                        var bIsVisible =
                          oData.PurchasingDocumentCategory ===
                          "Scheduling Agreement";
                        this.byId("idPoItemsDetail").setVisible(!bIsVisible);
                        this.byId("idScheduleItems").setVisible(bIsVisible);
                        let DeliverQuantity = true,
                          ConfirmedDate = true;
                        if (oData?.Status == "Confirmed") {
                          DeliverQuantity = false;
                          ConfirmedDate = false;
                        }
                        
                        this.getView()
                          .byId("idRejectBtn")
                          ?.setVisible(!bIsVisible);
                        this.byId(
                          "com.apollo.poconfirmation.poconfirmation::POHeadersObjectPagePage--PurchasingDocumentItems-content::C::CustomColumn::DeliverQuantity-innerColumn",
                        ).setVisible(DeliverQuantity);
                        this.byId(
                          "com.apollo.poconfirmation.poconfirmation::POHeadersObjectPagePage--PurchasingDocumentItems-content::C::CustomColumn::DeliveryDate-innerColumn",
                        ).setVisible(ConfirmedDate);
                      }
                    }.bind(this),
                  )
                  .catch(function (oError) {
                    console.error("Data fetch failed", oError);
                  });
              }
            }.bind(this),
          );
          const oConfirmModel = new sap.ui.model.json.JSONModel({
            isEditable: true,
          });
          this.getView().setModel(oConfirmModel, "uiModel");

          //  PageController.prototype.onInit.apply(this, arguments); // needs to be called to properly initialize the page controller
        },
        _onRouteMatched: function (oEvent) {
          var sHeaderKey = oEvent.getParameters().arguments.POHeadersKey;
          this.POKey = sHeaderKey.replace(/'/g, "");
          const oTable = this.getView().byId("ScheduleLinesTable");
          var sPurchasingDocument =
            oEvent.getParameter("arguments").PurchasingDocument ||
            oEvent.getParameter("arguments").POHeadersKey;

          if (oTable) {
            
            var oFilter = new sap.ui.model.Filter(
              "PurchasingDocument",
              sap.ui.model.FilterOperator.EQ,
              this.POKey,
            );

            var oBinding = oTable.getRowBinding();
            if (oBinding) {
              oBinding.filter([oFilter]);
            } else {
              oTable.rebindTable();
            }
          }
          // if (oTable) {
          //     oTable.refresh();
          // }
          const purchaseOrderTable = this.getView().byId(
            "PurchasingDocumentItems",
          );
          if (purchaseOrderTable) {
            purchaseOrderTable.refresh();
          }
        },
        onAfterRendering: function () {
          this.byId(
            "com.apollo.poconfirmation.poconfirmation::POHeadersObjectPagePage--PurchasingDocumentItems-content::CustomAction::rejectPo",
          )?.setVisible(false);
          this.byId(
            "com.apollo.poconfirmation.poconfirmation::POHeadersObjectPagePage--PurchasingDocumentItems-content::CustomAction::acceptPo",
          )?.setVisible(false);
          this.byId(
            "com.apollo.poconfirmation.poconfirmation::POHeadersObjectPagePage--ScheduleLinesTable-content::CustomAction::acceptPoSchedules",
          )?.setVisible(false);
        },
        onFormatStatusState: function (status) {
          if (status == "Pending") {
            return "Indication02";
          } else if (status == "Partial") {
            return "Indication03";
          } else if (status == "Confirmed") {
            return "Indication04";
          }
        },
        rebindTable: function (oEvent) {
          
          var oBindingContext = this.getView().getBindingContext();

          // if (oBindingContext) {
          //     var sPath = oBindingContext.getPath();
          //     var match = sPath.match(/'([^']+)'/) || sPath.match(/\(([^)]+)\)/);
          //     let sPurchasingDocument = match ? match[1] : null;

          //     if (sPurchasingDocument) {
          //         var oFilter = new sap.ui.model.Filter({
          //             path: "PurchasingDocument",
          //             operator: sap.ui.model.FilterOperator.EQ,
          //             value1: sPurchasingDocument
          //         });
          //         try {
          //             oEvent.getParameter('collectionBindingInfo').addFilter(oFilter)
          //         }
          //         catch (er) {
          //             oEvent.getParameter('collectionBindingInfo').collectionBindingInfo?.filters.push(oFilter)
          //         }
          //     }
          // }
          var oBindingParams = oEvent.getParameter("collectionBindingInfo");
          var oFilter = new sap.ui.model.Filter({
            path: "PurchasingDocument",
            operator: sap.ui.model.FilterOperator.EQ,
            value1: this.POKey,
          });
          try {
            oEvent.getParameter("collectionBindingInfo").addFilter(oFilter);
          } catch (er) {
            oEvent
              .getParameter("collectionBindingInfo")
              .collectionBindingInfo?.filters.push(oFilter);
          }
        },
        onPressRow: function (oEvent) {
          return;
          var oContext = oEvent.getSource().getBindingContext();
          var oRowContext = oEvent.getParameter("bindingContext").getObject();

          if (oRowContext) {
            var sItemKey = oRowContext.PurchasingDocumentItem;
            var sHeaderKey = oRowContext.PurchasingDocument;
            var sItemCompositeKey =
              "PurchasingDocument='" +
              sHeaderKey +
              "',PurchasingDocumentItem='" +
              sItemKey +
              "'";

            // 3. Use the routing API to navigate
            // The keys in the object must match the {brackets} in your manifest pattern
            this.routing.navigateToRoute("POHeaders_to_ItemObjectPage0", {
              POHeadersKey: sHeaderKey,
              to_ItemKey: sItemCompositeKey,
            });
          }
        },
        onPressConfirm: function () {},
        onCloseDialog: function () {
          this._oConfirmDialog.destroy();
        },
        onSelectRecord: function (oEvent) {
          const oTable = oEvent.getSource();
          const aItems = oTable.getSelectedContexts(); // Get all physical rows
          const oObjectPageLayout = this.getView().byId("ObjectPageLayout");
          let bInvalidSelectionFound = false,bInvalidSelectionScheduled= false,bInvalidIsCompletelyDelivered=false;
          let iSelectedCount = 0;

          aItems.forEach((oItem) => {
            // Only check items that the user has selected
            if (oItem.bSelected) {
              const sStatus = oItem.getProperty("Status");
              const Agreement =
                oItem.getProperty("PurchasingDocumentCategory") ===
                "Scheduling Agreement";
              const IsCompletelyDelivered = oItem.getProperty("IsCompletelyDelivered")
              if (sStatus === "Confirmed" || sStatus === "Rejected") {
                oItem.setSelected(false);
                bInvalidSelectionFound = true;
              } else if (Agreement && sStatus == "Partial") {
                oItem.setSelected(false);
                bInvalidSelectionScheduled = true;
              }
              else if (IsCompletelyDelivered) {
                oItem.setSelected(false);
                bInvalidIsCompletelyDelivered = true;
              } else {
                iSelectedCount++;
              }
            }
          });

          // 1. Show Message if they picked a forbidden row
          if (bInvalidSelectionFound) {
            sap.m.MessageToast.show(
              "Cannot select items that are already Confirmed or Rejected.",
            );
          }else if(bInvalidSelectionScheduled){
            sap.m.MessageToast.show(
              "Cannot select items that are Partial",
            );
          }

          if(bInvalidIsCompletelyDelivered){
            sap.m.MessageToast.show(
              "Cannot process this Item.Its already Completed",
            );
          }

          // 2. Optimized Footer Logic
          const bCurrentlyShowing = oObjectPageLayout.getShowFooter();
          const bShouldShow = iSelectedCount > 0;

          if (bShouldShow !== bCurrentlyShowing) {
            oObjectPageLayout.setShowFooter(bShouldShow);
          }
        },
        _getActiveTableConfig: function () {
          const bIsMaterialMode = this.byId("idPoItemsDetail").getVisible();
          const sTableId = bIsMaterialMode
            ? "com.apollo.poconfirmation.poconfirmation::POHeadersObjectPagePage--PurchasingDocumentItems-content-innerTable"
            : "com.apollo.poconfirmation.poconfirmation::POHeadersObjectPagePage--ScheduleLinesTable-content-innerTable";

          return {
            isMaterial: bIsMaterialMode,
            table: this.byId(sTableId),
          };
        },
        _formatDate: function (v) {
          if (!v) return null;
          const d = new Date(v);
          return !isNaN(d.getTime()) ? d.toISOString().split("T")[0] : null;
        },
        onPressAccept: function () {
          this.onOpenConfirmationPopup("ConfirmPopupItems");
        },
        onPressReject: function () {
          const { isMaterial, table } = this._getActiveTableConfig();
          const aSelectedContexts = table ? table.getSelectedContexts() : [];

          const bHasPartialStatus = aSelectedContexts.some((oContext) => {
            const sStatus = oContext.getProperty("Status");
            return sStatus === "Partial";
          });

          if (bHasPartialStatus) {
            sap.m.MessageBox.error(
              "Partial items cannot be rejected. Please deselect partial items and try again.",
            );
            return;
          }

          this.onOpenConfirmationPopup("RejectPopupItems");
        },
        onOpenConfirmationPopup: function (fragment) {
          const oResourceBundle = this.getView()
            .getModel("i18n")
            .getResourceBundle();
          const { isMaterial, table } = this._getActiveTableConfig();
          const aSelectedContexts = table ? table.getSelectedContexts() : [];
          const rawDeliveryDate =
            this.getView().getBindingContext().getObject()
              ?.PurchasingDocumentOrderDate ||
            oCtx.getProperty("DeliveryDate") ||
            oCtx.getProperty("ScheduleLineDeliveryDate");
          let dDate = new Date(rawDeliveryDate);

          if (aSelectedContexts.length === 0) {
            MessageToast.show("Please select items to confirm.");
            return;
          }

          const aErrorStrips = [];
          const today = new Date();
          today.setHours(0, 0, 0, 0);
          const sPurchasingDocument =
            aSelectedContexts[0].getProperty("PurchasingDocument");

          const aItemsToConfirm = aSelectedContexts.map((oCtx) => {
            const formatDate = (v) => {
              if (!v) return null;
              const d = new Date(v);
              return !isNaN(d.getTime()) ? d.toISOString().split("T")[0] : null;
            };

            const sItemNo = oCtx.getProperty("PurchasingDocumentItem");
            const sProductType = String(oCtx.getProperty("ProductType")) || "1";
            const aItemErrors = [];

            // 1. Data Retrieval
            const fQty = parseFloat(oCtx.getProperty("DeliverQuantity") || 0);
            const fRem = parseFloat(oCtx.getProperty("RemainingQty") || 0);

            // Dates

            let DeliverDate =
              oCtx.getProperty("DeliverDate") ||
              oCtx.getProperty("ScheduleLineDeliveryDate");
            DeliverDate = new Date(DeliverDate);

            const sFormattedDeliveryDate = formatDate(rawDeliveryDate);
            // Service Period Dates (only needed for type 2)
            const dStart = new Date(oCtx.getProperty("ServicePeriodStartDt"));
            const dEnd = new Date(oCtx.getProperty("ServicePeriodEndDt"));

            if (fragment !== "RejectPopupItems") {
              if (isNaN(fQty) || fQty <= 0) {
                aItemErrors.push(
                  oResourceBundle.getText("POConfirmation.QtyPositiveError"),
                );
              }
              if (fQty > fRem) {
                // Passing variables to i18n string: {0} and {1}
                aItemErrors.push(
                  oResourceBundle.getText("POConfirmation.QtyLimitError", [
                    fQty,
                    fRem,
                  ]),
                );
              }

              if (!rawDeliveryDate || isNaN(DeliverDate.getTime())) {
                aItemErrors.push(
                  oResourceBundle.getText("POConfirmation.InvalidDateError"),
                );
              } else {
                if (sProductType === "2") {
                  if (isNaN(dStart.getTime()) || isNaN(dEnd.getTime())) {
                    aItemErrors.push(
                      oResourceBundle.getText(
                        "POConfirmation.MissingServiceDates",
                      ),
                    );
                  } else if (dDate > dStart || dDate > dEnd) {
                    aItemErrors.push(
                      oResourceBundle.getText("POConfirmation.DateRangeError"),
                    );
                  }
                } else {
                  if (dDate > DeliverDate) {
                    aItemErrors.push(
                      oResourceBundle.getText("POConfirmation.PastDateError"),
                    );
                  }
                }
              }
            }

            // 4. Build Error UI (Dynamic Header)
            if (aItemErrors.length > 0) {
              const sItemLabel = oResourceBundle.getText(
                "POConfirmation.ItemNoLabel",
                [sItemNo],
              );
              aErrorStrips.push(
                new sap.m.MessageStrip({
                  text: `${sItemLabel}:\n• ` + aItemErrors.join("\n• "),
                  type: "Error",
                  showIcon: true,
                }).addStyleClass("sapUiSmallMarginBottom"),
              );
            }

            return {
              PurchasingDocumentItem: oCtx.getProperty(
                "PurchasingDocumentItem",
              ),
              ScheduleLine: oCtx.getProperty("ScheduleLine") || "",
              DeliverQuantity: parseFloat(oCtx.getProperty("DeliverQuantity")),
              ProductType: sProductType,
              UOM: oCtx.getProperty("UOM") || oCtx.getProperty("MaterialBaseUnit"),
              DeliveryDate: formatDate(DeliverDate),             
              ServicePeriodStartDt:
                sProductType === "1"
                  ? sFormattedDeliveryDate
                  : this._formatDate(oCtx.getProperty("ServicePeriodStartDt")),
              ServicePeriodEndDt:
                sProductType === "1"
                  ? sFormattedDeliveryDate
                  : this._formatDate(oCtx.getProperty("ServicePeriodEndDt")),
            };
          });

          // 3. SHOW ERROR DIALOG
          if (aErrorStrips.length > 0) {
            const oErrorDialog = new sap.m.Dialog({
              title: oResourceBundle.getText(
                "POConfirmation.ValidationErrorsTitle",
              ),
              type: "Message",
              state: "Error",
              contentWidth: "400px",
              content: new sap.m.VBox({
                items: aErrorStrips,
                renderType: "Bare",
              }).addStyleClass("sapUiContentPadding"),
              beginButton: new sap.m.Button({
                text: oResourceBundle.getText("POConfirmation.Close"),
                press: function () {
                  oErrorDialog.close();
                },
              }),
              afterClose: function () {
                oErrorDialog.destroy();
              },
            });

            this.getView().addDependent(oErrorDialog);
            oErrorDialog.open();
            return;
          }
          const oConfirmModel = new JSONModel({
            items: aItemsToConfirm,
            count: oResourceBundle.getText("POConfirmation.ItemCount", [
              aItemsToConfirm.length,
            ]),
            PurchasingDocument: sPurchasingDocument,
          });
          this.getView().setModel(oConfirmModel, "confirmModel");

          // if (!this._oConfirmDialog) {
          this._oConfirmDialog = sap.ui.xmlfragment(
            this.getView().getId(),
            `com.apollo.poconfirmation.poconfirmation.ext.fragment.${fragment}`,
            this,
          );
          this.getView().addDependent(this._oConfirmDialog);
          // }
          this._oConfirmDialog.open();
        },
        onConfirmReject: function () {
          var oModel = this.getView().getModel("confirmModel");
          var aItems = oModel.getProperty("/items");
          var bValid = true;
          aItems.forEach(function (oItem) {
            if (!oItem.Comments || oItem.Comments.trim().length === 0) {
              bValid = false;
            }
          });
          oModel.refresh(true);

          if (!bValid) {
            sap.m.MessageToast.show("Please provide comments for all items.");
            return;
          }
          this.onProcessAction("rejectItems");
        },
        onConfirmAccept: function () {
          const { isMaterial, table } = this._getActiveTableConfig();
          const sActionName = isMaterial ? "confirmAll" : "confirmAllSchedule";
          this.onProcessAction(sActionName);
        },
        onProcessAction: function (sActionName, params) {
          this._oConfirmDialog.destroy();
          const { isMaterial, table } = this._getActiveTableConfig();
          const aSelectedContexts = table ? table.getSelectedContexts() : [];

          if (aSelectedContexts.length === 0) return;
          this.getView().setBusy(true);
          let confirmModel = this.getView()
            .getModel("confirmModel")
            .getData().items;
          const sPurchasingDocument =
            aSelectedContexts[0].getProperty("PurchasingDocument");

          const aItemsToConfirm = aSelectedContexts.map((oCtx, index) => {
            const sPT = String(oCtx.getProperty("ProductType"));
            const sDelDate =
              oCtx.getProperty("DeliverDate") ||
              oCtx.getProperty("ScheduleLineDeliveryDate");

            let rejection = {},
              Comments;
            if (sActionName == "rejectItems")
              rejection = { Comments: confirmModel[index].Comments };
            return {
              PurchasingDocumentItem: oCtx.getProperty(
                "PurchasingDocumentItem",
              ),
              DeliverQuantity: parseFloat(oCtx.getProperty("DeliverQuantity")),
              DeliveryDate: sDelDate,
              MaterialCode: oCtx.getProperty("MaterialCode") || oCtx.getProperty("MaterialName"),
              ItemType: oCtx.getProperty("ItemType"),
              ScheduleLine: oCtx.getProperty("ScheduleLine") || "",
              ProductType: sPT,
              UOM: oCtx.getProperty("UOM") || oCtx.getProperty("MaterialBaseUnit"),
              OrderedQuantity: parseFloat(
                oCtx.getProperty(
                  isMaterial ? "OrderedQuantity" : "ScheduleQuantity",
                ),
              ),
              ServicePeriodStartDt:
                sPT === "1"
                  ? sDelDate
                  : oCtx.getProperty("ServicePeriodStartDt"),
              ServicePeriodEndDt:
                sPT === "1" ? sDelDate : oCtx.getProperty("ServicePeriodEndDt"),
              ...rejection,
            };
          });

          this.editFlow
            .invokeAction(sActionName, {
              model: this.getView().getModel(),
              invocationGrouping: true,
              parameterValues: [
                { name: "PurchasingDocument", value: sPurchasingDocument },
                { name: "Items", value: aItemsToConfirm },
              ],
              skipParameterDialog: true,
              label: "Confirm All",
            })
            .then((oResponse) => {
              this.getView().setBusy(false);
              const oData = oResponse.getObject();
              const sMsg = oData.message || "Items confirmed successfully.";
              const titleMsg =
                sActionName == "rejectItems"
                  ? "Successfully Rejected.\n\n" + sMsg
                  : "Successfully confirmed items.\n\n" + sMsg;
              const subTitle =
                sActionName == "rejectItems"
                  ? "Rejection Successful"
                  : "Confirmation Successful";
              this.getView().getModel().refresh();

              MessageBox.success(titleMsg, {
                title: subTitle,
                onClose: () => {
                  if (table) {
                    table.getBinding("items").refresh();
                    table.removeSelections();
                  }
                  this.getView().getBindingContext().refresh();
                },
              });
            })
            .catch((oError) => {
              this.getView().setBusy(false);
              
              this.getView().getBindingContext().refresh();
              console.error("Action failed", oError);
            });
        },
        onPressHome: function () {
          this.getExtensionAPI().routing.navigateToRoute("POHeadersList");
        },
        onPressLogs: async function (oEvent) {
          const oSource = oEvent.getSource();
          const oView = this.getView();
          const oModel = oView.getModel();
          const sPO = oView
            .getBindingContext()
            .getProperty("PurchasingDocument");

          sap.ui.core.BusyIndicator.show(0);

          try {
            const oListBinding = oModel.bindList(
              "/POConfirmationHeader",
              undefined,
              undefined,
              [],
              {
                $filter: `PurchasingDocument eq '${sPO}' and Status eq 'Success'`,
                $orderby: "createdAt desc",
              },
            );

            const aContexts = await oListBinding.requestContexts();
            const aData = aContexts.map((oCtx) => oCtx.getObject());

            if (!this._pLogsPopover) {
              this._pLogsPopover = sap.ui.core.Fragment.load({
                id: oView.getId(),
                name: "com.apollo.poconfirmation.poconfirmation.ext.fragment.Logs",
                controller: this,
              }).then((oPopover) => {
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

        onLogItemPress: async function (oEvent) {
          if (this._pLogsPopover) {
            const oPopover = await this._pLogsPopover;
            oPopover.close();
          }
          const oItem = oEvent.getSource();
          const oBindingContext = oItem.getBindingContext("logs");
          const sID = oBindingContext.getProperty("ID");
          const PurchasingDocument =
            oBindingContext.getProperty("PurchasingDocument");

          const oTargetParameters = {
            POHeadersKey: PurchasingDocument,
            to_reportsKey: sID,
          };

          this.getExtensionAPI().routing.navigateToRoute(
            "POHeaders_to_reportsObjectPage",
            oTargetParameters,
          );
        },
      },
    );
  },
);
