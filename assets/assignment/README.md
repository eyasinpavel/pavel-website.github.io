# EPPS 6356 Assignment 9: Mapping the Happy Planet Index

- `maps.qmd` / `maps.html`: static maps (Part B). `maps.html` is rendered and self-contained.
- `PLAN.md`: Assignment 9 plan section (Part A).
- `app.R` + `data/HPI.xlsx`: reactive map dashboard, bslib Shiny app (Part C).

## Deploy the dashboard (Posit Connect Cloud)

In R, from this folder:

```r
install.packages(c("tidyverse", "readxl", "sf", "rnaturalearthdata", "shiny",
                   "bslib", "bsicons", "leaflet", "rsconnect"))
shiny::runApp()             # check it works
rsconnect::writeManifest()  # creates manifest.json
```

Push `manifest.json`, then in Connect Cloud: Publish → Shiny → repo `pavel-website.github.io`, branch `main`, primary file `assets/assignment/assignment09/app.R`.
