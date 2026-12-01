#!/usr/bin/env bash
# Browse a Marketplace category with the ScrapeBadger Facebook Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/marketplace-category.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/facebook/marketplace-category

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/facebook/marketplace/category/vehicles" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'location=la' \
  --data-urlencode 'min_price=5000'
