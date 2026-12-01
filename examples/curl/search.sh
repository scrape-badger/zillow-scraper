#!/usr/bin/env bash
# Search Zillow listings with the ScrapeBadger Zillow Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/zillow/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/zillow/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'location=Austin, TX' \
  --data-urlencode 'status=for_sale'
