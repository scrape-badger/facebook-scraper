// Get advertiser Page info with the ScrapeBadger Facebook Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/ads-page.mjs  (Node.js 18+)

const pageId = '15087023444';
const params = new URLSearchParams({
  country: 'US',
});

const response = await fetch(`https://scrapebadger.com/v1/facebook/ads/pages/${encodeURIComponent(pageId)}?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
