# EPPS 6356 Assignment 8: data preparation
# Source: Luxembourg Income Study (2025), processed by Our World in Data,
# distributed through TidyTuesday (2025-08-05).
# Writes assignment08_data.csv, which assignment08.qmd reads.
# Run from this folder:  Rscript assignment08_prep.R
# Then render:           quarto render assignment08.qmd

library(tidyverse)

base <- "https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2025/2025-08-05/"

gini    <- read_csv(paste0(base, "income_inequality_processed.csv"), show_col_types = FALSE)
raw     <- read_csv(paste0(base, "income_inequality_raw.csv"), show_col_types = FALSE)

# OWID world region for each country (used in tooltips and the data table)
regions <- raw |>
  filter(!is.na(owid_region)) |>
  distinct(Entity, region = owid_region)

clean <- gini |>
  rename(country = Entity, code = Code, year = Year,
         gini_pre = gini_mi_eq, gini_post = gini_dhi_eq) |>
  left_join(regions, by = c("country" = "Entity")) |>
  mutate(
    # Share of market-income inequality removed by taxes and transfers
    redistribution = (gini_pre - gini_post) / gini_pre * 100
  ) |>
  arrange(country, year)

write_csv(clean, "assignment08_data.csv")
