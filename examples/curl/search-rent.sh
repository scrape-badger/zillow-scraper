#!/usr/bin/env bash
# Search rentals with the ScrapeBadger Zillow Scraper API.
# In big cities most rentals are apartment buildings (`home_type` `BUILDING`) with a
# rent range; pass a building's URL to the building endpoint for its units.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-rent.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/zillow/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/zillow/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'location=Chicago, IL' \
  --data-urlencode 'status=for_rent'
