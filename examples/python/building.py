"""Get an apartment building and its units with the ScrapeBadger Zillow Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/building.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/zillow/get-building
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/zillow/building",
    headers={"X-API-Key": API_KEY},
    params={
        "url": "https://www.zillow.com/apartments/chicago-il/amli-west-loop/CgHq8P/",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
