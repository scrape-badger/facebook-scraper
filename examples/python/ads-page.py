"""Get advertiser Page info with the ScrapeBadger Facebook Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/ads-page.py
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

page_id = "15087023444"

response = requests.get(
    f"https://scrapebadger.com/v1/facebook/ads/pages/{page_id}",
    headers={"X-API-Key": API_KEY},
    params={
        "country": "US",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
