#!/usr/bin/env bash
# List Marketplace categories with the ScrapeBadger Facebook Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/marketplace-categories.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/facebook/marketplace-categories

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/facebook/marketplace/categories" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
