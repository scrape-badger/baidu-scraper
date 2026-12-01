#!/usr/bin/env bash
# Search Baidu News with the ScrapeBadger Baidu Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/news.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/baidu/news

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/baidu/news" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=新能源汽车 销量'
