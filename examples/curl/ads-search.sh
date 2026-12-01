#!/usr/bin/env bash
# Search the Ad Library with the ScrapeBadger Facebook Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/ads-search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/facebook/ads-search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/facebook/ads/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=nike' \
  --data-urlencode 'country=US'
