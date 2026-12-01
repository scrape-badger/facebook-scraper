#!/usr/bin/env bash
# List Marketplace locations with the ScrapeBadger Facebook Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/marketplace-locations.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/facebook/marketplace-locations

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/facebook/marketplace/locations" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
