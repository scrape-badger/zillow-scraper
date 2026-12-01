#!/usr/bin/env bash
# Get location suggestions with the ScrapeBadger Zillow Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/autocomplete.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/zillow/autocomplete

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/zillow/autocomplete" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=Brooklyn'
