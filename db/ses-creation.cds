namespace AISP.srv.SESCreationDefinition;

using {AISP.srv.CommonDefinitions as CommonDefinition} from '../db/common';

using {
    cuid,
    managed,
    Currency
} from '@sap/cds/common';

entity SESComments : cuid, managed {
    SESHeaderID        : UUID not null;
    PurchasingDocument : String(10) not null;
    CommentMessage     : String(200);
};

entity SESCreatedHeaders : cuid, managed {
    PurchasingDocument          : String(10) not null;
    PurchasingDocumentCategory  : String(1);
    PurchasingDocumentType      : String(4);
    POType                      : String(9);
    TotalOrderQty               : Decimal(13, 3);
    TotalServicedQty            : Decimal(13, 3);
    Status                      : String(20);
    CompanyCode                 : String(4);
    CompanyCodeName             : String(25);
    Country                     : String(3);
    TaxReturnCountry            : String(3);
    CreationDate                : Date;
    LastChangeDateTime          : Timestamp;
    CreatedByUser               : String(12);
    BuyerEmail                  : String(241);
    Supplier                    : String(10);
    SupplierFullName            : String(220);
    SupplierAccountGroup        : String(4);
    EmailAddress                : String(241);
    PurchasingOrganization      : String(4);
    PurchasingGroup             : String(3);
    DocumentCurrency            : String(5);
    PODate                      : Date;
    Language                    : String(2);
    ValidityStartDate           : Date;
    ValidityEndDate             : Date;
    Incoterm                    : String(3);
    IncotermText                : String(30);
    PurchasingProcessingStatus  : String(2);
    TotalServiceEntrySheetValue : Integer;

    ServiceEntrySheet           : String;

    to_sesitem                  : Composition of many SESCreatedItems
                                      on to_sesitem.SESHeaderID = ID;
    to_sescomments              : Association to many SESComments
                                      on to_sescomments.SESHeaderID = ID;
    to_seslogs                  : Association to many SESCreationLogs
                                      on to_seslogs.SESHeaderID = ID;
    to_sesattachments           : Association to many CommonDefinition.Attachments
                                      on to_sesattachments.applicationPrimaryKey = ID;
};

entity SESCreatedItems : cuid, managed {
    SESHeaderID                    : UUID not null;
    PurchasingDocument             : String(10) not null;
    PurchasingDocumentItem         : String(5) not null;
    PurchasingDocumentCategory     : String(1);
    PurchasingDocumentDeletionCode : String(1);
    Material                       : String(18);
    MaterialName                   : String(40);
    CompanyCode                    : String(4);
    Plant                          : String(4);
    ServiceType                    : String(9);
    ServicedQty                    : Decimal(13, 3); // Serviced Quantity - Total Quantity Which is already Approved and Serviced
    RemainingQty                   : Decimal(14, 3);
    CurrentQuantity                : Integer;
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
    PerformancePeriodStartDate     : Date;
    PerformancePeriodEndDate       : Date;
    PurchasingDocumentItemCategory : String(1);
    OverallLimitAmount             : Decimal(13, 3);
    OrderPriceUnit                 : String(3);
    AccountAssignmentCategory      : String(1);
    NetAmount                      : Decimal(13, 3);
    OrderQuantity                  : Decimal(13, 3); // Orderred  Quantity - Total Quantity Requested By The User
    ConfirmedQty                   : Decimal(13, 3);
    NetPriceAmount                 : Decimal(11, 3);
    TargetAmount                   : Decimal(13, 3);
    IsOrderAcknRqd                 : Boolean;
    StockType                      : String(1);
    TaxCode                        : String(2);
    CostCenter                     : String(10);
    GLAccount                      : String(10);
    CreationTime                   : Time;
    CreationDate                   : Date;
    ServicePeriodStartDate         : Date;
    ServicePeriodEndDate           : Date;
    QuantityRequestedForApproval   : Integer;
    to_seshead                     : Association to SESCreatedHeaders
                                         on to_seshead.ID = SESHeaderID;
};

entity SESCreationLogs : cuid, managed {
    ServiceEntrySheet  : String;
    SESHeaderID        : UUID;
    PurchasingDocument : String;
    Action             : String;
    Comment            : String;
    Status             : String;
    Amount             : Decimal(15, 2);
}
