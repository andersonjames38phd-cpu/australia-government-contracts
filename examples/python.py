"""Australia Government Contracts - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# Contracts over AUD 100k this week
run = client.actor("Turboextract/australia-government-contracts").call(run_input={
    "publishedWithinDays": 7,
    "minValue": 100000,
    "maxResults": 200
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("supplierName"), item.get("value"), item.get("agency"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
