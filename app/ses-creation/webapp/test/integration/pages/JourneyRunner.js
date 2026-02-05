sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/apollo/sescreation/sescreation/test/integration/pages/SESHeadersList",
	"com/apollo/sescreation/sescreation/test/integration/pages/SESHeadersObjectPage",
	"com/apollo/sescreation/sescreation/test/integration/pages/SESItemsObjectPage"
], function (JourneyRunner, SESHeadersList, SESHeadersObjectPage, SESItemsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/apollo/sescreation/sescreation') + '/test/flp.html#app-preview',
        pages: {
			onTheSESHeadersList: SESHeadersList,
			onTheSESHeadersObjectPage: SESHeadersObjectPage,
			onTheSESItemsObjectPage: SESItemsObjectPage
        },
        async: true
    });

    return runner;
});

