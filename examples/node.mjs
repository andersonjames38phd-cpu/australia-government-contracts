// Australia Government Contracts - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// IT contracts in the last 30 days
const run = await client.actor('Turboextract/australia-government-contracts').call({
    "publishedWithinDays": 30,
    "unspscCodes": [
        "43"
    ],
    "maxResults": 500
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.supplierName, item.value, item.agency);
}
