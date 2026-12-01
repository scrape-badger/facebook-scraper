"""Browse a Marketplace category with the ScrapeBadger Facebook Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/marketplace-category.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/facebook/marketplace-category
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

category = "vehicles"

response = requests.get(
    f"https://scrapebadger.com/v1/facebook/marketplace/category/{category}",
    headers={"X-API-Key": API_KEY},
    params={
        "location": "la",
        "min_price": 5000,
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
