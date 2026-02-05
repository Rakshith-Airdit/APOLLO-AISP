sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/apollo/asn/asn/test/integration/pages/ASNHeadersList",
	"com/apollo/asn/asn/test/integration/pages/ASNHeadersObjectPage",
	"com/apollo/asn/asn/test/integration/pages/ASNItemsObjectPage"
], function (JourneyRunner, ASNHeadersList, ASNHeadersObjectPage, ASNItemsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/apollo/asn/asn') + '/test/flp.html#app-preview',
        pages: {
			onTheASNHeadersList: ASNHeadersList,
			onTheASNHeadersObjectPage: ASNHeadersObjectPage,
			onTheASNItemsObjectPage: ASNItemsObjectPage
        },
        async: true
    });

    return runner;
});

