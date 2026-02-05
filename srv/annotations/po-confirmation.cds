using {AISP.srv.POConfirm.POConfirmationService as POConfirmationService} from '../po-confirmation-service';


annotate POConfirmationService.POHeaders with {
    PurchasingDocument          @Common.Label   : '{i18n>POConfirmation.PurchasingDocument}';
    confirm_ac                  @Common.Label: '{i18n>POConfirmation.confirm_ac}'                  @UI.Hidden      : true  @UI.HiddenFilter: true;
    Delete_mc                   @Common.Label: '{i18n>POConfirmation.Delete_mc}'                   @UI.Hidden      : true  @UI.HiddenFilter: true;
    Update_mc                   @Common.Label: '{i18n>POConfirmation.Update_mc}'                   @UI.Hidden      : true  @UI.HiddenFilter: true;
    to_Item_oc                  @Common.Label: '{i18n>POConfirmation.to_Item_oc}'                  @UI.Hidden      : true  @UI.HiddenFilter: true;
    PurchasingDocumentCategory  @Common.Label: '{i18n>POConfirmation.PurchasingDocumentCategory}'  @UI.HiddenFilter: true;
    PurchasingDocumentType      @Common.Label: '{i18n>POConfirmation.PurchasingDocumentType}'      @UI.HiddenFilter: true;
    CompanyCode                 @Common.Label   : '{i18n>POConfirmation.CompanyCode}';
    CompanyCodeName             @Common.Label   : '{i18n>POConfirmation.CompanyCodeName}';
    Country                     @Common.Label   : '{i18n>POConfirmation.Country}';
    ContractType                @Common.Label: '{i18n>POConfirmation.ContractType}'                @UI.HiddenFilter: true;
    TotalPoAmount               @Common.Label: '{i18n>POConfirmation.TotalPoAmount}'               @UI.HiddenFilter: true;
    Status                      @Common.Label   : '{i18n>POConfirmation.Status}';
    CreatedByUser               @Common.Label   : '{i18n>POConfirmation.CreatedByUser}';
    Supplier                    @Common.Label: '{i18n>POConfirmation.Supplier}'                    @UI.HiddenFilter: true;
    SupplierName                @Common.Label: '{i18n>POConfirmation.SupplierName}'                @UI.HiddenFilter: true;
    EmailAddress                @Common.Label: '{i18n>POConfirmation.EmailAddress}'                @UI.HiddenFilter: true;
    SupplierAccountGroup        @Common.Label: '{i18n>POConfirmation.SupplierAccountGroup}'        @UI.HiddenFilter: true;
    AccountGroupName            @Common.Label: '{i18n>POConfirmation.AccountGroupName}'            @UI.HiddenFilter: true;
    PurchasingOrganization      @Common.Label   : '{i18n>POConfirmation.PurchasingOrganization}';
    PurchasingGroup             @Common.Label   : '{i18n>POConfirmation.PurchasingGroup}';
    DocumentCurrency            @Common.Label   : '{i18n>POConfirmation.DocumentCurrency}';
    PurchasingDocumentOrderDate @Common.Label   : '{i18n>POConfirmation.PurchasingDocumentOrderDate}';
    PurchaseContract            @Common.Label   : '{i18n>POConfirmation.PurchaseContract}';
    Incoterm                    @Common.Label   : '{i18n>POConfirmation.Incoterm}';
    IncotermText                @Common.Label   : '{i18n>POConfirmation.IncotermText}' @UI.HiddenFilter: true;
    IncotermLocation            @Common.Label   : '{i18n>POConfirmation.IncotermLocation}' @UI.HiddenFilter: true;
    PaymentTerms                @Common.Label   : '{i18n>POConfirmation.PaymentTerms}';
    RejectionCount              @UI.HiddenFilter: true;
    BuyerEmail                  @UI.HiddenFilter: true;
    flag                        @UI.Hidden   : true                                                @Common.Label   : '{i18n>POConfirmation.Flag}';

};

annotate POConfirmationService.POItems with {
    PurchasingDocumentItem @Common.Label: '{i18n>POConfirmation.PurchasingDocumentItem}';
    confirm_sch_ac         @Common.Label: '{i18n>POConfirmation.confirm_sch_ac}'  @UI.Hidden: true  @UI.HiddenFilter: true;
    Delete_mc              @Common.Label: '{i18n>POConfirmation.Delete_mc}'       @UI.Hidden: true  @UI.HiddenFilter: true;
    Update_mc              @Common.Label: '{i18n>POConfirmation.Update_mc}'       @UI.Hidden: true  @UI.HiddenFilter: true;
    to_Schedule_oc         @Common.Label: '{i18n>POConfirmation.to_Schedule_oc}'  @UI.Hidden: true  @UI.HiddenFilter: true;
    ItemType               @Common.Label: '{i18n>POConfirmation.ItemType}';
    MaterialCode           @Common.Label: '{i18n>POConfirmation.MaterialCode}';
    Plant                  @Common.Label: '{i18n>POConfirmation.Plant}';
    PlantName              @Common.Label: '{i18n>POConfirmation.PlantName}';
    ItemDescription        @Common.Label: '{i18n>POConfirmation.ItemDescription}';
    UOM                    @Common.Label: '{i18n>POConfirmation.UOM}';
    OrderedQuantity        @Common.Label: '{i18n>POConfirmation.OrderedQuantity}';
    ConfirmedQty           @Common.Label: '{i18n>POConfirmation.ConfirmedQty}';
    TargetQuantity         @Common.Label: '{i18n>POConfirmation.TargetQuantity}';
    RemainingQty           @Common.Label: '{i18n>POConfirmation.RemainingQty}';
    DocumentCurrency       @Common.Label: '{i18n>POConfirmation.DocumentCurrency}';
    DeliveryDate           @Common.Label: '{i18n>POConfirmation.DeliveryDate}';
    NetPrice               @Common.Label: '{i18n>POConfirmation.NetPrice}';
    Status                 @Common.Label: '{i18n>POConfirmation.Status}';
    ItemTotalAmount        @Common.Label: '{i18n>POConfirmation.ItemTotalAmount}';
    TaxCode                @Common.Label: '{i18n>POConfirmation.TaxCode}';
    ProductType            @Common.Label: '{i18n>POConfirmation.ProductType}';
    isConfirmed            @UI.Hidden   : true;
    isMaterial             @UI.Hidden   : true;
    DeliveryDateTo         @UI.Hidden   : true;
    DeliverQuantity        @UI.Hidden   : true;
    DeliverDate            @UI.Hidden   : true;
    ServicePeriodEndDt     @UI.Hidden   : true;
    ServicePeriodStartDt   @UI.Hidden   : true;
    isRejected             @UI.Hidden   : true;
};

annotate POConfirmationService.POScheduleItems with {
    PurchasingDocumentItem     @Common.Label: '{i18n>POConfirmation.PurchasingDocumentItem}';
    ScheduleLine               @Common.Label: '{i18n>POConfirmation.ScheduleLine}';
    Delete_mc                  @Common.Label: '{i18n>POConfirmation.Delete_mc}'  @UI.Hidden: true  @UI.HiddenFilter: true;
    Update_mc                  @Common.Label: '{i18n>POConfirmation.Update_mc}'  @UI.Hidden: true  @UI.HiddenFilter: true;
    PurchasingDocumentCategory @Common.Label: '{i18n>POConfirmation.PurchasingDocumentCategory}';
    ItemType                   @Common.Label: '{i18n>POConfirmation.ItemType}';
    MaterialCode               @Common.Label: '{i18n>POConfirmation.MaterialCode}';
    ItemDescription            @Common.Label: '{i18n>POConfirmation.ItemDescription}';
    UOM                        @Common.Label: '{i18n>POConfirmation.UOM}';
    TargetQuantity             @Common.Label: '{i18n>POConfirmation.TargetQuantity}';
    OrderQuantity              @Common.Label: '{i18n>POConfirmation.OrderQuantity}';
    ConfirmedQty               @Common.Label: '{i18n>POConfirmation.ConfirmedQty}';
    RemainingQty               @Common.Label: '{i18n>POConfirmation.RemainingQty}';
    ConfirmationId             @Common.Label: '{i18n>POConfirmation.ConfirmationId}';
    DocumentCurrency           @Common.Label: '{i18n>POConfirmation.DocumentCurrency}';
    NetPriceAmount             @Common.Label: '{i18n>POConfirmation.NetPriceAmount}';
    Status                     @Common.Label: '{i18n>POConfirmation.Status}';
    SlItemAmount               @Common.Label: '{i18n>POConfirmation.SlItemAmount}';
    TaxCode                    @Common.Label: '{i18n>POConfirmation.TaxCode}';
    ProductType                @Common.Label: '{i18n>POConfirmation.ProductType}';
    ScheduleLineDeliveryDate   @Common.Label: '{i18n>POConfirmation.ScheduleLineDeliveryDate}';
    ScheduleQuantity           @Common.Label: '{i18n>POConfirmation.ScheduleQuantity}';
    UnitOfMeasure              @Common.Label: '{i18n>POConfirmation.UnitOfMeasure}';
    isConfirmed                @UI.Hidden   : true;
    isMaterial                 @UI.Hidden   : true;
    DeliverQuantity            @UI.Hidden   : true;
    DeliverDate                @UI.Hidden   : true;
    isRejected                 @UI.Hidden   : true;
};


annotate POConfirmationService.POConfirmationHeader with {
    ID                          @UI.Hidden   : true;
    PurchasingDocument          @Common.Label: '{i18n>POConfirmation.PurchasingDocument}';
    ConfirmationID              @Common.Label: '{i18n>POConfirmation.ConfirmationID}';
    Status                      @Common.Label: '{i18n>POConfirmation.Status}';
    PurchasingDocumentType      @Common.Label: '{i18n>POConfirmation.PurchasingDocumentType}';
    PurchasingDocumentCategory  @Common.Label: '{i18n>POConfirmation.PurchasingDocumentCategory}';
    CompanyCode                 @Common.Label: '{i18n>POConfirmation.CompanyCode}';
    CompanyCodeName             @Common.Label: '{i18n>POConfirmation.CompanyCodeName}';
    Supplier                    @Common.Label: '{i18n>POConfirmation.Supplier}';
    SupplierName                @Common.Label: '{i18n>POConfirmation.SupplierName}';
    DocumentCurrency            @Common.Label: '{i18n>POConfirmation.DocumentCurrency}';
    TotalPoAmount               @Common.Label: '{i18n>POConfirmation.TotalPoAmount}';
    PurchasingOrganization      @Common.Label: '{i18n>POConfirmation.PurchasingOrganization}';
    PurchasingGroup             @Common.Label: '{i18n>POConfirmation.PurchasingGroup}';
    PurchasingDocumentOrderDate @Common.Label: '{i18n>POConfirmation.OrderDate}';
    CreatedByUser               @Common.Label: '{i18n>POConfirmation.CreatedByUser}';
    Incoterm                    @Common.Label: '{i18n>POConfirmation.Incoterm}';
    IncotermText                @Common.Label: '{i18n>POConfirmation.IncotermText}';
    IncotermLocation            @Common.Label: '{i18n>POConfirmation.IncotermLocation}';
    ContractType                @Common.Label: '{i18n>POConfirmation.ContractType}';
    createdAt                   @Common.Label: '{i18n>POConfirmation.CreatedAt}';
    createdBy                   @Common.Label: '{i18n>POConfirmation.CreatedByUser}';
};

annotate POConfirmationService.POConfirmationItems with {
    ID                     @UI.Hidden   : true;
    isSchedule             @UI.Hidden   : true;
    isService              @UI.Hidden   : true;
    parent                 @UI.Hidden   : true;
    isAsnCreated           @UI.Hidden   : true;
    PurchasingDocumentItem @Common.Label: '{i18n>POConfirmation.ItemNumber}';
    DeliverQuantity        @Common.Label: '{i18n>POConfirmation.DeliverQuantity}';
    OrderedQuantity        @Common.Label: '{i18n>POConfirmation.OrderedQuantity}';
    DeliveryDate           @Common.Label: '{i18n>POConfirmation.DeliveryDate}';
    MaterialCode           @Common.Label: '{i18n>POConfirmation.Material}';
    Plant                  @Common.Label: '{i18n>POConfirmation.Plant}';
    PlantName              @Common.Label: '{i18n>POConfirmation.PlantName}';
    ItemType               @Common.Label: '{i18n>POConfirmation.ItemType}';
    UOM                    @Common.Label: '{i18n>POConfirmation.UOM}';
    ProductType            @Common.Label: '{i18n>POConfirmation.ProductType}';
    ScheduleLine           @Common.Label: '{i18n>POConfirmation.ScheduleLine}';
    ServicePeriodStartDt   @Common.Label: '{i18n>POConfirmation.StartDate}'    @UI.HiddenFilter: true;
    ServicePeriodEndDt     @Common.Label: '{i18n>POConfirmation.EndDate}'      @UI.HiddenFilter: true;
    fromDate               @Common.Label: '{i18n>POConfirmation.FromDate}'     @UI.HiddenFilter: true;
    toDate                 @Common.Label: '{i18n>POConfirmation.ToDate}'       @UI.HiddenFilter: true;
    DeliverDate            @Common.Label: '{i18n>POConfirmation.DeliverDate}'  @UI.HiddenFilter: true;
};

annotate POConfirmationService.POConfirmationHeader with @(Capabilities: {DeleteRestrictions: {Deletable: true,
}});
// annotate POConfirmationService.POItems with @(
//     UI.LineItem #Items: [
//         {
//             $Type: 'UI.DataField',
//             Value: PurchasingDocumentItem,
//         },
//         {
//             $Type: 'UI.DataField',
//             Value: MaterialCode,
//         },
//         {
//             $Type: 'UI.DataField',
//             Value: UOM,
//         },
//         {
//             $Type: 'UI.DataField',
//             Value: NetPrice,
//         },
//         {
//             $Type: 'UI.DataField',
//             Value: ItemTotalAmount,
//         },
//         {
//             $Type: 'UI.DataField',
//             Value: TaxCode,
//         },
//         {
//             $Type: 'UI.DataField',
//             Value: OrderedQuantity,
//         },
//         {
//             $Type: 'UI.DataField',
//             Value: DeliveryDate,
//         },
//         {
//             $Type: 'UI.DataField',
//             Value: ConfirmedQty,
//         },
//         {
//             $Type: 'UI.DataField',
//             Value: RemainingQty,
//         },
//     ],
//     UI.Facets         : [{
//         $Type : 'UI.ReferenceFacet',
//         Label : 'Schedules',
//         ID    : 'Schedules',
//         Target: 'to_Schedule/@UI.LineItem#Schedules',
//     }, ],
// );


// annotate POConfirmationService.POScheduleItems with @(UI.LineItem #Schedules: [
//     {
//         $Type: 'UI.DataField',
//         Value: PurchasingDocumentItem,
//     },
//     {
//         $Type: 'UI.DataField',
//         Value: ScheduleLineDeliveryDate,
//     },
//     {
//         $Type: 'UI.DataField',
//         Value: ScheduleQuantity,
//     },
//     {
//         $Type: 'UI.DataField',
//         Value: SlItemAmount,
//     },
//     {
//         $Type: 'UI.DataField',
//         Value: Status,
//     },
// ]);
