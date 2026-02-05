namespace AISP.srv.ASNService;

using {ZP_MM_SP_PO_ASN_HEAD_BND as ASNS4Service} from './external/ZP_MM_SP_PO_ASN_HEAD_BND';
using {ZAPI_INBOUND_DELIVERY_SRV as StandardASNService} from './external/ZAPI_INBOUND_DELIVERY_SRV';
using {AISP.db.ShippingNotification as ShippingNotification} from '../db/asn';


service ASN {

    type ASNItemPayload {
        Ebeln       : String(10);
        Ebelp       : String(6);
        Deliveryqty : Decimal(13, 3);
        price       : Decimal(13, 3);
    }


    type ShipmentDetailsPayload {
        trackingNumber      : String;
        originLocation      : String;
        destinationLocation : String;
        scheduledDate       : Date;
        expectedDate        : Date;
        shipmentWeight      : Decimal(13, 3);
        measurementText     : String(30);
    }

    type TransportDetailsPayload {
        carrierName          : String;
        transportMode        : String;
        driverName           : String;
        driverWhatsappNumber : String;
        vehicleNumber        : String;
    }

    type DeliveryDetailsPayload {
        to_shipmentDetails  : ShipmentDetailsPayload;
        to_transportDetails : TransportDetailsPayload;
    }

    entity GenratedASNNumber   as projection on ShippingNotification.GenratedASNNumber;

    entity ConfirmedASNHeaders as projection on ShippingNotification.ASNHeader;
    entity ConfirmedASNItems   as projection on ShippingNotification.ASNItems;

    entity DeliveryDetails     as projection on ShippingNotification.DeliveryDetails;

    entity TransportDetails    as projection on ShippingNotification.TransportData;

    entity ShippingData        as projection on ShippingNotification.ShippingDetails;

    entity ItemPrice           as projection on ShippingNotification.ItemPrice;

    entity UnitOfMeasures      as projection on ASNS4Service.SAP__UnitsOfMeasure;

    entity ASNHeaders          as
        projection on ASNS4Service.ZP_MM_SP_PO_ASN_HEAD {

            *,

            virtual flag : LargeString,
            to_asnitem   : redirected to ASNItems,
        };

    entity BuyerVH             as projection on ASNS4Service.ZC_MM_SP_BUYER_VH;
    entity IntcotermVH         as projection on ASNS4Service.ZC_MM_SP_INCOTERM_VH;

    entity ASNItems            as
        projection on ASNS4Service.ZP_MM_SP_PO_ASN_ITEM{
            *,
            virtual PendingQuantity : Decimal(13, 3)
        }

    entity ASNStandardHeaders  as
        projection on StandardASNService.A_InbDeliveryHeader {

            *,
            virtual AsnAmount            : String,
            virtual trackingNumber       : String,
            virtual originLocation       : String,
            virtual destinationLocation  : String,
            virtual scheduledDate        : Date,
            virtual expectedDate         : Date,
            virtual shipmentWeight       : Decimal(13, 3),
            virtual measurementText      : String(30),

            /* -------- Transport (virtual fields) -------- */
            virtual carrierName          : String,
            virtual transportMode        : String,
            virtual driverName           : String,
            virtual driverWhatsappNumber : String,
            virtual vehicleNumber        : String,
            to_DeliveryDocumentItem      : redirected to ASNStandardItems,

        }

    entity ASNStandardItems    as
        projection on StandardASNService.A_InbDeliveryItem {
            *,
            virtual ConfirmedQuantity : String,
            virtual AsnQuantity       : String,
            virtual Price             : String
        }

    // action createAsn(items: many ASNItemPayload,
    //                  deliveryDetails: many DeliveryDetailsPayload,
    //                  deliveryDate: Date)                             returns String;

    action createASN(PONumber: String(10),
                     ASNNumber: String(20),
                     Items: array of {
        PurchasingDocumentItem : String(5);
        CreatedASNQty          : Decimal(13, 3);
    },
                     DeliveryDetails: DeliveryDetailsPayload,
                     ActualDeliveryDate: Date)                       returns ConfirmedASNHeaders;


    action getASN(poNumber: String)                                  returns array of String;

    // action updateASN(deliveryDocument: String,
    //                  items: many ASNItemPayload,
    //                  deliveryDetails: many DeliveryDetailsPayload,
    //                  deliveryDate: Date)                             returns String;

    action updateASN(ASNNumber: String(10),
                     Items: many {
        PurchasingDocumentItem : String(5);
        CreatedASNQty          : Decimal(13, 3);
    },
                     DeliveryDetails: DeliveryDetailsPayload,
                     ActualDeliveryDate: Date)                       returns String;

    action deleteASN(asnNos: array of String)                        returns String;

    action deleteASNItems(asnNo: String, items: many ASNItemPayload) returns String;

}
