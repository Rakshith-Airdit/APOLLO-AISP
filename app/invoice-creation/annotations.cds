using AISP.srv.InvoiceCreation.InvoiceCreationService as service from '../../srv/invoice-creation-service';

annotate service.InvoiceHeaders with @(
    // GRN Purchase Orders Table - List Report
    UI.LineItem                    : [
        {
            $Type: 'UI.DataField',
            Label: 'Purchase Order No',
            Value: PurchasingDocument,
        },
        {
            $Type : 'UI.DataField',
            Value : PurchasingDocumentType,
            Label : 'Purchasing Document Type',
        },
        {
            $Type: 'UI.DataField',
            Value: InvoiceType,
            Label: '{i18n>Invoicetype}',
        },
        {
            $Type : 'UI.DataField',
            Value : CreatedByUser,
            Label : 'Buyer',
        },
        {
            $Type: 'UI.DataField',
            Value: TotalPOAmount,
            Label: 'PO Amount',
        },
        {
            $Type: 'UI.DataField',
            Value: TotalInvoiceAmount,
            Label: 'Invoiced Amount',
        },
        {
            $Type: 'UI.DataField',
            Value: InvoiceDue,
            Label: '{i18n>Invoicedue}',
        },
        {
            $Type : 'UI.DataField',
            Value : TotalFreightOther,
            Label : 'Freight Other',
        },
    ],

    // Hide Delete Button
    UI.DeleteHidden                : true,

    // Filter
    UI.SelectionFields             : [TotalInvoiceAmount],

    UI.SelectionPresentationVariant: {
        $Type              : 'UI.SelectionPresentationVariantType',
        PresentationVariant: {
            $Type    : 'UI.PresentationVariantType',
            SortOrder: [{
                $Type     : 'Common.SortOrderType',
                Property  : PurchasingDocument,
                Descending: true,
            }, ],
        },
    },

    // Header Data
    UI.HeaderInfo                  : {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : '{i18n>ListOfGRNPurchaseOrder}',
        TypeNamePlural: '{i18n>ListOfGRNPurchaseOrders}',
        Title         : {
            $Type: 'UI.DataField',
            Value: PurchasingDocument
        },
        Description   : {
            $Type: 'UI.DataField',
            Value: PurchasingDocumentCategory
        },
        Initials      : PurchasingDocument
    },

    // Object Page Header
    UI.HeaderFacets                : [
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'idGeneralInfo',
            Target: '@UI.FieldGroup#Column1',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'idFinancials',
            Target: '@UI.FieldGroup#Column2',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'idSupplierDetails',
            Target: '@UI.FieldGroup#Column3',
        }
    ],

    // COLUMN 1
    UI.FieldGroup #Column1         : {Data: [
        {
            Value: PurchasingDocument,
            Label: '{i18n>Purchasingdocument2}'
        },
        {
            Value: CreatedByUser,
            Label: '{i18n>Createdbyuser1}'
        },
        {
            Value: CompanyCode,
            Label: '{i18n>Companycode}'
        }
    ]},

    // COLUMN 2
    UI.FieldGroup #Column2         : {Data: [
        {
            Value: TotalPOAmount,
            Label: '{i18n>Totalpoamount}'
        },
        {
            Value: TotalInvoiceAmount,
            Label: '{i18n>Totalinvoiceamount}'
        },
        {
            Value: DocumentCurrency,
            Label: '{i18n>Documentcurrency}'
        }
    ]},

    // COLUMN 3
    UI.FieldGroup #Column3         : {Data: [
        {
            Value: Supplier,
            Label: '{i18n>Supplier}'
        },
        {
            Value: SupplierFullName,
            Label: '{i18n>Supplierfullname}'
        },
        {
            Value: OverallInvoiceStatus,
            Label: '{i18n>Overallinvoicestatus}'
        }
    ]},

    UI.Facets                      : [{
        $Type : 'UI.ReferenceFacet',
        Label : 'Item Details',
        ID    : 'ItemDetails',
        Target: 'to_invitem/@UI.LineItem#ItemDetails',
    }, ],
);

annotate service.InvoiceItems with @(UI.LineItem #ItemDetails: [
    {
        $Type: 'UI.DataField',
        Value: PurchasingDocument,
        Label: 'Purchasing Document'
    },
    {
        $Type: 'UI.DataField',
        Value: PurchasingDocumentItem,
        Label: 'Purchasing Document Item'
    },
    {
        $Type: 'UI.DataField',
        Value: Material,
        Label: 'Material Desc'
    },
    {
        $Type: 'UI.DataField',
        Value: OrderQuantity,
        Label: 'Order Quantity'
    },
    {
        $Type: 'UI.DataField',
        Value: RecievedQty,
        Label: 'Recieved Quantity'
    },
    {
        $Type: 'UI.DataField',
        Value: InvoicedQty,
        Label: 'Invoice Quantity'
    },
    {
        $Type: 'UI.DataField',
        Value: NetAmount,
        Label: 'Net Amount'
    },
], );