namespace AISP.srv.SESCreationService;

using {ZP_MM_SP_SES_HEADER_BND as ExternalSESService} from './external/ZP_MM_SP_SES_HEADER_BND.cds';
using {ZAPI_SERVICE_ENTRY_SHEET_SRV as S4ServiceEntrySheet} from './external/ZAPI_SERVICE_ENTRY_SHEET_SRV.cds';
using {AISP.srv.SESCreationDefinition as SESCreationDefinition} from '../db/ses-creation';
using {AISP.srv.CommonDefinitions as CommonDefinition} from '../db/common';
using {ZMM_PUR_PO_MAINTAIN} from './external/ZMM_PUR_PO_MAINTAIN';

// using from './annotations/ses-creation';

service SESCreationService {
        type SESResponse {
                message : String;
                status  : String;
        }

        type SESHeaderData     : {
                PurchasingDocument         : String(10);
                PurchasingDocumentCategory : String(1);
                PurchasingDocumentType     : String(4);
                POType                     : String(9);
                TotalOrderQty              : Decimal(13, 3);
                TotalServicedQty           : Decimal(13, 3);
                CompanyCode                : String(4);
                CompanyCodeName            : String(200);
                Country                    : String(3);
                TaxReturnCountry           : String(3);
                BuyerEmail                 : String(241);
                Supplier                   : String(10);
                SupplierFullName           : String(220);
                Language                   : String(20);
                SupplierAccountGroup       : String(4);
                EmailAddress               : String(241);
                PurchasingOrganization     : String(4);
                PurchasingGroup            : String(3);
                DocumentCurrency           : String(5);
                PODate                     : Date;
                ValidityStartDate          : Date;
                ValidityEndDate            : Date;
                Incoterm                   : String(3);
                IncotermText               : String(30);
                PurchasingProcessingStatus : String(2);
        }

        type SESItemData       : {
                PurchasingDocument             : String(10);
                PurchasingDocumentItem         : String(5);
                PurchasingDocumentCategory     : String(1);
                PurchasingDocumentDeletionCode : String(1);
                Material                       : String(18);
                MaterialName                   : String(40);
                CompanyCode                    : String(4);
                Plant                          : String(4);
                ServiceType                    : String(9);
                ServicedQty                    : Decimal(13, 3);
                RemainingQty                   : Decimal(14, 3);
                Status                         : String(9);
                StorageLocation                : String(4);
                MaterialGroup                  : String(9);
                OrderQuantityUnit              : String(3);
                NetPriceQuantity               : Decimal(5, 0);
                DocumentCurrency               : String(5);
                ProductType                    : String(2);
                MaterialType                   : String(4);
                IncotermsClassification        : String(3);
                SupplierConfirmationControlKey : String(4);
                BaseUnit                       : String(3);
                PurchasingDocumentItemCategory : String(1);
                OverallLimitAmount             : Decimal(13, 3);
                OrderPriceUnit                 : String(3);
                AccountAssignmentCategory      : String(1);
                NetAmount                      : Decimal(13, 3);
                OrderQuantity                  : Decimal(13, 3);
                ConfirmedQty                   : Decimal(13, 3);
                NetPriceAmount                 : Decimal(11, 3);
                TargetAmount                   : Decimal(13, 3);
                IsOrderAcknRqd                 : Boolean;
                StockType                      : String(1);
                TaxCode                        : String(2);
                CostCenter                     : String(10);
                GLAccount                      : String(10);
                ServicePeriodStartDate         : Date;
                ServicePeriodEndDate           : Date;
                PerformancePeriodStartDate     : Date;
                PerformancePeriodEndDate       : Date;
                QuantityRequestedForApproval   : Integer;
                CurrentQuantity                : Integer;
        }

        type SESAttachmentData : {
                attachmentID          : UUID null;
                application           : String;
                applicationPrimaryKey : UUID;
                url                   : String;

                // Annotations to enable Media Streaming
                @Core.MediaType                  : mimeType
                @Core.ContentDisposition.Filename: filename
                content               : LargeBinary;

                @Core.IsMediaType: true
                mimeType              : String default 'application/octet-stream';
                filename              : String;
                hash                  : String;
                status                : String;
        }

        entity SESHeaders                 as projection on ExternalSESService.ZP_MM_SP_SES_HEADER;

        extend projection SESHeaders with {
                virtual ServicePeriodStartDate       : Date,
                virtual ServicePeriodEndDate         : Date,
                virtual QuantityRequestedForApproval : Integer,
                virtual TotalServiceEntrySheetValue  : Decimal(13, 3),
                to_seslogs                           : Association to many SESCreationLogs
                                                               on to_seslogs.PurchasingDocument = $self.PurchasingDocument
        };

        entity SESItems                   as projection on ExternalSESService.ZP_MM_SP_SES_ITEM;

        entity RejectionComments          as projection on ExternalSESService.ZC_MM_SP_SES_CMNTHDR2;

        entity ServiceEntrySheet          as projection on S4ServiceEntrySheet.A_ServiceEntrySheet;

        entity ServiceEntrySheetItem      as projection on S4ServiceEntrySheet.A_ServiceEntrySheetItem;

        entity SESCreatedHeaders          as projection on SESCreationDefinition.SESCreatedHeaders;

        extend projection SESCreatedHeaders with {
                virtual LastStatusSync : Timestamp, // When we last synced status from S/4
                virtual StatusAge      : Integer, // Seconds since last sync (virtual)
                to_serviceEntrySheet   : Association to one ServiceEntrySheet
                                                 on $self.ServiceEntrySheet = to_serviceEntrySheet.ServiceEntrySheet,
                to_rejectedComments    : Association to one RejectionComments
                                                 on $self.ServiceEntrySheet = to_rejectedComments.Serviceentrysheet
        }

        entity SESCreatedItems            as projection on SESCreationDefinition.SESCreatedItems;

        // entity SESComments                as projection on SESCreationDefinition.SESComments;

        entity SESAttachments             as projection on CommonDefinition.Attachments;

        entity SESCreationLogs            as projection on SESCreationDefinition.SESCreationLogs;

        // Local entity for unique status values
        @cds.persistence.skip
        entity SESStatusValueHelp {
                key code        : String;
                    description : String;
        }

        @cds.persistence.skip
        entity SESPOTypeValueHelp {
                key code        : String;
                    description : String;
        }

        @cds.persistence.skip
        entity SESCreatedByUsersValueHelp {
                key username  : String;
                    useremail : String;
        }

        entity VHCompanyCodes             as projection on ZMM_PUR_PO_MAINTAIN.VHCompanyCodes;

        entity VHCountryRegions           as projection on ZMM_PUR_PO_MAINTAIN.VHCountryRegions;

        entity VHCurrencies               as projection on ZMM_PUR_PO_MAINTAIN.VHCurrencies;

        entity VHPurchaseContractItems    as projection on ZMM_PUR_PO_MAINTAIN.VHPurchaseContractItems;

        entity VHPaymentTerms             as projection on ZMM_PUR_PO_MAINTAIN.VHPaymentTerms;

        entity VHIncotermsClassifications as projection on ZMM_PUR_PO_MAINTAIN.VHIncotermsClassifications;

        entity VHPurchasingGroups         as projection on ZMM_PUR_PO_MAINTAIN.VHPurchasingGroups;

        entity VHSuppliers                as projection on ZMM_PUR_PO_MAINTAIN.VHSuppliers;

        entity VHPurchasingOrganizations  as projection on ZMM_PUR_PO_MAINTAIN.VHPurchasingOrganizations;

        action createSES(header: SESHeaderData,
                         items: many SESItemData,
                         attachments: many SESAttachmentData,
                                                              //  comment: String(200)
                         )                             returns SESResponse;

        action updateSES(headerID: String,
                         header: SESHeaderData,
                         items: many SESItemData)      returns SESResponse;

        action uploadFile(content: LargeBinary @Core.MediaType: mimeType,
                          mimeType: String @Core.IsMediaType,
                          fileName: String,
                          applicationPrimaryKey: UUID) returns String;
}

// // Define the Item structure first
// type ServiceEntrySheetItemType {
//         ServicePerformanceDate    : DateTime;
//         ServicePerformanceEndDate : DateTime;
//         ServiceEntrySheetItem     : String(10);
//         PurchaseOrder             : String(10);
//         PurchaseOrderItem         : String(5);
//         ConfirmedQuantity         : Decimal(13, 3);
//         QuantityUnit              : String(3);
//         NetPriceAmount            : Decimal(13, 2);
//         IsDeleted                 : String(1);
//         ServicePerformer          : String(10);
//         ServiceEntrySheetItemDesc : String(40);
// }

// // Define the Header structure
// type ServiceEntrySheetHeaderType {
//         ServiceEntrySheetName    : String(40);
//         ApprovalStatus           : String(2);
//         IsDeleted                : String(1);
//         PostingDate              : DateTime;
//         PurchaseOrder            : String(10);
//         OriginObjectType         : String(2);
//         to_ServiceEntrySheetItem : many ServiceEntrySheetItemType;
// }

// action test(payload: ServiceEntrySheetHeaderType) returns SESResponse;
// action approve(ServiceEntrySheetNum: String)      returns SESResponse;
