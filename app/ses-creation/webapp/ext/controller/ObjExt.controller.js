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
      "com.apollo.sescreation.sescreation.ext.controller.ObjExt",
      {
        override: {
          onInit: function () {
            var oModel = this.base.getExtensionAPI().getModel();
          },

          routing: {
            onAfterBinding: function (oBindingContext) {
              if (!oBindingContext) {
                return;
              }
              this.oExtensionAPI = this.base.getExtensionAPI();
              this.oModel = this.oExtensionAPI.getModel();
              this.oView = this.base.getView();
              this.sPath = decodeURIComponent(oBindingContext.getPath());
              this.sSESID = this.sPath
                .match(/\(([^)]+)\)/)?.[1]
                .replace(/['"]/g, "");

              this.oAttachmentsModel = new JSONModel({
                attachments: [],
              });

              this.oLogsModel = new JSONModel({
                logs: [],
              });

              this.oItemsModel = new JSONModel({
                plannedItems: [],
                unPlannedItems: [],
              });

              this.oSelectedItemsModel = new JSONModel({
                plannedSelectedItems: [],
                unPlannedSelectedItems: [],
              });

              this.oView.setModel(this.oAttachmentsModel, "DocumentsModel");
              this.oView.setModel(this.oLogsModel, "LogsModel");
              this.oView.setModel(this.oItemsModel, "ItemsModel");
              this.oView.setModel(
                this.oSelectedItemsModel,
                "SelectedItemsModel",
              );

              // this.fecthHeaderData();
              this.loadSESItems();
              this.loadSESLogs();
            },
          },
        },

        fecthHeaderData: async function () {
          let oHeaderData = await this.oView
            .getBindingContext()
            .requestObject();
          this.oHeader = oHeaderData;
        },

        loadSESItems: async function () {
          try {
            const oListBinding = this.oModel.bindList(
              this.sPath + "/to_sesitem",
            );
            const aContexts = await oListBinding.requestContexts(0, 100);
            const oUnplannedSection = this.getView().byId(
              "SESHeadersObjectPage--fe::CustomSection::SESUnplannedItems",
            );

            const aPlannedItems = [];
            const aUnPlannedItems = [];

            for (const oContext of aContexts) {
              const oStep = oContext.getObject();

              // const oItem = {
              // 	...oStep,
              // 	ServicePeriodStartDate: null,
              // 	ServicePeriodEndDate: null,
              // 	QuantityRequestedForApproval: 0,
              // 	isEnabled: false
              // };

              if (oStep.PerformancePeriodStartDate) {
                oStep.PerformancePeriodStartDate = new Date(
                  oStep.PerformancePeriodStartDate,
                );
              }
              if (oStep.PerformancePeriodEndDate) {
                oStep.PerformancePeriodEndDate = new Date(
                  oStep.PerformancePeriodEndDate,
                );
              }

              if (oStep.ServiceType === "Planned") {
                aPlannedItems.push(oStep);
              } else if (oStep.ServiceType === "Unplanned") {
                aUnPlannedItems.push(oStep);
              }
            }

            const bHasUnplanned = aUnPlannedItems.length > 0;
            // const bHasPlanned = aPlannedItems.length > 0;

            if (oUnplannedSection) {
              oUnplannedSection.setVisible(bHasUnplanned);
            }

            console.log(aPlannedItems);

            this.oItemsModel.setData({
              plannedItems: aPlannedItems,
              unPlannedItems: aUnPlannedItems,
            });
          } catch (oError) {
            console.error("Failed to load workflow data:", oError);
            MessageBox.error("Failed to load workflow: " + oError.message);
          }
        },

        loadSESLogs: async function () {
          try {
            const oListBinding = this.oModel.bindList(
              "/SESCreationLogs",
              undefined,
              null,
              [
                new Filter(
                  "PurchasingDocument",
                  FilterOperator.EQ,
                  this.sSESID,
                ),
              ],
            );

            const aContexts = await oListBinding.requestContexts(0, 100);

            const aLogs = aContexts.map((oContext) => {
              const oData = oContext.getObject();
              return oData;
            });

            this.oLogsModel.setProperty("/SESCreationLogs", aLogs);
          } catch (oError) {
            console.log("Error reading logs:", oError);
            this.oLogsModel.setProperty("/SESCreationLogs", []);
          }
        },

        onCreateSES: async function () {
          try {
            this.oView.setBusy(true);

            const oHeader = await this._prepareHeaderData();
            const aItems = this._prepareItemsData();
            const aFiles =
              this.oAttachmentsModel.getProperty("/attachments") || [];
            // const oCommentTextAreaID = this.oView.createId(
            //   "fe::CustomSubSection::SESComments--idCommentTextArea",
            // );
            // const oCommentTextArea = this.getView().byId(oCommentTextAreaID);
            // const sComment = oCommentTextArea
            //   ? oCommentTextArea.getValue()
            //   : "Default-Comment";
            const sComment = "Default-Comment";
            const oModel = this.oModel;
            const sServiceURL = oModel.getServiceUrl();

            // Validate everything in one go
            if (!this._validateSESData(oHeader, aItems, aFiles, sComment)) {
              this.oView.setBusy(false);
              return;
            }

            let createSESURL = `${sServiceURL}createSES`;

            // STEP 1: Create the SES Header and Items
            const oResponse = await fetch(createSESURL, {
              method: "POST",
              headers: {
                "Content-Type": "application/json",
                "X-CSRF-Token": oModel.getHttpHeaders()["X-CSRF-Token"],
              },
              body: JSON.stringify({
                header: oHeader,
                items: aItems,
                // comment: sComment,
              }),
            });

            if (!oResponse.ok) {
              throw new Error(`Request failed: ${oResponse.status}`);
            }

            const oData = await oResponse.json();
            console.log("[SES] Response:", oData);
            const sNewParentID = oData.createdID;

            // STEP 2: Stream Attachments separately using Axios
            if (aFiles.length > 0) {
              await this._streamAttachments(sNewParentID, aFiles);
            }

            this.oView.setBusy(false);
            // --- SUCCESS HANDLING ---
            MessageBox.success(oData.message || "SES created successfully", {
              actions: [MessageBox.Action.OK],
              onClose: function (sAction) {
                if (sAction === MessageBox.Action.OK) {
                  // 1. Reset all local JSON Models
                  this._resetFormFields();

                  // 2. Clear UI-specific controls (TextArea)
                  // if (oCommentTextArea) {
                  //   oCommentTextArea.setValue("");
                  // }

                  // 3. Navigate back to the list report
                  this.base.routing.navigateToRoute("SESHeadersList");
                }
              }.bind(this),
            });
          } catch (error) {
            this.oView.setBusy(false);
            MessageBox.error("Process failed: " + error.message);
          }
        },

        _streamAttachments: async function (sParentID, aFiles) {
          const sServiceUrl = this.oModel.getServiceUrl();

          for (const oFileObj of aFiles) {
            // 1. Create Metadata record first
            const oBindList = this.oModel.bindList("/SESAttachments");
            const oContext = oBindList.create({
              applicationPrimaryKey: sParentID,
              filename: oFileObj.fileName,
              mimeType: oFileObj.mimeType,
              application: "SES",
              status: "pending",
            });
            await oContext.created();
            const sAttachID = oContext.getProperty("ID");

            // 2. Stream Binary content via Axios PUT
            // This avoids the 415 error because it sends RAW binary, not multipart
            const sUrl = `${sServiceUrl}SESAttachments(${sAttachID})/content`;

            await axios.put(sUrl, oFileObj.content, {
              // Send raw oFileObj.content
              headers: {
                "Content-Type": oFileObj.mimeType,
                "X-CSRF-Token": this.oModel.getHttpHeaders()["X-CSRF-Token"],
              },
              onUploadProgress: (progressEvent) => {
                const percent = Math.round(
                  (progressEvent.loaded * 100) / progressEvent.total,
                );
                oFileObj.status = `Uploading ${percent}%`;
                this.oAttachmentsModel.refresh(true);
              },
            });

            oFileObj.status = "uploaded";
            this.oAttachmentsModel.refresh(true);
          }
        },

        _resetFormFields: function () {
          // Reset Items Model
          if (this.oItemsModel) {
            this.oItemsModel.setProperty("/plannedItems", []);
            this.oItemsModel.setProperty("/TotalServiceEntrySheetValue", 0);
          }

          // Reset Attachments Model
          if (this.oAttachmentsModel) {
            this.oAttachmentsModel.setProperty("/attachments", []);
          }

          // Reset Selected Items Model
          if (this.oSelectedItemsModel) {
            this.oSelectedItemsModel.setProperty("/plannedSelectedItems", []);
          }
        },

        _validateSESData: function (
          oHeader,
          aItems,
          aAttachments,
          sComment = "",
        ) {
          // 1. Items Selection Validation
          if (!aItems || aItems.length === 0) {
            MessageBox.error(
              "Please select at least one item to include in the Service Entry Sheet.",
            );
            return false;
          }

          // 2. Attachments Validation
          if (!aAttachments || aAttachments.length === 0) {
            MessageBox.error(
              "Please attach at least one document in the Service Entry Sheet.",
            );
            return false;
          }

          // 3. Comment Validation
          // if (!sComment || sComment.trim().length === 0) {
          //   MessageBox.error(
          //     "Please enter a comment before creating the Service Entry Sheet.",
          //   );
          //   return false;
          // }

          // 4. Individual Item Validation
          for (const oItem of aItems) {
            const sItemLabel = `Item ${oItem.PurchasingDocumentItem}`;
            const fCurrent = parseFloat(oItem.CurrentQuantity);
            const fRemaining = parseFloat(oItem.RemainingQty);

            if (isNaN(fCurrent) || fCurrent <= 0) {
              MessageBox.error(
                `${sItemLabel}: Current Quantity must be a positive number.`,
              );
              return false;
            }

            if (fCurrent > fRemaining) {
              MessageBox.error(
                `${sItemLabel}: Current Quantity (${fCurrent}) cannot exceed Remaining Quantity (${fRemaining}).`,
              );
              return false;
            }

            if (!oItem.ServicePeriodStartDate || !oItem.ServicePeriodEndDate) {
              MessageBox.error(
                `${sItemLabel}: Please provide both Start and End dates for the service period.`,
              );
              return false;
            }

            // Bonus: Logic check for dates
            if (
              new Date(oItem.ServicePeriodStartDate) >
              new Date(oItem.ServicePeriodEndDate)
            ) {
              MessageBox.error(
                `${sItemLabel}: Start Date cannot be later than End Date.`,
              );
              return false;
            }
          }

          return true; // Everything is perfect
        },

        _prepareHeaderData: async function () {
          const oModel = this.oModel;
          const requiredFields = [
            "PurchasingDocument",
            "PurchasingDocumentCategory",
            "PurchasingDocumentType",
            "POType",
            "TotalOrderQty",
            "TotalServicedQty",
            "CompanyCode",
            "CompanyCodeName",
            "Country",
            "TaxReturnCountry",
            "BuyerEmail",
            "Supplier",
            "SupplierFullName",
            "SupplierAccountGroup",
            "EmailAddress",
            "PurchasingOrganization",
            "PurchasingGroup",
            "DocumentCurrency",
            "PODate",
            "Language",
            "ValidityStartDate",
            "ValidityEndDate",
            "Incoterm",
            "IncotermText",
            "PurchasingProcessingStatus",
          ].join(",");

          const oHiddenBinding = oModel.bindContext(this.sPath, null, {
            $select: requiredFields,
          });

          try {
            const oData = await oHiddenBinding.requestObject();

            // Remove @odata.context and any other metadata fields
            Object.keys(oData).forEach((key) => {
              if (key.startsWith("@")) {
                delete oData[key];
              }
            });

            return oData;
          } catch (oError) {
            console.error("Failed to fetch full header:", oError);
            return null;
          }
        },

        _prepareItemsData: function (params) {
          const oItemsModel = this.oItemsModel;
          const oSelectedItemsModel = this.oSelectedItemsModel;

          const aSelectedPlannedItems =
            oSelectedItemsModel.getProperty("/plannedSelectedItems") || [];
          const aSelectedUnPlannedItems =
            oSelectedItemsModel.getProperty("/unPlannedSelectedItems") || [];

          const aPlannedItems = oItemsModel.getProperty("/plannedItems") || [];
          const aUnPlannedItems =
            oItemsModel.getProperty("/unPlannedItems") || [];

          const itemspayload = aSelectedPlannedItems.map((oItem) => {
            const oCleanItem = {};

            // 1. Group fields by their data type
            const aTextProps = [
              "PurchasingDocument",
              "PurchasingDocumentItem",
              "PurchasingDocumentCategory",
              "PurchasingDocumentDeletionCode",
              "Material",
              "MaterialName",
              "CompanyCode",
              "Plant",
              "ServiceType",
              "Status",
              "StorageLocation",
              "MaterialGroup",
              "OrderQuantityUnit",
              "DocumentCurrency",
              "ProductType",
              "MaterialType",
              "IncotermsClassification",
              "SupplierConfirmationControlKey",
              "BaseUnit",
              "PurchasingDocumentItemCategory",
              "OrderPriceUnit",
              "AccountAssignmentCategory",
              "StockType",
              "TaxCode",
              "CostCenter",
              "GLAccount",
            ];
            const aDecimalProps = [
              "ServicedQty",
              "RemainingQty",
              "OverallLimitAmount",
              "NetAmount",
              "OrderQuantity",
              "ConfirmedQty",
              "NetPriceAmount",
              "TargetAmount",
            ];

            // 2. Process Text (Strings)
            aTextProps.forEach(
              (sProp) => (oCleanItem[sProp] = String(oItem[sProp] || "")),
            );

            // 3. Process Decimals (to 3 decimal places)
            aDecimalProps.forEach(
              (sProp) =>
                (oCleanItem[sProp] = parseFloat(oItem[sProp] || 0).toFixed(3)),
            );

            // 4. Handle Unique Formats & CamelCase Mappings
            oCleanItem.NetPriceQuantity = parseFloat(
              oItem.NetPriceQuantity || 0,
            ).toFixed(0);
            oCleanItem.IsOrderAcknRqd = !!oItem.IsOrderAcknRqd;
            oCleanItem.ServicePeriodStartDate = this._formatToEdmDate(
              oItem.ServicePeriodStartDate,
            );
            oCleanItem.ServicePeriodEndDate = this._formatToEdmDate(
              oItem.ServicePeriodEndDate,
            );
            oCleanItem.PerformancePeriodStartDate = this._formatToEdmDate(
              oItem.PerformancePeriodStartDate,
            );
            oCleanItem.PerformancePeriodEndDate = this._formatToEdmDate(
              oItem.PerformancePeriodEndDate,
            );

            // Map UI names to Backend names for Integers
            oCleanItem.QuantityRequestedForApproval = parseInt(
              oItem.qtyRequestedForApproval || 0,
              10,
            );
            oCleanItem.CurrentQuantity = parseInt(
              oItem.CurrentQuantity || 0,
              10,
            );

            return oCleanItem;
          });

          return itemspayload;
        },

        _formatToEdmDate: function (vDate) {
          if (!vDate) return null;

          // If it's already a string, extract date part
          if (typeof vDate === "string") {
            return vDate.split("T")[0];
          }

          // For Date objects or UI5 dates
          try {
            const dateObj = vDate instanceof Date ? vDate : new Date(vDate);

            if (isNaN(dateObj.getTime())) {
              return null;
            }

            // Use en-CA locale which gives YYYY-MM-DD format
            return dateObj.toLocaleDateString("en-CA");
          } catch (error) {
            console.error("Error formatting date:", error, vDate);
            return null;
          }
        },

        onPressCancel: function (params) {
          this.base.routing.navigateToRoute("SESHeadersList");
        },
      },
    );
  },
);

// onCreateSES: async function () {
//   try {
//     this.oView.setBusy(true);

//     const aAttachments =
//       this.oAttachmentsModel.getProperty("/attachments") || [];
//     const oHeader = await this._prepareHeaderData();
//     const aItems = this._prepareItemsData();
//     const oCommentTextAreaID = this.oView.createId(
//       "fe::CustomSubSection::SESComments--idCommentTextArea",
//     );
//     const oCommentTextArea = this.getView().byId(oCommentTextAreaID);
//     const sComment = oCommentTextArea
//       ? oCommentTextArea.getValue()
//       : "Default-Comment";

//     // Validate everything in one go
//     if (
//       !this._validateSESData(oHeader, aItems, aAttachments, sComment)
//     ) {
//       this.oView.setBusy(false);
//       return;
//     }

//     // Convert files to blob URLs (streams)
//     const aAttachmentData = aAttachments.map((oFile) => ({
//       filename: oFile.fileName,
//       mimeType: oFile.mimeType || "application/octet-stream",
//       application: "SES",
//       content: URL.createObjectURL(oFile.content), // Create blob URL
//     }));

//     console.log("[SES] Calling createSES with blob streams");

//     const oModel = this.oModel;
//     const sServiceURL = oModel.getServiceUrl();

//     const oResponse = await fetch(`${sServiceURL}createSES`, {
//       method: "POST",
//       headers: {
//         "Content-Type": "application/json",
//       },
//       body: JSON.stringify({
//         header: oHeader,
//         items: aItems,
//         attachments: aAttachmentData,
//         comment: sComment,
//       }),
//     });

//     if (!oResponse.ok) {
//       throw new Error(`Request failed: ${oResponse.status}`);
//     }

//     const oData = await oResponse.json();
//     console.log("[SES] Response:", oData);

//     // Clean up blob URLs
//     aAttachmentData.forEach((att) =>
//       URL.revokeObjectURL(att.contentUrl),
//     );

//     this.oView.setBusy(false);

//     // --- SUCCESS HANDLING ---
//     MessageBox.success(oData.message || "SES created successfully", {
//       actions: [MessageBox.Action.OK],
//       onClose: function (sAction) {
//         if (sAction === MessageBox.Action.OK) {
//           // 1. Reset all local JSON Models
//           this._resetFormFields();

//           // 2. Clear UI-specific controls (TextArea)
//           if (oCommentTextArea) {
//             oCommentTextArea.setValue("");
//           }

//           // 3. Navigate back to the list report
//           this.base.routing.navigateToRoute("SESHeadersList");
//         }
//       }.bind(this),
//     });
//   } catch (error) {
//     this.oView.setBusy(false);
//     console.error("Error:", error);
//     MessageBox.error("Error: " + error.message);
//   }
// },

// _streamAttachments: async function (sParentID, aFiles) {
//   const sUrl = `${this.oModel.getServiceUrl()}uploadFile`;
//   // const sCsrfToken = this.oModel.getHttpHeaders()["X-CSRF-Token"];

//   for (const oFileObj of aFiles) {
//     // We use FormData to avoid Base64 encoding.
//     // This sends the raw binary stream.
//     const formData = new FormData();
//     formData.append("content", oFileObj.content); // Raw File Object
//     formData.append("filename", oFileObj.fileName);
//     formData.append("mimeType", oFileObj.mimeType);
//     formData.append("parentID", sParentID);

//     await axios.post(sUrl, formData, {
//       headers: {
//         // "X-CSRF-Token": sCsrfToken,
//         "Content-Type": "multipart/form-data",
//       },
//       onUploadProgress: (progressEvent) => {
//         const percent = Math.round(
//           (progressEvent.loaded * 100) / progressEvent.total,
//         );
//         oFileObj.status = `Uploading ${percent}%`;
//         this.oAttachmentsModel.refresh(true);
//       },
//     });

//     oFileObj.status = "uploaded";
//     this.oAttachmentsModel.refresh(true);
//   }
// },
