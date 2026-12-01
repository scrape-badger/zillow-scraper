// Get property details with the ScrapeBadger Zillow Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/property.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/zillow/get-property

const zpid = '44278822';

const response = await fetch(`https://scrapebadger.com/v1/zillow/property/${encodeURIComponent(zpid)}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
