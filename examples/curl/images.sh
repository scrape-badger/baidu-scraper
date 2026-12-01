#!/usr/bin/env bash
# Search Baidu Images with the ScrapeBadger Baidu Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/images.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/baidu/images

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/baidu/images" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=长城'
