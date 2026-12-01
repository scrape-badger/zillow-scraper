// Get an apartment building and its units with the ScrapeBadger Zillow Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/building.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/zillow/get-building

const params = new URLSearchParams({
  url: 'https://www.zillow.com/apartments/chicago-il/amli-west-loop/CgHq8P/',
});

const response = await fetch(`https://scrapebadger.com/v1/zillow/building?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
