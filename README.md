# Australia Government Contracts: AusTender Award Leads

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/australia-government-contracts)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20contract-brightgreen)](#pricing)

**Export Australian Government contract notices from AusTender with contract ID, description, value in AUD, start and end dates, supplier name, supplier ABN, supplier city, state and postcode, agency, branch, procurement method, UNSPSC code and notice link.** Filter by keyword, agency, supplier, state, UNSPSC code, method or minimum value. No API key.

AusTender published 1,006 contract notices worth AUD 336 million in the last week, to 694 suppliers. 35 were worth over AUD 1 million.

**Try it now →** [apify.com/Turboextract/australia-government-contracts](https://apify.com/Turboextract/australia-government-contracts)

---

## Why this exists

- AusTender shows contract notices one page at a time.
- Supplier ABNs, values and agencies are spread across each notice.
- The OCDS API returns nested JSON with cursor paging.
- Sales teams and contractors need new awards in one flat sheet.

---

## Who this is for

- **B2B sales teams** selling to companies that just won government work
- **Government contractors** tracking rivals and prices
- **Subcontractors** finding primes with new contracts
- **Consultants and bid writers** researching agencies
- **Journalists and analysts** following public spending

---

## What you get

```json
{
  "contractId": "CN4293076",
  "description": "Lease for Adelaide - Lvl 15 & 16, 1 King William St",
  "value": 19518037.55,
  "currency": "AUD",
  "startDate": "2027-07-31",
  "endDate": "2037-07-29",
  "months": 120,
  "publishedDate": "2026-12-04",
  "supplierName": "1KW ADELAIDE PTY LTD",
  "supplierAbn": "56138191250",
  "supplierCity": "Sydney",
  "supplierState": "NSW",
  "agency": "Australian Electoral Commission",
  "procurementMethod": "Limited tender",
  "unspscCodes": [
    "80131500"
  ],
  "url": "https://www.tenders.gov.au/Cn/Show/d790c9b0-f658-45fb-ad1c-67aefb667dc1"
}
```

The sample is shortened. Rows also include the agency reference and ABN, branch, supplier postcode and country, amendment flag, ABN lookup link and OCDS ID.

---

## How it works

```mermaid
flowchart LR
    A[Date range and filters] --> B[AusTender OCDS API] --> C[Week by week, newest first] --> D[Supplier and agency fields] --> E[Rows]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Published within days**, like 7.
3. Add **Keywords**, like `software`, or **Min value (AUD)**, like 100000.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~australia-government-contracts/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"publishedWithinDays": 7, "minValue": 100000, "maxResults": 200}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/australia-government-contracts").call(run_input={"publishedWithinDays": 30, "unspscCodes": ["43"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["supplierName"], row["value"], row["agency"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `publishedWithinDays` | 7 | Notices published in the last N days |
| `keywords` | – | Words in description, supplier or agency |
| `agencies` | – | Words in the agency name |
| `suppliers` | – | Supplier names or ABNs |
| `supplierStates` | – | NSW, VIC, QLD, ACT and so on |
| `unspscCodes` | – | UNSPSC codes or first digits |
| `minValue` | 0 | Skip smaller contracts |
| `procurementMethods` | – | Open, Limited or Prequalified tender |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per contract delivered.** 1,000 contracts cost $2.

| Option | 1,000 contracts |
|---|---|
| **Australia Government Contracts** | **$2** |
| Paid tender intelligence | $100s per month |
| Searching AusTender by hand | hours |

---

## Common use cases

- **Sales leads**: suppliers that just won funded work and need staff, software or services
- **Competitor tracking**: contracts won by rivals and their values
- **Agency research**: who buys what, and from whom
- **Subcontracting**: primes with large new contracts
- **Datasets**: Australian procurement data for research or AI

---

## Tips for best results

- Schedule a weekly run with **Published within days** at 7.
- Use **Suppliers** with an ABN to follow one company exactly.
- Set **Min value (AUD)** to 1000000 to see only the biggest awards.

---

## Pairs well with

- [Canada Public Tenders](https://apify.com/Turboextract/canada-public-tenders): open Canadian tenders
- [UK Public Tenders](https://apify.com/Turboextract/uk-public-tenders): UK government tenders
- [Federal Contract Winners](https://apify.com/Turboextract/federal-contract-winners): US federal awards

---

## FAQ

**Do I need a key?** No. The actor uses the public AusTender OCDS API.

**How fresh is the data?** Live. Notices appear as agencies publish them on AusTender.

**Are these tenders or awards?** Awards. Each row is a signed contract with a supplier and a value.

**Does it include state government contracts?** No. AusTender covers Commonwealth agencies.

**Can I look up the supplier?** Yes. Each row has the ABN and a link to the ABN Lookup page.

---

## SEO keywords

AusTender scraper, Australian government contracts, AusTender contract notices export, Australia public procurement data, government tenders Australia, ABN supplier leads, Commonwealth contracts list, AusTender OCDS API

---

## Support

- Actor page: https://apify.com/Turboextract/australia-government-contracts
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
