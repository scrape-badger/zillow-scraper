"""Search Zillow listings with the ScrapeBadger Zillow Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/search.py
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
        "location": "Austin, TX",
        "status": "for_sale",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
