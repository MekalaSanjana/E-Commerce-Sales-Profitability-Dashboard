# E-Commerce Sales and Profitability Dashboard

An analysis of 2,000 orders (2023 to 2025) to find where revenue and profit come from, using Excel, SQL, Python and Power BI.

![E-Commerce Dashboard](Screenshots/ECommerce_Dashboard.png)

## Business questions

- Which categories, regions and products bring the most revenue and profit?
- Which products make a loss?
- How do discounts affect profit?

## Key numbers

| Measure | Result |
|---|---|
| Orders | 2,000 |
| Customers | 1,534 |
| Revenue | 484,559 |
| Profit | 158,872 |
| Profit margin | 32.79% |
| Average order value | 242.28 |

The dataset does not name a currency.

## Findings

- **Furniture** has the highest revenue (256,275, about 53% of the total).
- **Office Supplies** has the lowest profit margin (17.12%).
- **Europe** has the highest revenue (137,006), followed by North America (133,876).
- **Consumer** customers bring the most revenue (256,288).
- **Discounts:** margin falls from 38.72% with no discount to 13.42% at 30%.
- **Two products make a loss:** Paper Clips Box 500pc (-79.95) and Highlighters Neon Pack 6 (-0.37).

## Recommendations

1. Set limits on high discounts.
2. Review pricing and shipping cost for Office Supplies.
3. Check the two loss-making products.
4. Look for ways to grow sales in South America and Middle East & Africa.

## Tools

| Tool | Used for |
|---|---|
| Excel | Pivot tables and charts |
| MySQL | Data checks and business queries |
| Python (pandas, NumPy, matplotlib, seaborn) | Exploratory analysis |
| Power BI (DAX) | Interactive dashboard |

## Folders

| Folder | Contents |
|---|---|
| `Datasets` | Source data |
| `Excel` | Analysis workbook |
| `SQL` | `database_setup.sql`, `data_cleaning.sql`, `business_analysis.sql` (run in this order) |
| `Python` | Notebook and requirements |
| `PowerBI` | Dashboard file |
| `Screenshots` | Dashboard and Excel images |

## Author

**Mekala Sanjana**
