# Project Plan: Who Redistributes?

EPPS 6356 Data Visualization, Assignment 8 (Part A) · Pavel

## 1. Question

How much do taxes and government transfers reduce income inequality, and how does the United States compare with other rich democracies?

The audience is public policy students and general readers who follow debates about inequality and tax policy. After using the dashboard they should be able to say three things: US inequality has risen since 1979 both before and after taxes, the US removes a smaller share of market-income inequality than almost every comparison country, and countries with similar market inequality (the US and Germany) end up far apart once taxes and transfers are counted.

## 2. Data

- **Source:** Luxembourg Income Study (2025), processed by Our World in Data (Joe Hasell, "Income inequality before and after taxes: how much do countries redistribute income?"), distributed through TidyTuesday, 5 August 2025 (`rfordatascience/tidytuesday`, `data/2025/2025-08-05`).
- **Unit of observation:** country-year.
- **Time span:** 1963–2023, 52 countries. Coverage is uneven; the US has the longest series (61 years).
- **Key variables:**
  - `gini_pre`: Gini coefficient of equivalized market income, before taxes and transfers (0–1)
  - `gini_post`: Gini coefficient of equivalized disposable income, after taxes and transfers (0–1)
  - `redistribution` (derived): (gini_pre − gini_post) / gini_pre × 100, the percentage of market-income inequality removed
  - `region`: OWID world region
- **Over-time variable:** all three Gini measures are annual series.

## 3. Charts

| Chart | Abela Thought-Starter | Why it fits |
|---|---|---|
| Line chart with shaded gap: US Gini before and after taxes, 1963–2023 | Line Chart (Comparison → Over Time → Many Periods → Few Categories) | Two series across 60 years is the case a line chart handles best, and the shaded gap shows the size of redistribution each year. |
| Multi-line chart: redistribution in the US and six peers since 1980 | Line Chart (Comparison → Over Time → Many Periods → Many Categories) | Seven countries over four decades; graying the peers and highlighting the US keeps one comparison in focus. |
| Scatter plot: Gini before vs. after taxes, latest year | #9 Scatter Chart (Relationship → Two Variables) | Puts market inequality and redistribution on one plane, so countries with the same starting point but different outcomes stand out. |
| Horizontal bar chart: redistribution by country, latest year | Bar Chart (Comparison → Among Items → One Variable per Item → Many Categories) | Ranks 28 countries on one measure, with long country names readable on the vertical axis. |
| Searchable table of all country-years | #2 Table or Table with Embedded Charts (Comparison → Among Items → Two Variables per Item → Many Categories) | Lets readers look up any country or year the charts do not show. |

## 4. Interaction

- Hover tooltips on every chart (country, year, both Gini values, percent reduction).
- Time-window buttons (All years / Since 1979 / Since 2000) on the US time series.
- Click legend entries to hide or show countries in the peer comparison.
- Search and sort in the data table.
- Planned for Assignment 9: a country selector in a sidebar so users can replace the US with any country and choose their own comparison group (Shiny inside the Quarto dashboard).

## 5. Deployment

Quarto website on GitHub Pages (eyasinpavel.github.io). The current version uses only htmlwidgets (plotly, DT), so it renders to a static page and fits into the existing Quarto site with no server. For Assignment 9, when a country selector needs a server, the plan is Shinylive so the site can stay on GitHub Pages; Posit Connect Cloud is the fallback if Shinylive load times are too slow.
