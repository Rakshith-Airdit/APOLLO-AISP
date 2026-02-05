sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/apollo/poconfirmation/poconfirmation/test/integration/pages/POHeadersList",
	"com/apollo/poconfirmation/poconfirmation/test/integration/pages/POHeadersObjectPage",
	"com/apollo/poconfirmation/poconfirmation/test/integration/pages/POItemsObjectPage"
], function (JourneyRunner, POHeadersList, POHeadersObjectPage, POItemsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/apollo/poconfirmation/poconfirmation') + '/test/flp.html#app-preview',
        pages: {
			onThePOHeadersList: POHeadersList,
			onThePOHeadersObjectPage: POHeadersObjectPage,
			onThePOItemsObjectPage: POItemsObjectPage
        },
        async: true
    });

    return runner;
});

