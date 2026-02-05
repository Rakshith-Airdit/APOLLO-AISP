namespace AISP.srv.CommonDefinitions;

using {
    cuid,
    managed,
    Currency
} from '@sap/cds/common';


entity Attachments : cuid, managed {
    application           : String;
    applicationPrimaryKey : UUID;
    url                   : String;

    filename              : String;

    @Core.IsMediaType: true
    mimeType              : String default 'application/octet-stream';

    // Annotations to enable Media Streaming
    @Core.MediaType                  : mimeType
    @Core.ContentDisposition.Filename: filename
    content               : LargeBinary;

    hash                  : String;
    status                : String;
}
