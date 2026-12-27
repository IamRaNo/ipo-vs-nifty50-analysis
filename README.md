## ***Finance*** Sector ⇒

### The IPO Reality Check

#### Major Problem ⇒

<aside>

***❓Should an investor buy an IPO at listing-day close and hold it for 1 year, instead of buying Nifty50?***

</aside>

---

## ✅ The Answer: **No**

> **A typical investor buying a single IPO is better off with Nifty50.**
> IPOs fell behind Nifty50 more often than they beat it, and were far more likely to lose money.

| In 1 year | IPO | Nifty50 |
|---|---|---|
| How often money was lost | **49%** | **16%** |
| Typical loss, when there was one | **27.7%** | **3.7%** |

- IPOs beat Nifty50 only **44%** of the time (129 out of 296).
- When they won, they were typically **43.6 points** ahead. When they lost, **32.3 points** behind.
- A few IPOs did extremely well, but picking one of them is a high-risk bet.

---

#### Sub Problems ⇒

> ***How often, and by how much, do IPOs beat Nifty50? [Benchmark Excess Return Analysis]***

IPOs beat Nifty50 less than half the time, though their winning gap was bigger than their losing gap. Results changed a lot from year to year.

> ***How often do IPOs lose money over that year, and how big are the losses compared with Nifty50? [Risk Analysis]***

Almost half the IPOs lost money, about 3 times as often as Nifty50, and the losses were much bigger.

---

## 🛠️ What Was Done

1. **Collected the data** in a MySQL database: IPO details, daily share prices and Nifty50 prices.
2. **Cleaned the data** using Python: removed non-trading days, companies with less than 1 year of history and companies missing their first-day price.
3. **Prepared the comparison** in MySQL: each IPO against Nifty50 over the same dates.
4. **Analysed the results** in Python with simple charts.

**Tools:** MySQL, Python (pandas, NumPy, Matplotlib, Seaborn), Jupyter Notebook
**Method:** CRISP-DM

---

## ⚠️ Keep in Mind

- The study covers **296 IPOs** listed between 2019 and 2025.
- On average, IPOs finished about 8 points ahead of Nifty50, but only because of a few very big winners.
- Costs and taxes are not included.
- Past results do not guarantee future results.