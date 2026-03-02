create_far_right_activism_panel <- function(
  aggregated_music_events_by_county_year,
  aggregated_protest_events_by_county_year,
  aggregated_violence_by_county_year,
  map_counties,
  population,
  area
) {
  # =========================================================================
  # Determine temporal coverage
  # =========================================================================

  # First year with consistent nationwide coverage across all three streams.
  # Violence coverage drives this floor — music and protests begin earlier.
  coverage_start <- 2015

  coverage_end <- min(
    max(aggregated_music_events_by_county_year$year, na.rm = TRUE),
    max(aggregated_protest_events_by_county_year$year, na.rm = TRUE),
    max(aggregated_violence_by_county_year$year, na.rm = TRUE)
  )

  # =========================================================================
  # Create complete county-year skeleton
  # =========================================================================

  all_counties <- map_counties |>
    sf::st_drop_geometry() |>
    dplyr::select(
      county_code = AGS,
      county_name = GEN,
      state_code = SN_L
    ) |>
    dplyr::mutate(
      state_name = case_match(
        state_code,
        "01" ~ "Schleswig-Holstein",
        "02" ~ "Hamburg",
        "03" ~ "Lower Saxony",
        "04" ~ "Bremen",
        "05" ~ "North Rhine-Westphalia",
        "06" ~ "Hesse",
        "07" ~ "Rhineland-Palatinate",
        "08" ~ "Baden-Wuerttemberg",
        "09" ~ "Bavaria",
        "10" ~ "Saarland",
        "11" ~ "Berlin",
        "12" ~ "Brandenburg",
        "13" ~ "Mecklenburg-Western Pomerania",
        "14" ~ "Saxony",
        "15" ~ "Saxony-Anhalt",
        "16" ~ "Thuringia",
        .default = state_code
      )
    )

  complete_panel <- tidyr::expand_grid(
    county_code = all_counties$county_code,
    year = coverage_start:coverage_end
  ) |>
    dplyr::left_join(all_counties, by = "county_code")

  # =========================================================================
  # Add population and area
  # =========================================================================

  complete_panel <- complete_panel |>
    dplyr::left_join(
      population,
      by = c("county_code", "year")
    ) |>
    dplyr::left_join(
      area,
      by = c("county_code", "year")
    )

  # =========================================================================
  # Determine violence coverage by state
  # =========================================================================

  # When does each organization start reporting in each state?
  violence_coverage <- aggregated_violence_by_county_year |>
    dplyr::left_join(
      all_counties |> dplyr::select(county_code, state_code),
      by = "county_code"
    ) |>
    dplyr::group_by(state_code, organizations) |>
    dplyr::summarize(first_year = min(year), .groups = "drop")

  # When does violence coverage begin in each state?
  # (earliest reporting organization)
  state_violence_start <- violence_coverage |>
    dplyr::group_by(state_code) |>
    dplyr::summarize(
      violence_coverage_start = min(first_year),
      .groups = "drop"
    )

  # =========================================================================
  # Join all three data sources
  # =========================================================================

  # Join music data — exclusively collected by this project
  complete_panel <- complete_panel |>
    dplyr::left_join(
      aggregated_music_events_by_county_year |>
        dplyr::select(
          county_code,
          year,
          # Music counts
          n_music_events = n_music_events_total,
          n_concerts,
          n_other_music_events,
          # Music date precision
          music_n_exact_date = n_exact_date,
          music_n_month_only = n_month_only,
          music_n_year_only = n_year_only,
          music_pct_exact_date = pct_exact_date,
          # Music data quality
          music_pct_location_corrected = pct_location_corrected,
          music_pct_state_corrected = pct_state_corrected,
          music_n_sources = n_data_sources
        ),
      by = c("county_code", "year")
    )

  # Join protest data
  complete_panel <- complete_panel |>
    dplyr::left_join(
      aggregated_protest_events_by_county_year |>
        dplyr::select(
          county_code,
          year,
          # Protest counts
          n_protests,
          n_protests_single_location = n_single_location,
          n_protests_multi_location = n_multi_location,
          # Protest participants
          protests_participants_total = participants_total,
          protests_participants_mean = participants_mean,
          protests_participants_median = participants_median,
          protests_participants_min = participants_min,
          protests_participants_max = participants_max,
          protests_n_with_participant_data = n_with_participant_data,
          protests_pct_with_participant_data = pct_with_participant_data,
          # Protest data quality
          protests_pct_location_corrected = pct_location_corrected,
          protests_pct_state_corrected = pct_state_corrected,
          protests_n_sources = n_data_sources
        ),
      by = c("county_code", "year")
    )

  # Join violence data
  complete_panel <- complete_panel |>
    dplyr::left_join(
      aggregated_violence_by_county_year |>
        dplyr::select(
          county_code,
          year,
          n_violence_incidents = n_incidents,
          violence_organizations = organizations
        ),
      by = c("county_code", "year")
    )

  # =========================================================================
  # Add violence coverage information and replace NAs appropriately
  # =========================================================================

  far_right_activism_panel <- complete_panel |>
    dplyr::left_join(state_violence_start, by = "state_code") |>
    dplyr::mutate(
      # Determine if violence coverage exists for this state-year
      has_violence_coverage = if_else(
        is.na(violence_coverage_start),
        FALSE,
        year >= violence_coverage_start
      ),

      # ===== MUSIC EVENTS =====
      # Complete coverage 2014+ → all NAs become 0
      n_music_events = replace_na(n_music_events, 0),
      n_concerts = replace_na(n_concerts, 0),
      n_other_music_events = replace_na(n_other_music_events, 0),
      music_n_exact_date = replace_na(music_n_exact_date, 0),
      music_n_month_only = replace_na(music_n_month_only, 0),
      music_n_year_only = replace_na(music_n_year_only, 0),

      # ===== PROTEST EVENTS =====
      # Complete coverage 2014+ → all NAs become 0
      n_protests = replace_na(n_protests, 0),
      n_protests_single_location = replace_na(n_protests_single_location, 0),
      n_protests_multi_location = replace_na(n_protests_multi_location, 0),
      protests_n_with_participant_data = replace_na(
        protests_n_with_participant_data,
        0
      ),

      # ===== VIOLENCE INCIDENTS =====
      # Only set to 0 where coverage exists
      n_violence_incidents = case_when(
        !has_violence_coverage ~ NA_real_,
        is.na(n_violence_incidents) ~ 0,
        TRUE ~ n_violence_incidents
      ),

      violence_organizations = case_when(
        !has_violence_coverage ~ NA_character_,
        is.na(violence_organizations) ~ "",
        TRUE ~ violence_organizations
      )
    ) |>

    # =========================================================================
    # Final column selection and ordering
    # =========================================================================

    dplyr::select(
      # ========================================
      # GEOGRAPHIC IDENTIFIERS
      # ========================================
      county_code,
      county_name,
      state_code,
      state_name,
      year,

      # ========================================
      # POPULATION & AREA
      # ========================================

      population,
      area_sqkm,

      # ========================================
      # MUSIC EVENTS (exclusively collected by this project)
      # ========================================
      n_music_events,
      n_concerts,
      n_other_music_events,

      # Music date precision
      music_n_exact_date,
      music_n_month_only,
      music_n_year_only,
      music_pct_exact_date,

      # Music data quality
      music_pct_location_corrected,
      music_pct_state_corrected,
      music_n_sources,

      # ========================================
      # PROTEST EVENTS
      # ========================================
      n_protests,
      n_protests_single_location,
      n_protests_multi_location,

      # Protest participants
      protests_participants_total,
      protests_participants_mean,
      protests_participants_median,
      protests_participants_min,
      protests_participants_max,
      protests_n_with_participant_data,
      protests_pct_with_participant_data,

      # Protest data quality
      protests_pct_location_corrected,
      protests_pct_state_corrected,
      protests_n_sources,

      # ========================================
      # VIOLENCE INCIDENTS
      # ========================================
      n_violence_incidents,
      violence_organizations,

      # Violence coverage flag (for filtering/documentation)
      has_violence_coverage
    ) |>

    dplyr::arrange(county_code, year)

  return(far_right_activism_panel)
}
