namespace AISP.srv.POConfirm;

using {managed} from '@sap/cds/common';

using {ZMM_PUR_PO_MAINTAIN} from './external/ZMM_PUR_PO_MAINTAIN';

using {ZP_MM_SP_PO_HEADER_BND as S4POConfirmationService} from './external/ZP_MM_SP_PO_HEADER_BND';

using from './annotations/po-confirmation';

service POConfirmationService @(requires: 'authenticated-user') {
    // @restrict: [{
    //     grant: ['READ',''],
    //     to   : 'Supplier',
    //     where: 'Supplier = $user.supplierCode'
    // }]
    entity POHeaders                  as
        projection on S4POConfirmationService.ZP_MM_SP_PO_HEADER {
            *,
            to_Item      : redirected to POItems,
            virtual flag : LargeString,
            to_reports   : Composition of many POConfirmationHeader
                               on to_reports.PurchasingDocument = $self.PurchasingDocument
        }


    // @restrict: [{
    //     grant: 'READ',
    //     to   : 'Supplier',
    //     where: 'to_header.Supplier = $user.supplierCode'
    // }]
    entity POItems                    as
        projection on S4POConfirmationService.ZP_MM_SP_PO_ITEM {
            *,
            virtual isConfirmed          : Boolean,
            virtual isPartial            : Boolean,
            virtual isMaterial           : Boolean,
            virtual DeliveryDateTo       : Date,
            virtual DeliverQuantity      : Decimal(13, 3),
            virtual DeliverDate          : Date,
            virtual ServicePeriodEndDt   : Date,
            virtual ServicePeriodStartDt : Date,
            virtual isRejected           : Boolean,
            to_header                    : redirected to POHeaders,
            to_Schedule                  : redirected to POScheduleItems
        }


    // @restrict: [{
    //     grant: 'READ',
    //     to   : 'Supplier',
    //     where: 'to_poheader.Supplier = $user.supplierCode'
    // }]
    entity POScheduleItems            as
        projection on S4POConfirmationService.ZP_MM_SP_PO_SCH {
            *,
            virtual isConfirmed     : Boolean,
            virtual isPartial       : Boolean,
            virtual isMaterial      : Boolean,
            virtual DeliverDate     : Date,
            virtual DeliverQuantity : Decimal(13, 3),
            virtual isRejected      : Boolean,
            to_poitem               : redirected to POItems,
            to_poheader             : redirected to POHeaders
        };

    // @restrict: [{
    //     grant: 'READ',
    //     to   : 'Supplier',
    //     where: 'Supplier = $user.supplierCode'
    // }]
    entity POConfirmationHeader : managed {
        key ID                          : UUID;
            PurchasingDocument          : String(10);
            ConfirmationID              : String(10);
            Status                      : String(20);
            PurchasingDocumentType      : String(4);
            PurchasingDocumentCategory  : String(20);
            CompanyCode                 : String(4);
            CompanyCodeName             : String(25);
            Supplier                    : String(10);
            SupplierName                : String(80);
            DocumentCurrency            : String(5);
            TotalPoAmount               : Decimal(13, 3);
            PurchasingOrganization      : String(4);
            PurchasingGroup             : String(3);
            PurchasingDocumentOrderDate : Date;
            CreatedByUser               : String(12);
            Incoterm                    : String(3);
            IncotermText                : String(30);
            IncotermLocation            : String(28);
            ContractType                : String(17);
            to_poheader                 : Association to POHeaders
                                              on to_poheader.PurchasingDocument = PurchasingDocument;
            Items                       : Composition of many POConfirmationItems
                                              on Items.parent = $self;
    }


    // @restrict: [{
    //     grant: 'READ',
    //     to   : 'Supplier',
    //     where: 'parent.Supplier = $user.supplierCode'
    // }]
    entity POConfirmationItems : managed {
        key     ID                     : UUID;
                parent                 : Association to POConfirmationHeader;
                PurchasingDocument     : String(10);
                PurchasingDocumentItem : String(5);
                DeliverQuantity        : Decimal(13, 3);
                OrderedQuantity        : Decimal(13, 3);
                DeliveryDate           : Date;
                MaterialCode           : String(18);
                Plant                  : String(4);
                PlantName              : String(30);
                ItemType               : String(40);
                UOM                    : String(3);
                ProductType            : String(2);
                ScheduleLine           : String;
                ServicePeriodEndDt     : Date;
                ServicePeriodStartDt   : Date;
                Comments               : String(1000) default '';
        virtual isService              : Boolean;
        virtual isSchedule             : Boolean;
        virtual toDate                 : Date;
        virtual fromDate               : Date;
        virtual DeliverDate            : Date;
                isAsnCreated           : Boolean default false;
    }


    //Actions

    action confirmAll(PurchasingDocument: String(10),
                      Items: many POItem)                   returns {
        message : String;
        status  : String;
    };

    action rejectItems(PurchasingDocument: String(10),
                       Items: many rejectionItems)          returns {
        message : String;
        status  : String;
    };

    action confirmAllSchedule(PurchasingDocument: String(10),
                              Items: many ScheduleItem)     returns {
        message : String;
        status  : String;
    };


    action updateConfirmation(PurchasingDocument: String(10),
                              Items: many POScheduledItems) returns {
        message : String;
        status  : String;
    };

    action updateFlags(a: String(10), )                     returns String;

    //Action types

    type POItem {
        PurchasingDocumentItem : String(5);
        ScheduleLine           : String(5);
        DeliverQuantity        : Decimal(13, 3);
        DeliveryDate           : Date;
        ServicePeriodEndDt     : Date;
        ServicePeriodStartDt   : Date;
        MaterialCode           : String(18);
        ItemType               : String(40);
        UOM                    : String(3);
        OrderedQuantity        : Decimal(13, 3);
        ProductType            : String(2);
    }


    type ScheduleItem {
        PurchasingDocumentItem : String(5);
        ScheduleLine           : String(5);
        DeliverQuantity        : Decimal(13, 3);
        DeliveryDate           : Date;
        MaterialCode           : String(18);
        ItemType               : String(40);
        UOM                    : String(3);
        OrderedQuantity        : Decimal(13, 3);
        ProductType            : String(2);
        ServicePeriodEndDt     : Date;
        ServicePeriodStartDt   : Date;
    }


    type POScheduledItems {
        PurchasingDocumentItem : String(5);
        ScheduleLine           : String(5);
        DeliverQuantity        : Decimal(13, 3);
        DeliveryDate           : Date;
        ServicePeriodEndDt     : Date;
        ProductType            : String(2);
        ServicePeriodStartDt   : Date;
        MaterialCode           : String(18);
        Confirmationid         : String(4);
    }

    type rejectionItems {
        PurchasingDocumentItem : String(5);
        ScheduleLine           : String(5);
        DeliverQuantity        : Decimal(13, 3);
        DeliveryDate           : Date;
        ServicePeriodEndDt     : Date;
        ServicePeriodStartDt   : Date;
        MaterialCode           : String(18);
        ItemType               : String(40);
        UOM                    : String(3);
        OrderedQuantity        : Decimal(13, 3);
        ProductType            : String(2);
        Comments               : String(100);
    }


    // Value Help EntitySets

    entity VHCompanyCodes             as projection on ZMM_PUR_PO_MAINTAIN.VHCompanyCodes;

    entity VHCountryRegions           as projection on ZMM_PUR_PO_MAINTAIN.VHCountryRegions;

    entity VHCurrencies               as projection on ZMM_PUR_PO_MAINTAIN.VHCurrencies;

    entity VHPurchaseContractItems    as projection on ZMM_PUR_PO_MAINTAIN.VHPurchaseContractItems;

    entity VHPaymentTerms             as projection on ZMM_PUR_PO_MAINTAIN.VHPaymentTerms;

    entity VHIncotermsClassifications as projection on ZMM_PUR_PO_MAINTAIN.VHIncotermsClassifications;

    entity VHPurchasingGroups         as projection on ZMM_PUR_PO_MAINTAIN.VHPurchasingGroups;

    entity VHSuppliers                as projection on ZMM_PUR_PO_MAINTAIN.VHSuppliers;

    entity VHBuyer                    as projection on S4POConfirmationService.ZC_MM_SP_BUYER_VH;

    entity VHPurchasingOrganizations  as projection on ZMM_PUR_PO_MAINTAIN.VHPurchasingOrganizations;

    @cds.persistence.skip
    @readonly
    entity Status {
        key Status : String;
    }

    @cds.persistence.skip
    entity purchaseCategoryType {
        key type : String;
    }


}
