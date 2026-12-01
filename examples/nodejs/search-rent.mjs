// Search rentals with the ScrapeBadger Zillow Scraper API.
//
// In big cities most rentals are apartment buildings (`home_type` `BUILDING`) with a
// rent range; pass a building's URL to the building endpoint for its units.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/search-rent.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/zillow/search

const params = new URLSearchParams({
  location: 'Chicago, IL',
  status: 'for_rent',
});

const response = await fetch(`https://scrapebadger.com/v1/zillow/search?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
