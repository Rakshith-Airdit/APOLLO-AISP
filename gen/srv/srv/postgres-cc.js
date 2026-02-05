const cds = require('@sap/cds');
const { SocksProxyAgent } = require('socks-proxy-agent');
const PostgresService = require('@cap-js/postgres');
const { ClientCredentials } = require('simple-oauth2');
const axios = require('axios')


module.exports = class CloudConnectorPostgres extends PostgresService {
  async init() {
    const connectivity = cds.env.requires.connectivity?.credentials;
    
    if (connectivity) {
      
      const proxyHost = connectivity.onpremise_proxy_host;
      const proxyPort = connectivity.onpremise_socks5_proxy_port;
      const jwtToken = await this.getAccessToken();

      const proxyUrl = `socks5h://${encodeURIComponent(jwtToken)}:@${proxyHost}:${proxyPort}`;
      const agent = new SocksProxyAgent(proxyUrl);

      if (!this.options.credentials) this.options.credentials = {};
      
      this.options.credentials.stream = (prop) => {
          return agent.createConnection({ host: prop.host, port: prop.port });
      };

      console.log('[cc-proxy] Cloud Connector SOCKS5 agent injected into stream factory.');
    }

    return super.init();
  }

  async  getAccessToken() {
    try {
        
    const connectivity = cds.env.requires.connectivity?.credentials;
        // Sanitize URL to avoid double slashes
        const authUrl = connectivity.url.replace(/\/$/, '') + '/oauth/token';
        
        const authHeader = Buffer.from(`${connectivity.clientid}:${connectivity.clientsecret}`).toString('base64');

        const response = await axios({
            method: 'post',
            url: authUrl,
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
                'Authorization': `Basic ${authHeader}`
            },
            // Using URLSearchParams is cleaner than a raw string
            data: new URLSearchParams({
                'grant_type': 'client_credentials'
            })
        });

        return response.data.access_token;
    } catch (error) {
        // Log the actual error from XSUAA (e.g., "invalid_client")
        const errorDetail = error.response?.data || error.message;
        console.error('Error fetching access token:', errorDetail);
        throw new Error(`Auth failed: ${JSON.stringify(errorDetail)}`);
    }
}
};