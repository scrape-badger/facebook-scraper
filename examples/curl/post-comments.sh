#!/usr/bin/env bash
# Get a post's comments with the ScrapeBadger Facebook Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/post-comments.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/facebook/get-post-comments

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/facebook/posts/1703771617784874/comments" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
