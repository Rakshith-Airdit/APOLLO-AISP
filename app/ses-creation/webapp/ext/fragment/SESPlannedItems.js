sap.ui.define(
  [
    "sap/m/p13n/Engine",
    "sap/m/p13n/SelectionController",
    "sap/m/p13n/SortController",
    "sap/m/p13n/MetadataHelper",
    "sap/ui/model/Sorter",
    "sap/ui/model/Filter",
    "sap/ui/model/FilterOperator",
    "sap/m/MessageToast",
    "sap/ui/export/Spreadsheet",
    "sap/ui/core/library",
  ],
  function (
    Engine,
    SelectionController,
    SortController,
    MetadataHelper,
    Sorter,
    Filter,
    FilterOperator,
    MessageToast,
    Spreadsheet,
    CoreLibrary,
  ) {
    "use strict";

    const SESPlannedItems = {
      _bEngineRegistered: false,

      _registerP13n: function (oTable) {
        if (this._bEngineRegistered) return;

        // UPDATED: Sync this with your new app:p13nKey attributes
        this.oMetadataHelper = new MetadataHelper([
          {
            key: "item_no",
            label: "Item Number",
            path: "PurchasingDocumentItem",
          },
          {
            key: "service_name",
            label: "Service Name",
            path: "ServiceDescription",
          },
          { key: "ord_qty", label: "Ordered Quantity", path: "OrderQuantity" },
          {
            key: "confrmd_qty",
            label: "Confirmed Quantity",
            path: "ConfirmedQty",
          },
          { key: "serv_qty", label: "Serviced Quantity", path: "ServicedQty" },
          { key: "uom", label: "Unit of Measure", path: "BaseUnit" },
          { key: "unit_price", label: "Unit Price", path: "NetPriceAmount" },
          {
            key: "req_qty",
            label: "Requested for Approval",
            path: "qtyRequestedForApproval",
          },
          {
            key: "srv_prd",
            label: "Service Period",
            path: "servicePeriodStartDate",
          }, // ADDED
          {
            key: "cur_qty",
            label: "Current Quantity",
            path: "CurrentQuantity",
          },
          { key: "total_price", label: "Total Price", path: "TotalPrice" },
        ]);

        Engine.getInstance().register(oTable, {
          helper: this.oMetadataHelper,
          controller: {
            Columns: new SelectionController({
              targetAggregation: "columns",
              control: oTable,
            }),
            Sorter: new SortController({ control: oTable }),
          },
        });

        Engine.getInstance().attachStateChange(
          this.handleStateChange.bind(this),
        );
        this._bEngineRegistered = true;
      },

      openPersoDialog: function (oEvt) {
        const oTable = oEvt.getSource().getParent().getParent();
        SESPlannedItems._registerP13n(oTable);

        Engine.getInstance().show(oTable, ["Columns", "Sorter"], {
          contentHeight: "35rem",
          contentWidth: "32rem",
          source: oEvt.getSource(),
        });
      },

      handleStateChange: function (oEvt) {
        const oTable = oEvt.getParameter("control");
        const oState = oEvt.getParameter("state");

        if (!oState.Columns) return;

        // 1. Update Column Visibility and Order
        const aColumns = oTable.getColumns();

        // Hide all columns initially
        aColumns.forEach((oCol) => oCol.setVisible(false));

        oState.Columns.forEach((p, i) => {
          // Find column by checking the custom data "p13nKey"
          const oCol = aColumns.find((c) => {
            const aCustomData = c.getCustomData();
            const oData = aCustomData.find((d) => d.getKey() === "p13nKey");
            return oData && oData.getValue() === p.key;
          });

          if (oCol) {
            oCol.setVisible(true);
            oTable.removeColumn(oCol);
            oTable.insertColumn(oCol, i);
          }
        });

        // 2. Apply Sorters based on Path from MetadataHelper
        if (oState.Sorter) {
          const aSorters = oState.Sorter.map((s) => {
            const sPath = this.oMetadataHelper.getProperty(s.key).path;
            return new Sorter(sPath, s.descending);
          });
          oTable.getBinding("rows").sort(aSorters);
        }
      },

      onSort: function (oEvent) {
        // Handling call from both standard table event and Column Menu ActionItem
        const oSource = oEvent.getSource();
        let oTable, sKey, bDescending;

        if (
          oSource.getMetadata().getName() ===
          "sap.m.table.columnmenu.ActionItem"
        ) {
          // Triggered from Column Menu
          oTable = oSource.getParent().getParent();
          // For menu actions, you might want to open the Sorter tab in Engine.show()
          // Or handle simple toggle logic here.
          this.openPersoDialog(oEvent);
          return;
        } else {
          // Triggered from Table Column Header click
          oTable = oSource;
          sKey = oEvent.getParameter("column").data("p13nKey");
          bDescending =
            oEvent.getParameter("sortOrder") ===
            CoreLibrary.SortOrder.Descending;
        }

        SESPlannedItems._registerP13n(oTable);

        Engine.getInstance()
          .retrieveState(oTable)
          .then(function (oState) {
            oState.Sorter = [
              {
                key: sKey,
                descending: bDescending,
              },
            ];
            Engine.getInstance().applyState(oTable, oState);
          });
      },

      onExportPlannedItems: function (oEvt) {
        const oTable = oEvt.getSource().getParent().getParent();
        const aProducts = oTable
          .getModel("ItemsModel")
          .getProperty("/plannedItems");

        const aCols = [
          { label: "Item", property: "PurchasingDocumentItem", type: "string" },
          {
            label: "Service Name",
            property: "ServiceDescription",
            type: "string",
          },
          { label: "Ordered Qty", property: "OrderQuantity", type: "number" },
          { label: "Serviced Qty", property: "ServicedQty", type: "number" },
          { label: "Unit Price", property: "NetPriceAmount", type: "number" },
          { label: "Currency", property: "DocumentCurrency", type: "string" },
          { label: "Current Qty", property: "CurrentQuantity", type: "number" },
        ];

        const oSettings = {
          workbook: { columns: aCols },
          dataSource: aProducts,
          fileName: "SES_Planned_Items.xlsx",
          worker: false,
        };

        const oSheet = new Spreadsheet(oSettings);
        oSheet.export().finally(() => oSheet.destroy());
      },

      onRowSelect: function (oEvent) {
        const oTable = oEvent.getSource();
        const oSelectedModel = oTable.getModel("SelectedItemsModel");

        const aSelectedIndices = oTable.getSelectedIndices();

        // Map indices to actual data objects from the binding
        const aSelectedData = aSelectedIndices
          .map(function (iIndex) {
            const oContext = oTable.getContextByIndex(iIndex);
            return oContext ? oContext.getObject() : null;
          })
          .filter((oItem) => oItem !== null); // Remove any nulls just in case

        // Update your SelectedItemsModel
        oSelectedModel.setProperty("/plannedSelectedItems", aSelectedData);

        // Handle UI Enabling (Visual feedback for visible rows)
        const aRows = oTable.getRows();
        aRows.forEach(function (oRowControl) {
          const iRowIndex = oRowControl.getIndex();
          // Check if this specific visible row's index is in our selection list
          const bIsSelected = oTable.isIndexSelected(iRowIndex);

          const aCells = oRowControl.getCells();
          // Using indices 7 and 8 to enable or disable fields
          if (aCells[7]) aCells[7].setEnabled(bIsSelected); // Service Period
          if (aCells[8]) aCells[8].setEnabled(bIsSelected); // Current Qty
        });
      },

      onQuantityChange: function (oEvent) {
        const oInput = oEvent.getSource();
        const sValue = oEvent.getParameter("newValue");
        let fCurrentQty = parseFloat(sValue);
        const oView = this._view;

        // 1. Get row data
        const oContext = oInput.getBindingContext("ItemsModel");
        const oItemsModel = oContext.getModel();
        const oData = oContext.getObject();

        // 2. Validation Logic: Confirmed Quantity >= Serviced  + Current + In Approval
        const fOrdered = parseFloat(oData.OrderQuantity);
        const fServiced = parseFloat(oData.ServicedQty);
        const fConfirmed = parseFloat(oData.ConfirmedQty);
        const fRemaining = parseFloat(oData.RemainingQty);
        const fInApproval = parseFloat(oData.qtyRequestedForApproval || 0);

        const fTotalUtilized = fServiced + fInApproval + fCurrentQty;

        if (fCurrentQty < 0) {
          oInput.setValueState("Error");
          oInput.setValueStateText("Quantity cannot be negative");
          fCurrentQty = 0;
          return;
          // Or we can also check based on the condition
          // current quatity <= remaining quatity
        } else if (fConfirmed < fTotalUtilized) {
          oInput.setValueState("Error");
          oInput.setValueStateText(
            "Total quantity exceeds Remaining Quantity (" + fConfirmed + ")",
          );
          oInput.setValue(Math.abs(fConfirmed - fServiced - fInApproval)); // This physically changes the text in the input box
          fCurrentQty = Math.abs(fConfirmed - fServiced - fInApproval);
          return;
        } else {
          oInput.setValueState("None");
        }

        // 3. Update CurrentQuantity and NetAmount for the row
        const fUnitPrice = parseFloat(oData.NetPriceAmount) || 0;
        const fNetAmount = fCurrentQty * fUnitPrice;

        // Update the row data
        oItemsModel.setProperty(
          oContext.getPath() + "/CurrentQuantity",
          fCurrentQty,
        );
        // oItemsModel.setProperty(oContext.getPath() + "/NetAmount", fNetAmount.toFixed(2));

        // 4. Update the total footer value
        SESPlannedItems._updateTotalServiceValue(oView, oItemsModel);
      },

      _updateTotalServiceValue: function (oView, oModel) {
        const oHeaderContext = oView.getBindingContext();

        // Get all planned items
        const aPlannedItems = oModel.getProperty("/plannedItems") || [];

        // Calculate sum of all: CurrentQuantity * NetPriceAmount
        let fTotal = 0;
        aPlannedItems.forEach(function (oItem) {
          const fCurrentQty = parseFloat(oItem.CurrentQuantity) || 0;
          const fUnitPrice = parseFloat(oItem.NetPriceAmount) || 0;
          const fRowTotal = fCurrentQty * fUnitPrice;
          fTotal += fRowTotal;
        });

        // Update the total in the model
        oModel.setProperty("/TotalServiceEntrySheetValue", fTotal.toFixed(2));

        // Force model update
        oModel.refresh(true);
      },

      handleServicePeriodChange: function (oEvent) {},

      handleChange: function (oEvent) {
        // This handles the DateRangeSelection change
        const bValid = oEvent.getParameter("valid");
        if (bValid) {
          oEvent.getSource().setValueState("None");
        } else {
          oEvent.getSource().setValueState("Error");
        }
      },
    };

    return SESPlannedItems;
  },
);
