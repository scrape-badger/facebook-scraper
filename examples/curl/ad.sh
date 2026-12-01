#!/usr/bin/env bash
# Get an ad with the ScrapeBadger Facebook Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/ad.sh

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/facebook/ads/2723246144798476" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'country=US'
