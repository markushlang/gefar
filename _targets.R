# _targets.R
#
# START HERE: Main entry point for the GEFAR data pipeline.
#
# Transforms raw government PDF responses and civil society violence reports
# into a harmonized, county-level panel dataset of German far-right activism
# (2015-2024).
#
# Pipeline overview:
#   1. Load shapefile (2024 county boundaries, BKG)
#   2. Load and combine violence datasets (9 counseling center organizations)
#   3. Geocode and assign violent events to counties
#   4. Load, clean, and geocode protest events (Kanol et al. + 2023-2024 extension)
#   5. Load and geocode music events (quarterly BT-Drucksache responses)
#   6. Create harmonized panel and validate with SPPTs
#   7. Add INKAR population and area data (2025)
#
# To run the full pipeline:   targets::tar_make()
# To inspect results:         targets::tar_load(far_right_activism_panel)
#
# Key assumptions:
#   - Raw PDFs are in data/raw/musikveranstaltungen_der_extremen_rechten/
#   - BKG geocoder output CSVs are in data/output/
#   - 2024 county shapefile is available via the BKG geodata service

# ************************************
# Packages and settings ----
# ************************************

# ├ Global packages ----
library(targets)
library(tarchetypes)
library(tidyverse)
library(here)

# ├ Settings for all targets ----
options(mc.cores = parallel::detectCores())
options(tidyverse.quiet = TRUE)
options(scipen = 100, digits = 4)
options(dplyr.summarise.inform = FALSE)

# ├ Targets store settings ----
tar_config_set(store = here::here("_targets/"))
tar_config_set(script = here::here("_targets.R"))

# ├ Packages available in all targets ----
tar_option_set(
  packages = c(
    "tidyverse",
    "here",
    "sf",
    "tabulapdf",
    "gerda",
    "arrow",
    "duckdb"
  )
)

# ************************************
# Utility functions ----
# ************************************

source(here::here("R", "utils.R"))

# ************************************
# R Source Files ----
# ************************************

# Far-Right Violence
source(here::here("R", "map_counties.R"))
source(here::here("R", "ezra.R"))
source(here::here("R", "lobbi.R"))
source(here::here("R", "mobile_opferberatung.R"))
source(here::here("R", "opferberatung_rheinland.R"))
source(here::here("R", "opferperspektive.R"))
source(here::here("R", "raa_sachsen.R"))
source(here::here("R", "vbrg.R"))
source(here::here("R", "zebra.R"))
source(here::here("R", "combine_vbrg.R"))
source(here::here("R", "far_right_violence.R"))

# Far-Right Protests
source(here::here("R", "kanol_knoessel_maaß.R"))
source(here::here("R", "protests2023_2024.R"))
source(here::here("R", "far_right_protests.R"))

# Far-Right Music Events
source(here::here("R", "far_right_musical_events.R"))

# Combine Far-Right Datasets
source(here::here("R", "far_right_activism.R"))

# Official Far-Right Violence Dataset
source(here::here("R", "official_far_right_violence.R"))

# Gerda Election Data
source(here::here("R", "gerda.R"))

# INKAR Data
source(here::here("R", "inkar.R"))

# Spatial Point Pattern Tests
source(here::here("R", "sppts.R"))

# ************************************
# Pipeline ----
# ************************************
list(
  # ├ Load shapefile ----
  tar_target(map_counties, load_map_counties()),
  # ├ Load violence datasets ----
  tar_target(ezra, load_ezra()),
  tar_target(lobbi, load_lobbi()),
  tar_target(mobile_opferberatung, load_mobile_opferberatung()),
  tar_target(opferberatung_rheinland, load_opferberatung_rheinland()),
  tar_target(opferperspektive, load_opferperspektive()),
  tar_target(raa_sachsen, load_raa_sachsen()),
  tar_target(vbrg, load_vbrg()),
  tar_target(zebra, load_zebra()),
  # Combine all nine violence datasets into a single standardized data frame
  tar_target(
    combined_vbrg,
    combine_vbrg(
      ezra,
      lobbi,
      mobile_opferberatung,
      opferberatung_rheinland,
      opferperspektive,
      raa_sachsen,
      vbrg,
      zebra
    )
  ),
  tar_target(
    assigned_violent_events,
    assign_violent_events(
      combined_vbrg,
      map_counties
    )
  ),
  # Export unassigned events for BKG geocoder (format = "file" tracks changes)
  tar_target(
    name = save_unassigned_violent_events,
    command = save_as_csv(
      assigned_violent_events |>
        dplyr::filter(county != "Unbekannt") |>
        dplyr::filter(is.na(AGS)) |>
        dplyr::select(county) |>
        dplyr::distinct(),
      here::here("data", "output", "unassigned_violent_events.csv")
    ),
    format = "file"
  ),
  tar_target(
    reassigned_violent_events,
    reassign_violent_events(
      map_counties
    )
  ),
  tar_target(
    final_violence_events,
    create_final_violence_events(
      assigned_violent_events,
      reassigned_violent_events
    )
  ),
  tar_target(
    aggregated_violence_by_county_year,
    aggregate_violence_by_county_year(
      final_violence_events,
      map_counties
    )
  ),
  # ├ Load protest datasets ----
  tar_target(wzb_data, load_wzb_data()),
  tar_target(protests2023_2024, load_protests2023_2024()),
  # Combine and clean protest datasets
  tar_target(
    combined_protests,
    combine_protests(
      wzb_data,
      protests2023_2024
    )
  ),
  tar_target(
    combined_protests_cleaned,
    clean_protests(
      combined_protests
    )
  ),
  # Export cleaned protest locations for BKG geocoder
  tar_target(
    name = save_combined_protests_cleaned,
    command = save_as_csv(
      combined_protests_cleaned |>
        dplyr::select(date, location_for_geocode),
      here::here("data", "output", "combined_protests_cleaned.csv")
    ),
    format = "file"
  ),
  tar_target(
    geocoded_protest_events,
    load_geocoded_protest_events()
  ),
  tar_target(
    assigned_protest_events,
    assign_protest_events(
      geocoded_protest_events,
      map_counties
    )
  ),
  tar_target(
    combined_assigned_events,
    add_assigned_protest_events(
      combined_protests_cleaned,
      assigned_protest_events
    )
  ),
  tar_target(
    multiple_protest_locations,
    check_multiple_protest_locations(
      combined_assigned_events,
      map_counties
    )
  ),
  tar_target(
    deduplicated_events,
    resolve_duplicate_events(
      combined_assigned_events
    )
  ),
  tar_target(
    final_protest_events,
    create_final_protest_events(
      deduplicated_events,
      multiple_protest_locations,
      combined_assigned_events
    )
  ),
  tar_target(
    aggregated_protest_events_by_county_year,
    aggregate_protest_events_by_county_year(
      final_protest_events
    )
  ),
  # ├ Load music datasets ----
  tar_target(raw_far_right_music_events, load_raw_far_right_music_events()),
  # Clean music dataset
  tar_target(
    cleaned_far_right_music_events,
    clean_far_right_music_events(
      raw_far_right_music_events
    )
  ),
  # Export cleaned music locations for BKG geocoder
  tar_target(
    name = saved_far_right_music_events,
    command = save_as_csv(
      cleaned_far_right_music_events |>
        dplyr::select(location_for_geocode),
      here::here("data", "output", "cleaned_far_right_music_events.csv")
    ),
    format = "file"
  ),
  tar_target(
    geocoded_music_events,
    load_geocoded_music_events()
  ),
  tar_target(
    deduplicated_music_events,
    handle_music_event_duplicates(
      cleaned_far_right_music_events
    )
  ),
  tar_target(
    final_music_events,
    assign_music_events(
      deduplicated_music_events,
      geocoded_music_events,
      map_counties
    )
  ),
  tar_target(
    aggregated_music_events_by_county_year,
    aggregate_music_events_by_county_year(
      final_music_events,
      map_counties
    )
  ),
  # ├ INKAR data (population and area) ----
  tar_target(
    inkar_counties,
    collect_inkar_counties()
  ),
  tar_target(
    population,
    load_population(
      inkar_counties
    )
  ),
  tar_target(
    area,
    load_area(
      inkar_counties
    )
  ),
  # ├ Combined activism dataset ----
  tar_target(
    far_right_activism_panel,
    create_far_right_activism_panel(
      aggregated_music_events_by_county_year,
      aggregated_protest_events_by_county_year,
      aggregated_violence_by_county_year,
      map_counties,
      population,
      area
    )
  ),
  # ├ Spatial point pattern tests ----
  tar_target(
    sppt_results,
    spatial_point_pattern_tests(
      map_counties,
      far_right_activism_panel
    )
  ),
  # ├ Official far-right violence dataset ----
  tar_target(
    official_far_right_violence,
    add_official_far_right_violence()
  ),
  # ├ Save datasets as .csv ----
  tar_target(
    name = save_csv_far_right_activism_panel,
    command = save_as_csv(
      far_right_activism_panel,
      here::here("data", "final", "far_right_activism_panel.csv")
    ),
    format = "file"
  ),
  tar_target(
    name = save_csv_music_events,
    command = save_as_csv(
      final_music_events,
      here::here("data", "final", "music_events.csv")
    ),
    format = "file"
  ),
  tar_target(
    name = save_csv_protest_events,
    command = save_as_csv(
      final_protest_events,
      here::here("data", "final", "protest_events.csv")
    ),
    format = "file"
  ),
  tar_target(
    name = save_csv_violence_county_year,
    command = save_as_csv(
      aggregated_violence_by_county_year,
      here::here("data", "final", "violence_county_year.csv")
    ),
    format = "file"
  ),
  tar_target(
    name = save_csv_official_violence,
    command = save_as_csv(
      official_far_right_violence,
      here::here("data", "final", "official_violence.csv")
    ),
    format = "file"
  ),
  # ├ Save geopackage ----
  tar_target(
    name = save_county_boundaries_2024,
    command = {
      county_boundaries_2024 <- map_counties |>
        dplyr::select(
          county_code = AGS,
          county_name = GEN,
          geometry
        )

      sf::st_write(
        county_boundaries_2024,
        here::here(
          "data",
          "final",
          "county_boundaries_2024.gpkg"
        ),
        delete_layer = TRUE
      )

      here::here("data", "final", "county_boundaries_2024.gpkg")
    },
    format = "file"
  )
)
