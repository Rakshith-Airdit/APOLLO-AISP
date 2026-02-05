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

const editSESInS4 = async (payload, ServiceEntrySheet) => {
    try {
        const s4Connection = await cds.connect.to(S4_SERVICES.SES_PROCESS);
        console.log(payload, ServiceEntrySheet);

        // 1. Get the SES Number from the payload
        if (!ServiceEntrySheet) throw new Error("ServiceEntrySheet number is missing");

        // 2. Construct the Path - FIXED the syntax
        const sPath = `/A_ServiceEntrySheet('${ServiceEntrySheet}')`;

        console.log("PATCH Path:", sPath);
        console.log("PATCH Payload:", JSON.stringify(payload, null, 2));

        const response = await s4Connection.send({
            method: "PATCH",
            path: sPath,
            headers: {
                "Content-Type": "application/json",
                "Accept": "application/json",
                "sap-client": "120",
                "If-Match": "*" // Bypasses optimistic locking (ETags)
            },
            data: payload
        });

        return response;
    } catch (error) {
        console.error("S/4 PATCH Error:", error.message, error.response?.data);
        throw error;
    }
};

const updateSESItemsInS4 = async (items, ServiceEntrySheet) => {
    try {
        const s4Connection = await cds.connect.to(S4_SERVICES.SES_PROCESS);

        const updatePromises = items.map(async (item) => {
            // Create item update payload
            const itemPayload = {
                d: {
                    ServicePerformanceDate: item.ServicePerformanceDate || formatISODateForS4(),
                    ServicePerformanceEndDate: item.ServicePerformanceEndDate || formatISODateForS4(),
                    ConfirmedQuantity: String(item.ConfirmedQuantity || item.CurrentQuantity),
                    QuantityUnit: item.QuantityUnit || "AU",
                    NetPriceAmount: String(item.NetPriceAmount),
                    IsDeleted: "",
                    ServicePerformer: item.ServicePerformer || "",
                    ServiceEntrySheetItemDesc: item.ServiceEntrySheetItemDesc || "Test"
                    // Add other fields as needed from your payload
                }
            };

            // Construct the item path - Use the exact format from the API docs
            const itemPath = `/A_ServiceEntrySheetItem(ServiceEntrySheet='${ServiceEntrySheet}',ServiceEntrySheetItem='${item.ServiceEntrySheetItem || item.PurchasingDocumentItem}')`;

            console.log(`Updating item path: ${itemPath}`);
            console.log(`Item payload: ${JSON.stringify(itemPayload, null, 2)}`);

            return s4Connection.send({
                method: "PATCH",
                path: itemPath,
                headers: {
                    "Content-Type": "application/json",
                    "Accept": "application/json",
                    "sap-client": "120",
                    "If-Match": "*"
                },
                data: itemPayload
            });
        });

        // Execute all item updates
        const results = await Promise.all(updatePromises);
        console.log(`Successfully updated ${results.length} items`);
        return results;
    } catch (error) {
        console.error("S/4 Items Update Error:", error.message, error.response?.data);
        throw error;
    }
};
module.exports = {
    createSESInS4,
    submitSESForApproval,
    editSESInS4,
    updateSESItemsInS4
}