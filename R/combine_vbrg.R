# R/combine_vbrg.R
#
# Combines violence event records from all nine contributing counseling centers
# into a single data frame with standardized county names.
#
# The VBRG umbrella organization reports data for Berlin and Hamburg directly
# because these city-states have no separate regional counseling center within
# the VBRG network. Their records are extracted here and treated equivalently
# to records from the other eight regional organizations.
#
# County name corrections at the bottom fix transcription errors discovered
# during manual review of unmatched county names after geocoding.

combine_vbrg <- function(
  ezra,
  lobbi,
  mobile_opferberatung,
  opferberatung_rheinland,
  opferperspektive,
  raa_sachsen,
  vbrg,
  zebra
) {
  # Extract Berlin and Hamburg slices from the VBRG umbrella dataset
  berlin <- vbrg |>
    dplyr::filter(
      state == "Berlin"
    ) |>
    dplyr::rename(
      county = state
    ) |>
    dplyr::mutate(
      county = "Berlin, Stadt"
    )

  hamburg <- vbrg |>
    dplyr::filter(
      state == "Hamburg"
    ) |>
    dplyr::rename(
      county = state
    ) |>
    dplyr::mutate(
      county = "Hamburg, Freie und Hansestadt"
    )

  vbrg <-
    # Bind all nine sources into one data frame
    rbind(
      ezra,
      lobbi,
      mobile_opferberatung,
      opferberatung_rheinland,
      opferperspektive,
      raa_sachsen,
      zebra,
      berlin,
      hamburg
    ) |>
    # Fix known transcription errors in county names found during geocoding
    dplyr::mutate(
      county = if_else(
        county == "Schmalkalden-Meinigen",
        "Schmalkalden-Meiningen",
        county
      ),
      county = if_else(
        county == "Mühlheim an der Ruhr, Stadt",
        "Mülheim an der Ruhr, Stadt",
        county
      ),
      county = if_else(
        county == "Rhein.-Bergischer Kreis",
        "Rheinisch-Bergischer Kreis",
        county
      ),
      county = if_else(county == "Dortmund,Stadt", "Dortmund, Stadt", county)
    ) |>
    # Normalize whitespace: remove control characters introduced by PDF
    # copy-paste (non-breaking spaces, tabs, line breaks)
    dplyr::mutate(
      county = county |>
        str_remove_all("\\r|\\n|\\t") |>
        str_replace_all("\\s+", " ") |>
        str_replace_all("\u00A0", " ") |>
        str_trim() |>
        str_squish()
    )
}
