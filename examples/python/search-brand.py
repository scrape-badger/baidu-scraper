"""Search Baidu for a brand with the ScrapeBadger Baidu Scraper API.

For a well-known name, Baidu fills much of page 1 with its own cards (a Baike entry, an
AI answer, products, company details), which come back in `cards` next to the organic
`results`.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/search-brand.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/baidu/search
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/baidu/search",
    headers={"X-API-Key": API_KEY},
    params={
        "query": "华为",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
