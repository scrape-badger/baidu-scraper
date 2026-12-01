#!/usr/bin/env bash
# Search Baidu for a brand with the ScrapeBadger Baidu Scraper API.
# For a well-known name, Baidu fills much of page 1 with its own cards (a Baike entry,
# an AI answer, products, company details), which come back in `cards` next to the
# organic `results`.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-brand.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/baidu/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/baidu/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=华为'
