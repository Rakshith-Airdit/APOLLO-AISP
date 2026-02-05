using AISP.srv.ASNService.ASN as service from '../../srv/asn';
annotate service.ASNHeaders with @(
 UI.FieldGroup #GeneratedGroup : {
    $Type : 'UI.FieldGroupType',
    Data : [
        {
            $Type : 'UI.DataField',
            Label : '{@i18n>AsnHeader.PurchasingDocument}',
            Value : PurchasingDocument,
        },
        {
            $Type : 'UI.DataField',
            Label : '{@i18n>AsnHeader.PurchasingDocumentCategory}',
            Value : PurchasingDocumentCategory,
        },
        {
            $Type : 'UI.DataField',
            Label : '{@i18n>AsnHeader.PurchaseContract}',
            Value : PurchaseContract,
        },
        {
            $Type : 'UI.DataField',
            Label : '{@i18n>AsnHeader.CompanyCode}',
            Value : CompanyCode,
        },
        {
            $Type : 'UI.DataField',
            Label : '{@i18n>AsnHeader.CompanyCodeName}',
            Value : CompanyCodeName,
        },
        {
            $Type : 'UI.DataField',
            Label : '{@i18n>AsnHeader.Country}',
            Value : Country,
        },
        {
            $Type : 'UI.DataField',
            Label : '{@i18n>AsnHeader.CreatedByUser}',
            Value : CreatedByUser,
        },
        {
            $Type : 'UI.DataField',
            Label : '{@i18n>AsnHeader.Supplier}',
            Value : Supplier,
        },
        {
            $Type : 'UI.DataField',
            Label : '{@i18n>AsnHeader.SupplierName}',
            Value : SupplierName,
        },
        {
            $Type : 'UI.DataField',
            Label : '{@i18n>AsnHeader.EmailAddress}',
            Value : EmailAddress,
        },
        {
            $Type : 'UI.DataField',
            Label : '{@i18n>AsnHeader.Plant}',
            Value : Plant,
        },
        {
            $Type : 'UI.DataField',
            Label : '{@i18n>AsnHeader.PlantName}',
            Value : PlantName,
        },
        {
            $Type : 'UI.DataField',
            Label : '{@i18n>AsnHeader.POAmount}',
            Value : POAmount,
        },
        {
            $Type : 'UI.DataField',
            Label : '{@i18n>AsnHeader.DocumentCurrency}',
            Value : DocumentCurrency,
        },
        {
            $Type : 'UI.DataField',
            Label : '{@i18n>AsnHeader.Status}',
            Value : Status,
        }
    ]
},

   UI.Facets : [
    {
        $Type : 'UI.ReferenceFacet',
        Label : '{@i18n>AsnFacet.DeliveryDate}',
        ID : 'DeliveryDate',
        Target : '@UI.FieldGroup#DeliveryDate',
    },
    {
        $Type : 'UI.ReferenceFacet',
        Label : 'Item Overview',
        ID : 'ItemOverview',
        Target : 'to_asnitem/@UI.LineItem#ItemOverview',
    }
]
,
  UI.LineItem : [
    
    {
        $Type : 'UI.DataField',
        Label : '{@i18n>AsnHeader.PurchasingDocument}',
        Value : PurchasingDocument,
    },
    {
        $Type : 'UI.DataField',
         Label : '{@i18n>AsnHeader.PurchasingDocumentOrderDate}',
        Value : PurchasingDocumentOrderDate,
    },
    {
        $Type : 'UI.DataField',
        Value : POAmount,
    },
    {
        $Type : 'UI.DataField',
        Label : '{@i18n>AsnHeader.CreatedByUser}',
       
        Value : CreatedByUser,
    },
]
,
    UI.SelectionFields : [
        PurchasingDocument,
        PurchasingDocumentOrderDate,
        Status,
        POAmount,
        CreatedByUser,
    ],
    UI.HeaderFacets : [
        {
            $Type : 'UI.ReferenceFacet',
           
            ID : 'S1',
            Target : '@UI.FieldGroup#S1',
        },
        {
            $Type : 'UI.ReferenceFacet',
            
            ID : 'S2',
            Target : '@UI.FieldGroup#S2',
        },
        {
            $Type : 'UI.ReferenceFacet',
           
            ID : 'S3',
            Target : '@UI.FieldGroup#S3',
        },
    ],
    UI.FieldGroup #S1 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : PurchasingDocumentOrderDate,
            },
        ],
    },
    UI.FieldGroup #S2 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : IncotermsClassificationName,
                Label : 'Incoterms Classification',
                
            },
        ],
    },
    UI.FieldGroup #S3 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : CompanyCodeName,
                Label : 'Company Name',
                
            },
        ],
    },
    UI.FieldGroup #DeliveryDate : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem',
            ],
            SortOrder : [
                {
                    $Type : 'Common.SortOrderType',
                    Property : PurchasingDocumentOrderDate,
                    Descending : true,
                },
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
                {
                    $Type : 'UI.SelectOptionType',
                    PropertyName : PurchasingDocumentCategory,
                    Ranges : [
                        {
                            Sign : #I,
                            Option : #EQ,
                            Low : 'F',
                        },
                    ],
                },
                {
                    $Type : 'UI.SelectOptionType',
                    PropertyName : Status,
                    Ranges : [
                        {
                            Sign : #I,
                            Option : #NE,
                            Low : 'Submitted',
                        },
                    ],
                },
            ],
        },
        Text : 'Open',
    },
    UI.HeaderInfo : {
        TypeName : 'Open',
        TypeNamePlural : 'Open Po''s',
        ImageUrl : './images/ObjectPage.png',
        Title : {
            $Type : 'UI.DataField',
            Value : PurchasingDocument,
        },
    },
    UI.DeleteHidden : true,
);

annotate service.ASNHeaders with {

    PurchasingDocument @(
        Common.Label : '{@i18n>AsnHeader.PurchasingDocument}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'ASNHeaders',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : PurchasingDocument,
                    ValueListProperty : 'PurchasingDocument',
                },
            ],
        },
        Common.ValueListWithFixedValues : false
    );

    PurchasingDocumentCategory @(
        Common.Label : '{@i18n>AsnHeader.PurchasingDocumentCategory}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'ASNHeaders',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : PurchasingDocumentCategory,
                    ValueListProperty : 'PurchasingDocumentCategory',
                },
            ],
        },
        Common.ValueListWithFixedValues : false
    );

    PurchasingDocumentOrderDate @(
        Common.Label : '{@i18n>AsnHeader.PurchasingDocumentOrderDate}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'ASNHeaders',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : PurchasingDocumentOrderDate,
                    ValueListProperty : 'PurchasingDocumentOrderDate',
                },
            ],
        },
        Common.ValueListWithFixedValues : false
    );

    Status @(
        Common.Label : '{@i18n>AsnHeader.Status}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'ASNHeaders',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : Status,
                    ValueListProperty : 'Status',
                },
            ],
        },
        Common.ValueListWithFixedValues : false
    );

    POAmount @(
        Common.Label : '{@i18n>AsnHeader.POAmount}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'ASNHeaders',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : POAmount,
                    ValueListProperty : 'POAmount',
                },
            ],
        },
        Common.ValueListWithFixedValues : false
    );

    CreatedByUser @(
        Common.Label : '{@i18n>AsnHeader.CreatedByUser}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'BuyerVH',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : CreatedByUser,
                    ValueListProperty : 'UserName',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'BuyerEmail',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'UserNameTxt',
                },
            ],
        },
        Common.ValueListWithFixedValues : false
    );

};


annotate service.ASNItems with @(
    UI.LineItem #ItemOverview : [

        {
            $Type : 'UI.DataField',
            Value : PurchasingDocumentItem,
            Label : '{@i18n>AsnItem.PurchasingDocumentItem}',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialDescription,
            Label : '{@i18n>AsnItem.MaterialDescription}',
        },
        {
            $Type : 'UI.DataField',
            Value : OrderQuantityUnit,
            Label : '{@i18n>AsnItem.OrderQuantityUnit}',
        },
        {
            $Type : 'UI.DataField',
            Value : Plant,
            Label : '{@i18n>AsnItem.Plant}',
        },
        {
            $Type : 'UI.DataField',
            Value : OrderQuantity,
            Label : '{@i18n>AsnItem.OrderQuantity}',
        },
        {
            $Type : 'UI.DataField',
            Value : NetPrice,
            Label : '{@i18n>AsnItem.NetPrice}',
        },
        {
            $Type : 'UI.DataField',
            Value : NetAmount,
            Label : '{@i18n>AsnItem.NetAmount}',
        },
        {
            $Type : 'UI.DataField',
            Value : ConfirmedQty,
            Label : '{@i18n>AsnItem.ConfirmedQty}',
        },
        {
            $Type : 'UI.DataField',
            Value : PendingQuantity,
            Label : '{@i18n>AsnItem.PendingQuantity}',
        }

    ]
);


annotate service.ASNStandardHeaders with @(
     UI.LineItem #tableView : [
        {
            $Type : 'UI.DataField',
            Value : to_DeliveryDocumentItem.ReferenceSDDocument,
            Label : '{@i18n>ASN.DocumentNo}',
        },
      
        {
            $Type : 'UI.DataField',
            Value : DeliveryDocument,
            Label : '{@i18n>ASN.ASNNumber}',
        },
        {
            $Type : 'UI.DataField',
            Value : CreatedByUser,
            Label : '{@i18n>ASN.CreatedByUser}',
        },
    ],
      
    UI.SelectionPresentationVariant #tableView : {
        
        $Type : 'UI.SelectionPresentationVariantType',
        Text : 'Submitted',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem#tableView',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
       
    },
     UI.HeaderInfo : {
        TypeName : 'Submitted',
        TypeNamePlural : 'Submitted Po''s',
         ImageUrl : './images/Approved.png',
        Title : {
            $Type : 'UI.DataField',
            Value : DeliveryDocument,
        },
    },
    UI.HeaderFacets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 's1',
            Target : '@UI.FieldGroup#s1',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID : 's2',
            Target : '@UI.FieldGroup#s2',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID : 's3',
            Target : '@UI.FieldGroup#s3',
        },
    ],
    UI.FieldGroup #s1 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : DeliveryDocumentType,
                Label : 'DeliveryDocumentType',
            },
            {
                $Type : 'UI.DataField',
                Value : DeliveryDate,
                Label : 'DeliveryDate',
            },
        ],
    },
    UI.FieldGroup #s2 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : IncotermsClassification,
                Label : 'IncotermsClassification',
            },
            {
                $Type : 'UI.DataField',
                Value : Supplier,
                Label : 'Supplier',
            },
        ],
    },
    UI.FieldGroup #s3 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : CreationDate,
                Label : 'CreationDate',
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Delivery Date',
            ID : 'DeliveryDate',
            Target : '@UI.FieldGroup#DeliveryDate',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Items Overview',
            ID : 'ItemsOverview',
            Target : 'to_DeliveryDocumentItem/@UI.LineItem#ItemsOverview',
        },
    ],
    UI.FieldGroup #DeliveryDate : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
    UI.DeleteHidden : true,
);

annotate service.ASNStandardItems with @(
    UI.LineItem #ItemsOverview : [
        {
            $Type : 'UI.DataField',
            Value : DeliveryDocumentItem,
            Label : '{@i18n>AsnItem.DeliveryDocumentItem}',
        },
        {
            $Type : 'UI.DataField',
            Value : Material,
            Label : '{@i18n>AsnItem.Material}',
        },
        {
            $Type : 'UI.DataField',
            Value : Plant,
            Label : '{@i18n>AsnItem.Plant}',
        },
          {
            $Type : 'UI.DataField',
            Value : ReferenceSDDocument,
            Label : '{@i18n>AsnItem.ReferenceSDDocument}',
        },
        {
            $Type : 'UI.DataField',
            Value : DeliveryDocument,
            Label : '{@i18n>AsnItem.DeliveryDocument}', // ASN Number
        },
        {
            $Type : 'UI.DataField',
            Value : ConfirmedQuantity,
            Label : '{@i18n>AsnItem.ConfirmedQuantity}',
        },
        {
            $Type : 'UI.DataField',
            Value : AsnQuantity,
            Label : '{@i18n>AsnItem.AsnQuantity}',
        },
    ]
);


annotate service.ConfirmedASNHeaders with @(
    UI.LineItem #tableView : [
        {
            $Type : 'UI.DataField',
            Value : PurchasingDocument,
            Label : 'Document No',
        },
        {
            $Type : 'UI.DataField',
            Value : ActualDeliveryDate,
            Label : 'Delivery Date',
        },
        {
            $Type : 'UI.DataField',
            Value : ASNNumber,
            Label : 'ASN Number',
        },
        {
            $Type : 'UI.DataField',
            Value : PlantName,
            Label : 'PlantName',
        },
        {
            $Type : 'UI.DataField',
            Value : POAmount,
            Label : 'POAmount',
        },
        {
            $Type : 'UI.DataField',
            Value : CreatedByUser,
            Label : 'Buyer',
        },
    ],
    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem#tableView',
            ],
            SortOrder : [
                {
                    $Type : 'Common.SortOrderType',
                    Property : ASNNumber,
                    Descending : true,
                },
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Submitted',
    },
    UI.HeaderFacets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 's1',
            Target : '@UI.FieldGroup#s1',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID : 's2',
            Target : '@UI.FieldGroup#s2',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID : 's3',
            Target : '@UI.FieldGroup#s3',
        },
    ],
    UI.FieldGroup #s1 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : PurchasingDocumentOrderDate,
                Label : 'Doc Date',
            },
        ],
    },
    UI.FieldGroup #s2 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : ActualDeliveryDate,
                Label : 'DeliveryDate',
            },
        ],
    },
    UI.FieldGroup #s3 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : CompanyCodeName,
                Label : 'Company Name',
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Delivery Date',
            ID : 'DeliveryDate',
            Target : '@UI.FieldGroup#DeliveryDate',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Items Overview',
            ID : 'ItemsOverview',
            Target : 'to_asnItems/@UI.LineItem#ItemsOverview',
        },
    ],
    UI.FieldGroup #DeliveryDate : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
    UI.DeleteHidden : true,
    UI.HeaderInfo : {
        TypeName : 'Submitted PO',
        TypeNamePlural : 'Submitted PO''s',
        ImageUrl : './images/Approved.png',
        Title : {
            $Type : 'UI.DataField',
            Value : ASNNumber,
        },
    },
);

annotate service.ConfirmedASNItems with @(
    UI.LineItem #ItemsOverview : [
        {
            $Type : 'UI.DataField',
            Value : PurchasingDocument,
            Label : 'Document No',
        },
        {
            $Type : 'UI.DataField',
            Value : PurchasingDocumentItem,
            Label : 'Item',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialDescription,
            Label : 'Material Description',
        },
        {
            $Type : 'UI.DataField',
            Value : OrderQuantity,
            Label : 'Order Quantity',
        },
        {
            $Type : 'UI.DataField',
            Value : NetPrice,
            Label : 'Net Price',
        },
        {
            $Type : 'UI.DataField',
            Value : ConfirmedQty,
            Label : 'Confirmed Quantity',
        },
        {
            $Type : 'UI.DataField',
            Value : PendingQuantity,
            Label : 'Pending Quantity',
        },
    ]
);

