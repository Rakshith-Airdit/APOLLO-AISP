sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'com.apollo.sescreation.sescreation',
            componentId: 'SESHeadersList',
            contextPath: '/SESHeaders'
        },
        CustomPageDefinitions
    );
});