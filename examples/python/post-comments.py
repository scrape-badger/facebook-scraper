"""Get a post's comments with the ScrapeBadger Facebook Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/post-comments.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/facebook/get-post-comments
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

post_id = "1703771617784874"

response = requests.get(
    f"https://scrapebadger.com/v1/facebook/posts/{post_id}/comments",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
