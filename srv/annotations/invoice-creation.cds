using {AISP.srv.InvoiceCreation.InvoiceCreationService as InvoiceCreationService} from '../invoice-creation-service';

// === GRNList Annotations ===
annotate InvoiceCreationService.GRNList with {
    MaterialDocumentNumber @Common.Label: '{i18n>InvoiceCreation.MaterialDocumentNumber}';
    MaterialDocumentYear   @Common.Label: '{i18n>InvoiceCreation.MaterialDocumentYear}';
    GRNDate                @Common.Label: '{i18n>InvoiceCreation.GRNDate}'  @UI.DateFormat: 'Date';
    PurchasingDocument     @Common.Label: '{i18n>InvoiceCreation.PurchasingDocument}';
    PurchasingDocumentItem @Common.Label: '{i18n>InvoiceCreation.PurchasingDocumentItem}';
    Quantity               @Common.Label: '{i18n>InvoiceCreation.Quantity}';
};

// === InvoiceHeaders Annotations ===
annotate InvoiceCreationService.InvoiceHeaders with {
    PurchasingDocument          @Common.Label: '{i18n>InvoiceCreation.PurchasingDocument}';
    Indicatorr                  @Common.Label: '{i18n>InvoiceCreation.Indicatorr}';
    Supplier                    @Common.Label: '{i18n>InvoiceCreation.Supplier}';
    PurchasingDocumentCondition @Common.Label: '{i18n>InvoiceCreation.PurchasingDocumentCondition}';
    CreatedByUser               @Common.Label: '{i18n>InvoiceCreation.CreatedByUser}';
    BuyerEmail                  @Common.Label: '{i18n>InvoiceCreation.BuyerEmail}';
    PurchasingDocumentCategory  @Common.Label: '{i18n>InvoiceCreation.PurchasingDocumentCategory}';
    InvoiceType                 @Common.Label: '{i18n>InvoiceCreation.InvoiceType}';
    TotalPOAmount               @Common.Label: '{i18n>InvoiceCreation.TotalPOAmount}';
    TotalInvoiceAmount          @Common.Label: '{i18n>InvoiceCreation.TotalInvoiceAmount}';
    InvoiceDue                  @Common.Label: '{i18n>InvoiceCreation.InvoiceDue}';
    FreightOther                @Common.Label: '{i18n>InvoiceCreation.FreightOther}';
    ConditionCategory           @Common.Label: '{i18n>InvoiceCreation.ConditionCategory}';
    PurchasingDocumentType      @Common.Label: '{i18n>InvoiceCreation.PurchasingDocumentType}';
    CompanyCode                 @Common.Label: '{i18n>InvoiceCreation.CompanyCode}';
    CompanyCodeName             @Common.Label: '{i18n>InvoiceCreation.CompanyCodeName}';
    Country                     @Common.Label: '{i18n>InvoiceCreation.Country}';
    SupplierFullName            @Common.Label: '{i18n>InvoiceCreation.SupplierFullName}';
    EmailAddress                @Common.Label: '{i18n>InvoiceCreation.EmailAddress}';
    SupplierAccountGroup        @Common.Label: '{i18n>InvoiceCreation.SupplierAccountGroup}';
    AccountGroupName            @Common.Label: '{i18n>InvoiceCreation.AccountGroupName}';
    PurchaseContract            @Common.Label: '{i18n>InvoiceCreation.PurchaseContract}';
    PurchasingGroup             @Common.Label: '{i18n>InvoiceCreation.PurchasingGroup}';
    PurchasingOrganization      @Common.Label: '{i18n>InvoiceCreation.PurchasingOrganization}';
    IncotermsClassification     @Common.Label: '{i18n>InvoiceCreation.IncotermsClassification}';
    IncotermsClassificationName @Common.Label: '{i18n>InvoiceCreation.IncotermsClassificationName}';
    DocumentCurrency            @Common.Label: '{i18n>InvoiceCreation.DocumentCurrency}';
    OverallInvoiceStatus        @Common.Label: '{i18n>InvoiceCreation.OverallInvoiceStatus}';
};

// === InvoiceItems Annotations ===
annotate InvoiceCreationService.InvoiceItems with {
    PurchasingDocument             @Common.Label: '{i18n>InvoiceCreation.PurchasingDocument}';
    PurchasingDocumentItem         @Common.Label: '{i18n>InvoiceCreation.PurchasingDocumentItem}';
    Indicatorr                     @Common.Label: '{i18n>InvoiceCreation.Indicatorr}';
    Supplier                       @Common.Label: '{i18n>InvoiceCreation.Supplier}';
    PurchasingDocumentCondition    @Common.Label: '{i18n>InvoiceCreation.PurchasingDocumentCondition}';
    Material                       @Common.Label: '{i18n>InvoiceCreation.Material}';
    PurchasingDocumentItemText     @Common.Label: '{i18n>InvoiceCreation.PurchasingDocumentItemText}';
    Plant                          @Common.Label: '{i18n>InvoiceCreation.Plant}';
    PlantName                      @Common.Label: '{i18n>InvoiceCreation.PlantName}';
    StorageLocation                @Common.Label: '{i18n>InvoiceCreation.StorageLocation}';
    MaterialGroup                  @Common.Label: '{i18n>InvoiceCreation.MaterialGroup}';
    InvoiceItemType                @Common.Label: '{i18n>InvoiceCreation.InvoiceItemType}';
    OrderQuantity                  @Common.Label: '{i18n>InvoiceCreation.OrderQuantity}';
    RecievedQty                    @Common.Label: '{i18n>InvoiceCreation.RecievedQty}';
    InvoicedQty                    @Common.Label: '{i18n>InvoiceCreation.InvoicedQty}';
    FreightQty                     @Common.Label: '{i18n>InvoiceCreation.FreightQty}';
    FreightAmount                  @Common.Label: '{i18n>InvoiceCreation.FreightAmount}';
    OrderQuantityUnit              @Common.Label: '{i18n>InvoiceCreation.OrderQuantityUnit}';
    NetPriceQuantity               @Common.Label: '{i18n>InvoiceCreation.NetPriceQuantity}';
    OrderPriceUnit                 @Common.Label: '{i18n>InvoiceCreation.OrderPriceUnit}';
    IsCompletelyDelivered          @Common.Label: '{i18n>InvoiceCreation.IsCompletelyDelivered}';
    IsFinallyInvoiced              @Common.Label: '{i18n>InvoiceCreation.IsFinallyInvoiced}';
    GoodsReceiptIsExpected         @Common.Label: '{i18n>InvoiceCreation.GoodsReceiptIsExpected}';
    InvoiceIsExpected              @Common.Label: '{i18n>InvoiceCreation.InvoiceIsExpected}';
    OutwardDeliveryIsComplete      @Common.Label: '{i18n>InvoiceCreation.OutwardDeliveryIsComplete}';
    InvoiceIsGoodsReceiptBased     @Common.Label: '{i18n>InvoiceCreation.InvoiceIsGoodsReceiptBased}';
    GoodsReceiptIsNonValuated      @Common.Label: '{i18n>InvoiceCreation.GoodsReceiptIsNonValuated}';
    ProductType                    @Common.Label: '{i18n>InvoiceCreation.ProductType}';
    MaterialType                   @Common.Label: '{i18n>InvoiceCreation.MaterialType}';
    PurchaseContract               @Common.Label: '{i18n>InvoiceCreation.PurchaseContract}';
    SupplierConfirmationControlKey @Common.Label: '{i18n>InvoiceCreation.SupplierConfirmationControlKey}';
    NetAmount                      @Common.Label: '{i18n>InvoiceCreation.NetAmount}';
    DocumentCurrency               @Common.Label: '{i18n>InvoiceCreation.DocumentCurrency}';
    GrossAmount                    @Common.Label: '{i18n>InvoiceCreation.GrossAmount}';
    NetPriceAmount                 @Common.Label: '{i18n>InvoiceCreation.NetPriceAmount}';
};
