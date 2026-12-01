#!/usr/bin/env bash
# Search Marketplace with the ScrapeBadger Facebook Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/marketplace-search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/facebook/marketplace-search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/facebook/marketplace/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=road bike' \
  --data-urlencode 'location=nyc'
