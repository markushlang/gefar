# R/far_right_violence.R
#
# Assigns far-right violence events to 2024 administrative counties using
# a two-pass geocoding strategy:
#
#   Pass 1 — assign_violent_events(): direct name match against BKG shapefile
#             county names (GEN field). Fast but fails for non-standard strings.
#
#   Pass 2 — reassign_violent_events(): loads BKG GeocoderPlus output for
#             events that failed Pass 1, applies manual coordinate corrections
#             for cities the geocoder could not resolve, then spatially joins
#             to the county map via st_intersects.
#
#   Final  — create_final_violence_events(): merges both passes via
#             coalesce_join so Pass 2 results fill the AGS gaps from Pass 1.

assign_violent_events <- function(combined_vbrg, map_counties) {
  assigned_violent_events <-
    combined_vbrg |>
    dplyr::left_join(
      map_counties,
      by = c("county" = "GEN")
    )
}

reassign_violent_events <- function(map_counties) {
  # BKG GeocoderPlus output for events unmatched after Pass 1.
  # The timestamp suffix in the filename is added by the BKG service
  # and must match the file currently in data/output/.
  unassigned_violent_events <- readr::read_delim(
    here::here("data", "output", "unassigned_violent_events_1770196549045.csv"),
    delim = ";"
  ) |>
    dplyr::mutate(
      # Manual coordinate overrides for cities the BKG geocoder failed to
      # resolve (WGS84 centroids from BKG reference data). Each block
      # overwrites the geocoder's NA coordinates for that city.
      # Suhl, Stadt
      gc_xwert = if_else(county == "Suhl, Stadt", 10.693333, gc_xwert),
      gc_ywert = if_else(county == "Suhl, Stadt", 50.610833, gc_ywert),
      # Weimar, Stadt
      gc_xwert = if_else(county == "Weimar, Stadt", 11.329722, gc_xwert),
      gc_ywert = if_else(county == "Weimar, Stadt", 50.979444, gc_ywert),
      # Wuppertal, Stadt
      gc_xwert = if_else(county == "Wuppertal, Stadt", 7.150829, gc_xwert),
      gc_ywert = if_else(county == "Wuppertal, Stadt", 51.256176, gc_ywert),
      # Köln, Stadt
      gc_xwert = if_else(county == "Köln, Stadt", 6.956944, gc_xwert),
      gc_ywert = if_else(county == "Köln, Stadt", 50.938056, gc_ywert),
      # Münster, Stadt
      gc_xwert = if_else(county == "Münster, Stadt", 7.628694, gc_xwert),
      gc_ywert = if_else(county == "Münster, Stadt", 51.962944, gc_ywert),
      # Hamm, Stadt
      gc_xwert = if_else(county == "Hamm, Stadt", 7.81913, gc_xwert),
      gc_ywert = if_else(county == "Hamm, Stadt", 51.68123, gc_ywert),
      # Leipzig, Stadt
      gc_xwert = if_else(county == "Leipzig, Stadt", 12.37475, gc_xwert),
      gc_ywert = if_else(county == "Leipzig, Stadt", 51.340333, gc_ywert),
      # Chemnitz, Stadt
      gc_xwert = if_else(county == "Chemnitz, Stadt", 12.924167, gc_xwert),
      gc_ywert = if_else(county == "Chemnitz, Stadt", 50.832222, gc_ywert),
      # Hamburg, Freie und Hansestadt
      gc_xwert = if_else(
        county == "Hamburg, Freie und Hansestadt",
        9.993333,
        gc_xwert
      ),
      gc_ywert = if_else(
        county == "Hamburg, Freie und Hansestadt",
        53.550556,
        gc_ywert
      ),
      # Berlin, Stadt
      gc_xwert = if_else(county == "Berlin, Stadt", 13.408333, gc_xwert),
      gc_ywert = if_else(county == "Berlin, Stadt", 52.518611, gc_ywert),
    ) |>
    dplyr::select(
      county,
      gc_xwert,
      gc_ywert
    ) |>
    sf::st_as_sf(
      coords = c("gc_xwert", "gc_ywert"),
      crs = 4326
    ) |>
    sf::st_transform(sf::st_crs(map_counties)) |>
    dplyr::distinct()

  reassigned_violent_events <- sf::st_join(
    unassigned_violent_events,
    map_counties |> dplyr::select(AGS, GEN),
    join = sf::st_intersects
  ) |>
    sf::st_drop_geometry()
}

create_final_violence_events <- function(
  assigned_violent_events,
  reassigned_violent_events
) {
  final_violence_events <-
    assigned_violent_events |>
    dplyr::select(
      county,
      incidents,
      year,
      organization,
      report_title,
      year_published,
      url,
      access_date,
      AGS
    ) |>
    sf::st_drop_geometry() |>
    # Fill NA AGS values from Pass 1 with Pass 2 spatial join results
    coalesce_join(
      reassigned_violent_events,
      by = "county"
    )
}

aggregate_violence_by_county_year <- function(
  final_violence_events,
  map_counties
) {
  # Exclude events without county assignment (truly ambiguous locations)
  # and entries coded as "Unbekannt" (unknown) in the source data
  violence_assigned <- final_violence_events |>
    dplyr::filter(!is.na(AGS)) |>
    dplyr::filter(county != "Unbekannt")

  # Aggregate by county and year
  aggregated_violence_by_county_year <- violence_assigned |>
    dplyr::group_by(AGS, year) |>
    dplyr::summarize(
      # Incident counts
      n_incidents = sum(incidents, na.rm = TRUE),

      # Data source coverage
      n_organizations = n_distinct(organization),
      organizations = paste(unique(organization), collapse = "; "),
      n_reports = n(),

      # Report details (collapse duplicates with semicolon separator)
      report_titles = paste(unique(report_title), collapse = "; "),
      years_published = paste(unique(year_published), collapse = "; "),
      urls = paste(unique(url), collapse = "; "),

      .groups = "drop"
    ) |>

    # Add county metadata from shapefile
    dplyr::left_join(
      map_counties |>
        sf::st_drop_geometry() |>
        dplyr::select(AGS, county_name = GEN, state = SN_L),
      by = "AGS"
    ) |>

    # Reorder columns logically
    dplyr::select(
      # Geographic identifiers
      county_code = AGS,
      county_name,
      state,
      year,

      # Incident counts
      n_incidents,

      # Data source information
      organizations,
      report_titles,
      years_published,
      urls
    )

  return(aggregated_violence_by_county_year)
}
