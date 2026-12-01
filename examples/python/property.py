"""Get property details with the ScrapeBadger Zillow Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/property.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/zillow/get-property
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

zpid = "44278822"

response = requests.get(
    f"https://scrapebadger.com/v1/zillow/property/{zpid}",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
