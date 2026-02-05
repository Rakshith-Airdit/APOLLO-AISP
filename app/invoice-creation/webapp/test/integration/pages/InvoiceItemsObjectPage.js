sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'com.apollo.invoicecreation.invoicecreation',
            componentId: 'InvoiceItemsObjectPage',
            contextPath: '/InvoiceHeaders/to_invitem'
        },
        CustomPageDefinitions
    );
});