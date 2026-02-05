const LOG = cds.log('BATCH_PROCESSOR');
const crypto = require('crypto');

async function ExecuteGenericBatch(service, requests) {
    const batchId = `batch_${crypto.randomUUID()}`;
    const changesetId = `changeset_${crypto.randomUUID()}`;

    let body = `--${batchId}\nContent-Type: multipart/mixed; boundary=${changesetId}\n\n`;
    requests.forEach(req => {
        body += `--${changesetId}\nContent-Type: application/http\nContent-Transfer-Encoding: binary\n\n`;
        body += `POST ${req.path} HTTP/1.1\nAccept: application/json\nContent-Type: application/json\n\n{ }\n`;
    });
    body += `--${changesetId}--\n--${batchId}--\n`;

    const response = await service.send({
        method: 'POST',
        path: '$batch',
        data: body,
        headers: {
            'Content-Type': `multipart/mixed; boundary=${batchId}`,
            'Accept': 'application/json'
        }
    });

    const parts = response.split(`--${changesetId}`).filter(p => p.includes('HTTP/1.1'));

    const results = [];
    const overallErrors = [];

    parts.forEach((part, index) => {
        const statusMatch = part.match(/HTTP\/1.1\s(\d{3})/);
        const statusCode = statusMatch ? parseInt(statusMatch[1]) : 500;
        const isError = statusCode >= 400;

        let responseBody = {};
        let sapMessage = {};

        const bodyMatch = part.match(/({.*})/s);
        if (bodyMatch) {
            try {
                responseBody = JSON.parse(bodyMatch[1].replace(/\r?\n|\r/g, ""));
            } catch (e) {
                LOG.error(`Failed to parse body for part ${index}`);
            }
        }

        const sapMsgMatch = part.match(/sap-message:\s*({[^]*?})(?=\r?\n\r?\n|{"d"|$)/);
        if (sapMsgMatch) {
            try {
                sapMessage = JSON.parse(sapMsgMatch[1].replace(/\r?\n|\r/g, ""));
            } catch (e) {
                LOG.warn(`Could not parse sap-message header for part ${index}`);
            }
        }

        const errorDetail = responseBody.error?.message?.value || "Unknown Error";
        if (isError) overallErrors.push(errorDetail);

        results.push({
            input: requests[index]?.data,
            statusCode,
            success: !isError,
            responseBody,
            sapMessage,
            message: sapMessage.message || errorDetail
        });
    });

    return { results, overallErrors, response };
}

async function ExecuteGeneric(service, requests) {
    const batchId = `batch_${crypto.randomUUID()}`;
    const changesetId = `changeset_${crypto.randomUUID()}`;
    const CRLF = '\r\n';

    // FIX 1: Content-Type header must be a single line without CRLF
    const batchContentType = `multipart/mixed; boundary=${batchId}`;
    const changesetContentType = `multipart/mixed; boundary=${changesetId}`;

    // Start the Body
    let body = `--${batchId}${CRLF}`;
    body += `Content-Type: ${changesetContentType}${CRLF}${CRLF}`;

    requests.forEach((req, index) => {
        const contentId = index + 1;
        const payload = JSON.stringify(req.data);

        // 1. ChangeSet Boundary
        body += `--${changesetId}${CRLF}`;
        body += `Content-Type: application/http${CRLF}`;
        body += `Content-Transfer-Encoding: binary${CRLF}`;
        body += `Content-ID: ${contentId}${CRLF}${CRLF}`;

        // 2. The Internal Request
        body += `${req.method} ${req.path} HTTP/1.1${CRLF}`;
        body += `Accept: application/json${CRLF}`;
        body += `Content-Type: application/json${CRLF}`;
        body += `Content-Length: ${Buffer.byteLength(payload)}${CRLF}${CRLF}`;

        // 3. The Body
        body += `${payload}${CRLF}`;
    });

    // 4. Close Boundaries
    body += `--${changesetId}--${CRLF}`;
    body += `--${batchId}--${CRLF}`;

    const response = await service.send({
        method: 'POST',
        path: '$batch',
        data: body,
        headers: {
            'Content-Type': changesetContentType,
            'Accept': 'multipart/mixed'
        }
    });

    // Parsing
    // 1. Identify the boundary from the raw response
    const boundaryMatch = response.match(/--([a-zA-Z0-9]+)/);
    const boundary = boundaryMatch ? boundaryMatch[1] : null;

    // 2. Split into individual HTTP response blocks
    const parts = response.split(`--${boundary}`).filter(p => p.includes('HTTP/1.1'));

    const results = [];
    const overallErrors = [];

    parts.forEach((part) => {
        // Extract Status Code
        const statusMatch = part.match(/HTTP\/1.1\s(\d{3})/);
        const statusCode = statusMatch ? parseInt(statusMatch[1]) : 500;

        // Extract Content-ID to map back to the original request index
        // Note: Content-ID headers are often 1-based (1, 2, 3...)
        const contentIdMatch = part.match(/content-id:\s*(\d+)/i);
        const contentId = contentIdMatch ? parseInt(contentIdMatch[1]) : null;

        // The index in your 'requests' array is contentId - 1
        const requestIndex = contentId !== null ? contentId - 1 : null;
        const originalRequest = requestIndex !== null ? requests[requestIndex] : null;

        // Extract JSON Body using non-greedy block matching
        let responseBody = {};
        const bodyMatch = part.match(/\{[\s\S]*\}/);
        if (bodyMatch) {
            try {
                responseBody = JSON.parse(bodyMatch[0].trim());
            } catch (e) { /* Invalid JSON */ }
        }

        const isError = statusCode >= 400;
        const errorDetail = isError ? (responseBody.error?.message?.value || "S4 Error") : "Success";

        if (isError) overallErrors.push(errorDetail);

        results.push({
            statusCode,
            success: !isError,
            message: errorDetail,
            input: originalRequest ? originalRequest.data : null,
            responseBody
        });
    });

    return { results, overallErrors, response };
}

function applyGenericSearch(query, entity) {
    const searchTerm = query?.search?.[0]?.val;
    if (!searchTerm) return;

    const searchableFields = Object.entries(entity.elements)
        .filter(([_, element]) => {
            return element.type === 'cds.String' && !element.virtual && element.name!=='ID';
        })
        .map(([name]) => name);

    if (searchableFields.length === 0) return;

    const orExpr = [];
    searchableFields.forEach((field, idx) => {
        if (idx > 0) orExpr.push('or');
        orExpr.push(
            { func: 'substringof', args: [{ val: searchTerm }, { ref: [field] }] },
            '=',
            { val: true }
        );
    });

    if (Array.isArray(query.where) && query.where.length > 0) {
        query.where = [
            ...query.where,
            'and',
            '(', ...orExpr, ')'
        ];
    } else {
        query.where = orExpr;
    }

    delete query.search;
}

module.exports = {
    ExecuteGenericBatch,
    ExecuteGeneric,
    applyGenericSearch
}