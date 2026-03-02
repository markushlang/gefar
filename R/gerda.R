add_election_data <- function() {
  gerda <- gerda::load_gerda_web("federal_cty_harm")
  election_data <-
    gerda |>
    dplyr::select(
      gebiet_id = county_code,
      jahr = election_year,
      valid_votes,
      afd_share = afd, # Alternative für Deutschland
      bf_b_share = bf_b, # Bund Freier Bürger
      ddd_share = ddd, # Bund der Deutschen Demokraten
      dg_share = dg, # DG (Deutsche Gemeinschaft)
      die_rechte_share = die_rechte, # Die Rechte
      dns_share = dns, # DNS (Dachverband der Nationalen Sammlung)
      drp_share = drp, # DRP (Deutsche Reichspartei)
      dsu_share = dsu, # DSU (Deutsche Soziale Union)
      dvu_share = dvu, # DVU (Deutsche Volksunion)
      # FAP (Freiheitliche Deutsche Arbeiterpartei) -> nicht gefunden
      npd_share = npd, # NPD (Nationaldemokratische Partei Deutschlands)
      rep_share = rep, # REP (Die Republikaner)
      iii_weg_share = iii_weg # III. Weg
    ) |>
    dplyr::mutate(
      afd_votes = round(afd_share * valid_votes, 0),
      bf_b_votes = round(bf_b_share * valid_votes, 0),
      ddd_votes = round(ddd_share * valid_votes, 0),
      dg_votes = round(dg_share * valid_votes, 0),
      die_rechte_votes = round(die_rechte_share * valid_votes, 0),
      dns_votes = round(dns_share * valid_votes, 0),
      drp_votes = round(drp_share * valid_votes, 0),
      dsu_votes = round(dsu_share * valid_votes, 0),
      dvu_votes = round(dvu_share * valid_votes, 0),
      # FAP (Freiheitliche Deutsche Arbeiterpartei) -> nicht gefunden
      npd_votes = round(npd_share * valid_votes, 0),
      rep_votes = round(rep_share * valid_votes, 0),
      iii_weg_votes = round(iii_weg_share * valid_votes, 0)
    ) |>
    dplyr::mutate(
      far_right_share = rowSums(
        across(c(afd_share:iii_weg_share)),
        na.rm = TRUE
      ),
      far_right_share_without_afd = rowSums(
        across(c(bf_b_share:iii_weg_share)),
        na.rm = TRUE
      ),
      far_right_votes = rowSums(
        across(c(afd_votes:iii_weg_votes)),
        na.rm = TRUE
      ),
      far_right_votes_without_afd = rowSums(
        across(c(bf_b_votes:iii_weg_votes)),
        na.rm = TRUE
      )
    ) |>
    dplyr::select(-valid_votes)
}
