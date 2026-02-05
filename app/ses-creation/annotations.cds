using {AISP.srv.SESCreationService.SESCreationService as SESCreationService} from '../../srv/ses-creation-service';
using from '../../srv/external/ZP_MM_SP_SES_HEADER_BND';

annotate SESCreationService.SESHeaders with @(
    // List Report Filter Fields
    UI.SelectionFields                        : [
        PurchasingDocument,
        POType,
        PODate,
        CreatedByUser,
        Status,
    ],

    // Tabs
    UI.SelectionPresentationVariant #tableView: {
        $Type              : 'UI.SelectionPresentationVariantType',
        PresentationVariant: {
            $Type         : 'UI.PresentationVariantType',
            Visualizations: ['@UI.LineItem',
            ],
            SortOrder     : [{
                $Type     : 'Common.SortOrderType',
                Property  : PurchasingDocument,
                Descending: true,
            }, ],
        },
        Text               : '{i18n>OpenServicePo}',
        SelectionVariant   : {
            $Type        : 'UI.SelectionVariantType',
            SelectOptions: [{
                $Type       : 'UI.SelectOptionType',
                PropertyName: POType,
                Ranges      : [{
                    $Type : 'UI.SelectionRangeType',
                    Sign  : #I,
                    Option: #NE,
                    Low   : 'Material',
                }, ],
            }, ],
        },
    },

    // Header Data
    UI.HeaderInfo                             : {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : '{i18n>ListOfPurchaseOrder}',
        TypeNamePlural: '{i18n>ListOfPurchaseOrders}',
        Title         : {
            $Type: 'UI.DataField',
            Value: PurchasingDocument
        },
        Description   : {
            $Type: 'UI.DataField',
            Value: PurchasingDocumentType
        },
        Initials      : PurchasingDocument
    },

    UI.HeaderFacets                           : [
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'SESHeaderSection1',
            Target: '@UI.FieldGroup#SESHeaderSection1',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'SESHeaderSection2',
            Target: '@UI.FieldGroup#SESHeaderSection2',
        },
    ],

    UI.FieldGroup #SESHeaderSection1          : {Data: [
        {
            $Type: 'UI.DataField',
            Value: POType,
            Label: '{i18n>ProcessCode}',
        },
        {
            $Type: 'UI.DataField',
            Value: PurchasingDocumentType,
            Label: '{i18n>DocumentType}',
        },
        {
            $Type: 'UI.DataField',
            Value: PODate,
            Label: '{i18n>PoDate}',
        }
    ], },

    UI.FieldGroup #SESHeaderSection2          : {Data: [
        {
            $Type: 'UI.DataField',
            Value: CreatedByUser,
            Label: '{i18n>CreatedBy}',
        },
        {
            $Type: 'UI.DataField',
            Value: BuyerEmail,
            Label: '{i18n>Buyer}',
        },
        {
            $Type: 'UI.DataField',
            Value: PODate,
            Label: '{i18n>PoDate}',
        }
    ], },

    // List Report Table For Open Service PO
    UI.LineItem                               : [
        {
            $Type: 'UI.DataField',
            Value: PurchasingDocument,
            Label: '{i18n>Purchasingdocument}',
        },
        {
            $Type: 'UI.DataField',
            Value: PODate,
            Label: 'PO Date',
        },
        {
            $Type: 'UI.DataField',
            Value: CreatedByUser,
            Label: '{i18n>Createdbyuser}',
        },
    ],

    UI.DeleteHidden                           : true,

    UI.Facets                                 : [{
        $Type : 'UI.ReferenceFacet',
        Label : '{i18n>SESHistory}',
        ID    : 'i18nHistory',
        Target: 'to_seslogs/@UI.LineItem#i18nHistory',
    }, ],
);

// Value Helps
annotate SESCreationService.SESHeaders with {
    // 1. Purchasing Document Value Help
    PurchasingDocument         @(
        Common      : {ValueList: {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'SESHeaders',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: PurchasingDocument,
                ValueListProperty: 'PurchasingDocument',
            }]
        }},
        Common.Label: 'PurchasingDocument',
    );

    // 2. PO Type - FIXED VALUES (Dropdown)
    POType                     @(
        Common      : {
            ValueListWithFixedValues: true,
            // This enables the Dropdown
            ValueList               : {
                $Type         : 'Common.ValueListType',
                CollectionPath: 'SESPOTypeValueHelp',
                // Moved inside the block
                Parameters    : [
                    {
                        $Type            : 'Common.ValueListParameterInOut',
                        LocalDataProperty: POType,
                        ValueListProperty: 'code',
                    },
                    {
                        $Type            : 'Common.ValueListParameterDisplayOnly',
                        ValueListProperty: 'description',
                    }
                ]
            }
        },
        Common.Label: 'POType',
    );

    // 3. Created By User Value Help
    CreatedByUser              @Common: {ValueList: {
        $Type         : 'Common.ValueListType',
        CollectionPath: 'SESCreatedByUsersValueHelp',
        Parameters    : [
            {
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: CreatedByUser,
                ValueListProperty: 'username',
            },
            {
                $Type            : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty: 'useremail',
            },
        ],
    }};

    // 4. Status - FIXED VALUES (Dropdown)
    Status                     @Common: {
        ValueListWithFixedValues: true, // This enables the Dropdown
        ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'SESStatusValueHelp',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: Status,
                    ValueListProperty: 'code',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'description',
                }
            ]
        }
    };

    Country                    @Common: {
        ValueList               : {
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
        ValueListWithFixedValues: false,
    };

    CompanyCode                @Common: {
        ValueList               : {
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
        ValueListWithFixedValues: false,
    };

    CompanyCodeName            @Common: {
        ValueList               : {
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
        ValueListWithFixedValues: false,
    };

    DocumentCurrency           @Common: {
        ValueList               : {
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
        ValueListWithFixedValues: false,
    };

    Incoterm                   @Common: {
        ValueList               : {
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
        ValueListWithFixedValues: false,
    };

    PurchasingGroup            @Common: {
        ValueList               : {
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
        ValueListWithFixedValues: false,
    };

    PurchasingDocumentCategory @Common: {
        ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'SESHeaders',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: PurchasingDocumentCategory,
                ValueListProperty: 'PurchasingDocumentCategory',
            }],
            Label         : 'Purchasing Document Category',
        },
        ValueListWithFixedValues: false,
    };

    PurchasingDocumentType     @Common: {
        ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'SESHeaders',
            Parameters    : [{
                $Type            : 'Common.ValueListParameterInOut',
                LocalDataProperty: PurchasingDocumentType,
                ValueListProperty: 'PurchasingDocumentType',
            }],
            Label         : '{i18n>PurchasingDocumentType}',
        },
        ValueListWithFixedValues: false,
    };

    PurchasingOrganization     @Common: {
        ValueList               : {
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
        ValueListWithFixedValues: false,
    };

    Supplier                   @Common: {
        ValueList               : {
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
        ValueListWithFixedValues: false,
    };
};

// Date Range Restriction (Allows the "BeginDate/EndDate" style selection)
annotate SESCreationService.SESHeaders with @(Capabilities.FilterRestrictions: {FilterExpressionRestrictions: [
    {
        Property          : 'PODate',
        AllowedExpressions: 'SingleRange'
    },
    {
        Property          : 'CreationDate',
        AllowedExpressions: 'SingleRange'
    },
    {
        Property          : 'SrevicePeriodStartDate',
        // Double check spelling (Srevice vs Service)
        AllowedExpressions: 'SingleRange'
    },
    {
        Property          : 'ServicePeriodEndDate',
        AllowedExpressions: 'SingleRange'
    },
    {
        Property          : 'ValidityStartDate',
        AllowedExpressions: 'SingleRange'
    },
    {
        Property          : 'ValidityEndDate',
        AllowedExpressions: 'SingleRange'
    }
]});

annotate SESCreationService.SESCreatedHeaders with @(
    UI.LineItem #tableView                    : [
        {
            $Type: 'UI.DataField',
            Value: PurchasingDocument,
            Label: '{i18n>PurchasingDocument}',
        },
        {
            $Type: 'UI.DataField',
            Value: ServiceEntrySheet,
            Label: '{i18n>SesNumber}',
        },
        {
            $Type: 'UI.DataField',
            Value: PODate,
            Label: '{i18n>Podate}',
        },
        {
            $Type: 'UI.DataField',
            Value: TotalServiceEntrySheetValue,
            Label: '{i18n>TotalSesValue}',
        },
    ],

    UI.SelectionPresentationVariant #tableView: {
        $Type              : 'UI.SelectionPresentationVariantType',
        PresentationVariant: {
            $Type         : 'UI.PresentationVariantType',
            Visualizations: ['@UI.LineItem#tableView',
            ],
            SortOrder : [
                {
                    $Type : 'Common.SortOrderType',
                    Property : ServiceEntrySheet,
                },
            ],
        },
        SelectionVariant   : {
            $Type        : 'UI.SelectionVariantType',
            SelectOptions: [],
        },
        Text               : '{i18n>ServiceEntrySheet}',
    },

    UI.HeaderInfo                             : {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : '{i18n>ListOfSesRequest}',
        TypeNamePlural: '{i18n>ListOfSesRequests}',
        Title         : {
            $Type               : 'UI.DataField',
            Value               : PurchasingDocument,
            @Common.FieldControl: #ReadOnly
        },
        Description   : {
            $Type               : 'UI.DataField',
            Value               : PurchasingDocumentType,
            @Common.FieldControl: #ReadOnly
        },
        Initials      : PurchasingDocument
    },

    UI.HeaderFacets                           : [
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'SESCreatedHeaderSection1',
            Target: '@UI.FieldGroup#SESCreatedHeaderSection1',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'SESCreatedHeaderSection2',
            Target: '@UI.FieldGroup#SESCreatedHeaderSection2',
        },
    ],

    UI.FieldGroup #SESCreatedHeaderSection1   : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type               : 'UI.DataField',
                Value               : PurchasingDocument,
                Label               : '{i18n>PoNo}',
                @Common.FieldControl: #ReadOnly
            },
            {
                $Type               : 'UI.DataField',
                Value               : PODate,
                Label               : '{i18n>PoDate}',
                @Common.FieldControl: #ReadOnly
            }
        ],
    },

    UI.FieldGroup #SESCreatedHeaderSection2   : {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type               : 'UI.DataField',
                Value               : CreatedByUser,
                Label               : '{i18n>CreatedBy}',
                @Common.FieldControl: #ReadOnly

            },
            {
                $Type               : 'UI.DataField',
                Value               : BuyerEmail,
                Label               : '{i18n>Buyer}',
                @Common.FieldControl: #ReadOnly
            },
            {
                $Type               : 'UI.DataField',
                Value               : ServiceEntrySheet,
                Label               : '{i18n>SesNumber}',
                @Common.FieldControl: #ReadOnly
            }
        ],
    },

    UI.DataPoint #Status                      : {
        $Type: 'UI.DataPointType',
        Value: Status,
        Title: 'Status',
    },

    UI.Facets                                 : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>ItemDetailsPlanned}',
            ID    : 'ItemDetailsPlannedSection',
            Target: 'to_sesitem/@UI.LineItem#ItemDetailsPlannedSection',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>ItemDetailsUnplanned}',
            ID    : 'ItemDetailsUnPlannedSection',
            Target: 'to_sesitem/@UI.LineItem#ItemDetailsUnPlannedSection',
            @UI.Hidden
        },
    ],

    UI.DeleteHidden                           : true
);

annotate SESCreationService.SESCreatedItems with @(
    UI.LineItem #ItemDetailsPlannedSection  : [
        {
            $Type               : 'UI.DataField',
            Value               : PurchasingDocumentItem,

            Label               : '{i18n>ItemNo}',
            @HTML5.CssDefaults  : {
                $Type: 'HTML5.CssDefaultsType',
                width: '9%',
            },
            @Common.FieldControl: #ReadOnly
        },
        {
            $Type               : 'UI.DataField',
            Value               : Material,
            Label               : '{i18n>ServiceName}',
            @HTML5.CssDefaults  : {
                $Type: 'HTML5.CssDefaultsType',
                width: '9%',
            },
            @Common.FieldControl: #ReadOnly
        },
        {
            $Type               : 'UI.DataField',
            Value               : OrderQuantity,
            Label               : '{i18n>OrderedQuantity}',
            @HTML5.CssDefaults  : {
                $Type: 'HTML5.CssDefaultsType',
                width: '9%',
            },
            @Common.FieldControl: #ReadOnly
        },
        {
            $Type               : 'UI.DataField',
            Value               : ServicedQty,
            Label               : '{i18n>ServicedQuantity}',
            @HTML5.CssDefaults  : {
                $Type: 'HTML5.CssDefaultsType',
                width: '9%',
            },
            @Common.FieldControl: #ReadOnly
        },
        {
            $Type               : 'UI.DataField',
            Value               : RemainingQty,
            Label               : '{i18n>RemainingQuantity}',
            @HTML5.CssDefaults  : {
                $Type: 'HTML5.CssDefaultsType',
                width: '9%',
            },
            @Common.FieldControl: #ReadOnly
        },
        {
            $Type               : 'UI.DataField',
            Value               : NetPriceAmount,
            Label               : '{i18n>UnitPrice}',
            @HTML5.CssDefaults  : {
                $Type: 'HTML5.CssDefaultsType',
                width: '9%',
            },
            @Common.FieldControl: #ReadOnly
        },
        {
            $Type               : 'UI.DataField',
            Value               : ConfirmedQty,
            Label               : '{i18n>ConfirmedQuantity}',
            @HTML5.CssDefaults  : {
                $Type: 'HTML5.CssDefaultsType',
                width: '9%',
            },
            @Common.FieldControl: #ReadOnly
        },
        {
            $Type               : 'UI.DataField',
            Value               : QuantityRequestedForApproval,
            Label               : '{i18n>Quantityrequestedforapproval}',
            @HTML5.CssDefaults  : {
                $Type: 'HTML5.CssDefaultsType',
                width: '9%',
            },
            @Common.FieldControl: #ReadOnly
        },
        {
            $Type               : 'UI.DataField',
            Value               : NetAmount,
            Label               : '{i18n>TotalPrice}',
            @HTML5.CssDefaults  : {
                $Type: 'HTML5.CssDefaultsType',
                width: '9%',
            },
            @Common.FieldControl: #ReadOnly
        }
    ],
    UI.LineItem #ItemDetailsUnPlannedSection: [
        {
            $Type: 'UI.DataField',
            Value: PurchasingDocumentItem,
            Label: '{i18n>Purchasingdocumentitem}',
        },
        {
            $Type: 'UI.DataField',
            Value: Material,
            Label: '{i18n>Material}',
        },
        {
            $Type: 'UI.DataField',
            Value: OrderQuantity,
            Label: '{i18n>Orderquantity}',
        },
        {
            $Type: 'UI.DataField',
            Value: ConfirmedQty,
            Label: '{i18n>Confirmedqty}',
        },
        {
            $Type: 'UI.DataField',
            Value: ServicedQty,
            Label: '{i18n>Servicedqty}',
        },
        {
            $Type: 'UI.DataField',
            Value: NetPriceAmount,
            Label: '{i18n>Netpriceamount}',
        },
        {
            $Type: 'UI.DataField',
            Value: QuantityRequestedForApproval,
            Label: '{i18n>Quantityrequestedforapproval}',
        },
        {
            $Type: 'UI.DataField',
            Value: NetAmount,
            Label: '{i18n>Netamount}',
        }
    ]
);

annotate SESCreationService.SESCreationLogs with @(
    UI.LineItem #SESHistory : [],
    UI.LineItem #History    : [
        {
            $Type: 'UI.DataField',
            Value: SESHeaderID,
            Label: 'SESHeaderID',
        },
        {
            $Type: 'UI.DataField',
            Value: PurchasingDocument,
            Label: 'PurchasingDocument',
        },
        {
            $Type: 'UI.DataField',
            Value: Action,
            Label: 'Action',
        },
        {
            $Type: 'UI.DataField',
            Value: Comment,
            Label: 'Comment',
        },
    ],
    UI.LineItem #i18nHistory: [
        {
            $Type: 'UI.DataField',
            Value: ServiceEntrySheet,
            Label: '{i18n>Serviceentrysheet}',
        },
        {
            $Type: 'UI.DataField',
            Value: PurchasingDocument,
            Label: '{i18n>Purchasingdocument3}',
        },
        {
            $Type: 'UI.DataField',
            Value: Action,
            Label: '{i18n>Action}',
        },
        {
            $Type: 'UI.DataField',
            Value: Comment,
            Label: '{i18n>Comment}',
        },
        {
            $Type: 'UI.DataField',
            Value: Status,
            Label: '{i18n>Status}',
        },
        {
            $Type: 'UI.DataField',
            Value: Amount,
            Label: '{i18n>Amount}',
        },
    ],
);

// annotate SESCreationService.SESHeaders with {
//     PODate @Common.Label: '{i18n>SESCreation.PODate}'
// };
