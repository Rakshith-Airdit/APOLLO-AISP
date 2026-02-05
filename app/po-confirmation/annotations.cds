using AISP.srv.POConfirm.POConfirmationService as service from '../../srv/po-confirmation-service';

annotate service.POHeaders with @(
    UI.FieldGroup #GeneratedGroup             : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: PurchasingDocument,
                Label: '{i18n>POConfirmation.PurchasingDocument}'
            },
            {
                $Type: 'UI.DataField',
                Value: confirm_ac,
                Label: '{i18n>POConfirmation.confirm_ac}'
            },
            {
                $Type: 'UI.DataField',
                Value: Delete_mc,
                Label: '{i18n>POConfirmation.Delete_mc}'
            },
            {
                $Type: 'UI.DataField',
                Value: Update_mc,
                Label: '{i18n>POConfirmation.Update_mc}'
            },
            {
                $Type: 'UI.DataField',
                Value: to_Item_oc,
                Label: '{i18n>POConfirmation.to_Item_oc}'
            },
            {
                $Type: 'UI.DataField',
                Value: PurchasingDocumentCategory,
                Label: '{i18n>POConfirmation.PurchasingDocumentCategory}'
            },
            {
                $Type: 'UI.DataField',
                Value: PurchasingDocumentType,
                Label: '{i18n>POConfirmation.PurchasingDocumentType}'
            },
            {
                $Type: 'UI.DataField',
                Value: CompanyCode,
                Label: '{i18n>POConfirmation.CompanyCode}'
            },
            {
                $Type: 'UI.DataField',
                Value: CompanyCodeName,
                Label: '{i18n>POConfirmation.CompanyCodeName}'
            },
            {
                $Type: 'UI.DataField',
                Value: Country,
                Label: '{i18n>POConfirmation.Country}'
            },
            {
                $Type: 'UI.DataField',
                Value: ContractType,
                Label: '{i18n>POConfirmation.ContractType}'
            },
            {
                $Type: 'UI.DataField',
                Value: TotalPoAmount,
                Label: '{i18n>POConfirmation.TotalPoAmount}'
            },
            {
                $Type: 'UI.DataField',
                Value: Status,
                Label: '{i18n>POConfirmation.Status}'
            },
            {
                $Type: 'UI.DataField',
                Value: CreatedByUser,
                Label: '{i18n>POConfirmation.CreatedByUser}'
            },
            {
                $Type: 'UI.DataField',
                Value: Supplier,
                Label: '{i18n>POConfirmation.Supplier}'
            },
            {
                $Type: 'UI.DataField',
                Value: SupplierName,
                Label: '{i18n>POConfirmation.SupplierName}'
            },
            {
                $Type: 'UI.DataField',
                Value: EmailAddress,
                Label: '{i18n>POConfirmation.EmailAddress}'
            },
            {
                $Type: 'UI.DataField',
                Value: SupplierAccountGroup,
                Label: '{i18n>POConfirmation.SupplierAccountGroup}'
            },
            {
                $Type: 'UI.DataField',
                Value: AccountGroupName,
                Label: '{i18n>POConfirmation.AccountGroupName}'
            },
            {
                $Type: 'UI.DataField',
                Value: PurchasingOrganization,
                Label: '{i18n>POConfirmation.PurchasingOrganization}'
            },
            {
                $Type: 'UI.DataField',
                Value: PurchasingGroup,
                Label: '{i18n>POConfirmation.PurchasingGroup}'
            },
            {
                $Type: 'UI.DataField',
                Value: DocumentCurrency,
                Label: '{i18n>POConfirmation.DocumentCurrency}'
            },
            {
                $Type: 'UI.DataField',
                Value: PurchasingDocumentOrderDate,
                Label: '{i18n>POConfirmation.PurchasingDocumentOrderDate}'
            },
            {
                $Type: 'UI.DataField',
                Value: PurchaseContract,
                Label: '{i18n>POConfirmation.PurchaseContract}'
            },
            {
                $Type: 'UI.DataField',
                Value: Incoterm,
                Label: '{i18n>POConfirmation.Incoterm}'
            },
            {
                $Type: 'UI.DataField',
                Value: IncotermLocation,
                Label: '{i18n>POConfirmation.IncotermLocation}'
            },
            {
                $Type: 'UI.DataField',
                Value: PaymentTerms,
                Label: '{i18n>POConfirmation.PaymentTerms}'
            }
        ]
    },
    UI.Facets                                 : [{
        $Type : 'UI.ReferenceFacet',
        Label : 'Items',
        ID    : 'Items',
        Target: 'to_Item/@UI.LineItem#Items',
    }, ],
    UI.LineItem                               : [
        {
            $Type: 'UI.DataField',
            Value: PurchasingDocument,
            Label: '{i18n>POConfirmation.PurchasingDocument}',
        },
        {
            $Type: 'UI.DataField',
            Value: CompanyCode,
            Label: '{i18n>POConfirmation.CompanyCode}',
        },
        {
            $Type: 'UI.DataField',
            Value: CompanyCodeName,
            Label: '{i18n>POConfirmation.CompanyCodeName}',
        },
        {
            $Type: 'UI.DataField',
            Value: PurchasingDocumentCategory,
            Label: '{i18n>POConfirmation.PurchasingDocumentCategory}',
        },
        {
            $Type: 'UI.DataField',
            Value: PurchasingDocumentOrderDate,
            Label: '{i18n>POConfirmation.PurchasingDocumentOrderDate}',
        },
        {
            $Type: 'UI.DataField',
            Value: PurchasingOrganization,
            Label: '{i18n>POConfirmation.PurchasingOrganization}',
        },
        {
            $Type: 'UI.DataField',
            Value: TotalPoAmount,
        },
        {
            $Type: 'UI.DataField',
            Value: Country,
        },
        {
            $Type: 'UI.DataField',
            Value: RejectionCount,
            Label: 'Rejection Count',
        },
    ],
    UI.SelectionFields                        : [
        PurchasingDocument,
        CompanyCode,
        Status,
        Country,
        CreatedByUser,
    ],
    UI.HeaderFacets                           : [
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'A',
            Target: '@UI.FieldGroup#A',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'B',
            Target: '@UI.FieldGroup#B',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'C',
            Target: '@UI.FieldGroup#C',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'D',
            Target: '@UI.FieldGroup#D',
        },
    ],
    UI.FieldGroup #A                          : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: PurchasingDocumentType,
            },
            {
                $Type: 'UI.DataField',
                Value: ContractType,
                Label: 'ContractType',
            },
            {
                $Type: 'UI.DataField',
                Value: PurchasingDocumentOrderDate,
                Label: 'PurchasingDocumentOrderDate',
            },
        ],
    },
    UI.FieldGroup #B                          : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: TotalPoAmount,
                Label: 'TotalPoAmount',
            },
            {
                $Type: 'UI.DataField',
                Value: CreatedByUser,
            },
            {
                $Type: 'UI.DataField',
                Value: Incoterm,
                Label: 'Incoterm',
            },
        ],
    },
    UI.FieldGroup #C                          : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: CompanyCodeName,
                Label: 'CompanyCodeName',
            },
            {
                $Type: 'UI.DataField',
                Value: CompanyCode,
                Label: 'CompanyCode',
            },
        ],
    },
    UI.FieldGroup #D                          : {
        $Type: 'UI.FieldGroupType',
        Data : [],
    },
    UI.HeaderInfo                             : {
        Title         : {
            $Type: 'UI.DataField',
            Value: PurchasingDocument,
        },
        TypeName      : '{i18n>POConfirmation.PurchaseOrder}',
        TypeNamePlural: '{i18n>POConfirmation.PurchaseOrders}',
        TypeImageUrl  : 'sap-icon://receipt',
        ImageUrl      : PurchasingDocument,
    },
    UI.SelectionPresentationVariant #tableView: {
        $Type              : 'UI.SelectionPresentationVariantType',
        PresentationVariant: {
            $Type         : 'UI.PresentationVariantType',
            Visualizations: ['@UI.LineItem',
            ],
            SortOrder     : [{
                $Type     : 'Common.SortOrderType',
                Property  : PurchasingDocumentOrderDate,
                Descending: true,
            }, ],
        },
        SelectionVariant   : {
            $Type        : 'UI.SelectionVariantType',
            SelectOptions: [],
        },
        Text               : '{i18n>POConfirmation.PurchasingDocument}',
    },
);


annotate service.POHeaders with {
    Status @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'Status',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: Status,
                ValueListProperty: 'Status',
            }, ],
            Label         : 'Status',
        },
        Common.ValueListWithFixedValues: true,
    )
};

annotate service.POItems with @(
    UI.LineItem #Items     : [
        {
            $Type             : 'UI.DataField',
            Value             : PurchasingDocumentItem,
            @UI.Importance    : #High,
            @HTML5.CssDefaults: {
                $Type: 'HTML5.CssDefaultsType',
                width: '10em'
            },
        },
        {
            $Type         : 'UI.DataField',
            Value         : MaterialCode,
            @UI.Importance: #High,
        },
        {
            $Type             : 'UI.DataField',
            Value             : UOM,
            @UI.Importance    : #Medium,
            @HTML5.CssDefaults: {
                $Type: 'HTML5.CssDefaultsType',
                width: '5em'
            },
        },
        {
            $Type             : 'UI.DataField',
            Value             : OrderedQuantity,
            @UI.Importance    : #High,
            @HTML5.CssDefaults: {
                $Type: 'HTML5.CssDefaultsType',
                width: '6em'
            },
        },
        {
            $Type             : 'UI.DataField',
            Value             : ConfirmedQty,
            @UI.Importance    : #High,
            @HTML5.CssDefaults: {
                $Type: 'HTML5.CssDefaultsType',
                width: '6em'
            },
        },
        {
            $Type             : 'UI.DataField',
            Value             : RemainingQty,
            @UI.Importance    : #High,
            @HTML5.CssDefaults: {
                $Type: 'HTML5.CssDefaultsType',
                width: '6em'
            },
        },
        {
            $Type             : 'UI.DataField',
            Value             : DeliveryDate,
            @UI.Importance    : #High,
            @HTML5.CssDefaults: {
                $Type: 'HTML5.CssDefaultsType',
                width: '7em'
            },
        },
        {
            $Type         : 'UI.DataField',
            Value         : NetPrice,
            @UI.Importance: #Low,
        },
        {
            $Type         : 'UI.DataField',
            Value         : TaxCode,
            @UI.Importance: #Low,
        },
        {
            $Type         : 'UI.DataField',
            Value         : ItemTotalAmount,
            @UI.Importance: #Low,
        },
        {
            $Type         : 'UI.DataField',
            Value         : ProductType,
            @UI.Importance: #Low,
        },
        {
            $Type         : 'UI.DataField',
            Value         : DocumentCurrency,
            @UI.Importance: #Low,
        },
        {
            $Type         : 'UI.DataField',
            Value         : ItemDescription,
            @UI.Importance: #Low,
        },
        {
            $Type         : 'UI.DataField',
            Value         : ItemType,
            @UI.Importance: #Low,
        },
        {
            $Type         : 'UI.DataField',
            Value         : Plant,
            @UI.Importance: #Low,
        },
        {
            $Type         : 'UI.DataField',
            Value         : PlantName,
            @UI.Importance: #Low,
        },
    ],
    UI.Facets              : [{
        $Type : 'UI.ReferenceFacet',
        Label : 'Schedules',
        ID    : 'Schedules',
        Target: 'to_Schedule/@UI.LineItem#Schedules',
    }, ],
    UI.HeaderFacets        : [{
        $Type : 'UI.ReferenceFacet',
        ID    : 'A',
        Target: '@UI.FieldGroup#A',
    }, ],
    UI.FieldGroup #A       : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: MaterialCode,
            },
            {
                $Type: 'UI.DataField',
                Value: PurchasingDocument,
            },
            {
                $Type: 'UI.DataField',
                Value: PurchasingDocumentItem,
            },
            {
                $Type: 'UI.DataField',
                Value: RemainingQty,
            },
            {
                $Type: 'UI.DataField',
                Value: OrderedQuantity,
            },
            {
                $Type: 'UI.DataField',
                Value: NetPrice,
            },
        ],
    },
    UI.LineItem #tableMacro: [],
);

annotate service.POScheduleItems with @(UI.LineItem #Schedules: [
    {
        $Type         : 'UI.DataField',
        Value         : PurchasingDocumentItem,
        @UI.Importance: #High,
    },
    {
        $Type         : 'UI.DataField',
        Value         : ScheduleLine,
        @UI.Importance: #High,
    },
    {
        $Type: 'UI.DataField',
        Value: ScheduleQuantity,
    },
    {
        $Type: 'UI.DataField',
        Value: ConfirmedQty,
    },
    {
        $Type: 'UI.DataField',
        Value: RemainingQty,
    },
    {
        $Type: 'UI.DataField',
        Value: ScheduleLineDeliveryDate,
    },
    {
        $Type         : 'UI.DataField',
        Value         : SlItemAmount,
        @UI.Importance: #Low,
    },
    {
        $Type         : 'UI.DataField',
        Value         : ProductType,
        @UI.Importance: #Low,
    },
    {
        $Type         : 'UI.DataField',
        Value         : DocumentCurrency,
        @UI.Importance: #Low,
    },
    {
        $Type: 'UI.DataField',
        Value: MaterialName,
        Label: 'Material Name',
    },
    {
        $Type         : 'UI.DataField',
        Value         : MaterialBaseUnit,
        Label         : 'Unit of Measure',
        @UI.Importance: #Low,
    },
    {
        $Type         : 'UI.DataField',
        Value         : ItemType,
        @UI.Importance: #Low,
    },
    {
        $Type         : 'UI.DataField',
        Value         : NetPriceAmount,
        @UI.Importance: #Low,
    },
    {
        $Type         : 'UI.DataField',
        Value         : PurchasingDocumentCategory,
        @UI.Importance: #Low,
    },
    {
        $Type         : 'UI.DataField',
        Value         : TaxCode,
        @UI.Importance: #Low,
    },
    {
        $Type         : 'UI.DataField',
        Value         : UnitOfMeasure,
        @UI.Importance: #Low,
    },
]);

annotate service.POItems with {
    PurchasingDocumentItem @(
        Common.Text                    : ItemType,
        Common.Text.@UI.TextArrangement: #TextLast,
    )
};


annotate service.POConfirmationHeader with @(
    UI.Facets             : [{
        $Type : 'UI.ReferenceFacet',
        Label : '{i18n>POConfirmation.ConfirmedItems}',
        ID    : 'Confirmed',
        Target: 'Items/@UI.LineItem#Confirmed',
    }, ],
    UI.HeaderInfo         : {
        Title         : {
            $Type: 'UI.DataField',
            Value: PurchasingDocument,
        },
        TypeName      : 'PO Confirmation',
        TypeNamePlural: 'PO Confirmation',
        TypeImageUrl  : 'sap-icon://receipt',
        Description   : {
            $Type: 'UI.DataField',
            Value: ConfirmationID,
        },
    },
    UI.HeaderFacets       : [
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'reportA',
            Target: '@UI.FieldGroup#reportA',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'reportB',
            Target: '@UI.FieldGroup#reportB',
        },
    ],
    UI.FieldGroup #reportA: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: PurchasingDocumentCategory,
                Label: '{i18n>POConfirmation.PurchasingDocumentCategory}'
            },
            {
                $Type: 'UI.DataField',
                // Note: Use @title or Label if not already defined in the entity
                Value: PurchasingDocumentType,
                Label: '{i18n>POConfirmation.PurchasingDocumentType}'
            },
            {
                $Type: 'UI.DataField',
                Value: PurchasingDocumentOrderDate,
                Label: '{i18n>POConfirmation.PurchasingDocumentOrderDate}'
            },
            {
                $Type: 'UI.DataField',
                Value: CompanyCodeName,
                Label: '{i18n>POConfirmation.CompanyCodeName}'
            }
        ]
    },
    UI.FieldGroup #reportB: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: TotalPoAmount,
                Label: '{i18n>POConfirmation.TotalPoAmount}'
            },
            {
                $Type: 'UI.DataField',
                Value: CreatedByUser,
                Label: '{i18n>POConfirmation.CreatedByUser}'
            },
            {
                $Type: 'UI.DataField',
                Value: Incoterm,
                Label: '{i18n>POConfirmation.Incoterm}'
            },
            {
                $Type: 'UI.DataField',
                Value: IncotermLocation,
                Label: '{i18n>POConfirmation.IncotermLocation}'
            }
        ]
    },
    UI.Identification     : [

    ],
);

// annotate service.POConfirmationItems with @(UI.LineItem #Confirmed: [
//     {
//         $Type         : 'UI.DataField',
//         Value         : PurchasingDocumentItem,
//         Label         : 'PurchasingDocumentItem',
//         @UI.Importance: #High,
//     },
//     {
//         $Type: 'UI.DataField',
//         Value: DeliveryDate,
//     },
//     {
//         $Type         : 'UI.DataField',
//         Value         : MaterialCode,
//         Label         : 'Material',
//         @UI.Importance: #Low,
//     },
//     {
//         $Type: 'UI.DataField',
//         Value: ScheduleLine,
//     },
//     {
//         $Type: 'UI.DataField',
//         Value: OrderedQuantity,
//         Label: 'Ordered Quantity',
//     },
//     {
//         $Type         : 'UI.DataField',
//         Value         : UOM,
//         Label         : 'UOM',
//         @UI.Importance: #Low,
//     },
//     {
//         $Type         : 'UI.DataField',
//         Value         : ServicePeriodStartDt,
//         Label         : 'Start Date',
//         @UI.Importance: #High,
//     },
//     {
//         $Type         : 'UI.DataField',
//         Value         : ServicePeriodEndDt,
//         Label         : 'End Date',
//         @UI.Importance: #High,
//     },
//     {
//         $Type         : 'UI.DataField',
//         Value         : parent.createdBy,
//         @UI.Importance: #Low,
//     },
//     {
//         $Type         : 'UI.DataField',
//         Value         : parent.createdAt,
//         @UI.Importance: #Low,
//     },
// ]);


// annotate service.POConfirmationHeader with @(UI.LineItem #ConfirmedHeaders: [
//     {
//         $Type: 'UI.DataField',
//         Value: PurchasingDocument,
//         Label: 'Purchasing Document',
//     },
//     {
//         $Type: 'UI.DataField',
//         Value: Status,
//         Label: 'Status',
//     },
//     {
//         $Type: 'UI.DataField',
//         Value: ConfirmationID,
//         Label: 'Confirmation ID',
//     },
//     {
//         $Type: 'UI.DataField',
//         Value: createdAt,
//     }
// ]);

annotate service.POConfirmationItems with @(UI.LineItem #Confirmed: [
    {
        $Type         : 'UI.DataField',
        Value         : PurchasingDocumentItem,
        Label         : '{i18n>POConfirmation.PurchasingDocumentItem}',
        @UI.Importance: #High,
    },
    {
        $Type: 'UI.DataField',
        Value: DeliveryDate,
        Label: '{i18n>POConfirmation.DeliveryDate}',
    },
    {
        $Type         : 'UI.DataField',
        Value         : MaterialCode,
        Label         : '{i18n>POConfirmation.MaterialCode}',
        @UI.Importance: #Low,
    },
    {
        $Type: 'UI.DataField',
        Value: ScheduleLine,
        Label: '{i18n>POConfirmation.ScheduleLine}',
    },
    {
        $Type: 'UI.DataField',
        Value: OrderedQuantity,
        Label: '{i18n>POConfirmation.OrderedQuantity}',
    },
    {
        $Type         : 'UI.DataField',
        Value         : UOM,
        Label         : '{i18n>POConfirmation.UOM}',
        @UI.Importance: #Low,
    },
    {
        $Type         : 'UI.DataField',
        Value         : ServicePeriodStartDt,
        Label         : '{i18n>POConfirmation.StartDate}',
        @UI.Importance: #High,
    },
    {
        $Type         : 'UI.DataField',
        Value         : ServicePeriodEndDt,
        Label         : '{i18n>POConfirmation.EndDate}',
        @UI.Importance: #High,
    },
    {
        $Type         : 'UI.DataField',
        Value         : parent.createdBy,
        Label         : '{i18n>POConfirmation.CreatedByUser}',
        @UI.Importance: #Low,
    },
    {
        $Type         : 'UI.DataField',
        Value         : parent.createdAt,
        Label         : '{i18n>POConfirmation.CreatedAt}',
        @UI.Importance: #Low,
    },
]);


annotate service.POConfirmationHeader with @(UI.LineItem #ConfirmedHeaders: [
    {
        $Type: 'UI.DataField',
        Value: PurchasingDocument,
        Label: '{i18n>POConfirmation.PurchasingDocument}',
    },
    {
        $Type: 'UI.DataField',
        Value: Status,
        Label: '{i18n>POConfirmation.Status}',
    },
    {
        $Type: 'UI.DataField',
        Value: ConfirmationID,
        Label: '{i18n>POConfirmation.ConfirmationID}',
    },
    {
        $Type: 'UI.DataField',
        Value: createdAt,
        Label: '{i18n>POConfirmation.CreatedAt}',
    }
]);

annotate service.POHeaders with {
    PurchasingDocument @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'POHeaders',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: PurchasingDocument,
                ValueListProperty: 'PurchasingDocument',
            }, ],
            Label         : 'Purchasing Document',
        },
        Common.ValueListWithFixedValues: false,
    )
};

annotate service.POHeaders with {
    CompanyCode @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'VHCompanyCodes',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: CompanyCode,
                    ValueListProperty: 'CompanyCode',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'CompanyCodeName',
                },
            ],
            Label         : 'Company Code',
        },
        Common.ValueListWithFixedValues: false,
    )
};

annotate service.POConfirmationItems with {
    PurchasingDocumentItem @(
        Common.Text                    : ItemType,
        Common.Text.@UI.TextArrangement: #TextLast,
        Common.FieldControl            : #ReadOnly,
    )
};

annotate service.POConfirmationItems with {
    MaterialCode @Common.FieldControl: #ReadOnly
};

annotate service.POConfirmationItems with {
    ScheduleLine @Common.FieldControl: #ReadOnly
};

annotate service.POConfirmationHeader with {
    PurchasingDocumentCategory @Common.FieldControl: #ReadOnly
};

annotate service.POConfirmationHeader with {
    PurchasingDocumentType @Common.FieldControl: #ReadOnly
};

annotate service.POConfirmationHeader with {
    PurchasingDocumentOrderDate @Common.FieldControl: #ReadOnly
};

annotate service.POConfirmationHeader with {
    CompanyCodeName @Common.FieldControl: #ReadOnly
};

annotate service.POConfirmationHeader with {
    TotalPoAmount @Common.FieldControl: #ReadOnly
};

annotate service.POConfirmationHeader with {
    CreatedByUser @Common.FieldControl: #ReadOnly
};

annotate service.POConfirmationHeader with {
    Incoterm @Common.FieldControl: #ReadOnly
};

annotate service.POConfirmationHeader with {
    IncotermLocation @Common.FieldControl: #ReadOnly
};

annotate service.POConfirmationItems with {
    OrderedQuantity @Common.FieldControl: #ReadOnly
};

annotate service.POConfirmationItems with {
    UOM @Common.FieldControl: #ReadOnly
};


annotate service.POHeaders with {
    Country @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'VHCountryRegions',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: Country,
                    ValueListProperty: 'AddressCountry',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'AddressRegion',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'AddressRegionName',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'AddressCountryName',
                },
            ],
            Label         : 'Countryr',
        },
        Common.ValueListWithFixedValues: false,
    )
};

annotate service.POHeaders with {
    CompanyCodeName @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'VHCompanyCodes',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: CompanyCodeName,
                    ValueListProperty: 'CompanyCodeName',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'CompanyCode',
                },
            ],
            Label         : 'Company Name',
        },
        Common.ValueListWithFixedValues: false,
    )
};

annotate service.POHeaders with {
    DocumentCurrency @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'VHCurrencies',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: DocumentCurrency,
                    ValueListProperty: 'Currency',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'CurrencyName',
                },
            ],
            Label         : 'Currency',
        },
        Common.ValueListWithFixedValues: false,
    )
};

annotate service.POHeaders with {
    Incoterm @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'VHIncotermsClassifications',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: Incoterm,
                    ValueListProperty: 'IncotermsClassification',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'IncotermsClassificationName',
                },
            ],
            Label         : 'Inco Term',
        },
        Common.ValueListWithFixedValues: false,
    )
};

annotate service.POHeaders with {
    PaymentTerms @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'VHPaymentTerms',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: PaymentTerms,
                    ValueListProperty: 'PaymentTerms',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'PaymentTermsName',
                },
            ],
            Label         : 'Payment Terms',
        },
        Common.ValueListWithFixedValues: false,
    )
};

annotate service.POHeaders with {
    PurchaseContract @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'VHPurchaseContractItems',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: PurchaseContract,
                    ValueListProperty: 'PurchaseContract',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'PurchaseContractItemText',
                },
            ],
            Label         : 'Purchase Contract',
        },
        Common.ValueListWithFixedValues: false,
    )
};

annotate service.POHeaders with {
    PurchasingGroup @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'VHPurchasingGroups',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: PurchasingOrganization,
                    ValueListProperty: 'PurchasingGroup',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'PurchasingGroupName',
                },
            ],
            Label         : 'Purchasing Group',
        },
        Common.ValueListWithFixedValues: false,
    )
};

annotate service.POHeaders with {
    PurchasingOrganization @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'VHPurchasingOrganizations',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: PurchasingOrganization,
                    ValueListProperty: 'PurchasingOrganization',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'PurchasingOrganizationName',
                },
            ],
            Label         : 'Purchasing Organization',
        },
        Common.ValueListWithFixedValues: false,
    )
};

annotate service.POHeaders with {
    Supplier @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'VHSuppliers',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: Supplier,
                    ValueListProperty: 'Supplier',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'SupplierName',
                },
            ],
            Label         : 'Supplier',
        },
        Common.ValueListWithFixedValues: false,
    )
};

annotate service.POHeaders with {
    SupplierName @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'VHSuppliers',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: SupplierName,
                    ValueListProperty: 'SupplierName',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'Supplier',
                },
            ],
            Label         : 'Supplier Name',
        },
        Common.ValueListWithFixedValues: false,
    )
};

annotate service.POHeaders with {
    TotalPoAmount @(
        Common.Text                    : DocumentCurrency,
        Common.Text.@UI.TextArrangement: #TextLast,
    )
};

annotate service.POHeaders with {
    flag @UI.IsImageURL    : true
         @HTML5.CssDefaults: {width: '50px'};
};

annotate service.POHeaders with {
    CreatedByUser @(
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'VHBuyer',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: CreatedByUser,
                    ValueListProperty: 'UserName',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'UserNameTxt',
                },
            ],
            Label         : 'Created By',
        },
        Common.ValueListWithFixedValues: false,
    )
};
