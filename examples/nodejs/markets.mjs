// List coverage markets with the ScrapeBadger Zillow Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/markets.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/zillow/list-markets

const response = await fetch('https://scrapebadger.com/v1/zillow/markets', {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
