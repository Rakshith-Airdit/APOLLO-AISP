namespace AISP.srv.InvoiceCreation;

using ZC_MM_SP_PO_INV_HEAD_BND from './external/ZC_MM_SP_PO_INV_HEAD_BND.cds';

using from './annotations/invoice-creation';

service InvoiceCreationService {
    entity GRNList        as projection on ZC_MM_SP_PO_INV_HEAD_BND.ZC_MM_SP_MATGRNLIST;
    entity FreightItems   as projection on ZC_MM_SP_PO_INV_HEAD_BND.ZC_MM_SP_PO_FREIGHT_INV_ITEM;
    entity InvoiceHeaders as projection on ZC_MM_SP_PO_INV_HEAD_BND.ZP_MM_SP_PO_INVOICE_HEAD;
    entity InvoiceItems   as projection on ZC_MM_SP_PO_INV_HEAD_BND.ZP_MM_SP_PO_INVOICE_ITEM;
}
