# EPPS 6356 Assignment 9, Part C: reactive map page (route 2, bslib Shiny app)
# Happy Planet Index 2006-2025 on Natural Earth country boundaries.
# Deploy: rsconnect::writeManifest(), push repo (with manifest.json and data/),
# then publish from Posit Connect Cloud.

library(shiny)
library(bslib)
library(bsicons)
library(tidyverse)
library(readxl)
library(sf)
library(leaflet)

# ---- Read and join once, outside the server ---------------------------------
regions <- c("1" = "Latin America", "2" = "N. America & Oceania",
             "3" = "Western Europe", "4" = "Middle East & N. Africa",
             "5" = "Africa", "6" = "South Asia",
             "7" = "Eastern Europe & Central Asia", "8" = "East Asia")

hpi_all <- read_excel("data/HPI.xlsx", sheet = "All Data", skip = 1) |>
  select(country = Country, iso = ISO, continent = Continent,
         population = Population, year = Year,
         life_exp = `Life Expectancy`, life_sat = `Life Satisfaction`,
         eco_fp = `Ecological Footprint`, hpi = HPI,
         gdp_pc = `GDP per capita`) |>
  filter(!is.na(iso), !is.na(year)) |>
  mutate(region = unname(regions[as.character(continent)]),
         year = as.integer(year),
         across(c(population, life_exp, life_sat, eco_fp, hpi, gdp_pc),
                as.numeric))

# Boundaries: rnaturalearthdata::countries50 is what
# rnaturalearth::ne_countries(scale = "medium") returns. Simplify once so the
# 20 years of polygons stay light in the browser.
sf_use_s2(TRUE)
boundaries <- rnaturalearthdata::countries50 |>
  st_as_sf() |>
  filter(continent != "Antarctica") |>
  mutate(iso_a3_eh = if_else(adm0_a3 == "KOS", "XKX", iso_a3_eh)) |>
  filter(iso_a3_eh != "-99",
         type != "Dependency" | !iso_a3_eh %in% iso_a3_eh[type != "Dependency"]) |>
  select(iso_a3_eh, name_long) |>
  st_transform(4326) |>
  st_make_valid() |>
  st_simplify(dTolerance = 5000) |>       # metres (s2); invisible at zoom 2-5
  st_make_valid()

# One sf row per country-year, in lon/lat (EPSG:4326) for Leaflet
hpi_sf <- boundaries |>
  inner_join(hpi_all, by = c("iso_a3_eh" = "iso"))

map_vars <- c("HPI score (0-100)"                        = "hpi",
              "Life expectancy (years)"                  = "life_exp",
              "Life satisfaction (0-10)"                 = "life_sat",
              "Ecological footprint (global ha/person)"  = "eco_fp",
              "GDP per capita (US$)"                     = "gdp_pc")

years <- sort(unique(hpi_sf$year))

fmt <- function(x, var) {
  if (var == "gdp_pc") scales::dollar(x, accuracy = 1)
  else formatC(x, format = "f", digits = 1, big.mark = ",")
}

# ---- UI ---------------------------------------------------------------------
ui <- page_navbar(
  title = "Happy Planet Index",
  theme = bs_theme(bootswatch = "cosmo"),
  nav_panel(
    "Map",
    layout_sidebar(
      sidebar = sidebar(
        width = 280,
        selectInput("var", "Variable", choices = map_vars),
        sliderInput("year", "Year", min = min(years), max = max(years),
                    value = max(years), step = 1, sep = "",
                    animate = animationOptions(interval = 1500)),
        selectInput("region", "Region",
                    choices = c("All", sort(unique(na.omit(hpi_sf$region))))),
        radioButtons("style", "Colour scale",
                     c("Quantile (5 classes)" = "quantile",
                       "Continuous" = "continuous")),
        hr(),
        p(class = "small text-muted",
          "Source: Happy Planet Index 2026 data file (Abdallah & Barbera Mas,",
          "2026). Boundaries: Natural Earth 1:50m. Grey countries are in the",
          "file but have no value for the selected year.")
      ),
      layout_columns(
        fill = FALSE,
        value_box("Countries with data", textOutput("n"),
                  showcase = bs_icon("globe")),
        value_box("Countries missing a value", textOutput("n_missing"),
                  showcase = bs_icon("question-circle")),
        value_box(textOutput("med_label", inline = TRUE), textOutput("med"),
                  showcase = bs_icon("bar-chart"))
      ),
      layout_columns(
        col_widths = c(8, 4),
        card(full_screen = TRUE,
             card_header(textOutput("map_title", inline = TRUE)),
             leafletOutput("map", height = 520)),
        navset_card_tab(
          full_screen = TRUE,
          nav_panel("Top 10", plotOutput("top10", height = 470)),
          nav_panel("Distribution", plotOutput("hist", height = 470))
        )
      )
    )
  ),
  nav_panel(
    "About",
    card(
      card_header("About this page"),
      p("Each polygon is a country. HPI rows are joined to Natural Earth",
        "boundaries by ISO 3166-1 alpha-3 code (Kosovo recoded from -99 to XKX)."),
      p("The map is drawn in Web Mercator by Leaflet from data stored in",
        "EPSG:4326. Areas near the poles look larger than they are; the",
        "static maps on my website use the Equal Earth projection."),
      p("Russia and Ukraine have no rows after 2021, and Israel and Palestine",
        "none after 2022, so they drop off the map in later years.")
    )
  )
)

# ---- Server -----------------------------------------------------------------
server <- function(input, output, session) {

  # One shared reactive: filtered sf data with the selected measure in `value`
  dat <- reactive({
    d <- filter(hpi_sf, year == input$year)
    if (input$region != "All") d <- filter(d, region == input$region)
    d$value <- d[[input$var]]
    d
  })
  var_label <- reactive(names(map_vars)[map_vars == input$var])

  # Class breaks shared by the map legend and the histogram
  breaks <- reactive({
    v <- dat()$value
    v <- v[!is.na(v)]
    req(length(v) >= 2)
    unique(quantile(v, probs = seq(0, 1, 0.2), names = FALSE))
  })

  output$n         <- renderText(sum(!is.na(dat()$value)))
  output$n_missing <- renderText(sum(is.na(dat()$value)))
  output$med_label <- renderText(paste("Median:", var_label()))
  output$med       <- renderText(fmt(median(dat()$value, na.rm = TRUE), input$var))
  output$map_title <- renderText(
    paste0(var_label(), ", ", input$year,
           if (input$region != "All") paste0(" (", input$region, ")") else ""))

  # Base map once; polygons are redrawn by leafletProxy() below
  output$map <- renderLeaflet(
    leaflet(options = leafletOptions(minZoom = 1, worldCopyJump = TRUE)) |>
      addProviderTiles("CartoDB.Positron") |>
      setView(lng = 10, lat = 20, zoom = 2))

  observe({
    d <- dat()
    vals <- d$value
    req(sum(!is.na(vals)) >= 2)

    pal <- if (input$style == "quantile" && length(breaks()) >= 3) {
      colorBin("YlGnBu", domain = vals, bins = breaks(),
               na.color = "#d9d9d9")
    } else {
      colorNumeric("YlGnBu", domain = vals, na.color = "#d9d9d9")
    }

    labels <- sprintf("<strong>%s</strong><br/>%s: %s<br/>Region: %s",
                      d$name_long, var_label(),
                      ifelse(is.na(vals), "no data", fmt(vals, input$var)),
                      d$region) |>
      lapply(htmltools::HTML)

    leafletProxy("map", data = d) |>
      clearShapes() |>
      clearControls() |>
      addPolygons(fillColor = ~pal(value), fillOpacity = 0.85,
                  weight = 0.4, color = "white",
                  label = labels,
                  highlightOptions = highlightOptions(weight = 2, color = "#333",
                                                      bringToFront = TRUE)) |>
      addLegend(pal = pal, values = ~value,
                title = paste0(var_label(), "<br/>", input$year),
                na.label = "No data", position = "bottomright",
                labFormat = labelFormat(digits = 1, big.mark = ","))
  })

  output$top10 <- renderPlot({
    d <- dat() |> st_drop_geometry() |> filter(!is.na(value))
    req(nrow(d) > 0)
    d |>
      slice_max(value, n = 10, with_ties = FALSE) |>
      ggplot(aes(value, fct_reorder(name_long, value))) +
      geom_col(fill = "#1f4e79") +
      geom_text(aes(label = fmt(value, input$var)), hjust = 1.1,
                colour = "white", size = 3.6) +
      labs(title = paste("Top 10 countries,", input$year),
           x = var_label(), y = NULL,
           caption = "Source: Happy Planet Index 2026 data file") +
      theme_minimal(base_size = 13) +
      theme(panel.grid.major.y = element_blank())
  })

  output$hist <- renderPlot({
    d <- dat() |> st_drop_geometry() |> filter(!is.na(value))
    req(nrow(d) > 1)
    p <- ggplot(d, aes(value)) +
      geom_histogram(bins = 25, fill = "#41b6c4", colour = "white") +
      labs(title = paste("Distribution across countries,", input$year),
           subtitle = if (input$style == "quantile")
             "Dashed lines: quintile class breaks used on the map" else NULL,
           x = var_label(), y = "Countries",
           caption = "Source: Happy Planet Index 2026 data file") +
      theme_minimal(base_size = 13)
    if (input$style == "quantile")
      p <- p + geom_vline(xintercept = breaks(), linetype = "dashed",
                          colour = "#253494")
    p
  })
}

shinyApp(ui, server)
