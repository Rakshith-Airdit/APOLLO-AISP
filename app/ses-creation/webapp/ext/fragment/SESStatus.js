sap.ui.define([
    "sap/m/MessageToast"
], function (MessageToast) {
    'use strict';

    return {
        formatSESStatus: function (status) {
            if (status == 'Pending') {
                return 'Indication12';
            } else if (status == 'Partial') {
                return 'Indication13';
            } else if (status == "In-Process") {
                return 'Indication13';
            } else if (status == "In-Approval") {
                return 'Indication15';
            } else if (status == "Approval-Pending") {
                return 'Indication19';
            } else if (status == "Approved") {
                return 'Indication14';
            } else if (status == "Rejected") {
                return 'Indication12';
            }
            else {
                return 'Indication20';
            }
        },
        formatSESStatusIcon: function (status) {
            if (status == 'Pending') {
                return 'sap-icon://pending';
            } else if (status == 'Partial') {
                return 'sap-icon://lateness';
            } else if (status == "In-Process") {
                return 'sap-icon://history'; // Icon for 'In-Process'
            } else if (status == "In-Approval") {
                return 'sap-icon://employee-approvals'; // Icon for 'In-Approval'
            } else if (status == "Approval-Pending") {
                return 'sap-icon://user-settings'; // Icon for 'Approval-Pending'
            } else if (status == "Approved") {
                return 'sap-icon://approvals'; // Icon for 'Approved'
            } else if (status == "Rejected") {
                return 'sap-icon://employee-rejections'; // Icon for 'Rejected'
            } else {
                return 'sap-icon://status-inactive'; // Default icon
            }
        }
    };
});
