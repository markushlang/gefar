# R/sppts.R
#
# Validates spatial stability of far-right activism distributions over time
# using a simplified Spatial Point Pattern Test (SPPT; Andresen 2009).
#
# For each pair of adjacent years, Pearson correlations between county-level
# event densities are computed. An r > 0.85 indicates a stable geographic
# distribution (Andresen's threshold). Values below 0.85 suggest genuine
# redistribution of activism across counties.
#
# Event density (events per km²) rather than raw counts is used to control
# for county size variation. Area is derived from the 2024 BKG shapefile
# geometry because KFL (official area) is not included in map_counties.
#
# Administrative merger years (Göttingen 2016, Wartburgkreis 2021) are
# flagged so analysts can assess whether boundary harmonization artificially
# depresses correlations in those years.

spatial_point_pattern_tests <- function(
  map_counties,
  far_right_activism_panel
) {
  # AGS codes of merger-affected counties (for reference/documentation).
  # Note: merger detection below uses year flags (MERGER_YEARS) rather than
  # these AGS codes, because boundary harmonization retroactively reassigns
  # all events to 2024 counties, making pre-merger codes unavailable in the panel.
  MERGER_AGS <- c("03159", "16063") # Göttingen (03159), Wartburgkreis (16063)

  # ── 1. Compute county area from geometry as density denominator ───────────────
  # KFL (official area) is not in map_counties — derive area in km² from geometry
  county_area <- map_counties |>
    dplyr::mutate(area_km2 = as.numeric(sf::st_area(geometry)) / 1e6) |>
    sf::st_drop_geometry() |>
    dplyr::select(AGS, GEN, area_km2)

  # ── 2. Compute event densities per county ────────────────────────────────────
  density_data <- far_right_activism_panel |>
    dplyr::left_join(county_area, by = c("county_code" = "AGS")) |>
    dplyr::mutate(
      music_density = n_music_events / area_km2,
      protest_density = n_protests / area_km2,
      violence_density = n_violence_incidents / area_km2,
      merger_affected = county_code %in% MERGER_AGS
    )

  # ── 3. SPPT: Pearson correlation of spatial distributions across years ────────
  # For each pair of adjacent years, correlate county-level densities.
  # A stable spatial distribution produces r > 0.85 (Andresen 2009 threshold).
  sppt_results <- density_data |>
    dplyr::filter(!is.na(music_density) | !is.na(protest_density)) |>
    dplyr::group_by(year) |>
    dplyr::summarize(
      music_density = list(music_density),
      protest_density = list(protest_density),
      violence_density = list(violence_density),
      .groups = "drop"
    ) |>
    dplyr::arrange(year) |>
    dplyr::mutate(
      r_music = purrr::map2_dbl(
        music_density,
        dplyr::lag(music_density),
        \(x, y) if (is.null(y)) NA_real_ else cor(x, y, use = "complete.obs")
      ),
      r_protests = purrr::map2_dbl(
        protest_density,
        dplyr::lag(protest_density),
        \(x, y) if (is.null(y)) NA_real_ else cor(x, y, use = "complete.obs")
      ),
      r_violence = purrr::map2_dbl(
        violence_density,
        dplyr::lag(violence_density),
        \(x, y) if (is.null(y)) NA_real_ else cor(x, y, use = "complete.obs")
      )
    ) |>
    dplyr::select(year, r_music, r_protests, r_violence)

  # ── 4. Flag merger years and stability thresholds ─────────────────────────────
  # Göttingen merger: 2016; Wartburgkreis merger: 2021
  MERGER_YEARS <- c(2016, 2021)

  sppt_results <- sppt_results |>
    dplyr::mutate(
      merger_year = year %in% MERGER_YEARS,
      stable_music = r_music > 0.85,
      stable_protests = r_protests > 0.85,
      stable_violence = r_violence > 0.85
    )

  # ── 5. Return summary table ───────────────────────────────────────────────────
  sppt_summary <- sppt_results |>
    dplyr::select(
      year,
      r_music,
      r_protests,
      r_violence,
      merger_year
    )

  sppt_summary
}
