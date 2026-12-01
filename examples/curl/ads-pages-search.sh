#!/usr/bin/env bash
# Search advertiser Pages with the ScrapeBadger Facebook Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/ads-pages-search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/facebook/ad-pages

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/facebook/ads/pages/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=nike' \
  --data-urlencode 'country=US'
