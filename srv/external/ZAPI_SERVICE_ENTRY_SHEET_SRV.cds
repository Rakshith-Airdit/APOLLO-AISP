/* checksum : c337a262baabb5369c43536d8507fab6 */
@cds.external : true
@m.IsDefaultEntityContainer : 'true'
@sap.message.scope.supported : 'true'
@sap.supported.formats : 'atom json xlsx'
service ZAPI_SERVICE_ENTRY_SHEET_SRV {
  @cds.external : true
  @cds.persistence.skip : true
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Service Entry Sheet'
  entity A_ServiceEntrySheet {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Service Entry Sheet'
    key ServiceEntrySheet : String(10) not null;
    @odata.Type : 'Edm.DateTimeOffset'
    @odata.Precision : 7
    @sap.label : 'Approval Date'
    @sap.quickinfo : 'Date and Time of SES Approval (UTC)'
    ApprovalDateTime : Timestamp;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Document Status'
    @sap.quickinfo : 'Document Status for Service Entry Sheet'
    ApprovalStatus : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Approval Status'
    @sap.quickinfo : 'Approval Status for Service Entry Sheet'
    SESWorkflowStatus : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'User Name'
    CreatedByUser : String(12);
    @odata.Type : 'Edm.DateTimeOffset'
    @odata.Precision : 7
    @sap.label : 'Time Stamp'
    @sap.quickinfo : 'UTC Time Stamp in Long Form (YYYYMMDDhhmmssmmmuuun)'
    CreationDateTime : Timestamp;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purch. Organization'
    @sap.quickinfo : 'Purchasing Organization'
    PurchasingOrganization : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purchasing Group'
    PurchasingGroup : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Busin. Purp. Cmpltd.'
    @sap.quickinfo : 'Business Purpose Completed'
    IsEndOfPurposeBlocked : String(1);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Currency'
    @sap.quickinfo : 'Currency Key'
    @sap.semantics : 'currency-code'
    Currency : String(5);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Deletion Indicator'
    @sap.quickinfo : 'Deletion Indicator in Purchasing Document'
    IsDeleted : String(1);
    @odata.Type : 'Edm.DateTimeOffset'
    @odata.Precision : 7
    @sap.label : 'Time Stamp'
    @sap.quickinfo : 'UTC Time Stamp in Long Form (YYYYMMDDhhmmssmmmuuun)'
    LastChangeDateTime : Timestamp;
    @sap.display.format : 'UpperCase'
    @sap.label : 'User Name'
    LastChangedByUser : String(12);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Material Document'
    @sap.quickinfo : 'Number of Material Document'
    MaterialDocument : String(10);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Material Doc. Year'
    @sap.quickinfo : 'Material Document Year'
    MaterialDocumentYear : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Origin'
    @sap.quickinfo : 'Origin of Service Entry Sheet'
    OriginObjectType : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Reference PO'
    @sap.quickinfo : 'Reference Purchase Order'
    PurchaseOrder : String(10);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Personnel Number'
    ResponsiblePerson : String(8);
    @sap.label : 'SES Name'
    @sap.quickinfo : 'Name of Service Entry Sheet'
    ServiceEntrySheetName : String(40);
    @sap.label : 'Key'
    @sap.quickinfo : 'UUID serving as key (parent key, root key)'
    ServiceEntrySheetUUID : UUID;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Supplier'
    @sap.quickinfo : 'Account Number of Supplier'
    Supplier : String(10);
    @sap.label : 'Ext. Ref. System'
    @sap.quickinfo : 'ID of External Reference System'
    PurgDocExternalSystem : String(60);
    @sap.label : 'Ext. Reference ID'
    @sap.quickinfo : 'External Reference ID'
    PurgDocExternalReference : String(70);
    @odata.Type : 'Edm.DateTimeOffset'
    @odata.Precision : 7
    @sap.label : 'External Revision'
    @sap.quickinfo : 'Timestamp for Revision of External Calls'
    ExternalRevisionDateTime : Timestamp;
    @sap.display.format : 'Date'
    @sap.label : 'Posting Date for GR'
    @sap.quickinfo : 'GR Posting Date'
    PostingDate : Date;
    to_ServiceEntrySheetItem : Association to many A_ServiceEntrySheetItem {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Item'
  entity A_ServiceEntrySheetItem {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Service Entry Sheet'
    key ServiceEntrySheet : String(10) not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Item Number of SES'
    @sap.quickinfo : 'Item Number of Service Entry Sheet'
    key ServiceEntrySheetItem : String(5) not null;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Acct Assignment Cat.'
    @sap.quickinfo : 'Account Assignment Category'
    AccountAssignmentCategory : String(1);
    @sap.unit : 'QuantityUnit'
    @sap.label : 'Stated Quantity'
    ConfirmedQuantity : Decimal(13, 3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Created By (User)'
    @sap.quickinfo : 'Created By (User Name) for Service Entry Sheet'
    CreatedByUser : String(12);
    @odata.Type : 'Edm.DateTimeOffset'
    @odata.Precision : 7
    @sap.label : 'Time Stamp'
    @sap.quickinfo : 'UTC Time Stamp in Long Form (YYYYMMDDhhmmssmmmuuun)'
    CreationDateTime : Timestamp;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purch. Organization'
    @sap.quickinfo : 'Purchasing Organization'
    PurchasingOrganization : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purchasing Group'
    PurchasingGroup : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Plant'
    Plant : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Currency'
    @sap.quickinfo : 'Currency Key'
    @sap.semantics : 'currency-code'
    Currency : String(5);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Deletion Indicator'
    @sap.quickinfo : 'Deletion Indicator in Purchasing Document'
    IsDeleted : String(1);
    @odata.Type : 'Edm.DateTimeOffset'
    @odata.Precision : 7
    @sap.label : 'Time Stamp'
    @sap.quickinfo : 'UTC Time Stamp in Long Form (YYYYMMDDhhmmssmmmuuun)'
    LastChangeDateTime : Timestamp;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Last Changed (User)'
    @sap.quickinfo : 'Last Changed (User Name) for Service Entry Sheet'
    LastChangedByUser : String(12);
    @sap.label : 'Is MatlGrp Initial'
    @sap.quickinfo : 'Is Material Group Initial'
    SESItemMaterialGroupIsInitial : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Product Group'
    MaterialGroup : String(9);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Distrib. Indicator'
    @sap.quickinfo : 'Distribution Indicator for Multiple Account Assignment'
    MultipleAcctAssgmtDistribution : String(1);
    @sap.unit : 'Currency'
    @sap.label : 'Stated Amount'
    NetAmount : Decimal(14, 3);
    @sap.unit : 'Currency'
    @sap.label : 'Price per Unit'
    @sap.quickinfo : 'Price per Unit for an SES Item'
    NetPriceAmount : Decimal(14, 3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Reference Document'
    @sap.quickinfo : 'External Reference Document'
    OriginObject : String(12);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Reference PO'
    @sap.quickinfo : 'Reference Purchase Order'
    PurchaseOrder : String(10);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Ref. PO Item'
    @sap.quickinfo : 'Referenced Purchase Order Item'
    PurchaseOrderItem : String(5);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Contract For Limit'
    @sap.quickinfo : 'Purchase Contract for Enhanced Limit'
    PurchaseContract : String(10);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Purchase Contract Item'
    PurchaseContractItem : String(5);
    @sap.label : 'Unit of Measure'
    @sap.quickinfo : 'Unit of Measure for Service Entry Statement'
    @sap.semantics : 'unit-of-measure'
    QuantityUnit : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Product'
    Service : String(40);
    @sap.label : 'Item Description'
    @sap.quickinfo : 'Item Description for Service Entry Sheet'
    ServiceEntrySheetItemDesc : String(40);
    @sap.label : 'Key'
    @sap.quickinfo : 'UUID serving as key (parent key, root key)'
    ServiceEntrySheetItemUUID : UUID;
    @sap.label : 'Key'
    @sap.quickinfo : 'UUID serving as key (parent key, root key)'
    ServiceEntrySheetUUID : UUID;
    @sap.display.format : 'Date'
    @sap.label : 'Performance Date'
    @sap.quickinfo : 'Date of Service Performance'
    ServicePerformanceDate : Date;
    @sap.display.format : 'Date'
    @sap.label : 'Performance End Date'
    @sap.quickinfo : 'End Date of Performance Period'
    ServicePerformanceEndDate : Date;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Service Performer'
    ServicePerformer : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Work Item ID'
    WorkItem : String(10);
    @sap.label : 'Ext. Reference ID'
    @sap.quickinfo : 'External Reference ID'
    PurgDocItemExternalReference : String(70);
    @sap.label : 'Final Entry'
    SESItemIsFinalEntry : Boolean;
    @sap.label : 'Is Tax Code Initial'
    SESItemTaxCodeIsInitial : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Tax Code'
    @sap.quickinfo : 'Tax on sales/purchases code'
    TaxCode : String(2);
    @sap.label : 'Is TaxCtrCde Initial'
    @sap.quickinfo : 'Is Tax Country Code Initial'
    SESItemTaxCountryCodeIsInitial : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Tax Ctry/Reg.'
    @sap.quickinfo : 'Tax Reporting Country/Region'
    TaxCountry : String(3);
    @sap.label : 'Is TaxJurCde Initial'
    @sap.quickinfo : 'Is Tax Jurisdiction Code Initial'
    SESItmTaxJurisdictionIsInitial : Boolean;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Tax Jurisdiction'
    TaxJurisdiction : String(15);
    to_AccountAssignment : Association to many A_SrvcEntrShtAcctAssignment {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'Account Assignment'
  entity A_SrvcEntrShtAcctAssignment {
    @sap.display.format : 'UpperCase'
    @sap.label : 'Service Entry Sheet'
    key ServiceEntrySheet : String(10) not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Item Number of SES'
    @sap.quickinfo : 'Item Number of Service Entry Sheet'
    key ServiceEntrySheetItem : String(5) not null;
    @sap.display.format : 'NonNegative'
    @sap.label : 'Account Assgmt No.'
    @sap.quickinfo : 'Sequential Number of Account Assignment'
    key AccountAssignment : String(2) not null;
    @sap.label : 'Key'
    @sap.quickinfo : 'UUID serving as key (parent key, root key)'
    AccountAssignmentUUID : UUID;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purch. Organization'
    @sap.quickinfo : 'Purchasing Organization'
    PurchasingOrganization : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Purchasing Group'
    PurchasingGroup : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Plant'
    Plant : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Business Area'
    BusinessArea : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Commitment item'
    @sap.quickinfo : 'Commitment Item'
    CommitmentItem : String(24);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Controlling Area'
    ControllingArea : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Cost Center'
    CostCenter : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Cost Object'
    CostObject : String(12);
    @sap.display.format : 'UpperCase'
    @sap.label : 'User Name'
    CreatedByUser : String(12);
    @odata.Type : 'Edm.DateTimeOffset'
    @odata.Precision : 7
    @sap.label : 'Time Stamp'
    @sap.quickinfo : 'UTC Time Stamp in Long Form (YYYYMMDDhhmmssmmmuuun)'
    CreationDateTime : Timestamp;
    @sap.display.format : 'UpperCase'
    @sap.label : 'Earmarked Funds'
    @sap.quickinfo : 'Document Number for Earmarked Funds'
    EarmarkedFundsDocument : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Sub-number'
    @sap.quickinfo : 'Asset Subnumber'
    FixedAsset : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Functional Area'
    FunctionalArea : String(16);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Fund'
    Fund : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Funds Center'
    FundsCenter : String(16);
    @sap.display.format : 'UpperCase'
    @sap.label : 'G/L Account'
    @sap.quickinfo : 'G/L Account Number'
    GLAccount : String(10);
    @sap.label : 'Deletion Indicator'
    @sap.quickinfo : 'Deletion Indicator: Purchasing Document Account Assignment'
    IsDeleted : Boolean;
    @odata.Type : 'Edm.DateTimeOffset'
    @odata.Precision : 7
    @sap.label : 'Time Stamp'
    @sap.quickinfo : 'UTC Time Stamp in Long Form (YYYYMMDDhhmmssmmmuuun)'
    LastChangeDateTime : Timestamp;
    @sap.display.format : 'UpperCase'
    @sap.label : 'User Name'
    LastChangedByUser : String(12);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Asset'
    @sap.quickinfo : 'Main Asset Number'
    MasterFixedAsset : String(12);
    @sap.label : 'Distribution (%)'
    @sap.quickinfo : 'Distribution percentage in the case of multiple acct assgt'
    MultipleAcctAssgmtDistrPercent : Decimal(3, 1);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Counter'
    @sap.quickinfo : 'Internal counter'
    NetworkActivityInternalID : String(8);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Order'
    @sap.quickinfo : 'Order Number'
    OrderID : String(12);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Partner'
    @sap.quickinfo : 'Partner account number'
    PartnerAccountNumber : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Profit Center'
    ProfitCenter : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Profitab. Segmt No.'
    @sap.quickinfo : 'Profitability Segment Number (CO-PA)'
    ProfitabilitySegment : String(10);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Network'
    @sap.quickinfo : 'Network Number for Account Assignment'
    ProjectNetwork : String(12);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Opertn Task List No.'
    @sap.quickinfo : 'Routing Number of Operations in the Order'
    ProjectNetworkInternalID : String(10);
    @sap.unit : 'QuantityUnit'
    @sap.label : 'Quantity'
    Quantity : Decimal(13, 3);
    @sap.label : 'Unit of Measure'
    @sap.quickinfo : 'Unit of Measure for Service Entry Statement'
    @sap.semantics : 'unit-of-measure'
    QuantityUnit : String(3);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Real Estate Key'
    @sap.quickinfo : 'Internal Key for Real Estate Object'
    RealEstateObject : String(40);
    @sap.display.format : 'NonNegative'
    @sap.label : 'PO Item Acc Ass'
    @sap.quickinfo : 'Account Assignment Number of the Referenced PO Item'
    RefDocAccountAssignment : String(2);
    @sap.display.format : 'UpperCase'
    @sap.label : 'SD Document'
    @sap.quickinfo : 'Sales and Distribution Document Number'
    SalesOrder : String(10);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Item'
    @sap.quickinfo : 'Sales Document Item'
    SalesOrderItem : String(6);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Schedule Line Number'
    SalesOrderScheduleLine : String(4);
    @sap.label : 'Key'
    @sap.quickinfo : 'UUID serving as key (parent key, root key)'
    ServiceEntrySheetItemUUID : UUID;
    @sap.label : 'Key'
    @sap.quickinfo : 'UUID serving as key (parent key, root key)'
    ServiceEntrySheetUUID : UUID;
    @sap.display.format : 'NonNegative'
    @sap.label : 'WBS Internal ID'
    @sap.quickinfo : 'WBS Element'
    WBSElementInternalID : String(8);
    @sap.display.format : 'UpperCase'
    @sap.label : 'WBS Element'
    @sap.quickinfo : 'Work Breakdown Structure Element (WBS Element)'
    WBSElement : String(24);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Service Doc. Type'
    @sap.quickinfo : 'Service Document Type'
    ServiceDocumentType : String(4);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Service Document'
    @sap.quickinfo : 'Service Document ID'
    ServiceDocument : String(10);
    @sap.display.format : 'NonNegative'
    @sap.label : 'Service Doc. Item'
    @sap.quickinfo : 'Service Document Item ID'
    ServiceDocumentItem : String(6);
    @sap.display.format : 'UpperCase'
    @sap.label : 'Currency'
    @sap.quickinfo : 'Currency Key'
    @sap.semantics : 'currency-code'
    Currency : String(5);
    @sap.unit : 'Currency'
    @sap.label : 'Net Amount'
    @sap.quickinfo : 'Net Amount in Transaction Currency'
    NetAmount : Decimal(14, 3);
  };

  @cds.external : true
  type ChangeStatusExportParameters {
    @sap.label : 'Approval Status'
    @sap.creatable : 'false'
    @sap.updatable : 'false'
    @sap.sortable : 'false'
    @sap.filterable : 'false'
    Approvalstatus : String(2) not null;
  };

  @cds.external : true
  action SubmitForApproval(
    @sap.label : 'Service Entry Sheet'
    ServiceEntrySheet : String(10)
  ) returns ChangeStatusExportParameters;

  @cds.external : true
  action RevokeApproval(
    @sap.label : 'Service Entry Sheet'
    ServiceEntrySheet : String(10),
    @sap.label : 'Posting Date'
    PostingDate : String(8)
  ) returns ChangeStatusExportParameters;

  @cds.external : true
  action WithdrawFromApproval(
    @sap.label : 'Service Entry Sheet'
    ServiceEntrySheet : String(10)
  ) returns ChangeStatusExportParameters;
};

