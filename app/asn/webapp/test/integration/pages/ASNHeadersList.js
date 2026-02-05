sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'com.apollo.asn.asn',
            componentId: 'ASNHeadersList',
            contextPath: '/ASNHeaders'
        },
        CustomPageDefinitions
    );
});