sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/apollo/invoicecreation/invoicecreation/test/integration/pages/InvoiceHeadersList",
	"com/apollo/invoicecreation/invoicecreation/test/integration/pages/InvoiceHeadersObjectPage",
	"com/apollo/invoicecreation/invoicecreation/test/integration/pages/InvoiceItemsObjectPage"
], function (JourneyRunner, InvoiceHeadersList, InvoiceHeadersObjectPage, InvoiceItemsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/apollo/invoicecreation/invoicecreation') + '/test/flp.html#app-preview',
        pages: {
			onTheInvoiceHeadersList: InvoiceHeadersList,
			onTheInvoiceHeadersObjectPage: InvoiceHeadersObjectPage,
			onTheInvoiceItemsObjectPage: InvoiceItemsObjectPage
        },
        async: true
    });

    return runner;
});

