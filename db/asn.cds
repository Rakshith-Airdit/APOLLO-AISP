namespace AISP.db.ShippingNotification;

using {
    managed,
    cuid
} from '@sap/cds/common';

entity TransportData {
    key Vbeln                : String(10);
    key ebeln                : String(10);
        carrierName          : String;
        transportMode        : String;
        driverName           : String;
        driverWhatsappNumber : String;
        vehicleNumber        : String;
}

entity ShippingDetails {
    key Vbeln               : String(10);
    key ebeln               : String(10);
        trackingNumber      : String;
        originLocation      : String;
        destinationLocation : String;
        scheduledDate       : Date;
        expectedDate        : Date;
        shipmentWeight      : Integer;
        measurementText     : String(30);
}

entity DeliveryDetails : managed {
    key Vbeln               : String(10);
    key ebeln               : String(10);
        to_shipmentDetails  : Composition of one ShippingDetails;
        to_transportDetails : Composition of one TransportData;
        aSNHeader           : Association to one ASNHeader;
}

entity ItemPrice : managed {
    key Ebelp : String(10);
    key Ebeln : String(10);
        price : Decimal;
}

entity ASNHeader {
        
    key ASNNumber                   : String(10);
        ActualDeliveryDate: Date;
        PurchasingDocument          : String(10);

        PurchasingDocumentCategory  : String(1);
        PurchaseContract            : String(10);

        CompanyCode                 : String(4);
        CompanyCodeName             : String(25);
        Country                     : String(3);

        CreatedByUser               : String(12);

        Supplier                    : String(10);
        SupplierName                : String(80);
        SupplierAccountGroup        : String(4);
        AccountGroupName            : String(30);

        EmailAddress                : String(241);
        BuyerEmail                  : String(241);

        Plant                       : String(4);
        PlantName                   : String(30);

        PurchasingOrganization      : String(4);
        PurchasingGroup             : String(3);

        POAmount                    : Decimal(13, 3);
        DocumentCurrency            : String(5);

        PurchasingDocumentOrderDate : Date;

        InvoicingParty              : String(10);
        Language                    : String(2);

        IncotermsClassification     : String(3);
        IncotermsClassificationName : String(30);
        IncotermsTransferLocation   : String(28);

        PaymentTerms                : String(4);
        PaymentTermsDescription     : String(1024);

        Status                      : String(9);

        to_asnItems                 : Composition of many ASNItems
                                          on to_asnItems.ASNNumber = $self.ASNNumber;

        to_deliveryDetail           : Composition of one DeliveryDetails
                                          on to_deliveryDetail.aSNHeader = $self;
}


entity ASNItems {
        aSNHeader                   : Association to one ASNHeader;
        PurchasingDocument          : String(10);
    key ASNNumber                   : String(10);
    key PurchasingDocumentItem      : String(5);
        PurchasingDocumentCategory  : String(20);
        ItemType                    : String(8);

        Material                    : String(18);
        MaterialDescription         : String(40);

        CompanyCode                 : String(4);
        Plant                       : String(4);
        PlantName                   : String(30);

        ConfirmedQty                : Decimal(13, 3);
        CreatedASNQty               : Decimal(13, 3);
        PendingQuantity             : Decimal(13, 3);

        NetPrice                    : Decimal(11, 3);
        OrderPriceUnit              : String(3);
        NetAmount                   : Decimal(13, 3);

        StorageLocation             : String(4);
        MaterialGroup               : String(9);

        OrderQuantityUnit           : String(3);
        ProductType                 : String(2);
        MaterialType                : String(4);

        IncotermsClassification     : String(3);
        IncotermsClassificationName : String(30);
        IncotermsTransferLocation   : String(28);

        DocumentCurrency            : String(5);
        OrderQuantity               : Decimal(13, 3);

        Asnstatus                   : String(19);
}

entity GenratedASNNumber {
    key identifier : String(1) default 'A';
        ASNNumber  : String(10);
}
