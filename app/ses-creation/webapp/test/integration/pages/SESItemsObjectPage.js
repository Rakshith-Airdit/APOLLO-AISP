sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'com.apollo.sescreation.sescreation',
            componentId: 'SESItemsObjectPage',
            contextPath: '/SESHeaders/to_sesitem'
        },
        CustomPageDefinitions
    );
});