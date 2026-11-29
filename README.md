# Web data APIs — 20 pay-per-call endpoints for sites that block scrapers

Twenty hosted APIs that return structured JSON from sites whose own pages are
walled, rate-limited or built to be read by a browser. One key, per-call
pricing, **100 free calls every month** on every endpoint.

- Provider page: <https://scraper-api.luzivanlt.workers.dev/>
- All 20 listings: <https://rapidapi.com/luzivanlt>
- No account needed to read a card; a key is only needed to call.
- Notes on one job at a time (endpoint, fields, what a month costs): <https://luzivaltic.github.io/web-data-apis/blog/>

## The catalog

Prices are per call and a call can carry up to 100 rows, so the per-1,000 price
is ten calls. A call that returns fewer rows costs the same; nothing is charged
for a failed call.

| Site | What you get | $ / 1,000 rows | Per call (up to 100 rows) |
| --- | --- | --- | --- |
| [Booking.com Hotels](https://rapidapi.com/luzivanlt/api/booking-com-hotels-scraper) | Booking.com hotels for your dates with nightly and stay price | $1.00 | $0.10 |
| [Reddit Post](https://rapidapi.com/luzivanlt/api/reddit-post-scraper) | Reddit posts from subreddits, users and links, with live score, NSFW flag, type and time | $0.70 | $0.07 |
| [Douyin Video](https://rapidapi.com/luzivanlt/api/douyin-video-scraper) | Douyin 抖音 videos by link or keyword, one row each | $0.70 | $0.07 |
| [Instagram Comments](https://rapidapi.com/luzivanlt/api/instagram-comments-scraper2) | Instagram comments from any post or reel: 92,943 from one post in a run | $0.40 | $0.04 |
| [Flashscore Tennis](https://rapidapi.com/luzivanlt/api/flashscore-tennis-scraper) | Flashscore tennis matches: every set score, both players, tournament and surface | $0.60 | $0.06 |
| [Viator Tours](https://rapidapi.com/luzivanlt/api/viator-tours-scraper) | Viator tours and tickets from any city, search or tour page, past the 200 a search shows | $1.20 | $0.12 |
| [Instagram Reels](https://rapidapi.com/luzivanlt/api/instagram-reels-scraper2) | Instagram top reels per hashtag or keyword, up to about 100, with plays and exact date | $0.40 | $0.04 |
| [Trustpilot Reviews](https://rapidapi.com/luzivanlt/api/trustpilot-reviews-scraper) | Trustpilot company reviews, past the 200 the site shows at once | $0.20 | $0.02 |
| [Yelp Business & Reviews](https://rapidapi.com/luzivanlt/api/yelp-business-reviews-scraper) | Yelp business profiles and reviews from names or links | $1.50 | $0.15 |
| [Semrush Domain](https://rapidapi.com/luzivanlt/api/semrush-domain-scraper) | Semrush traffic, authority and keywords for any domain | $4.00 | $0.40 |
| [Target Products](https://rapidapi.com/luzivanlt/api/target-products-scraper) | Target products with prices, sale and clearance flags, ratings and store stock by ZIP | $0.70 | $0.07 |
| [Shopify Product](https://rapidapi.com/luzivanlt/api/shopify-product-scraper3) | Every product from any Shopify store, even items its own list leaves out | $0.80 | $0.08 |
| [Rightmove](https://rapidapi.com/luzivanlt/api/rightmove-scraper2) | Rightmove UK sale and rent listings and sold prices past the 42-page limit | $0.20 | $0.02 |
| [Etsy Listings](https://rapidapi.com/luzivanlt/api/etsy-listings-scraper) | Etsy listings from whole shops and keyword pages, read across four sort orders | $5.30 | $0.53 |
| [Tennis Abstract](https://rapidapi.com/luzivanlt/api/tennis-abstract-scraper) | Tennis Abstract ATP and WTA match history, every match of a career | $3.00 | $0.30 |
| [Flipkart Products](https://rapidapi.com/luzivanlt/api/flipkart-products-scraper) | Flipkart products from any search or category, up to 25 pages, with star ratings | $0.80 | $0.08 |
| [Trendyol Products](https://rapidapi.com/luzivanlt/api/trendyol-products-scraper) | Trendyol products in Turkey, with seller, variants and other sellers in one row | $0.60 | $0.06 |
| [OLX Brazil Listings](https://rapidapi.com/luzivanlt/api/olx-brazil-listings-scraper) | OLX Brazil listings in any category, past the 5,000 a search shows | $1.00 | $0.10 |
| [Naukri Jobs](https://rapidapi.com/luzivanlt/api/naukri-jobs-scraper) | Naukri jobs across India, read to the end of every search, full details included | $0.20 | $0.02 |
| [TikTok Video](https://rapidapi.com/luzivanlt/api/tiktok-video-scraper2) | TikTok videos by link with caption tracks, sound and full author stats | $0.90 | $0.09 |

Every endpoint also has a **$9/month plan** with a hard monthly call allowance,
and the first **100 calls each month are free**.

## Call one

The endpoint sits behind RapidAPI, which handles the key and the billing:

```bash
curl -X POST 'https://reddit-post-scraper.p.rapidapi.com/v1/reddit-posts' \
  -H 'content-type: application/json' \
  -H 'x-rapidapi-key: YOUR_KEY' \
  -H 'x-rapidapi-host: reddit-post-scraper.p.rapidapi.com' \
  -d '{"subreddits":["news"],"maxPostsPerRoot":10}'
```

A second one, on a walled marketplace:

```bash
curl -X POST 'https://etsy-listings-scraper.p.rapidapi.com/v1/etsy-shop-listings' \
  -H 'content-type: application/json' \
  -H 'x-rapidapi-key: YOUR_KEY' \
  -H 'x-rapidapi-host: etsy-listings-scraper.p.rapidapi.com' \
  -d '{"shopUrls":["https://www.etsy.com/shop/ExampleShop"]}'
```

The request body for each endpoint is documented on its card, with a real
response row.

## Use it from a workflow (GitHub Action)

The repository root is a composite Action, so a job can call one endpoint and
use the JSON as an output. No install, no SDK:

```yaml
- id: posts
  uses: luzivaltic/web-data-apis@v0.1.0
  with:
    api: reddit-post-scraper/v1/reddit-posts
    params: '{"subreddits":["news"],"maxPostsPerRoot":10}'
    rapidapi-key: ${{ secrets.RAPIDAPI_KEY }}
- run: echo '${{ steps.posts.outputs.response }}' | jq 'length'
```

| Input | Required | Meaning |
| --- | --- | --- |
| `api` | yes | Card slug and endpoint path, e.g. `reddit-post-scraper/v1/reddit-posts` |
| `params` | no | JSON request body, default `{}` |
| `rapidapi-key` | yes | Your RapidAPI key subscribed to that card |
| `method` | no | HTTP method, default `POST` |
| `fail-on-error` | no | `true` fails the step on a non-2xx answer, default `true` |

Outputs: `response` (the JSON body) and `status` (the HTTP status code).

The action is a thin `curl` against `https://<slug>.p.rapidapi.com/<path>`
with your key in `x-rapidapi-key`. Nothing is proxied through us. `bash
selftest.sh` calls a real card with a placeholder key and checks RapidAPI's
own answer, so the request path is tested without a subscription.

**Disclosure:** I maintain these endpoints; they are paid APIs with 100 free
calls a month.

## What walled means here

Several of these sites answer a plain HTTP request with a bot check
(Cloudflare, DataDome, Akamai) or refuse datacenter traffic outright. The
service reads them from a browser-class session and returns the rows as JSON,
so you do not run a proxy pool or a headless browser yourself.

## Honest limits

- A call is capped at 100 rows; deeper reads take more calls.
- A site that changes its markup can break a reader; each endpoint is checked
  daily and repaired when it does.
- Rows are public data only: no logins, no private accounts, no personal data
  beyond what the site publishes.
- These are pay-per-call APIs on RapidAPI; usage is billed there, not here.

## Licence

The code and text in this repository are MIT. The data returned by the APIs is
public web data and is provided as-is, subject to each site's terms.
