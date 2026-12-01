#!/usr/bin/env bash
# Search Baidu with the ScrapeBadger Baidu Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/baidu/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/baidu/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=新能源汽车' \
  --data-urlencode 'num=20'
