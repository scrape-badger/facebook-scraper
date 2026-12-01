#!/usr/bin/env bash
# Get a post with the ScrapeBadger Facebook Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/post.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/facebook/get-post

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/facebook/posts/1703771617784874" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
