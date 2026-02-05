sap.ui.define([
    "sap/m/MessageToast"
], function (MessageToast) {
    'use strict';

    return {
        formatPOType: function (poType) {
            if (poType == 'Lean') {
                return 'Indication05';
            } else if (poType == 'Material') {
                return 'Indication02';
            } else if (poType == 'Composite') {
                return 'Indication07';
            } else {
                return 'Indication08';
            }
        },
    };
});
