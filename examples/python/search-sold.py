"""Search recently sold homes with the ScrapeBadger Zillow Scraper API.

The same search endpoint with `status=sold`, for comparable sales. `price` is the sold
price.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/search-sold.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/zillow/search
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/zillow/search",
    headers={"X-API-Key": API_KEY},
    params={
        "location": "Miami, FL",
        "status": "sold",
        "beds_min": 3,
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
