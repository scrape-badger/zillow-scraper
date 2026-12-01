"""Search rentals with the ScrapeBadger Zillow Scraper API.

In big cities most rentals are apartment buildings (`home_type` `BUILDING`) with a rent
range; pass a building's URL to the building endpoint for its units.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/search-rent.py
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
        "location": "Chicago, IL",
        "status": "for_rent",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
