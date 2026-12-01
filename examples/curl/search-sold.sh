#!/usr/bin/env bash
# Search recently sold homes with the ScrapeBadger Zillow Scraper API.
# The same search endpoint with `status=sold`, for comparable sales. `price` is the sold
# price.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-sold.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/zillow/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/zillow/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'location=Miami, FL' \
  --data-urlencode 'status=sold' \
  --data-urlencode 'beds_min=3'
