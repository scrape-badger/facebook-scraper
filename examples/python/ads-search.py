"""Search the Ad Library with the ScrapeBadger Facebook Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/ads-search.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/facebook/ads-search
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/facebook/ads/search",
    headers={"X-API-Key": API_KEY},
    params={
        "query": "nike",
        "country": "US",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
