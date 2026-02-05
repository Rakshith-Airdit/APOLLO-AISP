sap.ui.define(
  [
    "sap/m/plugins/UploadSetwithTable",
    "sap/m/MessageToast",
    "sap/m/MessageBox",
    "sap/ui/model/Filter",
    "sap/ui/model/FilterOperator",
  ],
  function (
    UploadSetwithTable,
    MessageToast,
    MessageBox,
    Filter,
    FilterOperator,
  ) {
    "use strict";

    // ============================================================
    // Helpers
    // ============================================================
    const _isDatabaseAttachment = function (oAttachment) {
      return (
        oAttachment &&
        oAttachment.ID &&
        !String(oAttachment.ID).startsWith("temp_")
      );
    };

    // Get the OData service base URL from the V4 model
    const _getServiceUrl = function (oModel) {
      let sUrl = oModel.getServiceUrl();
      // Remove trailing slash if present for clean concatenation
      return sUrl.endsWith("/") ? sUrl.slice(0, -1) : sUrl;
    };

    return {
      oUploadPluginInstance: null,

      // ============================================================
      // Plugin activated — store reference
      // ============================================================
      onPluginActivated: function (oEvent) {
        this.oUploadPluginInstance = oEvent.getParameter("oPlugin");
      },

      // ============================================================
      // 1. Before Upload Starts
      //    - Prevent the default plugin upload (we handle it manually)
      //    - Step 1: POST a new entity to CAP to get a real DB ID
      //    - Step 2: PUT the file content to that entity's /content endpoint
      //    - Step 3: Refresh the local model so signed URLs appear
      // ============================================================
      onBeforeUploadStarts: async function (oEvent) {
        oEvent.preventDefault();

        const oItem = oEvent.getParameter("item");
        const oFile = oItem.getFileObject();
        const oTable = oEvent.getSource().getParent();
        const oAttachmentsModel = oTable.getModel("AttachmentsModel");
        const oMainModel = oTable.getModel(); // OData V4 model
        const sServiceUrl = _getServiceUrl(oMainModel);

        // Get the applicationPrimaryKey — adjust this to match how you
        // identify which record these attachments belong to
        const sAppKey = this._applicationPrimaryKey || "";

        // --------------------------------------------------------
        // Add a pending entry to the table immediately so the user
        // sees feedback right away
        // --------------------------------------------------------
        const aAttachments =
          oAttachmentsModel.getProperty("/attachments") || [];
        const sTempId = `temp_${Date.now()}`;

        aAttachments.push({
          ID: sTempId,
          filename: oFile.name,
          mimeType: oFile.type || "application/octet-stream",
          size: oFile.size,
          status: "Uploading...",
          url: "",
          fileObject: oFile,
        });
        oAttachmentsModel.setProperty("/attachments", aAttachments);
        oAttachmentsModel.refresh(true);

        try {
          // --------------------------------------------------------
          // STEP 1: POST — create the entity in CAP (no content yet)
          // --------------------------------------------------------
          const oPostResponse = await fetch(`${sServiceUrl}/SESAttachments`, {
            method: "POST",
            headers: {
              "Content-Type": "application/json",
              "X-CSRF-Token":
                oMainModel.getHttpHeaders()?.["X-CSRF-Token"] || "",
            },
            body: JSON.stringify({
              application: sAppKey, // Adjust to your use case
              filename: oFile.name,
              mimeType: oFile.type || "application/octet-stream",
              status: "pending",
            }),
          });

          if (!oPostResponse.ok) {
            throw new Error(
              "Failed to create attachment record: " +
                (await oPostResponse.text()),
            );
          }

          const oCreatedEntity = await oPostResponse.json();
          const sEntityId = oCreatedEntity.ID;

          // --------------------------------------------------------
          // STEP 2: PUT — upload the actual file content to /content
          // --------------------------------------------------------
          const oPutResponse = await fetch(
            `${sServiceUrl}/SESAttachments('${sEntityId}')/content`,
            {
              method: "PUT",
              headers: {
                "Content-Type": oFile.type || "application/octet-stream",
                "Content-Disposition": `attachment; filename="${oFile.name}"`,
                "X-CSRF-Token":
                  oMainModel.getHttpHeaders()?.["X-CSRF-Token"] || "",
              },
              body: oFile, // Raw File object — streams natively
            },
          );

          if (!oPutResponse.ok) {
            throw new Error(
              "Failed to upload file content: " + (await oPutResponse.text()),
            );
          }

          // --------------------------------------------------------
          // STEP 3: Refresh — replace the temp entry with real data
          //         The after READ hook on the backend will return
          //         the signed S3 URL in the 'url' field
          // --------------------------------------------------------
          const oGetResponse = await fetch(
            `${sServiceUrl}/SESAttachments('${sEntityId}')`,
            {
              headers: {
                "X-CSRF-Token":
                  oMainModel.getHttpHeaders()?.["X-CSRF-Token"] || "",
              },
            },
          );

          const oUpdatedEntity = await oGetResponse.json();

          // Replace the temp entry with the real entity from the server
          const aCurrentAttachments =
            oAttachmentsModel.getProperty("/attachments") || [];
          const iTempIndex = aCurrentAttachments.findIndex(
            (a) => a.ID === sTempId,
          );

          if (iTempIndex !== -1) {
            aCurrentAttachments[iTempIndex] = {
              ID: oUpdatedEntity.ID,
              filename: oUpdatedEntity.filename,
              mimeType: oUpdatedEntity.mimeType,
              size: oFile.size, // Server doesn't store size, keep from local file
              status: oUpdatedEntity.status,
              url: oUpdatedEntity.url, // This is the signed S3 URL from after READ
            };
          }

          oAttachmentsModel.setProperty("/attachments", aCurrentAttachments);
          oAttachmentsModel.refresh(true);

          MessageToast.show(`"${oFile.name}" uploaded successfully`);
        } catch (err) {
          console.error("Upload failed:", err);

          // Remove the temp entry on failure
          const aCurrentAttachments =
            oAttachmentsModel.getProperty("/attachments") || [];
          const iTempIndex = aCurrentAttachments.findIndex(
            (a) => a.ID === sTempId,
          );
          if (iTempIndex !== -1) {
            aCurrentAttachments.splice(iTempIndex, 1);
            oAttachmentsModel.setProperty("/attachments", aCurrentAttachments);
            oAttachmentsModel.refresh(true);
          }

          MessageBox.error("Upload failed: " + err.message);
        }
      },

      // ============================================================
      // 2. Upload Completed — not used anymore since we handle
      //    everything in onBeforeUploadStarts, but kept as a no-op
      //    in case the plugin fires it anyway
      // ============================================================
      onUploadCompleted: function () {
        // Handled in onBeforeUploadStarts already
      },

      // ============================================================
      // 3. Preview — open the file using the signed S3 URL
      // ============================================================
      onOpenPreview: function (oEvent) {
        const oSource = oEvent.getSource();
        const oContext = oSource.getBindingContext("AttachmentsModel");
        const oItem = oContext.getObject();

        if (!oItem) return;

        if (_isDatabaseAttachment(oItem) && oItem.url) {
          // Uploaded file — open signed S3 URL directly in a new tab
          // Works for images, PDFs, and triggers download for xlsx/docx
          // because ContentDisposition is set correctly on the S3 object
          window.open(oItem.url, "_blank");
        } else if (oItem.fileObject) {
          // Not yet uploaded (temp entry) — preview from local Blob
          const sBlobUrl = URL.createObjectURL(oItem.fileObject);
          window.open(sBlobUrl, "_blank");
        } else {
          MessageToast.show("No preview available");
        }
      },

      // ============================================================
      // 4. Delete
      // ============================================================
      onDeleteFile: function (oEvent) {
        const oButton = oEvent.getSource();
        const oContext = oButton.getBindingContext("AttachmentsModel");
        const oItem = oContext.getObject();
        const oAttachmentsModel = oButton.getModel("AttachmentsModel");
        const oMainModel = oButton.getModel();
        const sServiceUrl = _getServiceUrl(oMainModel);

        MessageBox.confirm(
          `Are you sure you want to delete "${oItem.filename}"?`,
          {
            onClose: async (sAction) => {
              if (sAction !== MessageBox.Action.OK) return;

              try {
                if (_isDatabaseAttachment(oItem)) {
                  // DELETE the entity via OData — CAP backend should also
                  // delete the S3 object (add a before DELETE handler on backend)
                  const oDeleteResponse = await fetch(
                    `${sServiceUrl}/SESAttachments('${oItem.ID}')`,
                    {
                      method: "DELETE",
                      headers: {
                        "X-CSRF-Token":
                          oMainModel.getHttpHeaders()?.["X-CSRF-Token"] || "",
                      },
                    },
                  );

                  if (!oDeleteResponse.ok) {
                    throw new Error(
                      "Delete failed: " + (await oDeleteResponse.text()),
                    );
                  }
                }

                // Remove from local model
                const aFiles = oAttachmentsModel.getProperty("/attachments");
                const sPath = oContext.getPath();
                const iIndex = parseInt(sPath.split("/").pop());

                aFiles.splice(iIndex, 1);
                oAttachmentsModel.setProperty("/attachments", aFiles);
                oAttachmentsModel.refresh(true);

                MessageToast.show("File deleted successfully");
              } catch (err) {
                MessageBox.error("Deletion failed: " + err.message);
              }
            },
          },
        );
      },

      // ============================================================
      // 5. Search
      // ============================================================
      onSearch: function (oEvent) {
        const sValue = oEvent.getParameter("value");
        const oAttachmentsModel = oEvent
          .getSource()
          .getModel("AttachmentsModel");
        const aAll = oAttachmentsModel.getProperty("/attachmentsAll") || [];
        const aAttachments =
          oAttachmentsModel.getProperty("/attachments") || [];

        // On first search, store the full list as backup
        if (aAll.length === 0) {
          oAttachmentsModel.setProperty("/attachmentsAll", [...aAttachments]);
        }

        const aSource =
          oAttachmentsModel.getProperty("/attachmentsAll") || aAttachments;

        if (sValue) {
          const sLower = sValue.toLowerCase();
          const aFiltered = aSource.filter(
            (item) =>
              (item.filename && item.filename.toLowerCase().includes(sLower)) ||
              (item.mimeType && item.mimeType.toLowerCase().includes(sLower)),
          );
          oAttachmentsModel.setProperty("/attachments", aFiltered);
        } else {
          // Clear search — restore full list
          oAttachmentsModel.setProperty("/attachments", aSource);
        }
        oAttachmentsModel.refresh(true);
      },

      // ============================================================
      // 6. Icon helper
      // ============================================================
      getIconSrc: function (mediaType, fileName) {
        return UploadSetwithTable.getIconForFileType(mediaType, fileName);
      },
    };
  },
);
