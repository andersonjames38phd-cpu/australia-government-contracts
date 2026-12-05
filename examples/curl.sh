#!/usr/bin/env bash
# Australia Government Contracts - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~australia-government-contracts"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Contracts over AUD 100k this week (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "publishedWithinDays": 7,
    "minValue": 100000,
    "maxResults": 200
  }'

# 2. IT contracts in the last 30 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "publishedWithinDays": 30,
    "unspscCodes": [
      "43"
    ],
    "maxResults": 500
  }'

# 3. Defence contracts this week (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "publishedWithinDays": 7,
    "agencies": [
      "Defence"
    ],
    "maxResults": 200
  }'
