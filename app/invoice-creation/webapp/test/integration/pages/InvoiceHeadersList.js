sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'com.apollo.invoicecreation.invoicecreation',
            componentId: 'InvoiceHeadersList',
            contextPath: '/InvoiceHeaders'
        },
        CustomPageDefinitions
    );
});