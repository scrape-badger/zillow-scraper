#!/usr/bin/env bash
# Get property details with the ScrapeBadger Zillow Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/property.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/zillow/get-property

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/zillow/property/44278822" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
