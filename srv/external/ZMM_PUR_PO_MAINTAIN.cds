/* checksum : 83ab3348cd74fbcb22fd1813a466bae2 */
@cds.external : true
@m.IsDefaultEntityContainer : 'true'
@sap.supported.formats : 'atom json xlsx pdf'
service ZMM_PUR_PO_MAINTAIN {
  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.semantics : 'aggregate'
  entity VHUnitOfMeasures {
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ID : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Material'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Material : String(40) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialName : String(40) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Internal UoM'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'unit-of-measure'
    UnitOfMeasure : String(3) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UnitOfMeasureName : String(30) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UnitOfMeasureExt : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Plant : String(4) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PlantName : String(30) not null;
    @sap.aggregation.role : 'measure'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Cnt : Integer not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.value.list : 'true'
  entity F4WBSElements {
    @sap.unicode : 'false'
    @sap.label : 'WBS Element'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key WBSElementInternalID : String(24) not null;
    @sap.unicode : 'false'
    @sap.label : 'Project def.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ProjectDefinition : String(24) not null;
    @sap.unicode : 'false'
    @sap.label : 'Description'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    WBSElementName : String(40) not null;
    @sap.unicode : 'false'
    @sap.label : 'Short ID'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    WBSElementShortID : String(16) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.value.list : 'true'
  entity F4FunctionalAreas {
    @sap.unicode : 'false'
    @sap.label : 'Functional Area'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key FunctionalArea : String(16) not null;
    @sap.unicode : 'false'
    @sap.label : 'Func. Area Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    FunctionalAreaName : String(25) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.semantics : 'aggregate'
  entity VHCountryRegions {
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ID : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Country/Reg.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AddressCountry : String(3) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Region'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AddressRegion : String(3) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AddressCountryName : String(15) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AddressRegionName : String(20) not null;
    @sap.aggregation.role : 'measure'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Cnt : Integer not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.content.version : '1'
  entity F4TaxCodes {
    @sap.unicode : 'false'
    @sap.label : 'Procedure'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key TaxCalculationProcedure : String(6) not null;
    @sap.unicode : 'false'
    @sap.label : 'Tax Code'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key TaxCode : String(2) not null;
    @sap.unicode : 'false'
    @sap.label : 'Description'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    TaxCodeName : String(50) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.searchable : 'true'
  @sap.content.version : '1'
  @sap.semantics : 'aggregate'
  entity POHeaderLists {
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Id : String not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Cnt : Integer not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    PurchaseOrder : String(10) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrderItem : String(5) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentCategory : String(1) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentType : String(4) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurgDocumentTypeDescription : String(20) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    Supplier : String(10) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    SupplierName : String(35) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CompanyCode : String(4) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    CompanyCodeName : String(25) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    PurchasingOrganization : String(4) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    PurchasingOrganizationName : String(20) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    PurchasingGroup : String(3) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    PurchasingGroupName : String(18) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    EditState : String(1) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    StatusText : String(40) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    StatusKey : String(2) not null;
    @sap.unicode : 'false'
    @sap.unit : 'Currency'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrderNetAmount : Decimal(19, 2) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'currency-code'
    Currency : String(5) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Material : String(40) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialName : String(40) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    NumberOfOverdueItems : Integer not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    NumberOfItems : Integer not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ApprovalStatusText : String(20) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Approver : String(12) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ApproverName : String(80) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LockedByUser : String(12) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LockedByUserFullName : String(80) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    OutdatedLockByUser : String(12) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    OutdatedLockByUserFullName : String(80) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    WeightedRelevance : Decimal(29, 6);
    @sap.unicode : 'false'
    @sap.label : 'Indicator'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IsEditableInFiori : Boolean not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    ServicePerformer : String(10) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    ServicePerformerName : String(80) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity VHConditionQuantityUnits {
    @sap.unicode : 'false'
    @sap.label : 'Commercial'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Conditionquantityunit : String(3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Meas. Unit Text'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Unitofmeasurelongname : String(30) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.semantics : 'aggregate'
  entity VHOutlineAgreementItems {
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ID : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Purchasing Doc.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocument : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Item'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentItem : String(5) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Doc. Category'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentCategory : String(1) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentCategoryName : String(60) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Supplier'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Supplier : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Name of Supplier'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SupplierName : String(80) not null;
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Created On'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CreationDate : Timestamp;
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Validity Start'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ValidityStartDate : Timestamp;
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Validity End'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ValidityEndDate : Timestamp;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Material'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Material : String(40) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialName : String(40) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Plant'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Plant : String(4) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PlantName : String(30) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Short Text'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentItemText : String(40) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.searchable : 'true'
  @sap.content.version : '1'
  entity POHeaders {
    @sap.unicode : 'false'
    @sap.label : 'Character field, length 32'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Id : String(32) not null;
    @sap.field.control : 'UxFcPurchaseOrder'
    @sap.unicode : 'false'
    @sap.label : 'Purchasing Doc.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    PurchaseOrder : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Character field, length 32'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    PurchaseOrderHeaderDraftKey : String(32) not null;
    @sap.unicode : 'false'
    @sap.label : 'Character field, length 32'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    TwinPurchaseOrderDraftKey : String(32) not null;
    @sap.unicode : 'false'
    @sap.label : 'Doc. Category'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentCategory : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Description'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurgDocumentTypeDescription : String(20) not null;
    @sap.unicode : 'false'
    @sap.label : 'Document Type'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentType : String(4) not null;
    @sap.field.control : 'UxFcCompanyCode'
    @sap.unicode : 'false'
    @sap.label : 'Company Code'
    CompanyCode : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'Company Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    CompanyCodeName : String(25) not null;
    @sap.field.control : 'UxFcPurchasingOrganization'
    @sap.unicode : 'false'
    @sap.label : 'Purchasing Org.'
    @sap.sortable : 'false'
    PurchasingOrganization : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'Description'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    PurchasingOrganizationName : String(20) not null;
    @sap.field.control : 'UxFcPurchasingGroup'
    @sap.unicode : 'false'
    @sap.label : 'Purch. Group'
    @sap.sortable : 'false'
    PurchasingGroup : String(3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Description'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    PurchasingGroupName : String(18) not null;
    @sap.field.control : 'UxFcSupplier'
    @sap.unicode : 'false'
    @sap.label : 'Supplier'
    Supplier : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Name 1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    SupplierName : String(35) not null;
    @sap.field.control : 'UxFcCurrency'
    @sap.unicode : 'false'
    @sap.label : 'Currency'
    @sap.sortable : 'false'
    @sap.semantics : 'currency-code'
    Currency : String(5) not null;
    @sap.field.control : 'UxFcExchangeRate'
    @sap.unicode : 'false'
    @sap.label : 'Exchange Rate'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ExchangeRate : String(12) not null;
    @sap.field.control : 'UxFcPaymentTerms'
    @sap.unicode : 'false'
    @sap.label : 'Pyt Terms'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PaymentTerms : String(4) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PaymentTermsName : String(1333) not null;
    @sap.field.control : 'UxFcPaymentTermsDetails'
    @sap.unicode : 'false'
    @sap.label : 'Payment in'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CashDiscount1Days : Decimal(3, 0) not null;
    @sap.field.control : 'UxFcPaymentTermsDetails'
    @sap.unicode : 'false'
    @sap.label : 'Payment in'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CashDiscount2Days : Decimal(3, 0) not null;
    @sap.field.control : 'UxFcPaymentTermsDetails'
    @sap.unicode : 'false'
    @sap.label : 'Payment in'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CashDiscount3Days : Decimal(3, 0) not null;
    @sap.field.control : 'UxFcPaymentTermsDetails'
    @sap.unicode : 'false'
    @sap.label : 'CD Percentage 1'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CashDiscount1Percent : Decimal(5, 3) not null;
    @sap.field.control : 'UxFcPaymentTermsDetails'
    @sap.unicode : 'false'
    @sap.label : 'CD Percentage 1'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CashDiscount2Percent : Decimal(5, 3) not null;
    @sap.field.control : 'UxFcIncotermsClassification'
    @sap.unicode : 'false'
    @sap.label : 'Incoterms'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsClassification : String(3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsClassificationName : String(30) not null;
    @sap.field.control : 'UxFcIncotermsTransferLocation'
    @sap.unicode : 'false'
    @sap.label : 'Incoterms 2'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsTransferLocation : String(28) not null;
    @sap.field.control : 'UxFcIncotermsVersion'
    @sap.unicode : 'false'
    @sap.label : 'Inco. Version'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsVersion : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsVersionName : String(30) not null;
    @sap.field.control : 'UxFcIncotermsLocation1'
    @sap.unicode : 'false'
    @sap.label : 'Inco. Location1'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsLocation1 : String(70) not null;
    @sap.field.control : 'UxFcIncotermsLocation2'
    @sap.unicode : 'false'
    @sap.label : 'Inco. Location2'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsLocation2 : String(70) not null;
    @sap.unicode : 'false'
    @sap.label : 'Created By'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UserName : String(12) not null;
    @sap.unicode : 'false'
    @sap.label : 'Character Field of Length 12'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LockedByUser : String(12) not null;
    @sap.unicode : 'false'
    @sap.label : 'Char80'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LockedByUserFullName : String(80) not null;
    @sap.unicode : 'false'
    @sap.label : 'Character Field of Length 12'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    OutdatedLockByUser : String(12) not null;
    @sap.unicode : 'false'
    @sap.label : 'Char80'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    OutdatedLockByUserFullName : String(80) not null;
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 8
    @sap.display.format : 'Date'
    @sap.field.control : 'UxFcPurchaseOrderDate'
    @sap.unicode : 'false'
    @sap.label : 'Document Date'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    PurchaseOrderDate : Timestamp;
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @sap.unicode : 'false'
    @sap.label : 'Time Stamp'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LastChangeDateTime : Timestamp;
    @sap.unicode : 'false'
    @sap.label : 'Character Field of Length 12'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LastChangeUser : String(12) not null;
    @sap.field.control : 'UxFcInvoicingParty'
    @sap.unicode : 'false'
    @sap.label : 'Invoicing Party'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    InvoicingParty : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'CHAR35'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    InvoicingPartyName : String(35) not null;
    @sap.unicode : 'false'
    @sap.label : 'INT4'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    NumberOfItems : Integer not null;
    @sap.unicode : 'false'
    @sap.label : 'INT4'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    NumberOfOverdueItems : Integer not null;
    @sap.unicode : 'false'
    @sap.label : 'INT4'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    NumberOfDaysInApproval : Integer not null;
    @sap.unicode : 'false'
    @sap.label : 'Subj.to Release'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ReleaseIsNotCompleted : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Single-Character Flag'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IsHeld : String(1) not null;
    @sap.field.control : 'UxFcPurchaseOrderNetAmount'
    @sap.unicode : 'false'
    @sap.unit : 'Currency'
    @sap.label : 'Value (8,2)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrderNetAmount : Decimal(15, 2) not null;
    @sap.unicode : 'false'
    @sap.label : 'Character Field with Length 10'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    StatusKey : String(10) not null;
    @sap.field.control : 'UxFcStatusText'
    @sap.unicode : 'false'
    @sap.label : 'Char'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    StatusText : String(40) not null;
    @sap.unicode : 'false'
    @sap.label : 'Single-Character Flag'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    EditState : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Boolean Variable (X = True, - = False, Space = Unknown)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    IsDraft : Boolean not null;
    @sap.unicode : 'false'
    @sap.label : 'Boolean Variable (X = True, - = False, Space = Unknown)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    HasTwin : Boolean not null;
    @sap.field.control : 'UxFcApprovalStatusText'
    @sap.unicode : 'false'
    @sap.label : 'Char20'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ApprovalStatusText : String(20) not null;
    @sap.unicode : 'false'
    @sap.label : 'Character Field of Length 12'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Approver : String(12) not null;
    @sap.field.control : 'UxFcApproverName'
    @sap.unicode : 'false'
    @sap.label : 'Char80'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ApproverName : String(80) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ApproverNote : String not null;
    @sap.unicode : 'false'
    @sap.label : 'Doc. Condition'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentCondition : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Procedure'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PricingProcedure : String(6) not null;
    @sap.unicode : 'false'
    @sap.label : 'Address'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrderAddressNumber : String(10) not null;
    @sap.field.control : 'UxFcAddressDetails'
    @sap.unicode : 'false'
    @sap.label : 'Name'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AddressName : String(40) not null;
    @sap.field.control : 'UxFcAddressDetails'
    @sap.unicode : 'false'
    @sap.label : 'Street'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AddressStreet : String(70) not null;
    @sap.field.control : 'UxFcAddressDetails'
    @sap.unicode : 'false'
    @sap.label : 'House Number'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AddressHouseNumber : String(10) not null;
    @sap.field.control : 'UxFcAddressDetails'
    @sap.unicode : 'false'
    @sap.label : 'Postal Code'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AddressPostalCode : String(10) not null;
    @sap.field.control : 'UxFcAddressDetails'
    @sap.unicode : 'false'
    @sap.label : 'City'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AddressCity : String(40) not null;
    @sap.field.control : 'UxFcAddressDetails'
    @sap.unicode : 'false'
    @sap.label : 'Telephone'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AddressPhoneNumber : String(30) not null;
    @sap.field.control : 'UxFcAddressDetails'
    @sap.unicode : 'false'
    @sap.label : 'Fax'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AddressFaxNumber : String(30) not null;
    @sap.field.control : 'UxFcAddressDetails'
    @sap.unicode : 'false'
    @sap.label : 'Region'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AddressRegion : String(3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Description'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AddressRegionName : String(20) not null;
    @sap.field.control : 'UxFcAddressDetails'
    @sap.unicode : 'false'
    @sap.label : 'Country/Reg.'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AddressCountry : String(3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Country/Region'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AddressCountryName : String(50) not null;
    @sap.unicode : 'false'
    @sap.label : 'Language'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AddressLanguage : String(2) not null;
    @sap.unicode : 'false'
    @sap.label : 'INT4'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Cnt : Integer not null;
    @sap.unicode : 'false'
    @sap.label : 'Boolean Variable (X = True, - = False, Space = Unknown)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IsEditableInFiori : Boolean not null;
    @sap.unicode : 'false'
    @sap.label : 'Single-Character Flag'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    OutputControlType : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Single-Character Flag'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    OutputStatusNast : String(1) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    OutputStatusTextNast : String(60) not null;
    @odata.Type : 'Edm.DateTime'
    @sap.unicode : 'false'
    @sap.label : 'Time Stamp'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    OutputStatusTimestampNast : DateTime;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcSupplier : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPurchasingOrganization : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPurchasingGroup : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcCompanyCode : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcCurrency : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcExchangeRate : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPaymentTerms : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcIncotermsClassification : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcIncotermsTransferLocation : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcIncotermsVersion : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcIncotermsLocation1 : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcIncotermsLocation2 : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPaymentTermsDetails : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcAddressDetails : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcInvoicingParty : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPurchaseOrderDate : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcStatusText : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcApprovalStatusText : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcApproverName : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPurchaseOrderNetAmount : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPurchaseOrder : Integer not null;
    Items : Association to many POItems {  };
    DraftAdministrativeData : Association to DraftAdministratives {  };
    TwinEntity : Association to POHeaders {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity VHMaterialGroups {
    @sap.unicode : 'false'
    @sap.label : 'Material Group'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key MaterialGroup : String(9) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialGroupName : String(20) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.semantics : 'aggregate'
  entity VHSuppliers {
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ID : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Supplier : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SupplierName : String(80) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CountryKey : String(3) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CountryName : String(50) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    City : String(40) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PostalCode : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Region : String(3) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    RegionName : String(20) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CompanyCode : String(4) not null;
    @sap.aggregation.role : 'measure'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Cnt : Integer not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity VHPaymentTerms {
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key PaymentTerms : String(4) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key PaymentTermsValidityMonthDay : String(2) not null;
    @sap.unicode : 'false'
    @sap.label : 'Days 1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DaysFromBaselineDateForPayt1 : Decimal(3, 0) not null;
    @sap.unicode : 'false'
    @sap.label : 'Days 2'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DaysFromBaselineDateForPayt2 : Decimal(3, 0) not null;
    @sap.unicode : 'false'
    @sap.label : 'Days Net'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DaysFromBaselineDateForPayt3 : Decimal(3, 0) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CashDiscountPercentageRate1 : Decimal(5, 3) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CashDiscountPercentageRate2 : Decimal(5, 3) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PaymentTermsName : String(1333) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.semantics : 'aggregate'
  entity VHPurchasingOrganizations {
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ID : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingOrganization : String(4) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingOrganizationName : String(20) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Supplier : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CompanyCode : String(4) not null;
    @sap.aggregation.role : 'measure'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Cnt : Integer not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.semantics : 'aggregate'
  entity VHPlants {
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ID : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Plant : String(4) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PlantName : String(30) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingOrganization : String(4) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Material : String(40) not null;
    @sap.aggregation.role : 'measure'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Cnt : Integer not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.semantics : 'aggregate'
  entity VHCompanyCodes {
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ID : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CompanyCode : String(4) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CompanyCodeName : String(25) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Supplier : String(10) not null;
    @sap.aggregation.role : 'measure'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Cnt : Integer not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity VHMaterials {
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Material : String(40) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Plant : String(4) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialName : String(40) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PlantName : String(30) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialGroup : String(9) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialGroupName : String(20) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity VHPurchasingGroups {
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key PurchasingGroup : String(3) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingGroupName : String(18) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.semantics : 'aggregate'
  entity VHIncotermsClassifications {
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ID : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsClassification : String(3) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsVersion : String(4) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LocationIsMandatory : String(1) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsClassificationName : String(30) not null;
    @sap.aggregation.role : 'measure'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Cnt : Integer not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.semantics : 'aggregate'
  entity VHProductTypes {
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ID : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ProductType : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ProductTypeName : String not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.semantics : 'aggregate'
  entity VHPurchaseContractItems {
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ID : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseContract : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseContractItem : String(5) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Supplier : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SupplierName : String(80) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Material : String(40) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialName : String(40) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Plant : String(4) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PlantName : String(30) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseContractItemText : String(40) not null;
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 8
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Document Date'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CreationDate : Timestamp not null;
    @sap.aggregation.role : 'measure'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Cnt : Integer not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.addressable : 'false'
  @sap.content.version : '1'
  entity VHIncotermsVersions {
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key IncotermsVersion : String(4) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsVersionName : String(30) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.semantics : 'aggregate'
  entity VHServicePerformers {
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ID : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ServicePerformer : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ServicePerformerName : String(80) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    FirstName : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LastName : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Supplier : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SupplierName : String(80) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.semantics : 'aggregate'
  entity VHStorageLocations {
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ID : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Plant : String(4) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    StorageLocation : String(4) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    StorageLocationName : String(16) not null;
    @sap.aggregation.role : 'measure'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Cnt : Integer not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.addressable : 'false'
  @sap.content.version : '1'
  entity DraftAdministratives {
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Id : String(32) not null;
    @sap.unicode : 'false'
    @sap.label : 'Draft Entity ID'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    EntityName : String(30) not null;
    @sap.unicode : 'false'
    @sap.label : 'Draft (Technical ID)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    EntityID : Binary(16) not null;
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @sap.unicode : 'false'
    @sap.label : 'Draft Created On'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CreatedAt : Timestamp not null;
    @sap.unicode : 'false'
    @sap.label : 'Draft Created By'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CreatedBy : String(12) not null;
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @sap.unicode : 'false'
    @sap.label : 'Draft Last Changed On'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LastChangedAt : Timestamp not null;
    @sap.unicode : 'false'
    @sap.label : 'Draft Last Changed By'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LastChangedBy : String(12) not null;
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @sap.unicode : 'false'
    @sap.label : 'Draft In Process Since'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ExclusiveSince : Timestamp not null;
    @sap.unicode : 'false'
    @sap.label : 'Draft Last Changed By'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ExclusiveBy : String(12) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity UserDetails {
    @sap.unicode : 'false'
    @sap.label : 'User'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key User : String(12) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key PurchaseOrder : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Full Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UserFullName : String(80) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UserMobile : String(30) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UserPhone : String(30) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UserEmail : String(241) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UserCompany : String(40) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UserCompanyPostCode : String(10) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UserCompanyCity : String(40) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UserCompanyStreet : String(60) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UserCompanyHousenumber : String(10) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UserCompanyRegion : String(3) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UserCompanyCountry : String(3) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UserDepartment : String(40) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity VHInforecords {
    @sap.unicode : 'false'
    @sap.label : 'Info Record'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key PurchasingInforecord : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Purchasing Org.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key PurchasingOrganization : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'Infotype'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key PurchasingInforecordCategory : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Plant'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Plant : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'Supplier'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Supplier : String(10) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SupplierName : String(80) not null;
    @sap.unicode : 'false'
    @sap.label : 'Description'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingOrganizationName : String(20) not null;
    @sap.unicode : 'false'
    @sap.label : 'Name 1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PlantName : String(30) not null;
    @sap.unicode : 'false'
    @sap.label : 'Material'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Material : String(40) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialName : String(40) not null;
    @sap.unicode : 'false'
    @sap.label : 'Material Group'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Materialgroup : String(9) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity POCreateRefDocs {
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ID : String not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrder : String(10) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrderItem : String(5) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentCategory : String(1) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingInfoRecord : String(10) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingInfoRecordCategory : String(1) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Material : String(40) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialName : String(40) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialGroup : String(9) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialGroupName : String(20) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Supplier : String(10) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SupplierName : String(35) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentType : String(4) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentItemText : String(40) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentItemQuantity : Decimal(19, 3) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'unit-of-measure'
    PurchaseOrderItemQuantityUnit : String(3) not null;
    @sap.unicode : 'false'
    @sap.unit : 'Currency'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurgDocNetPriceAmount : Decimal(19, 2) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IsDeleted : String(1) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'currency-code'
    Currency : String(5) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PriceUnit : Decimal(5, 0) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'unit-of-measure'
    PurchaseOrderPriceUnit : String(3) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrderPriceUnitName : String(30) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Plant : String(4) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PlantName : String(30) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingOrganization : String(4) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingGroup : String(3) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingGroupName : String(18) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CompanyCode : String(4) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    WBSElementInternalID : String(8) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CustomerProjectName : String(40) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CostCenter : String(10) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CostCenterName : String(20) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ControllingArea : String(4) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrder : String(10) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrderItem : String(6) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    GLAccount : String(10) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    GLAccountName : String(20) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ServicePerformer : String(10) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ServicePerformerName : String(80) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Cnt : Integer not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.semantics : 'aggregate'
  entity VHSalesOrderItems {
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ID : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Sales Document'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrder : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Sales doc. item'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrderItem : String(6) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Created By'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrderCreatedByUser : String(12) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Material'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Material : String(40) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Plant'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ProductionPlant : String(4) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Item Descr.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrderItemText : String(40) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Sold-to Party'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrderSoldToParty : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Sales Org.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrderSalesOrganization : String(4) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Distr. Channel'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrderDistributionChannel : String(2) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Division'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrderOrganizationDivision : String(2) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Sales Group'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesGroup : String(3) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.label : 'Sales Office'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOffice : String(4) not null;
    @sap.aggregation.role : 'measure'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Cnt : Integer not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity VHCurrencies {
    @sap.unicode : 'false'
    @sap.label : 'Currency'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'currency-code'
    key Currency : String(5) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CurrencyName : String(40) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.value.list : 'true'
  entity F4CostCenters {
    @sap.unicode : 'false'
    @sap.label : 'Cost Center'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key CostCenter : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'CO Area'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ControllingArea : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'Company Code'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CompanyCode : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'CCtr Category'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CostCenterCategory : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Person Resp.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PersonResponsible : String(20) not null;
    @sap.unicode : 'false'
    @sap.label : 'User Responsible'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UserResponsible : String(12) not null;
    @sap.unicode : 'false'
    @sap.label : 'Short Text'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CostCenterName : String(20) not null;
    @sap.unicode : 'false'
    @sap.label : 'Language'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Language : String(1) not null;
    @odata.Type : 'Edm.DateTime'
    @sap.unicode : 'false'
    @sap.label : 'Valid From'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ValidFrom : DateTime not null;
    @odata.Type : 'Edm.DateTime'
    @sap.unicode : 'false'
    @sap.label : 'Valid To'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ValidTo : DateTime not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.value.list : 'true'
  entity F4GeneralLedgerAccounts {
    @sap.unicode : 'false'
    @sap.label : 'Company Code'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key CompanyCode : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'Chart of Accts'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ChartOfAccounts : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'Reconcil. ID'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ReconciliationID : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Group Account Number'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    GroupAccountNumber : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Altern. Account'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AlternativeAccountNumber : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Short Text'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    GLAccountName : String(20) not null;
    @sap.unicode : 'false'
    @sap.label : 'G/L Account'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    GLAccount : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Long Text'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    GeneralLedgerAccountDescription : String(50) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.content.version : '1'
  entity F4TaxJurisdictions {
    @sap.unicode : 'false'
    @sap.label : 'Schema'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key TaxJurisdictionCalcProcedure : String(6) not null;
    @sap.unicode : 'false'
    @sap.label : 'Tax Jur.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key TaxJurisdiction : String(15) not null;
    @sap.unicode : 'false'
    @sap.label : 'Description'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    TaxJurisdictionName : String(50) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.searchable : 'true'
  @sap.content.version : '1'
  entity POItems {
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'char63'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Id : String(63) not null;
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'Character field, length 32'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ParentId : String(32) not null;
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'Character field, length 32'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrderItemDraftKey : String(32) not null;
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'Character field, length 32'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrderHeaderDraftKey : String(32) not null;
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'Purchasing Doc.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrder : String(10) not null;
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'Item'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrderItem : String(5) not null;
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'Character field, length 32'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    TwinPurchaseOrderItemDraftKey : String(32) not null;
    @sap.field.control : 'UxFcPurchasingDocumentItemText'
    @sap.unicode : 'false'
    @sap.label : 'Short Text'
    @sap.sortable : 'false'
    PurchasingDocumentItemText : String(40) not null;
    @sap.field.control : 'UxFcMaterial'
    @sap.unicode : 'false'
    @sap.label : 'Material'
    @sap.sortable : 'false'
    Material : String(40) not null;
    @sap.unicode : 'false'
    @sap.label : 'Description'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialName : String(40) not null;
    @sap.field.control : 'UxFcMaterialGroup'
    @sap.unicode : 'false'
    @sap.label : 'Material Group'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialGroup : String(9) not null;
    @sap.unicode : 'false'
    @sap.label : 'Matl Grp Desc.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialGroupName : String(20) not null;
    @sap.field.control : 'UxFcProductType'
    @sap.unicode : 'false'
    @sap.label : 'Product Type Group'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ProductType : String(2) not null;
    @sap.unicode : 'false'
    @sap.label : 'Char'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ProductTypeName : String(40) not null;
    @sap.field.control : 'UxFcPlant'
    @sap.unicode : 'false'
    @sap.label : 'Plant'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Plant : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : '30 Characters'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PlantName : String(30) not null;
    @sap.field.control : 'UxFcPurgDocItemQuantityUnit'
    @sap.unicode : 'false'
    @sap.label : 'Order Unit'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'unit-of-measure'
    PurgDocItemQuantityUnit : String(3) not null;
    @sap.unicode : 'false'
    @sap.label : '30 Characters'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurgDocItemQuantityUnitName : String(30) not null;
    @sap.field.control : 'UxFcPurgDocItemQuantity'
    @sap.unicode : 'false'
    @sap.unit : 'PurgDocItemQuantityUnit'
    @sap.label : 'PO Quantity'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurgDocItemQuantity : Decimal(13, 3) not null;
    @sap.field.control : 'UxFcPurgDocNetPriceAmount'
    @sap.unicode : 'false'
    @sap.unit : 'Currency'
    @sap.label : 'Net Price'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurgDocNetPriceAmount : Decimal(11, 3);
    @sap.field.control : 'UxFcPurchaseOrderItemNetAmount'
    @sap.unicode : 'false'
    @sap.unit : 'Currency'
    @sap.label : 'Net Value'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrderItemNetAmount : Decimal(13, 2) not null;
    @sap.unicode : 'false'
    @sap.label : 'Currency'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'currency-code'
    Currency : String(5) not null;
    @sap.unicode : 'false'
    @sap.label : 'Single-Character Flag'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    NetPriceIsDerived : String(1) not null;
    @sap.field.control : 'UxFcPriceUnit'
    @sap.unicode : 'false'
    @sap.label : 'Price Unit'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PriceUnit : Decimal(5, 0) not null;
    @sap.field.control : 'UxFcPurchaseOrderPriceUnit'
    @sap.unicode : 'false'
    @sap.label : 'Order Price Un.'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'unit-of-measure'
    PurchaseOrderPriceUnit : String(3) not null;
    @sap.unicode : 'false'
    @sap.label : '30 Characters'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrderPriceUnitName : String(30) not null;
    @sap.field.control : 'UxFcCustomer'
    @sap.unicode : 'false'
    @sap.label : 'Customer'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Customer : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Full Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CustomerName : String(80) not null;
    @sap.field.control : 'UxFcServicePerformer'
    @sap.unicode : 'false'
    @sap.label : 'Service Performer'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ServicePerformer : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Full Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ServicePerformerName : String(80) not null;
    @sap.field.control : 'UxFcTaxCode'
    @sap.unicode : 'false'
    @sap.label : 'Tax Code'
    @sap.creatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    TaxCode : String(2) not null;
    @sap.unicode : 'false'
    @sap.label : 'Description'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    TaxCodeName : String(50) not null;
    @sap.unicode : 'false'
    @sap.label : 'Reserve'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    TaxCalculationProcedure : String(6) not null;
    @sap.field.control : 'UxFcTaxJurisdiction'
    @sap.unicode : 'false'
    @sap.label : 'Tax Jur.'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    TaxJurisdiction : String(15) not null;
    @sap.unicode : 'false'
    @sap.label : 'Description'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    TaxJurisdictionName : String(50) not null;
    @sap.field.control : 'UxFcGoodsReceiptIsExpected'
    @sap.unicode : 'false'
    @sap.label : 'Goods Receipt'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    GoodsReceiptIsExpected : String(1) not null;
    @sap.field.control : 'UxFcGoodsReceiptIsNonValuated'
    @sap.unicode : 'false'
    @sap.label : 'GR Non-Valuated'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    GoodsReceiptIsNonValuated : String(1) not null;
    @sap.field.control : 'UxFcInvoiceIsExpected'
    @sap.unicode : 'false'
    @sap.label : 'Invoice Receipt'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    InvoiceIsExpected : String(1) not null;
    @sap.field.control : 'UxFcInvoiceIsGoodsReceiptBased'
    @sap.unicode : 'false'
    @sap.label : 'GR-Based IV'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    InvoiceIsGoodsReceiptBased : String(1) not null;
    @sap.field.control : 'UxFcOverdelivTolrtdLmtRatioInPct'
    @sap.unicode : 'false'
    @sap.label : 'Overdeliv. Tol.'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    OverdelivTolrtdLmtRatioInPct : Decimal(3, 1) not null;
    @sap.field.control : 'UxFcUnlimitedOverdeliveryIsAllowed'
    @sap.unicode : 'false'
    @sap.label : 'Unlimited'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UnlimitedOverdeliveryIsAllowed : String(1) not null;
    @sap.field.control : 'UxFcUnderdelivTolrtdLmtRatioInPct'
    @sap.unicode : 'false'
    @sap.label : 'Underdel. Tol.'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UnderdelivTolrtdLmtRatioInPct : Decimal(3, 1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Equal To'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialQtyToBaseQtyNmntr : Decimal(5, 0) not null;
    @sap.unicode : 'false'
    @sap.label : 'Denominator'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialQtyToBaseQtyDmntr : Decimal(5, 0) not null;
    @sap.unicode : 'false'
    @sap.label : 'Qty Conversion'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    OrdPrcUnitToOrdUnitNmntr : Decimal(5, 0) not null;
    @sap.unicode : 'false'
    @sap.label : 'Qty Conversion'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    OrdPrcUnitToOrdUnitDmmntr : Decimal(5, 0) not null;
    @sap.field.control : 'UxFcPurchasingInfoRecord'
    @sap.unicode : 'false'
    @sap.label : 'Info Record'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingInfoRecord : String(10) not null;
    @sap.field.control : 'UxFcRefPurchaseOutlineAgreement'
    @sap.unicode : 'false'
    @sap.label : 'Agreement'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    RefPurchaseOutlineAgreement : String(10) not null;
    @sap.field.control : 'UxFcRefPurchOutlineAgrmtItem'
    @sap.unicode : 'false'
    @sap.label : 'Agreement Item'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    RefPurchOutlineAgrmtItem : String(5) not null;
    @sap.unicode : 'false'
    @sap.label : 'Item Category'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentItemCategory : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Text for ItCat.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurgDocItemCategoryName : String(20) not null;
    @sap.field.control : 'UxFcPurgDocExternalItemCategory'
    @sap.unicode : 'false'
    @sap.label : 'Item Category'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurgDocExternalItemCategory : String(1) not null;
    @sap.field.control : 'UxFcAccountAssignmentCategory'
    @sap.unicode : 'false'
    @sap.label : 'Acct Assgmt Cat'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AccountAssignmentCategory : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Description'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AcctAssignmentCategoryName : String(20) not null;
    @sap.unicode : 'false'
    @sap.label : 'Deletion Indic.'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IsDeleted : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Effective value'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurgDocEffectiveItemAmount : Decimal(13, 2) not null;
    @sap.field.control : 'UxFcCostCenter'
    @sap.filter.restriction : 'multi-value'
    @sap.unicode : 'false'
    @sap.label : 'Cost Center'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.value.list : 'standard'
    CostCenter : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CostCenterName : String(20) not null;
    @sap.unicode : 'false'
    @sap.label : 'CO Area'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ControllingArea : String(4) not null;
    @sap.field.control : 'UxFcProfitCenter'
    @sap.unicode : 'false'
    @sap.label : 'Profit Center'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ProfitCenter : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Char20'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ProfitCenterName : String(20) not null;
    @sap.field.control : 'UxFcWBSElementInternalID'
    @sap.filter.restriction : 'multi-value'
    @sap.unicode : 'false'
    @sap.label : 'x'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.value.list : 'standard'
    WBSElementInternalID : String(22) not null;
    @sap.unicode : 'false'
    @sap.label : 'char63'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CustProjWorkPackageName : String(63) not null;
    @sap.unicode : 'false'
    @sap.label : 'Char'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CustomerProjectName : String(40) not null;
    @sap.field.control : 'UxFcFunctionalArea'
    @sap.filter.restriction : 'multi-value'
    @sap.unicode : 'false'
    @sap.label : 'Functional Area'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.value.list : 'standard'
    FunctionalArea : String(16) not null;
    @sap.unicode : 'false'
    @sap.label : 'Func. Area Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    FunctionalAreaText : String(25) not null;
    @sap.field.control : 'UxFcSalesOrder'
    @sap.unicode : 'false'
    @sap.label : 'SD Document'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrder : String(10) not null;
    @sap.field.control : 'UxFcSalesOrderItem'
    @sap.unicode : 'false'
    @sap.label : 'Sales doc. item'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrderItem : String(6) not null;
    @sap.field.control : 'UxFcStorageLocation'
    @sap.unicode : 'false'
    @sap.label : 'Location'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    StorageLocation : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'Field of length 16'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    StorageLocationName : String(16) not null;
    @sap.field.control : 'UxFcGLAccount'
    @sap.filter.restriction : 'multi-value'
    @sap.unicode : 'false'
    @sap.label : 'Cost element'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.value.list : 'standard'
    GLAccount : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Char20'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    GLAccountName : String(20) not null;
    @sap.field.control : 'UxFcFreeTextInput'
    @sap.unicode : 'false'
    @sap.label : 'Char'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    FreeTextInput : String(85) not null;
    @sap.field.control : 'UxFcDeliveryDate'
    @sap.unicode : 'false'
    @sap.label : 'char8'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DeliveryDate : String(8) not null;
    @sap.display.format : 'Date'
    @sap.field.control : 'UxFcPerformancePeriod'
    @sap.unicode : 'false'
    @sap.label : 'Start Date'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PerformancePeriodStartDate : Date;
    @sap.display.format : 'Date'
    @sap.field.control : 'UxFcPerformancePeriod'
    @sap.unicode : 'false'
    @sap.label : 'End Date'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PerformancePeriodEndDate : Date;
    @sap.field.control : 'UxFcIncotermsClassification'
    @sap.unicode : 'false'
    @sap.label : 'Incoterms'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsClassification : String(3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsClassificationName : String(30) not null;
    @sap.field.control : 'UxFcIncotermsTransferLocation'
    @sap.unicode : 'false'
    @sap.label : 'Incoterms 2'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsTransferLocation : String(29) not null;
    @sap.field.control : 'UxFcIncotermsVersion'
    @sap.unicode : 'false'
    @sap.label : 'Inco. Version'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsVersion : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsVersionName : String(30) not null;
    @sap.field.control : 'UxFcIncotermsLocation1'
    @sap.unicode : 'false'
    @sap.label : 'Inco. Location1'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsLocation1 : String(70) not null;
    @sap.field.control : 'UxFcIncotermsLocation2'
    @sap.unicode : 'false'
    @sap.label : 'Inco. Location2'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IncotermsLocation2 : String(70) not null;
    @sap.field.control : 'UxFcIsCompletelyDelivered'
    @sap.unicode : 'false'
    @sap.label : 'Checkbox'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IsCompletelyDelivered : String(1) not null;
    @sap.field.control : 'UxFcIsFinallyInvoiced'
    @sap.unicode : 'false'
    @sap.label : 'Final Invoice'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IsFinallyInvoiced : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Single-Character Flag'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    EditState : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Boolean Variable (X = True, - = False, Space = Unknown)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    IsDraft : Boolean not null;
    @sap.unicode : 'false'
    @sap.label : 'Boolean Variable (X = True, - = False, Space = Unknown)'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    HasTwin : Boolean not null;
    @sap.unicode : 'false'
    @sap.label : 'Created By'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UserName : String(12) not null;
    @sap.unicode : 'false'
    @sap.label : 'Character Field of Length 12'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LastChangeUser : String(12) not null;
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @sap.unicode : 'false'
    @sap.label : 'Time Stamp'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    LastChangeDateTime : Timestamp;
    @sap.unicode : 'false'
    @sap.label : 'Address'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DeliveryAddressNumber : String(10) not null;
    @sap.field.control : 'UxFcDeliveryAddress'
    @sap.unicode : 'false'
    @sap.label : 'Name'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DeliveryAddressName : String(40) not null;
    @sap.field.control : 'UxFcDeliveryAddress'
    @sap.unicode : 'false'
    @sap.label : 'Street'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DeliveryAddressStreet : String(62) not null;
    @sap.field.control : 'UxFcDeliveryAddress'
    @sap.unicode : 'false'
    @sap.label : 'House Number'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DeliveryAddressHouseNumber : String(10) not null;
    @sap.field.control : 'UxFcDeliveryAddress'
    @sap.unicode : 'false'
    @sap.label : 'Postal Code'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DeliveryAddressPostalCode : String(10) not null;
    @sap.field.control : 'UxFcDeliveryAddress'
    @sap.unicode : 'false'
    @sap.label : 'City'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DeliveryAddressCity : String(40) not null;
    @sap.field.control : 'UxFcDeliveryAddress'
    @sap.unicode : 'false'
    @sap.label : 'Region'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DeliveryAddressRegion : String(3) not null;
    @sap.field.control : 'UxFcDeliveryAddress'
    @sap.unicode : 'false'
    @sap.label : 'Description'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DeliveryAddressRegionName : String(20) not null;
    @sap.field.control : 'UxFcDeliveryAddress'
    @sap.unicode : 'false'
    @sap.label : 'Country/Reg.'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DeliveryAddressCountryKey : String(3) not null;
    @sap.field.control : 'UxFcDeliveryAddress'
    @sap.unicode : 'false'
    @sap.label : 'Country/Region'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DeliveryAddressCountryName : String(50) not null;
    @sap.unicode : 'false'
    @sap.label : 'Purchasing Org.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingOrganization : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'Purch. Group'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingGroup : String(3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Order Type'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentType : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'Supplier'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    Supplier : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'Package number'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ServicePackage : String(10) not null;
    @sap.field.control : 'UxFcOverallLimitAmount'
    @sap.unicode : 'false'
    @sap.label : 'Overall Limit'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    OverallLimitAmount : Decimal(13, 2) not null;
    @sap.field.control : 'UxFcOverallLimitAmtIsUnlimited'
    @sap.unicode : 'false'
    @sap.label : 'No Limit'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    OverallLimitAmountIsUnlimited : String(1) not null;
    @sap.field.control : 'UxFcExpectedOverallLimitAmount'
    @sap.unicode : 'false'
    @sap.label : 'Expected Value'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ExpectedOverallLimitAmount : Decimal(13, 2) not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcMaterial : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcMaterialGroup : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPlant : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPurgDocItemQuantityUnit : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPurgDocItemQuantity : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPurgDocNetPriceAmount : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPurchaseOrderItemNetAmount : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPriceUnit : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPurchaseOrderPriceUnit : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcTaxCode : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcTaxJurisdiction : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcGoodsReceiptIsExpected : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcGoodsReceiptIsNonValuated : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcInvoiceIsExpected : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcInvoiceIsGoodsReceiptBased : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcOverdelivTolrtdLmtRatioInPct : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcUnlimitedOverdeliveryIsAllowed : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcUnderdelivTolrtdLmtRatioInPct : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPurchasingInfoRecord : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPurgDocExternalItemCategory : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcAccountAssignmentCategory : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcCostCenter : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcProfitCenter : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcWBSElementInternalID : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcFunctionalArea : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcSalesOrder : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcSalesOrderItem : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcStorageLocation : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcGLAccount : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcDeliveryAddress : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcFreeTextInput : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcDeliveryDate : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPerformancePeriod : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcIncotermsClassification : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcIncotermsTransferLocation : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcIncotermsVersion : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcIncotermsLocation1 : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcIncotermsLocation2 : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcIsCompletelyDelivered : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcIsFinallyInvoiced : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcRefPurchaseOutlineAgreement : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcRefPurchOutlineAgrmtItem : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcServicePerformer : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcProductType : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcCustomer : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcOverallLimitAmount : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcOverallLimitAmtIsUnlimited : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcExpectedOverallLimitAmount : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.visible : 'false'
    @sap.label : 'INT1'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UxFcPurchasingDocumentItemText : Integer not null;
    VHConditionTypes : Association to many VHConditionTypes {  };
    PriceConditions : Association to many POPricingElements {  };
    TwinEntity : Association to POItems {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity VHWBSElements {
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key WBSElement : String(50) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key PurchasingOrganization : String(4) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    WBSElementInternalID : String(24) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CustomerProjectName : String(40) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CompanyCode : String(4) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CustProjWorkPackageName : String(60) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.semantics : 'aggregate'
  entity VHPOCreateRefDocs {
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ID : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrder : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrderItem : String(5) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentCategory : String(1) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingInfoRecord : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingInfoRecordCategory : String(1) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Material : String(18) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialName : String(40) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialGroup : String(9) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MaterialGroupName : String(20) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Supplier : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SupplierName : String(35) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SupplierAddressCountry : String(3) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SupplierAddressCountryName : String(50) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SupplierAddressCity : String(40) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentItemText : String(40) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentItemQuantity : Decimal(19, 3) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrderItemQuantityUnit : String(3) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurgDocNetPriceAmount : Decimal(19, 2) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IsDeleted : String(1) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Currency : String(5) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PriceUnit : Decimal(3, 0) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrderPriceUnit : String(3) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchaseOrderPriceUnitName : String(30) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Plant : String(4) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PlantName : String(30) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingOrganization : String(4) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingOrganizationName : String(20) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingGroup : String(3) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingGroupName : String(18) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CompanyCode : String(4) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CompanyCodeName : String(25) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    WBSElementInternalID : String(8) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CustomerProjectName : String(40) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CostCenter : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CostCenterName : String(20) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ControllingArea : String(4) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrder : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrderItem : String(6) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrderCreatedByUser : String(12) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrderSoldToParty : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrderSalesOrganization : String(4) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrderDistributionChannel : String(2) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    SalesOrderOrganizationDivision : String(2) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ServicePerformer : String(10) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ServicePerformerName : String(80) not null;
    @sap.aggregation.role : 'measure'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Cnt : Integer not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity VHAcctAssgmtCategories {
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key AccountAssignmentCategory : String(1) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    AcctAssignmentCategoryName : String(20) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.semantics : 'aggregate'
  entity VHItemCategories {
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ID : String not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurchasingDocumentItemCategory : String(1) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurgDocItemCategoryName : String(20) not null;
    @sap.aggregation.role : 'dimension'
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PurgDocExternalItemCategory : String(1) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.searchable : 'true'
  @sap.content.version : '1'
  entity VHConditionTypes {
    @sap.unicode : 'false'
    @sap.label : 'Condition Type'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    key ConditionType : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'SUPERORDINATE_DOCUMENT'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key SuperordinateDocument : String(32) not null;
    @sap.unicode : 'false'
    @sap.label : 'SUPERORDINATE_DOCUMENT_ITEM'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key SuperordinateDocumentItem : String(70) not null;
    @sap.unicode : 'false'
    @sap.label : 'Description'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionTypeName : String(30) not null;
    PricingElementConditionTypes : Association to POItems {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.searchable : 'true'
  @sap.content.version : '1'
  entity TaxJurisdictionSearchHelps {
    @sap.unicode : 'false'
    @sap.label : 'Tax Jur.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key TaxJurisdiction : String(15) not null;
    @sap.unicode : 'false'
    @sap.label : 'Country/Reg.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Country : String(3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Region'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Region : String(3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Postal Code'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ZipCode : String(10) not null;
    @sap.unicode : 'false'
    @sap.label : 'City'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    City : String(40) not null;
    @sap.unicode : 'false'
    @sap.label : 'District'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    County : String(40) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  entity VHCustomers {
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Customer : String(10) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CustomerName : String(80) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  entity POPricingElements {
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key SuperordinateDocument : String(32) not null;
    @sap.unicode : 'false'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key SuperordinateDocumentItem : String(70) not null;
    @sap.unicode : 'false'
    @sap.label : 'Pricing Elmnt No.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key PricingDocument : String(32) not null;
    @sap.unicode : 'false'
    @sap.label : 'Item'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key PricingDocumentItem : String(6) not null;
    @sap.unicode : 'false'
    @sap.label : 'Step Number'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key PricingProcedureStep : String(3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Counter'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key PricingProcedureCounter : String(3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Condition Type'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    ConditionType : String(4) not null;
    @sap.unicode : 'false'
    @sap.label : 'Description'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    ConditionTypeName : String(30) not null;
    @sap.unicode : 'false'
    @sap.label : 'Calculat. Type'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionCalculationType : String(3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Description'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    CndnCalculationTypeName : String(30) not null;
    @sap.unicode : 'false'
    @sap.label : 'Inactive'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionInactiveReason : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Inactive'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionInactiveReasonName : String(60) not null;
    @sap.unicode : 'false'
    @sap.label : 'Statistical'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionIsForStatistics : Boolean not null;
    @sap.unicode : 'false'
    @sap.label : 'Condition Class'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionClass : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Class'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionClassName : String(60) not null;
    @sap.unicode : 'false'
    @sap.label : 'Condit.Category'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionCategory : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Category'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionCategoryName : String(60) not null;
    @sap.unicode : 'false'
    @sap.label : 'Cond.Control'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionControl : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Control'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionControlName : String(60) not null;
    @sap.unicode : 'false'
    @sap.label : 'Condit.Origin'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionOrigin : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Origin'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionOriginName : String(60) not null;
    @sap.unicode : 'false'
    @sap.label : 'Changed Manual.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionIsManuallyChanged : Boolean not null;
    @sap.unicode : 'false'
    @sap.label : 'Pricing Date'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PricingDate : String(14) not null;
    @sap.unicode : 'false'
    @sap.label : 'Group Condition'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionIsGroupCondition : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Tax Code'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    TaxCode : String(2) not null;
    @sap.unicode : 'false'
    @sap.label : 'Tax Code Descr.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    TaxCodeName : String(50) not null;
    @sap.unicode : 'false'
    @sap.unit : 'ConditionBaseValueIntlUnit'
    @sap.label : 'Base value'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionBaseAmount : Decimal(24, 9) not null;
    @sap.unicode : 'false'
    @sap.unit : 'ConditionBaseQuantityUnit'
    @sap.label : 'Base Quantity'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionBaseQuantity : Decimal(24, 9) not null;
    @sap.unicode : 'false'
    @sap.label : 'Unit of Measure'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'unit-of-measure'
    ConditionBaseQuantityUnit : String(3) not null;
    @sap.unicode : 'false'
    @sap.unit : 'ConditionBaseValueIntlUnit'
    @sap.label : 'Base Value'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    ConditionBaseValue : Decimal(24, 9) not null;
    @sap.unicode : 'false'
    @sap.label : 'Unit'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'currency-code'
    ConditionBaseValueIntlUnit : String(5) not null;
    @sap.unicode : 'false'
    @sap.label : 'Unit'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.semantics : 'currency-code'
    ConditionBaseValueUnit : String(5) not null;
    @sap.unicode : 'false'
    @sap.unit : 'ConditionRateValueIntlUnit'
    @sap.label : 'Price Element Amount'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionRateAmount : Decimal(11, 9) not null;
    @sap.unicode : 'false'
    @sap.label : 'Unit'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'currency-code'
    ConditionRateValueIntlUnit : String(5) not null;
    @sap.unicode : 'false'
    @sap.label : 'Currency'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'currency-code'
    ConditionCurrency : String(5) not null;
    @sap.unicode : 'false'
    @sap.unit : 'ConditionRateQuantityUnit'
    @sap.label : 'Price Elment Percent'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionRateQuantity : Decimal(11, 9) not null;
    @sap.unicode : 'false'
    @sap.label : 'Unit of Measure'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'unit-of-measure'
    ConditionRateQuantityUnit : String(3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Per'
    @sap.sortable : 'false'
    ConditionQuantity : Decimal(5, 0) not null;
    @sap.unicode : 'false'
    @sap.label : 'Unit of Measure'
    @sap.sortable : 'false'
    @sap.semantics : 'unit-of-measure'
    ConditionQuantityUnit : String(3) not null;
    @sap.unicode : 'false'
    @sap.unit : 'ConditionRateValueIntlUnit'
    @sap.label : 'Price Element Amount'
    @sap.sortable : 'false'
    ConditionRateValue : Decimal(11, 9) not null;
    @sap.unicode : 'false'
    @sap.label : 'Unit'
    @sap.sortable : 'false'
    @sap.semantics : 'currency-code'
    ConditionRateValueUnit : String(5) not null;
    @sap.unicode : 'false'
    @sap.unit : 'TransactionCurrency'
    @sap.label : 'Condition Value'
    @sap.sortable : 'false'
    ConditionAmount : Decimal(13, 3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Currency'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.semantics : 'currency-code'
    TransactionCurrency : String(5) not null;
    @sap.unicode : 'false'
    @sap.unit : 'TransactionCurrency'
    @sap.label : 'CondRoundDiff.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionRoundingOffDiff : Decimal(6, 3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Local Currency'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'currency-code'
    CompanyCodeCurrency : String(5) not null;
    @sap.unicode : 'false'
    @sap.label : 'Cond.Exch.rate'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PriceDetnExchangeRate : String(12) not null;
    @odata.Type : 'Edm.DateTime'
    @odata.Precision : 7
    @sap.unicode : 'false'
    @sap.label : 'Translatn Date'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ExchangeRateDate : Timestamp not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'Rate Amount/Percentage Field Control Byte'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionRateValue_fc : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'Rate Currency/Measure Unit Field Control Byte'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionRateValueUnit_fc : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'Rate Currency/Measure Unit Field Control Byte'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionCurrency_fc : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'Condition Value Control Byte'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionAmount_fc : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'Condition Quantity Control Byte'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionQuantity_fc : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'Condition Quantity Unit Control Byte'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionQuantityUnit_fc : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'Deletion Allowed Control Byte'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionIsDeletable : Integer not null;
    @odata.Type : 'Edm.Byte'
    @sap.unicode : 'false'
    @sap.label : 'Condition Type Control Byte'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionType_fc : Integer not null;
    @sap.unicode : 'false'
    @sap.label : 'Scale Base Type'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PricingScaleBasis : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Scale Basis'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PricingScaleBasisName : String(30) not null;
    @sap.unicode : 'false'
    @sap.label : 'Scale Type'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PricingScaleType : String(1) not null;
    @sap.unicode : 'false'
    @sap.label : 'Scale Type'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PricingScaleTypeName : String(60) not null;
    @sap.unicode : 'false'
    @sap.unit : 'ConditionScaleBaseCurrency'
    @sap.label : 'Scale Base Val.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionScaleBaseAmount : Decimal(16, 3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Scale Currency'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'currency-code'
    ConditionScaleBaseCurrency : String(5) not null;
    @sap.unicode : 'false'
    @sap.unit : 'ConditionScaleQuantityUnit'
    @sap.label : 'Quantity'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionScaleBaseQuantity : Decimal(13, 3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Scale UoM'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'unit-of-measure'
    ConditionScaleQuantityUnit : String(3) not null;
    @sap.unicode : 'false'
    @sap.unit : 'CndnScaleBaseValIntlUnit'
    @sap.label : 'Scale Base Val.'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionScaleBaseValue : Decimal(24, 9) not null;
    @sap.unicode : 'false'
    @sap.label : 'Unit'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'currency-code'
    CndnScaleBaseValIntlUnit : String(5) not null;
    @sap.unicode : 'false'
    @sap.label : 'Unit'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'currency-code'
    ConditionScaleBaseValUnit : String(5) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.searchable : 'true'
  @sap.content.version : '1'
  entity VHConditionRateValueUnits {
    @sap.unicode : 'false'
    @sap.label : 'Calculat. Type'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key ConditionCalculationType : String(3) not null;
    @sap.unicode : 'false'
    @sap.label : 'Unit'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    @sap.semantics : 'currency-code'
    key ConditionRateValueUnit : String(5) not null;
    @sap.unicode : 'false'
    @sap.label : 'Long Text'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ConditionRateValueUnitName : String(40) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  entity SAP__Currencies {
    @sap.label : 'Currency'
    @sap.semantics : 'currency-code'
    key CurrencyCode : String(5) not null;
    @sap.label : 'ISO code'
    ISOCode : String(3) not null;
    @sap.label : 'Short text'
    Text : String(15) not null;
    @odata.Type : 'Edm.Byte'
    @sap.label : 'Decimals'
    DecimalPlaces : Integer not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  entity SAP__UnitsOfMeasure {
    @sap.label : 'Internal UoM'
    @sap.semantics : 'unit-of-measure'
    key UnitCode : String(3) not null;
    @sap.label : 'ISO Code'
    ISOCode : String(3) not null;
    @sap.label : 'Commercial'
    ExternalCode : String(3) not null;
    @sap.label : 'Meas. Unit Text'
    Text : String(30) not null;
    @sap.label : 'Decimal Places'
    DecimalPlaces : Integer;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  entity SAP__MyDocumentDescriptions {
    @sap.label : 'UUID'
    key Id : UUID not null;
    CreatedBy : String(12) not null;
    @odata.Type : 'Edm.DateTime'
    @sap.label : 'Time Stamp'
    CreatedAt : DateTime not null;
    FileName : String(256) not null;
    Title : String(256) not null;
    Format : Association to SAP__FormatSet {  };
    TableColumns : Association to many SAP__TableColumnsSet {  };
    CoverPage : Association to many SAP__CoverPageSet {  };
    Signature : Association to SAP__SignatureSet {  };
    PDFStandard : Association to SAP__PDFStandardSet {  };
    Hierarchy : Association to SAP__HierarchySet {  };
    Header : Association to SAP__PDFHeaderSet {  };
    Footer : Association to SAP__PDFFooterSet {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.addressable : 'false'
  @sap.content.version : '1'
  entity SAP__FormatSet {
    @sap.label : 'UUID'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Id : UUID not null;
    FitToPage : SAP__FitToPage not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    FontSize : Integer not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Orientation : String(10) not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    PaperSize : String(10) not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    BorderSize : Integer not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MarginSize : Integer not null;
    @sap.label : 'Font Name'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    FontName : String(255) not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Padding : Integer not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.addressable : 'false'
  @sap.content.version : '1'
  entity SAP__PDFStandardSet {
    @sap.label : 'UUID'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Id : UUID not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    UsePDFAConformance : Boolean not null;
    @sap.label : 'Indicator'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DoEnableAccessibility : Boolean not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.addressable : 'false'
  @sap.content.version : '1'
  entity SAP__TableColumnsSet {
    @sap.label : 'UUID'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Id : UUID not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Name : String(256) not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Header : String(256) not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    HorizontalAlignment : String(10) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.addressable : 'false'
  @sap.content.version : '1'
  entity SAP__CoverPageSet {
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Title : String(256) not null;
    @sap.label : 'UUID'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Id : UUID not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Name : String(256) not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Value : String(256) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.addressable : 'false'
  @sap.content.version : '1'
  entity SAP__SignatureSet {
    @sap.label : 'UUID'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Id : UUID not null;
    @sap.label : 'Indicator'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DoSign : Boolean not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Reason : String(256) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.addressable : 'false'
  @sap.content.version : '1'
  entity SAP__HierarchySet {
    @sap.label : 'UUID'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Id : UUID not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DistanceFromRootElement : String(256) not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    DrillStateElement : String(256) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.addressable : 'false'
  @sap.content.version : '1'
  entity SAP__PDFHeaderSet {
    @sap.label : 'UUID'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Id : UUID not null;
    Right : SAP__HeaderFooterField not null;
    Left : SAP__HeaderFooterField not null;
    Center : SAP__HeaderFooterField not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.pageable : 'false'
  @sap.addressable : 'false'
  @sap.content.version : '1'
  entity SAP__PDFFooterSet {
    @sap.label : 'UUID'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    key Id : UUID not null;
    Right : SAP__HeaderFooterField not null;
    Left : SAP__HeaderFooterField not null;
    Center : SAP__HeaderFooterField not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.content.version : '1'
  entity SAP__ValueHelpSet {
    key VALUEHELP : String not null;
    FIELD_VALUE : String(10) not null;
    DESCRIPTION : String;
  };

  @cds.external : true
  type SAP__FitToPage {
    @sap.label : 'Error behavior'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    ErrorRecoveryBehavior : String(8) not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    IsEnabled : Boolean not null;
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    MinimumFontSize : Integer not null;
  };

  @cds.external : true
  type SAP__HeaderFooterField {
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Type : String(256) not null;
  };

  @cds.external : true
  action Edit(
    Id : String
  ) returns POHeaders;

  @cds.external : true
  action Copy(
    Id : String
  ) returns POHeaders;

  @cds.external : true
  action Prepare(
    Id : String
  ) returns POHeaders;

  @cds.external : true
  action POCreateItem(
    ![Key] : String
  ) returns POItems;

  @cds.external : true
  action POEdit(
    PurchaseOrder : String(10)
  ) returns POHeaders;

  @cds.external : true
  action POActivate(
    ![Key] : String
  ) returns POHeaders;

  @cds.external : true
  action POClear(
    ![Key] : String
  ) returns POHeaders;

  @cds.external : true
  action PODelete(
    ![Key] : String
  ) returns POHeaders;

  @cds.external : true
  action POCreate() returns POHeaders;

  @cds.external : true
  action POPrepare(
    ![Key] : String
  ) returns POHeaders;

  @cds.external : true
  action POCreateWithRefInit() returns POHeaders;

  @cds.external : true
  action PODeleteItem(
    ![Key] : String
  ) returns POItems;

  @cds.external : true
  action POCreateInitCheck() returns POHeaders;

  @cds.external : true
  action POUndoDeleteItem(
    ![Key] : String
  ) returns POItems;

  @cds.external : true
  action POEditInitCheck(
    PurchaseOrder : String(10)
  ) returns POHeaders;

  @cds.external : true
  action POCopy(
    PurchaseOrder : String(10)
  ) returns POHeaders;

  @cds.external : true
  action Activate(
    Id : String
  ) returns POHeaders;

  @cds.external : true
  action POCreateWithRefCopyDoc(
    PurchaseOrder : String(10),
    PurchaseOrderItem : String(5),
    PurchasingInfoRecord : String(10),
    PurchasingOrganization : String(4),
    PurchasingInfoRecordCategory : String(1),
    Plant : String(4),
    ![Key] : String
  ) returns POHeaders;

  @cds.external : true
  action POFeatureCheck(
    Id : String
  ) returns POHeaders;
};

