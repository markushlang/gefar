# - Auf Basis des ersten Orts aufsummieren (andere Orte ignorieren, um Dopplungen zu vermeiden)
# - Mit dem Geocoder alles noch mal neu differenziert codieren!

combine_protests <- function(wzb_data, protests2023_2024) {
  # Prepare and combine datasets
  wzb_data <- wzb_data |>
    dplyr::select(
      date,
      state,
      location,
      organizer,
      classification,
      motto,
      participants,
      source
    )

  protests2023_2024 <- protests2023_2024 |>
    dplyr::mutate(
      motto = gsub('„|"|"|44', "", motto),
      motto = gsub('\\b(\\w) +(\\w)', '\\1\\2', motto),
      participants = if_else(
        participants == "n.b." | participants == "n. b.",
        NA,
        participants
      ),
      participants = as.numeric(gsub('(\\d)\\.(\\d)', '\\1\\2', participants)),
      date = as.Date(date, "%d.%m.%Y")
    )

  # Combine datasets
  combined_protests <- rbind(wzb_data, protests2023_2024) |>
    dplyr::rename(
      state_original = state,
      location_original = location
    ) |>
    # Initialize cleaned variables
    dplyr::mutate(
      state_clean = state_original,
      location_clean = location_original
    ) |>
    # Fix obvious typos and formatting issues
    dplyr::mutate(
      location_clean = case_when(
        location_original == "Brand- Erbisdorf" ~ "Brand-Erbisdorf",
        location_original == "Zwei- brücken" ~ "Zweibrücken",
        location_original == "Langwiesen" ~ "Langewiesen",
        location_original == "Berggießhü bei" ~ "Bad Gottleuba-Berggießhübel",
        location_original == "Oranienbur 9" ~ "Oranienburg",
        location_original == "Rotenburg an der Wümme" ~ "Rotenburg (Wümme)",
        TRUE ~ location_clean
      )
    ) |>
    # Standardize multi-location separators (/ to ,)
    dplyr::mutate(
      location_clean = case_when(
        location_original ==
          "Brand-Erbisdorf / Flöha" ~ "Brand-Erbisdorf, Flöha",
        location_original ==
          "Döbeln / Brand- Erbisdorf" ~ "Döbeln, Brand-Erbisdorf",
        location_original == "Leubsdorf / Flöha" ~ "Leubsdorf, Flöha",
        location_original == "Döbeln / Flöha" ~ "Döbeln, Flöha",
        TRUE ~ location_clean
      )
    ) |>
    # Fix incorrect state assignments
    dplyr::mutate(
      state_clean = case_when(
        location_clean == "Bad Dürkheim" & state_original == "HE" ~ "RP",
        location_clean == "Freudenstadt" & state_clean == "BY" ~ "BW",
        location_clean == "Greifswald" & state_clean == "HE" ~ "MV",
        location_clean == "Limburgerhof" & state_clean == "BW" ~ "RP",
        location_clean == "Merseburg" & state_clean == "TH" ~ "ST",
        location_clean == "Sondershausen" & state_clean == "ST" ~ "TH",
        location_clean == "Frankfurt/Oder" & state_clean == "HE" ~ "BB",
        location_clean == "Magdeburg" & state_clean == "SH" ~ "ST",
        location_clean == "Bensheim" & state_clean == "BW" ~ "HE",
        location_clean == "Wittenberg" & state_clean == "BB" ~ "ST",
        location_clean == "Pirmasens, Zweibrücken, Kaiserslautern, Homburg" &
          state_clean == "SL" ~ "RP",
        TRUE ~ state_clean
      )
    ) |>
    # Flag multi-location events
    dplyr::mutate(
      multi_location = grepl(',', location_clean),
      n_locations = stringr::str_count(location_clean, ",") + 1
    )
}

clean_protests <- function(combined_protests) {
  combined_protests_cleaned <- combined_protests |>
    # Extract first location for geocoding
    dplyr::mutate(
      location_for_geocode = stringr::str_extract(location_clean, '^[^,]+'),
      location_for_geocode = stringr::str_trim(location_for_geocode)
    ) |>
    # Add state or regional specificity for ambiguous locations
    dplyr::mutate(
      location_for_geocode = case_when(
        # Freiberg: could be in Sachsen or Baden-Württemberg
        location_for_geocode == "Freiberg" &
          state_clean == "SN" ~ "Freiberg, Sachsen",
        location_for_geocode == "Freiberg" &
          state_clean == "BW" ~ "Freiberg am Neckar",

        # Frankfurt: two major cities
        location_for_geocode == "Frankfurt" &
          state_clean == "HE" ~ "Frankfurt am Main",
        location_for_geocode == "Frankfurt" &
          state_clean == "BB" ~ "Frankfurt (Oder)",
        location_for_geocode == "Frankfurt/Oder" ~ "Frankfurt (Oder)",

        # Neustadt: multiple cities with this name
        location_for_geocode == "Neustadt" &
          state_clean == "RP" ~ "Neustadt an der Weinstraße",
        location_for_geocode == "Neustadt" &
          state_clean == "SN" ~ "Neustadt in Sachsen",
        # Frankenthal
        location_for_geocode == "Frankenthal" &
          state_clean == "RP" ~ "Frankenthal (Pfalz)",
        # Schwerin
        location_for_geocode == "Schwerin" &
          state_clean == "MV" ~ "Schwerin, Mecklenburg",
        # Weimar
        location_for_geocode == "Weimar" &
          state_clean == "TH" ~ "Weimar, Thüringen",
        # Wangen im Allgäu
        location_for_geocode == "Wangen" &
          state_clean == "BY" ~ "Wangen im Allgäu",
        # Langwedel
        location_for_geocode == "Langwedel" &
          state_clean == "NI" ~ "Langwedel, Kreis Verden, Aller",
        # Eisenach
        location_for_geocode == "Eisenach" &
          state_clean == "TH" ~ "Eisenach, Thüringen",
        # Grünau
        location_for_geocode == "Grünau" &
          state_clean == "TH" ~ "Leutenberg, Thüringen",
        # Schönberg
        location_for_geocode == "Schönberg" &
          state_clean == "MV" ~ "Schönberg, Mecklenburg",
        # Ronneburg
        location_for_geocode == "Ronneburg" &
          state_clean == "TH" ~ "Ronneburg, Thüringen",
        # Reichenbach
        location_for_geocode == "Reichenbach" &
          state_clean == "SN" ~ "Reichenbach/Oberlausitz",
        # Landsberg
        location_for_geocode == "Landsberg" &
          state_clean == "BY" ~ "Landsberg am Lech",
        # Weiden
        location_for_geocode == "Weiden" &
          state_clean == "BY" ~ "Weiden in der Opferpfalz",
        # Wittenberg
        location_for_geocode == "Wittenberg" &
          state_clean == "BB" ~ "Lutherstadt Wittenberg",
        location_for_geocode == "Wittenberg" &
          state_clean == "ST" ~ "Lutherstadt Wittenberg",
        # Friedland
        location_for_geocode == "Friedland" &
          state_clean == "NI" ~ "Friedland, Kreis Göttingen",
        # Buchholz
        location_for_geocode == "Buchholz" &
          state_clean == "NI" ~ "Buchholz (Aller)",
        # Roden
        location_for_geocode == "Roden" &
          state_clean == "BY" ~ "Roden, Unterfranken",
        # Landau
        location_for_geocode == "Landau" &
          state_clean == "RP" ~ "Landau in der Pfalz",
        # Allendorf
        location_for_geocode == "Allendorf" &
          state_clean == "HE" ~ "Allendorf (Lumda)",
        location_for_geocode == "Allendorf" &
          state_clean == "TH" ~ "Allendorf (Lumda)",
        # Fürstenwalde
        location_for_geocode == "Fürstenwalde" &
          state_clean == "BB" ~ "Fürstenwalde/Spree",
        # Lichtenfels
        location_for_geocode == "Lichtenfels" &
          state_clean == "BY" ~ "Lichtenfels, Bayern",
        # Eisenberg
        location_for_geocode == "Eisenberg" &
          state_clean == "TH" ~ "Eisenberg, Thüringen",
        # Oberhausen
        location_for_geocode == "Oberhausen" &
          state_clean == "NW" ~ "Oberhausen, Rheinland",
        # Mühlhausen
        location_for_geocode == "Mühlhausen" &
          state_clean == "TH" ~ "Mühlhausen/Thüringen",
        # Hagen
        location_for_geocode == "Hagen" &
          state_clean == "NW" ~ "Hagen, Westfalen",
        # Bergheim
        location_for_geocode == "Bergheim" &
          state_clean == "NW" ~ "Bergheim, Erft",
        # Birkenfeld
        location_for_geocode == "Birkenfeld" &
          state_clean == "RP" ~ "Birkenfeld, Nahe",
        # Sulzbach
        location_for_geocode == "Sulzbach" &
          state_clean == "SL" ~ "Sulzbach, Saar",
        # Klingenberg
        location_for_geocode == "Klingenberg" &
          state_clean == "SN" ~ "Klingenberg, Sachsen",
        # Schmölln
        location_for_geocode == "Schmölln" &
          state_clean == "TH" ~ "Schmölln, Thüringen",
        # Böhlen
        location_for_geocode == "Böhlen" &
          state_clean == "TH" ~ "Böhlen bei Leipzig",
        # Hermsdorf
        location_for_geocode == "Hermsdorf" &
          state_clean == "TH" ~ "Hermsdorf, Thüringen",
        location_for_geocode == "Hermsdorf" &
          state_clean == "SN" ~ "Hermsdorf/Erzgebirge",
        # Kirchheim
        location_for_geocode == "Kirchheim" &
          state_clean == "TH" ~ "Amt Wachsenburg",
        # Neunkirchen
        location_for_geocode == "Neunkirchen" &
          state_clean == "SL" ~ "Neunkirchen, Saar",
        # Jonsdorf
        location_for_geocode == "Jonsdorf" &
          state_clean == "SN" ~ "Kurort Jonsdorf",
        # Bingen
        location_for_geocode == "Bingen" &
          state_clean == "RP" ~ "Bingen am Rhein",
        # Halle
        location_for_geocode == "Halle" &
          state_clean == "ST" ~ "Halle (Saale)",
        # Rügen
        location_for_geocode == "Rügen" &
          state_clean == "MV" ~ "Bergen auf Rügen",
        # Leubsdorf
        location_for_geocode == "Leubsdorf" &
          state_clean == "SN" ~ "Leubsdorf, Sachsen",
        # Pariser Platz
        location_for_geocode == "Pariser Platz" &
          state_clean == "BR" ~ "Berlin",
        # Bayerischer Wald
        location_for_geocode == "Bayerischer Wald" ~ NA,
        # Add more ambiguous cases as discovered
        TRUE ~ location_for_geocode
      )
    )
}

load_geocoded_protest_events <- function() {
  geocoded_protest_events <-
    readr::read_delim(
      here::here(
        "data",
        "output",
        "combined_protests_geocoded_2026-01-29.csv"
      ),
      delim = ";"
    )
}

assign_protest_events <- function(
  geocoded_protest_events,
  map_counties
) {
  protest_events_sf <- geocoded_protest_events |>
    dplyr::filter(!is.na(gc_xwert), !is.na(gc_ywert)) |>
    sf::st_as_sf(coords = c("gc_xwert", "gc_ywert"), crs = 4326) |>
    sf::st_transform(sf::st_crs(map_counties))

  assigned_protest_events <- sf::st_join(
    protest_events_sf,
    map_counties |> dplyr::select(AGS, GEN, BEZ, SN_L),
    join = sf::st_intersects
  )
}

add_assigned_protest_events <- function(
  combined_protests_cleaned,
  assigned_protest_events
) {
  # Extract coordinates from geometry and drop geometry
  assigned_df <- assigned_protest_events |>
    dplyr::mutate(
      gc_xwert = sf::st_coordinates(geometry)[, 1],
      gc_ywert = sf::st_coordinates(geometry)[, 2]
    ) |>
    sf::st_drop_geometry() |>
    dplyr::select(
      location_for_geocode,
      GEN,
      AGS,
      gc_bundesland,
      gc_xwert,
      gc_ywert
    )

  # Join with cleaned protests
  combined_protests_cleaned |>
    dplyr::left_join(assigned_df, by = "location_for_geocode")
}

check_multiple_protest_locations <- function(
  combined_assigned_events,
  map_counties
) {
  multiple_protest_locations_geocoded <- readr::read_delim(
    here::here("data", "output", "multiple_protest_locations_geocoded.csv"),
    delim = ";"
  )

  multiple_locations_separated <- combined_assigned_events |>
    dplyr::mutate(
      multi_location = if_else(
        stringr::str_detect(location_original, " / "),
        FALSE,
        multi_location
      )
    ) |>
    dplyr::filter(multi_location == TRUE) |>
    dplyr::distinct(
      date,
      location_clean,
      location_original,
      state_original,
      source,
      participants,
      organizer,
      motto,
      classification
    ) |>
    # WICHTIG: Teilnehmerzahl durch Anzahl Orte teilen (Option B)
    dplyr::mutate(
      n_locations = stringr::str_count(location_clean, ",") + 1,
      participants_per_location = participants / n_locations
    ) |>
    tidyr::separate_rows(location_clean, sep = ",\\s*") |>
    dplyr::mutate(location_clean = stringr::str_trim(location_clean)) |>
    dplyr::left_join(
      multiple_protest_locations_geocoded,
      by = "location_clean",
      relationship = "many-to-many"
    ) |>
    dplyr::filter(!is.na(gc_xwert), !is.na(gc_ywert)) |>
    sf::st_as_sf(
      coords = c("gc_xwert", "gc_ywert"),
      crs = 4326,
      remove = FALSE
    ) |>
    sf::st_transform(sf::st_crs(map_counties)) |>
    dplyr::distinct()

  multiple_protest_locations <- sf::st_join(
    multiple_locations_separated,
    map_counties |> dplyr::select(AGS, GEN, gc_bundesland = SN_L),
    join = sf::st_intersects
  ) |>
    sf::st_drop_geometry() |>
    # Verwende die aufgeteilte Teilnehmerzahl
    dplyr::mutate(participants = participants_per_location) |>
    dplyr::select(-participants_per_location, -n_locations)

  return(multiple_protest_locations)
}

resolve_duplicate_events <- function(combined_assigned_events) {
  combined_assigned_events_deduped <- combined_assigned_events |>
    distinct(date, location_for_geocode, source, .keep_all = TRUE)

  potential_duplicates <- combined_assigned_events_deduped |>
    dplyr::group_by(date, location_for_geocode) |>
    dplyr::mutate(
      n_same_date_location = n(),
      is_potential_duplicate = n_same_date_location > 1
    ) |>
    dplyr::ungroup()

  deduplicated_events <- potential_duplicates |>
    dplyr::group_by(date, location_for_geocode) |>
    dplyr::summarise(
      participants_min = min(participants, na.rm = TRUE),
      participants_max = max(participants, na.rm = TRUE),
      participants = if_else(
        all(is.na(participants)),
        NA_real_,
        participants_max
      ),
      participant_range = case_when(
        all(is.na(participants)) ~ NA_character_,
        participants_min == participants_max ~ as.character(participants_max),
        TRUE ~ paste0(participants_min, "-", participants_max)
      ),
      n_sources = n_distinct(source, na.rm = TRUE),
      sources = combine_unique(source),
      organizer = combine_unique(organizer),
      motto = combine_unique(motto),
      classification = combine_unique(classification),
      location_original = first(location_original),
      state_original = first(state_original),
      gc_bundesland = first(gc_bundesland),
      GEN = first(GEN),
      AGS = first(AGS),
      gc_xwert = first(gc_xwert),
      gc_ywert = first(gc_ywert),
      .groups = "drop"
    ) |>
    dplyr::mutate(
      participants_min = if_else(
        is.infinite(participants_min),
        NA_real_,
        participants_min
      ),
      participants_max = if_else(
        is.infinite(participants_max),
        NA_real_,
        participants_max
      )
    )

  deduplicated_events
}

create_final_protest_events <- function(
  deduplicated_events,
  multiple_protest_locations,
  combined_assigned_events
) {
  multi_location_keys <- multiple_protest_locations |>
    dplyr::distinct(date, location_clean) |>
    dplyr::mutate(is_multi = TRUE)

  single_location_events <- deduplicated_events |>
    dplyr::left_join(
      multi_location_keys,
      by = c("date", "location_for_geocode" = "location_clean")
    ) |>
    dplyr::filter(is.na(is_multi)) |>
    dplyr::select(-is_multi) |>
    dplyr::mutate(event_type = "single_location")

  multi_location_events <- multiple_protest_locations |>
    dplyr::select(
      date,
      location_original,
      state_original,
      location_for_geocode = location_clean,
      participants,
      sources = source,
      organizer,
      motto,
      classification,
      gc_bundesland = gc_bundesland.x,
      GEN,
      AGS,
      gc_xwert, # Add this
      gc_ywert
    ) |>
    dplyr::mutate(
      n_sources = 1,
      participant_range = as.character(participants),
      event_type = "multi_location"
    )

  final_protest_events <- dplyr::bind_rows(
    single_location_events,
    multi_location_events
  ) |>
    dplyr::mutate(
      has_date = !is.na(date),
      month = as.numeric(stringr::str_sub(date, 6, 7)),
      year = as.numeric(stringr::str_sub(date, 1, 4)),
      date_precision = case_when(
        !is.na(date) ~ "exact", # Full date
        !is.na(year) & !is.na(month) ~ "month",
        !is.na(year) ~ "year_only",
        TRUE ~ "missing"
      ),
      # Convert state names to abbreviations
      state_clean = case_match(
        gc_bundesland,
        "Baden-Württemberg" ~ "BW",
        "Bayern" ~ "BY",
        "Berlin" ~ "BE",
        "Brandenburg" ~ "BB",
        "Bremen" ~ "HB",
        "Hamburg" ~ "HH",
        "Hessen" ~ "HE",
        "Mecklenburg-Vorpommern" ~ "MV",
        "Niedersachsen" ~ "NI",
        "Nordrhein-Westfalen" ~ "NW",
        "Rheinland-Pfalz" ~ "RP",
        "Saarland" ~ "SL",
        "Freistaat Sachsen" ~ "SN",
        "Freistaat Sachsen" ~ "SN",
        "Sachsen-Anhalt" ~ "ST",
        "Schleswig-Holstein" ~ "SH",
        "Thüringen" ~ "TH"
      ),
      # Now comparison makes sense
      state_was_cleaned = if_else(
        state_original != state_clean,
        TRUE,
        FALSE
      )
    ) |>
    dplyr::distinct() |>
    dplyr::rename(county_code = AGS, county_name = GEN) |>
    dplyr::arrange(date, location_for_geocode) |>
    dplyr::mutate(
      event_id = paste0("protest_", sprintf("%05d", row_number())),
      participants_divided = if_else(
        event_type == "multi_location" & !is.na(participants),
        TRUE,
        FALSE
      ),
      has_coordinates = !is.na(gc_xwert) & !is.na(gc_ywert),
      has_participant_data = !is.na(participants),
      location_was_corrected = location_original != location_for_geocode
    ) |>
    dplyr::select(
      # Identifiers
      event_id,
      event_type,
      # Temporal
      date,
      year,
      month,
      date_precision,
      # Location (original)
      location_original,
      state_original,
      # Location (cleaned/corrected)
      location_clean = location_for_geocode,
      location_was_corrected,
      state_clean,
      state_was_cleaned,
      # Participant statistics
      participants,
      participants_min,
      participants_max,
      participant_range,
      participants_divided,
      # Geocoding
      longitude = gc_xwert,
      latitude = gc_ywert,
      # County assignment
      county_code,
      county_name,
      # Quality flacs
      has_coordinates,
      has_participant_data,
      # Original variables
      organizer,
      classification,
      motto,
      # Sources
      n_sources,
      sources
    ) |>
    dplyr::mutate(
      participants_min = if_else(
        is.na(participants_min) & !is.na(participants),
        participants,
        participants_min
      ),
      participants_max = if_else(
        is.na(participants_max) & !is.na(participants),
        participants,
        participants_max
      ),
      participant_range = if_else(
        is.na(participant_range) & !is.na(participants),
        as.character(participants),
        participant_range
      )
    )

  return(final_protest_events)
}

aggregate_protest_events_by_county_year <- function(final_protest_events) {
  aggregated_protest_events_by_county_year <- final_protest_events |>
    # Exclude events without exact dates
    dplyr::filter(date_precision == "exact") |>

    # Exclude events without valid coordinates
    dplyr::filter(has_coordinates == TRUE) |>

    # Exclude events without county assignment
    dplyr::filter(!is.na(county_code)) |>

    # Now aggregate
    dplyr::group_by(county_code, year) |>
    dplyr::summarize(
      # Event counts
      n_protests = n(),
      n_single_location = sum(event_type == "single_location"),
      n_multi_location = sum(event_type == "multi_location"),

      # Participant statistics
      n_with_participant_data = sum(has_participant_data),
      pct_with_participant_data = mean(has_participant_data) * 100,
      participants_total = sum(participants, na.rm = TRUE),
      participants_mean = mean(participants, na.rm = TRUE),
      participants_median = median(participants, na.rm = TRUE),
      participants_min = min(participants, na.rm = TRUE),
      participants_max = max(participants, na.rm = TRUE),

      # Participant statistics (excluding divided counts)
      participants_total_undivided = sum(
        participants[!participants_divided],
        na.rm = TRUE
      ),
      participants_mean_undivided = mean(
        participants[!participants_divided],
        na.rm = TRUE
      ),

      # Data quality indicators
      pct_location_corrected = mean(location_was_corrected, na.rm = TRUE) * 100,
      pct_state_corrected = mean(state_was_cleaned) * 100,
      n_data_sources = n_distinct(sources),

      .groups = "drop"
    ) |>

    # Handle edge cases in aggregated statistics
    dplyr::mutate(
      participants_total = if_else(
        n_with_participant_data == 0,
        NA_real_,
        participants_total
      ),
      participants_mean = if_else(
        is.nan(participants_mean),
        NA_real_,
        participants_mean
      ),
      participants_median = if_else(
        is.nan(participants_median),
        NA_real_,
        participants_median
      ),
      ,
      participants_min = if_else(
        is.infinite(participants_min) | n_with_participant_data == 0,
        NA_real_,
        participants_min
      ),
      participants_max = if_else(
        is.infinite(participants_max) | n_with_participant_data == 0,
        NA_real_,
        participants_max
      ),
      participants_total_undivided = if_else(
        participants_total_undivided == 0,
        NA_real_,
        participants_total_undivided
      )
    )
}
