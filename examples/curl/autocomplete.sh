#!/usr/bin/env bash
# Get search suggestions with the ScrapeBadger Baidu Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/autocomplete.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/baidu/autocomplete

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/baidu/autocomplete" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=咖啡'
