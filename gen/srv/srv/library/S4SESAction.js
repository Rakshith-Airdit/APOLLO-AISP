const cds = require('@sap/cds');
const SESCreationLogs = cds.log('SES-Creation')

// Constants
const S4_SERVICES = {
    SES_PROCESS: "ZAPI_SERVICE_ENTRY_SHEET_SRV"
};

const ENDPOINTS = {
    CREATE_SES: "/A_ServiceEntrySheet",
    SUBMIT_SES_FOR_APPROVAL: "/SubmitForApproval"
};

const createSESInS4 = async (payload) => {
    try {
        const s4Connection = await cds.connect.to(S4_SERVICES.SES_PROCESS);

        const response = await s4Connection.send({
            method: "POST",
            path: "/A_ServiceEntrySheet",
            headers: {
                "Content-Type": "application/json",
                "Accept": "application/json",
                "sap-client": 120
            },
            data: payload
        });

        const S4Response = response;
        SESCreationLogs.info(`SES created successfully: ${S4Response.ServiceEntrySheet}`);

        return S4Response;
    } catch (error) {
        SESCreationLogs.error("Error creating SES in S/4HANA:", error);
        throw new Error(`Failed to create SES in S/4HANA: ${error.message}`);
    }
};

const submitSESForApproval = async (ServiceEntrySheetNum) => {
    try {
        const s4Connection = await cds.connect.to(S4_SERVICES.SES_PROCESS);

        console.log(ServiceEntrySheetNum)

        const response = await s4Connection.send({
            method: "POST",
            // Notice the '%27' (URL encoded single quote) or just literal single quotes
            path: `${ENDPOINTS.SUBMIT_SES_FOR_APPROVAL}?ServiceEntrySheet='${ServiceEntrySheetNum}'`,
            headers: {
                "Content-Type": "application/json",
                "Accept": "application/json",
                "sap-client": "120"
            },
            data: {} // Function imports usually expect an empty object body for POST
        });

        const responseData = response.SubmitForApproval;
        SESCreationLogs.info(`SES submitted for approval successfully: ${responseData.ApprovalStatus}`);

        return responseData;
    } catch (error) {
        SESCreationLogs.error("Error submitting SES for Approval in S/4HANA:", error);
        throw new Error(`Failed to submit SES for approval in S/4HANA: ${error.message}`);
    }
};

const editSESInS4 = async (payload) => {
    try {
        const s4Connection = await cds.connect.to(S4_SERVICES.SES_PROCESS);

        const response = await s4Connection.send({
            method: "PATCH",
            path: "/A_ServiceEntrySheet",
            headers: {
                "Content-Type": "application/json",
                "Accept": "application/json",
                "sap-client": 120
            },
            data: payload
        });

        const S4Response = response;
        SESCreationLogs.info(`SES created successfully: ${S4Response.ServiceEntrySheet}`);

        return S4Response;
    } catch (error) {
        SESCreationLogs.error("Error creating SES in S/4HANA:", error);
        throw new Error(`Failed to create SES in S/4HANA: ${error.message}`);
    }
};

module.exports = {
    createSESInS4,
    submitSESForApproval,
    editSESInS4
}