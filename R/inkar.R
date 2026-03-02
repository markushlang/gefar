# inkar.R
#
# Functions to load population and area data from INKAR 2025
# (Indikatoren und Karten zur Raumentwicklung, BBSR).
#
# INKAR provides data at the Kreise level (400 counties) consistent
# with the BKG VG5000 administrative boundaries used throughout this
# project.
#
# Data availability: INKAR 2025 covers 2015-2023. The 2023 values are
# carried forward to 2024, as INKAR data is typically published with a
# ~1 year lag. Population changes at county level between 2023 and 2024
# are negligible for the purposes of this analysis.
#
# Source: Bundesinstitut für Bau-, Stadt- und Raumforschung (BBSR).
# INKAR 2025. https://www.inkar.de/

# Collect INKAR data at Kreise level ----

collect_inkar_counties <- function() {
  inkar <-
    arrow::read_parquet(
      here::here(
        "data",
        "raw",
        "bundesinstitut_für_bau_stadt_raumforschung",
        "inkar_2025",
        "inkar_2025.parquet"
      ),
      as_data_frame = FALSE
    )

  inkar |>
    dplyr::filter(Raumbezug == "Kreise") |>
    arrow::to_duckdb() |>
    dplyr::collect()
}

# Load population data ----
#
# Extracts total population (Bevölkerung gesamt) per county and year.
# County codes (Kennziffer) are cropped to 5 digits to match the AGS
# county identifiers used in far_right_activism_panel and map_counties.
# The 2023 value is carried forward to 2024 (see file header).

load_population <- function(inkar_counties) {
  population_2015_2023 <-
    inkar_counties |>
    dplyr::filter(Indikator == "Bevölkerung gesamt") |>
    dplyr::select(
      year = Zeitbezug,
      county_code = Kennziffer,
      population = Wert
    ) |>
    dplyr::mutate(
      county_code = stringr::str_sub(county_code, 1, 5)
    )

  population_2024 <-
    population_2015_2023 |>
    dplyr::filter(year == 2023) |>
    dplyr::mutate(year = 2024)

  dplyr::bind_rows(population_2015_2023, population_2024)
}

# Load area data ----
#
# Extracts total land area in square kilometres (Bodenfläche gesamt qkm)
# per county and year. Filtered to Bereich == "LRB" to avoid duplicate
# rows from alternative spatial aggregations in INKAR.
# County codes are cropped to 5 digits (see load_population).

load_area <- function(inkar_counties) {
  inkar_counties |>
    dplyr::filter(
      Indikator == "Bodenfläche gesamt qkm",
      Bereich == "LRB"
    ) |>
    dplyr::select(
      year = Zeitbezug,
      county_code = Kennziffer,
      area_sqkm = Wert
    ) |>
    dplyr::mutate(
      county_code = stringr::str_sub(county_code, 1, 5)
    )
}
