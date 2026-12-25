# BNPL Payment Risk Analysis

An end-to-end analysis of a Buy Now Pay Later (BNPL) customer dataset, looking at which customers and groups are most likely to pay late or miss payments.

**Project goal:** Identify which customer segments have a higher risk of late or missed payments in a BNPL portfolio.

**Tools:** Excel (cleaning) · MySQL (analysis) · Power BI (dashboard)
**Data:** Synthetic BNPL dataset from Kaggle (Saudi Arabia, 2024–2025). 2,500 raw rows, 2,497 after cleaning.

**Bad rate** = Late or Missed transactions ÷ All transactions. In this data, Late means a delay of 7 to 89 days and Missed means 90 days or more.

![Dashboard](BNPL_dashboard.png)

## Process

1. **Excel – cleaning:** removed the empty Category column, fixed extra spaces and inconsistent text and spelling, fixed the invalid date, handled missing and impossible values, created the age group column, saved as CSV.
2. **MySQL – analysis:** imported the cleaned CSV and answered 7 business questions (`bnpl_analysis.sql`).
3. **Power BI – dashboard:** one-page dashboard with slicers for employment, income and gender (`BNPL_PROJECT.pbix`).

## Business questions

| # | Question | Finding |
|---|----------|---------|
| 1a | What is the overall bad rate? | 36.4% of transactions are late or missed |
| 1b | Did the bad rate change over time? | About 21% in 2024 vs 47% in 2025; the jump happens in January 2025 (20.0% in Dec 2024 to 48.3%) |
| 2a | Do more active contracts increase risk? | **Yes, sharply: 0–7% with 1–4 contracts, 87–89% with 5 or more (the strongest signal in the data)** |
| 2b | Does that effect differ by employment? | Employed, self-employed and students stay near 0–3% until 5 contracts. Unemployed customers are already at 62.5% with 3 contracts and 90% with 4 |
| 3 | Which employment group is riskiest? | Unemployed, at 60.7% (other groups 34–36%) |
| 4 | Does income matter? | The lowest income range (0–5k) has the highest bad rate at 50.2%; other ranges are 32–38% |
| 5 | Does age matter? | Very little: 32.2% to 37.9% across age groups |
| 6 | Do Late or Missed rows still have money left to pay? | Mostly no. 496 of 604 Missed transactions have a zero balance. Paid on time holds the largest remaining balance (113K of 203K) |
| 7 | Which stores have a higher bad rate? | Chanel (47.7%), Sephora (46.8%) and Midas (44.1%) lead, among stores with 30+ transactions |

## Dashboard

A single-page Power BI dashboard showing:
- Overall bad rate and total transactions
- Bad rate by active contracts, employment, income and age
- Bad rate by employment and active contracts (matrix)
- Bad rate by store (30+ transactions) and the trend over time
- Remaining balance by payment status
- Slicers for employment, income and gender

## Key takeaways

- The number of active contracts is the strongest signal in the data, with a clear jump at 5 contracts.
- Unemployment adds risk earlier: those customers go bad at 3 contracts, while others only do at 5.
- Low income raises risk, but age and channel make little difference.
- The bad rate more than doubled between 2024 and 2025.

## Recommendations

If this pattern held in real data:
- Review customers with 5 or more active contracts more closely, since their bad rate is close to 90%.
- Be more cautious with unemployed customers, who show high risk from 3 contracts.
- Investigate what changed in early 2025, when the bad rate jumped from about 20% to about 48%.

## Limitations

- The dataset is synthetic. The sharp jump at 5 contracts looks like a rule built into the data, so it describes this dataset and not real-world behaviour.
- Status is derived from delay days, so the groups describe behaviour and do not predict it.
- Rates are calculated per transaction, not per customer.
- Remaining balance is not the same as an overdue amount, since most Missed transactions show no balance.
- Stores with fewer than 30 transactions are excluded from the store chart because their rates are too unstable.
