#!/usr/bin/env bash
# Get an apartment building and its units with the ScrapeBadger Zillow Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/building.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/zillow/get-building

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/zillow/building" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'url=https://www.zillow.com/apartments/chicago-il/amli-west-loop/CgHq8P/'
