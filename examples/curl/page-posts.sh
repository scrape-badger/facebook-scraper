#!/usr/bin/env bash
# Get a Page's posts with the ScrapeBadger Facebook Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/page-posts.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/facebook/get-page-posts

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/facebook/pages/NASA/posts" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
