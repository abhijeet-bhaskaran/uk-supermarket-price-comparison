# UK Supermarket Price Comparison — Who Is Actually Cheapest?

**Abhijeet Bhaskaran** — Operations Manager → Data Analyst | Excel · Power BI · SQL · SAP
Coventry, UK

> Live dashboard: [View the dashboard](https://muse.ai/s/retail-sales-dashboard-kxa6xexty4xdxhls/LA9Amwk8AT1b7VRKBrbWgmJVjla8e2dt4CE-frgCKbg)

Tesco, Sainsbury's, Asda, Aldi and Morrisons, compared on real shelf prices scraped daily from their own websites — 9,529,242 price records covering 9 Jan – 13 Apr 2024.

**Question:** which supermarket is cheapest, and does the answer change by category, or by own-brand vs branded?


## Headline results (all categories)

| Measure | Value |
| --- | ---: |
| Price records | 9,529,242 |
| Distinct product names | 125,730 |
| Period covered | 9 Jan – 13 Apr 2024 (92 days) |
| Lowest median shelf price | Aldi £1.59 |
| Median shelf price — Tesco / Sainsbury's / Asda | £3.00 each (Morrisons £2.80) |
| Tesco vs Sainsbury's, identical products | 1,576 products: Tesco £7,367.27 vs Sainsbury's £7,512.54 — Tesco cheaper by £145.27 |
| Median price change, first week vs last week | 0.0% at every supermarket |

A median across a whole range rewards whoever lists the fewest expensive products — Aldi lists only 7,262 products, Sainsbury's 33,780 — so the dashboard pairs range medians with a like-for-like test: identical product names, priced at each supermarket's period median. On that fair test, Tesco beats Sainsbury's by £145.27 on the 1,576 products both sell (Tesco cheaper on 555, Sainsbury's on 349, same price on 672). Aldi's pattern is the standout: of the 102 identical products it shares with Sainsbury's, Aldi is cheaper on 92, the same price on 10 — and dearer on none.

## What the dashboard shows

- Median shelf price by supermarket (medians, not means — shelf prices run from £0.01 to £479.99)
- Weekly median price trend, weeks starting Mon 8 Jan – Mon 8 Apr 2024
- Identical products and biggest price gaps, with the cheapest highlighted
- Head-to-head baskets for every pair of supermarkets, on identical products only
- Own-brand vs branded medians by supermarket (e.g. Asda: 29.1% own-brand, median own-brand £2.50 vs branded £3.50)
- Price movement, first week vs last week, product by product
- A category filter (11 categories) that recalculates every panel
- Market context, labelled separately: Tesco group sales £61,477m FY2024 → £63,636m FY2025; Sainsbury's turnover £32.7bn FY2023/24; Kantar 12 weeks to 3 Nov 2024 — Tesco 27.9%, Sainsbury's 15.5%

## How this was built

1. **Cleaning** — standardised the five Kaggle CSVs (827 MB uncompressed): supermarket names harmonised ("Sains" → Sainsbury's), dates parsed, product names normalised for matching, and every aggregate calculated from the cleaned file. The rules and limits are documented in `data/data-note.md`.
2. **SQL** — medians by supermarket and category, weekly medians for the trend, and self-joins on normalised product names to build the identical-product and head-to-head basket comparisons. See `sql/queries.sql`.
3. **Dashboard** — supermarket and category dimensions with median measures and a category slicer driving every panel, published as a live web dashboard (link at the top).
4. **Excel** — spot checks of the headline figures against the raw files: coverage gaps, the duplicate scrape, Morrisons variability and the matching rule.

## Why this project

My background is in retail and operations — including online order fulfilment as a Marketing Assistant at Sainsbury's in Coventry (Oct 2026), department management in retail in India, and quality analysis at Smart Cellular. This project turns that operational experience into analysis: the same price, stock and service questions I worked with on the shop floor, answered with real public data instead of instinct.

## Data

Kaggle — “Time Series UK Supermarket Data” by declanmcalinden, Apache 2.0: https://www.kaggle.com/datasets/declanmcalinden/time-series-uk-supermarket-data — daily scraped prices from the Tesco, Sainsbury's, Asda, Aldi and Morrisons websites, 9 Jan – 13 Apr 2024. See `data/data-note.md` for what the dataset contains and its limits.

These are shelf prices, not sales. Tesco and Sainsbury's do not publish transaction data, so nothing here says what shoppers actually bought, in what quantities, or what either chain earned from these products. No employer data is used.

## Files in this repo

| File | What it is |
| --- | ---: |
| `README.md` | This project summary |
| `sql/queries.sql` | The SQL used for the median, trend and head-to-head figures |
| `data/data-note.md` | What the dataset contains, its limits, and the cleaning rules |

## Contact

- LinkedIn: https://www.linkedin.com/in/abhijeet-bhaskaran-810634191
- GitHub: https://github.com/abhijeet-bhaskaran
