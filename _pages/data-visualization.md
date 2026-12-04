---
title: "Data Visualization"
permalink: /data-visualization/
layout: single
author_profile: true
---

## Assignment 1: Anscombe's Quartet, Winter Colors, and a Chart Critique

Anscombe's (1973) four regression data sets with diagnostics and a better model for each, the Fall.R L-system tree recolored as Winter, and a critique and redesign of Reuters' 2014 "Gun deaths in Florida" chart rebuilt from FDLE data. The page includes the full R code for every figure.

[View Assignment 1 (HTML)]({{ '/assets/assignment/assignment01.html' | relative_url }})

---

## Assignment 2: Base R Graphics

Murrell's base R graphics code run line by line, then par(), box(), axis(), hist(), boxplot(), pie(), persp(), points(), lines(), text(), mtext() and legend() applied to the Happy Planet Index 2025 data. The page includes the full R code for every figure.

[View Assignment 2 (HTML)]({{ '/assets/assignment/assignment02.html' | relative_url }})

---

## Assignment 3: Anatomy of a Chart

Annotated base R chart, Anscombe's quartet, base R fine-tuning, the same chart in ggplot2, and a COVID deaths replication.

[View Assignment 3 (PDF)]({{ '/assets/assignment/assignment_3.pdf' | relative_url }})

## Assignment 4: Hackathon

This assignment based on 48‑Hour Chart Hackathon.

[View Assignment 4 (PDF)]({{ '/assets/assignment/assignment_1.pdf' | relative_url }})

---

## Assignment 5: Base Graphics, ggplot2, and Output Formats

Six charts in base R and ggplot2 from the Happy Planet Index 2025 data, a comparison of six export formats, and a reflection on pie charts. The page includes the full R code.

[View Assignment 5 (HTML)]({{ '/assets/assignment/assignment05.html' | relative_url }})

---

## Assignment 6: Shiny Apps

Shiny apps on three built-in R datasets (mtcars, USArrests, uspop) and on CDC PLACES county health data for Texas, with custom fonts set through CSS and through bslib. Two of the apps are published on shinyapps.io and embedded below.

### Texas County Health Explorer

This app compares adult obesity with diabetes or high blood pressure across Texas counties, using CDC PLACES county estimates. Pick a health condition, raise the minimum obesity level with the slider, or type a county name to narrow the list. The scatterplot and the table on the next tab always show the same counties, and you can download the filtered rows as a CSV.

<iframe src="https://f2zi6p-md-pavel.shinyapps.io/TexasObesityApp/" width="100%" height="650" style="border: none;"></iframe>

### United States: State-Level Crime Explorer

This app ranks US states on the 1973 arrest rates in R's built-in USArrests data. Choose a measure (murder, assault, rape or urban population), set how many states to show, and switch between bars and a dot plot. The table below the chart lists the same states and values.

<iframe src="https://f2zi6p-md-pavel.shinyapps.io/USArrests/" width="100%" height="650" style="border: none;"></iframe>

## Assignment 7: Hackathon 2.0

Team Shiny app built on Texas obesity data, with a scatter plot, a bubble chart and a table with embedded charts, following Abela's chart chooser.

[View Assignment 7 (PDF)]({{ '/assets/assignment/Assignment%207.pdf' | relative_url }})

---

## Assignment 8: Dashboard

A Quarto dashboard on income inequality before and after taxes and transfers in 52 countries, 1963–2023 (Luxembourg Income Study via Our World in Data). It has three pages (United States, Across countries, Data), four value boxes, four interactive plotly charts and a searchable table.

[View Assignment 8 dashboard (HTML)]({{ '/assets/assignment/assignment08.html' | relative_url }})

[Code repository](https://github.com/eyasinpavel/pavel-website.github.io/tree/main/assets/assignment)

[Project plan](https://github.com/eyasinpavel/pavel-website.github.io/blob/main/assets/assignment/assignment08_PLAN.md)

---

## Assignment 9: Mapping Your Data

Static and reactive maps of the Happy Planet Index (2006–2025). The static page joins HPI to Natural Earth boundaries by ISO-3 code, compares three projections, maps the 2025 HPI score as a choropleth in Equal Earth, compares equal-interval, quantile and Jenks classes, and maps population with proportional symbols. The dashboard lets you change the variable, year, region and colour scale, and the map, value boxes, top-10 chart and histogram update together.

- [View Assignment 9 static maps (HTML)](https://eyasinpavel.github.io/pavel-website.github.io/assets/assignment/maps.html)
- [Open the Assignment 9 dashboard](https://01a23508-0d3e-e3cd-fd7c-dc5c0cf45511.share.connect.posit.cloud/)
- [Code repository](https://github.com/eyasinpavel/pavel-website.github.io/tree/main/assets/assignment)
- [Project plan (Assignment 9 section)](https://github.com/eyasinpavel/pavel-website.github.io/blob/main/assets/assignment/PLAN.md)

<iframe src="https://01a23508-0d3e-e3cd-fd7c-dc5c0cf45511.share.connect.posit.cloud/" width="100%" height="900" style="border:1px solid #ddd; border-radius:6px;" title="Happy Planet Index reactive map" loading="lazy"></iframe>
