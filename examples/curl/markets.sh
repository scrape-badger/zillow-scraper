#!/usr/bin/env bash
# List coverage markets with the ScrapeBadger Zillow Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/markets.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/zillow/list-markets

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/zillow/markets" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
