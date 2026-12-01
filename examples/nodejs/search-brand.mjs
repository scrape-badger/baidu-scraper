// Search Baidu for a brand with the ScrapeBadger Baidu Scraper API.
//
// For a well-known name, Baidu fills much of page 1 with its own cards (a Baike entry,
// an AI answer, products, company details), which come back in `cards` next to the
// organic `results`.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/search-brand.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/baidu/search

const params = new URLSearchParams({
  query: '华为',
});

const response = await fetch(`https://scrapebadger.com/v1/baidu/search?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
