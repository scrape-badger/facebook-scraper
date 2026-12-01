// Get an ad with the ScrapeBadger Facebook Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/ad.mjs  (Node.js 18+)

const adArchiveId = '2723246144798476';
const params = new URLSearchParams({
  country: 'US',
});

const response = await fetch(`https://scrapebadger.com/v1/facebook/ads/${encodeURIComponent(adArchiveId)}?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
