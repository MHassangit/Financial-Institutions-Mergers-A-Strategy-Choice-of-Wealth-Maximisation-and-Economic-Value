# Financial Institutions Mergers: A Strategy Choice of Wealth Maximisation and Economic Value

Replication and analysis materials for the peer-reviewed article:

> **Hassan, M.** and **Giouvris, E.** (2020), *"Financial institutions mergers: a strategy choice
> of wealth maximisation and economic value"*, **Journal of Financial Economic Policy**, Vol. 12
> No. 4, pp. 495–529. Emerald Publishing.
> **DOI:** [10.1108/JFEP-06-2019-0113](https://www.emerald.com/insight/content/doi/10.1108/JFEP-06-2019-0113/full/html)

📄 **Read the published article (Version of Record):** <https://www.emerald.com/insight/content/doi/10.1108/JFEP-06-2019-0113/full/html>

---

## Abstract

This research examines how shareholder valuations respond to merger announcements among financial
institutions across immediate and extended timeframes, and analyses accounting-performance metrics
— including cash-flow measures beyond profitability — comparing pre- and post-merger periods. It
evaluates whether diversification or focused strategies create greater shareholder value and
improve cash flows, profitability and credit-risk profiles. The methodology combines three
analytical approaches: **event-study analysis** measuring abnormal returns, **buy-and-hold
analysis** over 50–230 days post-announcement, and **performance analysis** of efficiency metrics
including return on equity, liquidity ratios and economic value added. Key findings indicate that
market-penetration strategies destroy shareholder value while market- and product-development
approaches create value; domestic bank-to-bank mergers enhance short-term value and liquidity,
whereas cross-border mergers benefit bidders long-term but involve higher costs and risks. The
research advances the literature by examining three financial-sector pillars — **banks, real-estate
and investment companies** — using dual analytical strategies across short and extended event
windows.

**JEL classification:** G21, G34, G14, G32
**Keywords:** Financial institutions; Mergers and acquisitions; Economic value added; Shareholder
wealth; Diversification strategy; Event study; Abnormal returns.

---

## What is in this repository

| Path | Contents |
|------|----------|
| [`notebooks/financial_institutions_mergers_strategy_value.ipynb`](notebooks/financial_institutions_mergers_strategy_value.ipynb) | Jupyter notebook reproducing the economic-value and accounting-performance results: descriptive statistics (acquirers vs targets), financing-strategy composition, EVA/profitability dynamics around the merger, value-by-strategy comparison, and a strategy–regulation value regression. Output cells (tables and figures) are retained so results are visible **without** the raw data. |
| [`stata/merger_value_eventstudy.do`](stata/merger_value_eventstudy.do) | The original Stata specification for the accounting-value / performance and abnormal-return regressions. |
| [`requirements.txt`](requirements.txt) | Python dependencies for running the notebook. |

## Methodology in brief

The paper triangulates three methods: (1) a short-window **event study** of cumulative average
abnormal returns (CAAR) around merger announcements; (2) a long-horizon **buy-and-hold abnormal
return** (BHAR) analysis (50–230 days); and (3) a **pre-/post-merger accounting-performance**
analysis of economic value added (EVA), ROA/ROE, liquidity, sustainable growth, leverage and
operating margin across an event window (t−1, t, t+1, t+2), differentiated by diversification and
financing strategy across banks, real-estate and investment-company targets.

> **On the abnormal-return results:** the CAAR/BHAR event-study computations rely on individual
> security identifiers and daily price histories that **cannot be redistributed**. This repository
> reproduces the aggregate **accounting-value** results and summarises the abnormal-return findings
> narratively; see the published article for the full event-study tables.

## Data availability

> ⚠️ **The underlying deal-level data are not included in this repository.**

The dataset is assembled from licensed and third-party sources — Refinitiv/Thomson Reuters SDC
Platinum (M&A deals), Datastream (equity prices), BankScope/Orbis (financials), the World Bank
Bank Regulation and Supervision Surveys and Global Financial Development Database, and the Heritage
Foundation Index of Economic Freedom — whose licences do not permit redistribution. The notebook
reads from a local workbook that is **not tracked by git**:

```
data/merger_value_performance_panel.xlsx
```

Only aggregated summaries, tables and figures derived from the data appear in the committed
notebook output.

## Reproducing the analysis

```bash
python -m pip install -r requirements.txt
# place the workbook at:  data/merger_value_performance_panel.xlsx
jupyter notebook notebooks/financial_institutions_mergers_strategy_value.ipynb
```

## Citation

```bibtex
@article{Hassan2020FImergers,
  author  = {Hassan, Mohamad and Giouvris, Evangelos},
  title   = {Financial institutions mergers: a strategy choice of wealth maximisation and economic value},
  journal = {Journal of Financial Economic Policy},
  volume  = {12},
  number  = {4},
  pages   = {495--529},
  year    = {2020},
  doi     = {10.1108/JFEP-06-2019-0113},
  url     = {https://www.emerald.com/insight/content/doi/10.1108/JFEP-06-2019-0113/full/html},
  publisher = {Emerald Publishing}
}
```

A [`CITATION.cff`](CITATION.cff) file is also provided for GitHub's "Cite this repository" feature.

## Authors

- **Mohamad Hassan** — School of Management, Royal Holloway, University of London
- **Evangelos Giouvris** — School of Management, Royal Holloway, University of London

## Licence

- **Code** (the notebook and Stata `.do` file): [MIT License](LICENSE).
- **Documentation, text, tables and figures**: [Creative Commons Attribution 4.0 International (CC-BY-4.0)](LICENSE-CC-BY-4.0.md).

The published article itself is © Emerald Publishing Limited and is **not** redistributed here;
please access the Version of Record via the DOI link above.
