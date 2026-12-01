// Browse a Marketplace category with the ScrapeBadger Facebook Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/marketplace-category.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/facebook/marketplace-category

const category = 'vehicles';
const params = new URLSearchParams({
  location: 'la',
  min_price: '5000',
});

const response = await fetch(`https://scrapebadger.com/v1/facebook/marketplace/category/${encodeURIComponent(category)}?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
