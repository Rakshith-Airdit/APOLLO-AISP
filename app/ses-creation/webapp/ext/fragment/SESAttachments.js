sap.ui.define([
    "sap/ui/core/Fragment",
    "sap/ui/model/json/JSONModel",
    "sap/m/MessageToast",
    "sap/m/MessageBox",
    "sap/ui/model/Filter",
    "sap/ui/model/FilterOperator",
    "sap/m/plugins/UploadSetwithTable"
], function (Fragment, JSONModel, MessageToast, MessageBox, Filter, FilterOperator, UploadSetwithTable) {
    "use strict";

    return {
        // Store the plugin instance when it's activated
        oUploadPluginInstance: null,


        // Helper method to get model
        getModel: function (sModelName) {
            const oControl = this.byId("table-uploadSet");
            return oControl ? oControl.getModel(sModelName) : null;
        },

        // CRITICAL: This event is fired when the plugin is initialized
        onPluginActivated: function (oEvent) {
            this.oUploadPluginInstance = oEvent.getParameter("oPlugin");
            console.log("Upload plugin activated:", this.oUploadPluginInstance);
        },

        // Open file preview using the plugin
        onOpenPreview: function (oEvent) {
            const oSource = oEvent.getSource();
            const oBindingContext = oSource.getBindingContext("DocumentsModel");

            if (!oBindingContext) {
                MessageToast.show("No document context found");
                return;
            }

            if (!this.oUploadPluginInstance) {
                MessageToast.show("Upload plugin not initialized. Please wait and try again.");
                return;
            }

            try {
                // Simply pass the binding context to the plugin
                this.oUploadPluginInstance.openFilePreview(oBindingContext);
            } catch (error) {
                console.error("Error opening preview:", error);
                MessageBox.error("Failed to open preview: " + error.message);
            }
        },

        onDownloadFiles: function (oEvent) {
            const oContexts = this.byId("table-uploadSet").getSelectedContexts();
            if (oContexts && oContexts.length) {
                oContexts.forEach((oContext) => this.oUploadPluginInstance.download(oContext, true));
            }
        },

        // Called before upload starts
        onBeforeUploadStarts: function (oEvent) {
            const oItem = oEvent.getParameter("item");
            const oFile = oItem.getFileObject();

            console.log("Upload starting:", oFile.name);

            // Validate file size
            const maxSize = 10 * 1024 * 1024; // 10MB
            if (oFile.size > maxSize) {
                MessageBox.error("File size exceeds 10MB limit");
                oEvent.preventDefault();
                return;
            }
        },

        // Called when upload is completed
        onUploadCompleted: function (oEvent) {
            const oItem = oEvent.getParameter("item");
            const oFile = oItem.getFileObject(); // The raw File object

            const oTable = this.byId("table-uploadSet");
            const oDocumentsModel = oTable.getModel("DocumentsModel");
            const aAttachments = oDocumentsModel.getProperty("/attachments") || [];

            // Create a reader to turn the file into a Base64 string
            const oReader = new FileReader();

            oReader.onload = (e) => {
                const sBase64Data = e.target.result; // This is the actual data

                const oNewAttachment = {
                    fileName: oFile.name,
                    mimeType: oFile.type || "application/octet-stream",
                    size: oFile.size,
                    // Instead of blob, we use the Base64 string directly
                    url: sBase64Data,
                    content: oFile
                };

                aAttachments.push(oNewAttachment);
                oDocumentsModel.setProperty("/attachments", aAttachments);
                oDocumentsModel.refresh(true);

                MessageToast.show("File processed for preview.");
            };

            oReader.onerror = (err) => {
                console.error("FileReader Error: ", err);
            };

            // This starts the conversion
            oReader.readAsDataURL(oFile);
        },
        
        // Delete file handler
        onDeleteFile: function (oEvent) {
            const oButton = oEvent.getSource();
            const oBindingContext = oButton.getBindingContext("DocumentsModel");

            if (!oBindingContext) {
                return;
            }

            const oAttachment = oBindingContext.getObject();
            const sPath = oBindingContext.getPath();
            const iIndex = parseInt(sPath.split("/").pop());

            const that = this; // Store reference for use in callback

            MessageBox.confirm(`Are you sure you want to delete "${oAttachment.fileName}"?`, {
                onClose: function (sAction) {
                    if (sAction === MessageBox.Action.OK) {
                        const oTable = that.byId("table-uploadSet");
                        const oDocumentsModel = oTable.getModel("DocumentsModel");
                        const aAttachments = oDocumentsModel.getProperty("/attachments");

                        // Revoke blob URL to free memory
                        if (oAttachment.url && oAttachment.url.startsWith("blob:")) {
                            URL.revokeObjectURL(oAttachment.url);
                        }

                        aAttachments.splice(iIndex, 1);
                        oDocumentsModel.setProperty("/attachments", aAttachments);

                        MessageToast.show("File deleted successfully");
                    }
                }
            });
        },

        // Search handler
        onSearch: function (oEvent) {
            const sQuery = oEvent.getParameter("newValue");
            const oTable = this.byId("table-uploadSet");
            const oBinding = oTable.getBinding("items");

            if (!oBinding) return;

            const aFilters = [];
            if (sQuery && sQuery.length > 0) {
                aFilters.push(new Filter({
                    filters: [
                        new Filter("fileName", FilterOperator.Contains, sQuery),
                        new Filter("mimeType", FilterOperator.Contains, sQuery)
                    ],
                    and: false
                }));
            }

            oBinding.filter(aFilters);
        },

        // Selection change handler
        onSelectionChange: function (oEvent) {
            const oTable = oEvent.getSource();
            const aSelectedItems = oTable.getSelectedItems();

            console.log(`Selected ${aSelectedItems.length} items`);
        },

        // Get icon based on MIME type or file extension
        getIconSrc: function (sMimeType, sFileName) {
            // Use the plugin's built-in method
            return UploadSetwithTable.getIconForFileType(sMimeType, sFileName);
        },

        // Optional: Download file handler
        onDownloadFile: function (oEvent) {
            const oSource = oEvent.getSource();
            const oBindingContext = oSource.getBindingContext("DocumentsModel");

            if (!oBindingContext || !this.oUploadPluginInstance) {
                MessageToast.show("Cannot download file");
                return;
            }

            // Use the plugin's download method
            this.oUploadPluginInstance.download(oBindingContext, true);
        },

        // Optional: Download selected files
        onDownloadSelectedFiles: function () {
            const oTable = this.byId("table-uploadSet");
            const aSelectedContexts = oTable.getSelectedContexts("DocumentsModel");

            if (!aSelectedContexts || aSelectedContexts.length === 0) {
                MessageToast.show("Please select files to download");
                return;
            }

            if (!this.oUploadPluginInstance) {
                MessageToast.show("Upload plugin not initialized");
                return;
            }

            const that = this;
            // Download each selected file
            aSelectedContexts.forEach(function (oContext) {
                that.oUploadPluginInstance.download(oContext, true);
            });

            MessageToast.show(`Downloading ${aSelectedContexts.length} file(s)`);
        }
    };
});