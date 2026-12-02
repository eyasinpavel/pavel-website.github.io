# PLAN.md: EPPS 6356 project plan

## Assignment 9

My project data do not have a spatial dimension, so Parts B and C use the Happy Planet Index (HPI) 2026 data file from class (sheet "All Data", 2006–2025). The map is a supporting view of how wellbeing and ecological cost vary across countries, the same kind of cross-unit comparison my project makes.

### 1. Units and boundaries

- **One row of the map:** a country (in the dashboard, a country-year).
- **Boundaries:** Natural Earth admin-0 countries at 1:50m (`rnaturalearthdata::countries50`, which is what `rnaturalearth::ne_countries(scale = "medium")` returns). Antarctica is dropped, and dependencies that share an ISO code with their sovereign country (e.g., Australia's island territories) are removed so the join stays one-to-one.
- **Join key:** ISO 3166-1 alpha-3 code: HPI `ISO` to Natural Earth `iso_a3_eh`. Kosovo is coded `-99` in Natural Earth and `XKX` in HPI; I recode it from `adm0_a3`. After that, all 153 HPI countries for 2025 match a boundary.

### 2. Variables

| Variable | Type | Map form | Units |
|---|---|---|---|
| HPI score | index | choropleth | 0–100 |
| Life expectancy | rate-like average | choropleth | years |
| Life satisfaction | index (Cantril ladder) | choropleth | 0–10 |
| Ecological footprint | per-person rate | choropleth | global hectares per person |
| GDP per capita | per-person rate | choropleth (dashboard only) | US dollars |
| Population | count | proportional symbols | millions of people (HPI reports thousands, from UN estimates) |

### 3. Coordinate reference systems

- **Storage: EPSG:4326 (WGS 84 lon/lat).** Natural Earth ships in it, and it is what Leaflet expects as input, so I store one version and transform from it.
- **Static maps: EPSG:8857 (Equal Earth).** A choropleth colours whole areas, so an equal-area projection keeps Russia, Canada and Greenland from looking larger than they are, while keeping continent shapes familiar.
- **Interactive map: EPSG:3857 (Web Mercator).** Leaflet's tiles are in Web Mercator; I pass data in EPSG:4326 and Leaflet reprojects it, accepting the area distortion near the poles in exchange for standard pan-and-zoom tiles.

### 4. Interaction

Inputs that change the map:

- **Variable** (HPI score, life expectancy, life satisfaction, ecological footprint, GDP per capita)
- **Year** (2006–2025 slider, with an animation button)
- **Region** (All or one of the eight HPI regions)
- **Colour scale** (quantile, 5 classes, or continuous)

All four feed one shared `reactive()` holding the filtered `sf` data. The same reactive updates the Leaflet polygons (through `leafletProxy()`, so tiles do not reload), three value boxes (countries with data, countries missing a value, median of the selected measure), a top-10 bar chart, and a histogram that marks the quintile class breaks used on the map.

### Deliverables

- Static maps: `maps.qmd` on the website
- Reactive map: `app.R` (bslib Shiny app, route 2), deployed on Posit Connect Cloud, linked and embedded on the website's Data Visualization page
