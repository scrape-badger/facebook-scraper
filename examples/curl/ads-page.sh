#!/usr/bin/env bash
# Get advertiser Page info with the ScrapeBadger Facebook Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/ads-page.sh

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/facebook/ads/pages/15087023444" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'country=US'
