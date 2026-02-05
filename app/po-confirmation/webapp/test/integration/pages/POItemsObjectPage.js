sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'com.apollo.poconfirmation.poconfirmation',
            componentId: 'POItemsObjectPage',
            contextPath: '/POHeaders/to_Item'
        },
        CustomPageDefinitions
    );
});