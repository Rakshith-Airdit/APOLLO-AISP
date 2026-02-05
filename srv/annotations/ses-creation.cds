using {AISP.srv.SESCreationService.SESCreationService as SESCreationService} from '../ses-creation-service';

// === SES Headers Annotations ===
annotate SESCreationService.SESHeaders with {
    PurchasingDocument           @Common.Label: '{i18n>SESCreation.PurchasingDocument}';
    PurchasingDocumentCategory   @Common.Label: '{i18n>SESCreation.PurchasingDocumentCategory}'  @UI.HiddenFilter: true;
    PurchasingDocumentType       @Common.Label: '{i18n>SESCreation.PurchasingDocumentType}'      @UI.HiddenFilter: true;
    POType                       @Common.Label: '{i18n>SESCreation.POType}';
    TotalOrderQty                @Common.Label: '{i18n>SESCreation.TotalOrderQty}';
    TotalServicedQty             @Common.Label: '{i18n>SESCreation.TotalServicedQty}';
    CompanyCode                  @Common.Label: '{i18n>SESCreation.CompanyCode}';
    CompanyCodeName              @Common.Label: '{i18n>SESCreation.CompanyCodeName}';
    Country                      @Common.Label: '{i18n>SESCreation.Country}'                     @UI.HiddenFilter: true;
    TaxReturnCountry             @Common.Label: '{i18n>SESCreation.TaxReturnCountry}'            @UI.HiddenFilter: true;
    BuyerEmail                   @Common.Label: '{i18n>SESCreation.BuyerEmail}'                  @UI.HiddenFilter: true;
    Supplier                     @Common.Label: '{i18n>SESCreation.Supplier}';
    SupplierFullName             @Common.Label: '{i18n>SESCreation.SupplierFullName}';
    Language                     @Common.Label: '{i18n>SESCreation.Language}'                    @UI.HiddenFilter: true;
    SupplierAccountGroup         @Common.Label: '{i18n>SESCreation.SupplierAccountGroup}'        @UI.HiddenFilter: true;
    EmailAddress                 @Common.Label: '{i18n>SESCreation.EmailAddress}'                @UI.HiddenFilter: true;
    PurchasingOrganization       @Common.Label: '{i18n>SESCreation.PurchasingOrganization}';
    PurchasingGroup              @Common.Label: '{i18n>SESCreation.PurchasingGroup}';
    DocumentCurrency             @Common.Label: '{i18n>SESCreation.DocumentCurrency}';
    PODate                       @Common.Label: '{i18n>SESCreation.PODate}';
    ValidityStartDate            @Common.Label: '{i18n>SESCreation.ValidityStartDate}';
    ValidityEndDate              @Common.Label: '{i18n>SESCreation.ValidityEndDate}';
    Incoterm                     @Common.Label: '{i18n>SESCreation.Incoterm}';
    IncotermText                 @Common.Label: '{i18n>SESCreation.IncotermText}'                @UI.HiddenFilter: true;
    PurchasingProcessingStatus   @Common.Label: '{i18n>SESCreation.PurchasingProcessingStatus}'  @UI.HiddenFilter: true;
    ServicePeriodStartDate       @Common.Label: '{i18n>SESCreation.ServicePeriodStartDate}';
    ServicePeriodEndDate         @Common.Label: '{i18n>SESCreation.ServicePeriodEndDate}';
    QuantityRequestedForApproval @Common.Label: '{i18n>SESCreation.QuantityRequestedForApproval}';
    TotalServiceEntrySheetValue  @Common.Label: '{i18n>SESCreation.TotalServiceEntrySheetValue}';
};

// === SES Items Annotations ===
annotate SESCreationService.SESItems with {
    PurchasingDocument              @Common.Label: '{i18n>SESCreation.PurchasingDocument}';
    PurchasingDocumentItem          @Common.Label: '{i18n>SESCreation.PurchasingDocumentItem}';
    PurchasingDocumentCategory      @Common.Label: '{i18n>SESCreation.PurchasingDocumentCategory}'      @UI.HiddenFilter: true;
    PurchasingDocumentDeletionCode  @Common.Label: '{i18n>SESCreation.PurchasingDocumentDeletionCode}'  @UI.HiddenFilter: true;
    Material                        @Common.Label: '{i18n>SESCreation.Material}';
    MaterialName                    @Common.Label: '{i18n>SESCreation.MaterialName}';
    CompanyCode                     @Common.Label: '{i18n>SESCreation.CompanyCode}';
    Plant                           @Common.Label: '{i18n>SESCreation.Plant}';
    ServiceType                     @Common.Label: '{i18n>SESCreation.ServiceType}';
    ServicedQty                     @Common.Label: '{i18n>SESCreation.ServicedQty}';
    RemainingQty                    @Common.Label: '{i18n>SESCreation.RemainingQty}';
    Status                          @Common.Label: '{i18n>SESCreation.Status}';
    StorageLocation                 @Common.Label: '{i18n>SESCreation.StorageLocation}'                 @UI.HiddenFilter: true;
    MaterialGroup                   @Common.Label: '{i18n>SESCreation.MaterialGroup}'                   @UI.HiddenFilter: true;
    OrderQuantityUnit               @Common.Label: '{i18n>SESCreation.OrderQuantityUnit}';
    NetPriceQuantity                @Common.Label: '{i18n>SESCreation.NetPriceQuantity}'                @UI.HiddenFilter: true;
    DocumentCurrency                @Common.Label: '{i18n>SESCreation.DocumentCurrency}';
    ProductType                     @Common.Label: '{i18n>SESCreation.ProductType}';
    MaterialType                    @Common.Label: '{i18n>SESCreation.MaterialType}'                    @UI.HiddenFilter: true;
    IncotermsClassification         @Common.Label: '{i18n>SESCreation.IncotermsClassification}'         @UI.HiddenFilter: true;
    SupplierConfirmationControlKey  @Common.Label: '{i18n>SESCreation.SupplierConfirmationControlKey}'  @UI.HiddenFilter: true;
    BaseUnit                        @Common.Label: '{i18n>SESCreation.BaseUnit}'                        @UI.HiddenFilter: true;
    PurchasingDocumentItemCategory  @Common.Label: '{i18n>SESCreation.PurchasingDocumentItemCategory}'  @UI.HiddenFilter: true;
    OverallLimitAmount              @Common.Label: '{i18n>SESCreation.OverallLimitAmount}';
    OrderPriceUnit                  @Common.Label: '{i18n>SESCreation.OrderPriceUnit}'                  @UI.HiddenFilter: true;
    AccountAssignmentCategory       @Common.Label: '{i18n>SESCreation.AccountAssignmentCategory}'       @UI.HiddenFilter: true;
    NetAmount                       @Common.Label: '{i18n>SESCreation.NetAmount}';
    OrderQuantity                   @Common.Label: '{i18n>SESCreation.OrderQuantity}';
    ConfirmedQty                    @Common.Label: '{i18n>SESCreation.ConfirmedQty}';
    NetPriceAmount                  @Common.Label: '{i18n>SESCreation.NetPriceAmount}';
    TargetAmount                    @Common.Label: '{i18n>SESCreation.TargetAmount}';
    IsOrderAcknRqd                  @Common.Label: '{i18n>SESCreation.IsOrderAcknRqd}'                  @UI.HiddenFilter: true;
    StockType                       @Common.Label: '{i18n>SESCreation.StockType}'                       @UI.HiddenFilter: true;
    TaxCode                         @Common.Label: '{i18n>SESCreation.TaxCode}'                         @UI.HiddenFilter: true;
    CostCenter                      @Common.Label: '{i18n>SESCreation.CostCenter}'                      @UI.HiddenFilter: true;
    GLAccount                       @Common.Label: '{i18n>SESCreation.GLAccount}'                       @UI.HiddenFilter: true;
    ServicePeriodStartDate          @Common.Label: '{i18n>SESCreation.ServicePeriodStartDate}';
    ServicePeriodEndDate            @Common.Label: '{i18n>SESCreation.ServicePeriodEndDate}';
    PerformancePeriodStartDate      @Common.Label: '{i18n>SESCreation.PerformancePeriodStartDate}'      @UI.HiddenFilter: true;
    PerformancePeriodEndDate        @Common.Label: '{i18n>SESCreation.PerformancePeriodEndDate}'        @UI.HiddenFilter: true;
    QuantityRequestedForApproval    @Common.Label: '{i18n>SESCreation.QuantityRequestedForApproval}';
    CurrentQuantity                 @Common.Label: '{i18n>SESCreation.CurrentQuantity}';
};

// === SES Created Headers Annotations ===
annotate SESCreationService.SESCreatedHeaders with {
    ID                           @UI.Hidden   : true;
    ServiceEntrySheet            @Common.Label: '{i18n>SESCreation.ServiceEntrySheet}';
    PurchasingDocument           @Common.Label: '{i18n>SESCreation.PurchasingDocument}';
    PurchasingDocumentCategory   @Common.Label: '{i18n>SESCreation.PurchasingDocumentCategory}'  @UI.HiddenFilter: true;
    PurchasingDocumentType       @Common.Label: '{i18n>SESCreation.PurchasingDocumentType}'      @UI.HiddenFilter: true;
    POType                       @Common.Label: '{i18n>SESCreation.POType}';
    TotalOrderQty                @Common.Label: '{i18n>SESCreation.TotalOrderQty}';
    TotalServicedQty             @Common.Label: '{i18n>SESCreation.TotalServicedQty}';
    CompanyCode                  @Common.Label: '{i18n>SESCreation.CompanyCode}';
    CompanyCodeName              @Common.Label: '{i18n>SESCreation.CompanyCodeName}';
    Country                      @Common.Label: '{i18n>SESCreation.Country}'                     @UI.HiddenFilter: true;
    TaxReturnCountry             @Common.Label: '{i18n>SESCreation.TaxReturnCountry}'            @UI.HiddenFilter: true;
    BuyerEmail                   @Common.Label: '{i18n>SESCreation.BuyerEmail}'                  @UI.HiddenFilter: true;
    Supplier                     @Common.Label: '{i18n>SESCreation.Supplier}';
    SupplierFullName             @Common.Label: '{i18n>SESCreation.SupplierFullName}';
    Language                     @Common.Label: '{i18n>SESCreation.Language}'                    @UI.HiddenFilter: true;
    SupplierAccountGroup         @Common.Label: '{i18n>SESCreation.SupplierAccountGroup}'        @UI.HiddenFilter: true;
    EmailAddress                 @Common.Label: '{i18n>SESCreation.EmailAddress}'                @UI.HiddenFilter: true;
    PurchasingOrganization       @Common.Label: '{i18n>SESCreation.PurchasingOrganization}';
    PurchasingGroup              @Common.Label: '{i18n>SESCreation.PurchasingGroup}';
    DocumentCurrency             @Common.Label: '{i18n>SESCreation.DocumentCurrency}';
    PODate                       @Common.Label: '{i18n>SESCreation.PODate}';
    ValidityStartDate            @Common.Label: '{i18n>SESCreation.ValidityStartDate}';
    ValidityEndDate              @Common.Label: '{i18n>SESCreation.ValidityEndDate}';
    Incoterm                     @Common.Label: '{i18n>SESCreation.Incoterm}';
    IncotermText                 @Common.Label: '{i18n>SESCreation.IncotermText}'                @UI.HiddenFilter: true;
    PurchasingProcessingStatus   @Common.Label: '{i18n>SESCreation.PurchasingProcessingStatus}'  @UI.HiddenFilter: true;
    Status                       @Common.Label: '{i18n>SESCreation.Status}';
    TotalServiceEntrySheetValue  @Common.Label: '{i18n>SESCreation.TotalServiceEntrySheetValue}';
    ServicePeriodStartDate       @Common.Label: '{i18n>SESCreation.ServicePeriodStartDate}';
    ServicePeriodEndDate         @Common.Label: '{i18n>SESCreation.ServicePeriodEndDate}';
    QuantityRequestedForApproval @Common.Label: '{i18n>SESCreation.QuantityRequestedForApproval}';
    LastStatusSync               @Common.Label: '{i18n>SESCreation.LastStatusSync}'              @UI.Hidden      : true;
    StatusAge                    @Common.Label: '{i18n>SESCreation.StatusAge}'                   @UI.Hidden      : true;
    createdAt                    @Common.Label: '{i18n>SESCreation.CreatedAt}';
    createdBy                    @Common.Label: '{i18n>SESCreation.CreatedBy}';
    modifiedAt                   @Common.Label: '{i18n>SESCreation.ModifiedAt}';
    modifiedBy                   @Common.Label: '{i18n>SESCreation.ModifiedBy}';
};

// === SES Created Items Annotations ===
annotate SESCreationService.SESCreatedItems with {
    ID                           @UI.Hidden   : true;
    SESHeaderID                  @UI.Hidden   : true;
    PurchasingDocument           @Common.Label: '{i18n>SESCreation.PurchasingDocument}';
    PurchasingDocumentItem       @Common.Label: '{i18n>SESCreation.PurchasingDocumentItem}';
    Material                     @Common.Label: '{i18n>SESCreation.Material}';
    MaterialName                 @Common.Label: '{i18n>SESCreation.MaterialName}';
    CompanyCode                  @Common.Label: '{i18n>SESCreation.CompanyCode}';
    Plant                        @Common.Label: '{i18n>SESCreation.Plant}';
    ServiceType                  @Common.Label: '{i18n>SESCreation.ServiceType}';
    ServicedQty                  @Common.Label: '{i18n>SESCreation.ServicedQty}';
    RemainingQty                 @Common.Label: '{i18n>SESCreation.RemainingQty}';
    Status                       @Common.Label: '{i18n>SESCreation.Status}';
    StorageLocation              @Common.Label: '{i18n>SESCreation.StorageLocation}'  @UI.HiddenFilter: true;
    MaterialGroup                @Common.Label: '{i18n>SESCreation.MaterialGroup}'    @UI.HiddenFilter: true;
    OrderQuantityUnit            @Common.Label: '{i18n>SESCreation.OrderQuantityUnit}';
    DocumentCurrency             @Common.Label: '{i18n>SESCreation.DocumentCurrency}';
    ProductType                  @Common.Label: '{i18n>SESCreation.ProductType}';
    OverallLimitAmount           @Common.Label: '{i18n>SESCreation.OverallLimitAmount}';
    NetAmount                    @Common.Label: '{i18n>SESCreation.NetAmount}';
    OrderQuantity                @Common.Label: '{i18n>SESCreation.OrderQuantity}';
    ConfirmedQty                 @Common.Label: '{i18n>SESCreation.ConfirmedQty}';
    NetPriceAmount               @Common.Label: '{i18n>SESCreation.NetPriceAmount}';
    TargetAmount                 @Common.Label: '{i18n>SESCreation.TargetAmount}';
    TaxCode                      @Common.Label: '{i18n>SESCreation.TaxCode}'          @UI.HiddenFilter: true;
    CostCenter                   @Common.Label: '{i18n>SESCreation.CostCenter}'       @UI.HiddenFilter: true;
    GLAccount                    @Common.Label: '{i18n>SESCreation.GLAccount}'        @UI.HiddenFilter: true;
    ServicePeriodStartDate       @Common.Label: '{i18n>SESCreation.ServicePeriodStartDate}';
    ServicePeriodEndDate         @Common.Label: '{i18n>SESCreation.ServicePeriodEndDate}';
    QuantityRequestedForApproval @Common.Label: '{i18n>SESCreation.QuantityRequestedForApproval}';
    CurrentQuantity              @Common.Label: '{i18n>SESCreation.CurrentQuantity}';
    createdAt                    @Common.Label: '{i18n>SESCreation.CreatedAt}';
    createdBy                    @Common.Label: '{i18n>SESCreation.CreatedBy}';
};

// === Service Entry Sheet Annotations ===
annotate SESCreationService.ServiceEntrySheet with {
    ServiceEntrySheet     @Common.Label: '{i18n>SESCreation.ServiceEntrySheet}';
    ServiceEntrySheetName @Common.Label: '{i18n>SESCreation.ServiceEntrySheetName}';
    ApprovalStatus        @Common.Label: '{i18n>SESCreation.ApprovalStatus}';
    IsDeleted             @Common.Label: '{i18n>SESCreation.IsDeleted}'         @UI.HiddenFilter: true;
    PostingDate           @Common.Label: '{i18n>SESCreation.PostingDate}';
    PurchaseOrder         @Common.Label: '{i18n>SESCreation.PurchaseOrder}';
    OriginObjectType      @Common.Label: '{i18n>SESCreation.OriginObjectType}'  @UI.HiddenFilter: true;
    CreatedByUser         @Common.Label: '{i18n>SESCreation.CreatedByUser}';
    CreationDate          @Common.Label: '{i18n>SESCreation.CreationDate}';
    LastChangeDate        @Common.Label: '{i18n>SESCreation.LastChangeDate}';
    LastChangedByUser     @Common.Label: '{i18n>SESCreation.LastChangedByUser}';
};

// === Service Entry Sheet Item Annotations ===
annotate SESCreationService.ServiceEntrySheetItem with {
    ServiceEntrySheet         @Common.Label: '{i18n>SESCreation.ServiceEntrySheet}';
    ServiceEntrySheetItem     @Common.Label: '{i18n>SESCreation.ServiceEntrySheetItem}';
    ServicePerformanceDate    @Common.Label: '{i18n>SESCreation.ServicePerformanceDate}';
    ServicePerformanceEndDate @Common.Label: '{i18n>SESCreation.ServicePerformanceEndDate}';
    PurchaseOrder             @Common.Label: '{i18n>SESCreation.PurchaseOrder}';
    PurchaseOrderItem         @Common.Label: '{i18n>SESCreation.PurchaseOrderItem}';
    ConfirmedQuantity         @Common.Label: '{i18n>SESCreation.ConfirmedQuantity}';
    QuantityUnit              @Common.Label: '{i18n>SESCreation.QuantityUnit}';
    NetPriceAmount            @Common.Label: '{i18n>SESCreation.NetPriceAmount}';
    IsDeleted                 @Common.Label: '{i18n>SESCreation.IsDeleted}'         @UI.HiddenFilter: true;
    ServicePerformer          @Common.Label: '{i18n>SESCreation.ServicePerformer}'  @UI.HiddenFilter: true;
    ServiceEntrySheetItemDesc @Common.Label: '{i18n>SESCreation.ServiceEntrySheetItemDesc}';
    LastChangeDate            @Common.Label: '{i18n>SESCreation.LastChangeDate}';
};

// === SES Comments Annotations ===
annotate SESCreationService.SESComments with {
    ID                 @UI.Hidden   : true;
    SESHeaderID        @UI.Hidden   : true;
    PurchasingDocument @Common.Label: '{i18n>SESCreation.PurchasingDocument}';
    CommentMessage     @Common.Label: '{i18n>SESCreation.CommentMessage}';
    createdAt          @Common.Label: '{i18n>SESCreation.CreatedAt}';
    createdBy          @Common.Label: '{i18n>SESCreation.CreatedBy}';
};

// === SES Attachments Annotations ===
annotate SESCreationService.SESAttachments with {
    ID                     @UI.Hidden   : true;
    application            @Common.Label: '{i18n>SESCreation.Application}'            @UI.HiddenFilter: true;
    applicationPrimaryKey  @Common.Label: '{i18n>SESCreation.ApplicationPrimaryKey}'  @UI.HiddenFilter: true;
    url                    @Common.Label: '{i18n>SESCreation.URL}'                    @UI.Hidden      : true;
    content                @UI.Hidden   : true;
    mimeType               @Common.Label: '{i18n>SESCreation.MimeType}';
    filename               @Common.Label: '{i18n>SESCreation.Filename}';
    hash                   @Common.Label: '{i18n>SESCreation.Hash}'                   @UI.Hidden      : true;
    status                 @Common.Label: '{i18n>SESCreation.Status}';
    createdAt              @Common.Label: '{i18n>SESCreation.CreatedAt}';
    createdBy              @Common.Label: '{i18n>SESCreation.CreatedBy}';
};

// === SES Creation Logs Annotations ===
annotate SESCreationService.SESCreationLogs with {
    ID                 @UI.Hidden   : true;
    ServiceEntrySheet  @Common.Label: '{i18n>SESCreation.ServiceEntrySheet}';
    SESHeaderID        @UI.Hidden   : true;
    PurchasingDocument @Common.Label: '{i18n>SESCreation.PurchasingDocument}';
    Action             @Common.Label: '{i18n>SESCreation.Action}';
    Comment            @Common.Label: '{i18n>SESCreation.Comment}';
    Status             @Common.Label: '{i18n>SESCreation.Status}';
    Amount             @Common.Label: '{i18n>SESCreation.Amount}';
    createdAt          @Common.Label: '{i18n>SESCreation.CreatedAt}';
    createdBy          @Common.Label: '{i18n>SESCreation.CreatedBy}';
};

// === Rejection Comments Annotations ===
annotate SESCreationService.RejectionComments with {
    Serviceentrysheet    @Common.Label: '{i18n>SESCreation.ServiceEntrySheet}';
    Rejectioncomment     @Common.Label: '{i18n>SESCreation.RejectionComment}';
    Rejectioncommenttype @Common.Label: '{i18n>SESCreation.RejectionCommentType}';
    Rejectionreason      @Common.Label: '{i18n>SESCreation.RejectionReason}';
    Changedat            @Common.Label: '{i18n>SESCreation.ChangedAt}';
    Changedby            @Common.Label: '{i18n>SESCreation.ChangedBy}';
    Createdat            @Common.Label: '{i18n>SESCreation.CreatedAt}';
    Createdby            @Common.Label: '{i18n>SESCreation.CreatedBy}';
};

// === Actions ===
annotate SESCreationService.createSES with @(UI.Identification: [
    {
        $Type: 'UI.DataField',
        Value: header.PurchasingDocument,
        Label: '{i18n>SESCreation.PurchasingDocument}'
    },
    {
        $Type: 'UI.DataField',
        Value: comment,
        Label: '{i18n>SESCreation.Comment}'
    }
]);

annotate SESCreationService.updateSES with @(UI.Identification: [
    {
        $Type: 'UI.DataField',
        Value: headerID,
        Label: '{i18n>SESCreation.HeaderID}'
    },
    {
        $Type: 'UI.DataField',
        Value: header.PurchasingDocument,
        Label: '{i18n>SESCreation.PurchasingDocument}'
    }
]);

annotate SESCreationService.uploadFile with @(UI.Identification: [
    {
        $Type: 'UI.DataField',
        Value: fileName,
        Label: '{i18n>SESCreation.FileName}'
    },
    {
        $Type: 'UI.DataField',
        Value: applicationPrimaryKey,
        Label: '{i18n>SESCreation.ApplicationPrimaryKey}'
    }
]);