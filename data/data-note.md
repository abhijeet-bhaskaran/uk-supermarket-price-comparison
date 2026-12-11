# Data note

## What this dataset is

Kaggle — “Time Series UK Supermarket Data” by declanmcalinden, Apache 2.0:
https://www.kaggle.com/datasets/declanmcalinden/time-series-uk-supermarket-data

Daily scraped shelf prices from the Tesco, Sainsbury's (“Sains” in the file),
Asda, Aldi and Morrisons websites.

- 9,529,242 price records, 9 Jan – 13 Apr 2024 (92 days)
- 125,730 distinct product names
- 11 categories: Baby products, Bakery, Drinks, Food cupboard, Free-from,
  Fresh food, Frozen, Health products, Home, Household, Pets
- Fields: product name, price, price per unit, date, category, own-brand flag
- Five CSVs, one per supermarket, 827 MB uncompressed; downloaded via the
  Kaggle API for this project. The CSVs are NOT in this repo — download them
  from Kaggle using the link above.

## What this dataset is not

- It is not sales data. Nothing here says what shoppers bought, in what
  quantities, or what either chain earned from these products.
- It is not Sainsbury's data, Tesco's data, or any employer's data.
- The revenue and market-share figures in the dashboard's context section
  (Tesco £61,477m FY2024 / £63,636m FY2025; Sainsbury's £32.7bn FY2023/24;
  Kantar Tesco 27.9% / Sainsbury's 15.5%, 12 weeks to 3 Nov 2024) are
  published totals, not from this dataset, and are kept separate from the
  price analysis.

## Limits found in the file (all stated on the dashboard)

- Coverage gaps: four dates are missing for every supermarket (2–3 Feb,
  14 Mar, 23 Mar) — the scraper simply didn't run.
- Tesco is missing 14 Jan entirely, and its 15 Jan file holds ~47,656
  records, roughly double a normal day, suggesting a duplicated scrape.
  Weekly medians are used for the trend so single-day glitches can't move it.
- Morrisons' daily record count swung between 12,925 and 21,773 in January
  and dipped to 7,543 on 10 Apr. Early Morrisons figures are treated as less
  reliable, and no conclusion rests on Morrisons alone.
- Medians everywhere: shelf prices run from £0.01 to £479.99. Means are
  quoted only alongside medians, and every ranking uses medians.
- Matching rule: products match only on identical normalised names (trimmed,
  lower-cased). That finds 4,508 names in 2+ supermarkets and 179 in 3+, but
  none in all five — each chain names and packs products differently, and
  Aldi's range barely overlaps at all. Near-matches were not guessed.
- Price per unit: the column mixes units (kg, litre, each, 100 g) and
  contains zeros, so comparisons use shelf price for identically-named —
  therefore identically-sized — products instead.
- Categories as published: the 11 category labels are the dataset's own.
  Tesco has no “free-from” category in the file and Aldi has no “home”
  category.
- Prices are as listed online on the day scraped; they exclude loyalty-card
  prices (Clubcard / Nectar), promotions mechanics and in-store-only lines.
- The largest single-product “rise” in the file (a rice product at Asda,
  £1.00 → £28.00) is a scraping artefact, not a real price change.

## How it was prepared

Supermarket names harmonised, dates parsed and product names normalised for
matching; aggregated with SQL (see `sql/queries.sql`); visualised in the live
dashboard linked from the README. Cleaning rules and limits are documented above.
