add_official_far_right_violence <- function() {
  laender <- c(
    "Baden-Württemberg",
    "Bayern",
    "Berlin",
    "Brandenburg",
    "Bremen",
    "Hamburg",
    "Hessen",
    "Mecklenburg-Vorpommern",
    "Niedersachsen",
    "Nordrhein-Westfalen",
    "Rheinland-Pfalz",
    "Saarland",
    "Sachsen-Anhalt",
    "Sachsen",
    "Schleswig-Holstein",
    "Thüringen"
  )

  rechtsextremistische_gewalttaten2024 <-
    tibble(
      land = laender,
      jahr = 2024,
      rechtsextremistische_gewalttaten = c(
        # "Baden-Württemberg",
        54,
        # "Bayern",
        39,
        # "Berlin",
        88,
        # "Brandenburg",
        112,
        # "Bremen",
        18,
        # "Hamburg",
        116,
        # "Hessen",
        52,
        # "Mecklenburg-Vorpommern",
        113,
        # "Niedersachsen",
        82,
        # "Nordrhein-Westfalen",
        154,
        # "Rheinland-Pfalz",
        53,
        # "Saarland",
        17,
        # "Sachsen-Anhalt",
        99,
        # "Sachsen",
        109,
        # "Schleswig-Holstein",
        65,
        # "Thüringen"
        110
      )
    )

  rechtsextremistische_gewalttaten2023 <-
    tibble(
      land = laender,
      jahr = 2023,
      rechtsextremistische_gewalttaten = c(
        # "Baden-Württemberg",
        50,
        # "Bayern",
        52,
        # "Berlin",
        121,
        # "Brandenburg",
        117,
        # "Bremen",
        8,
        # "Hamburg",
        55,
        # "Hessen",
        48,
        # "Mecklenburg-Vorpommern",
        79,
        # "Niedersachsen",
        55,
        # "Nordrhein-Westfalen",
        116,
        # "Rheinland-Pfalz",
        68,
        # "Saarland",
        18,
        # "Sachsen-Anhalt",
        121,
        # "Sachsen",
        69,
        # "Schleswig-Holstein",
        81,
        # "Thüringen"
        90
      )
    )

  rechtsextremistische_gewalttaten2022 <-
    tibble(
      land = laender,
      jahr = 2022,
      rechtsextremistische_gewalttaten = c(
        # "Baden-Württemberg",
        34,
        # "Bayern",
        23,
        # "Berlin",
        136,
        # "Brandenburg",
        90,
        # "Bremen",
        13,
        # "Hamburg",
        56,
        # "Hessen",
        50,
        # "Mecklenburg-Vorpommern",
        81,
        # "Niedersachsen",
        54,
        # "Nordrhein-Westfalen",
        117,
        # "Rheinland-Pfalz",
        47,
        # "Saarland",
        18,
        # "Sachsen-Anhalt",
        104,
        # "Sachsen",
        58,
        # "Schleswig-Holstein",
        46,
        # "Thüringen"
        89
      )
    )

  rechtsextremistische_gewalttaten2021 <-
    tibble(
      land = laender,
      jahr = 2021,
      rechtsextremistische_gewalttaten = c(
        # "Baden-Württemberg",
        28,
        # "Bayern",
        53,
        # "Berlin",
        151,
        # "Brandenburg",
        107,
        # "Bremen",
        1,
        # "Hamburg",
        30,
        # "Hessen",
        42,
        # "Mecklenburg-Vorpommern",
        49,
        # "Niedersachsen",
        59,
        # "Nordrhein-Westfalen",
        120,
        # "Rheinland-Pfalz",
        37,
        # "Saarland",
        11,
        # "Sachsen-Anhalt",
        80,
        # "Sachsen",
        81,
        # "Schleswig-Holstein",
        41,
        # "Thüringen"
        55
      )
    )

  rechtsextremistische_gewalttaten2020 <-
    tibble(
      land = laender,
      jahr = 2020,
      rechtsextremistische_gewalttaten = c(
        # "Baden-Württemberg",
        35,
        # "Bayern",
        81,
        # "Berlin",
        168,
        # "Brandenburg",
        69,
        # "Bremen",
        11,
        # "Hamburg",
        34,
        # "Hessen",
        42,
        # "Mecklenburg-Vorpommern",
        53,
        # "Niedersachsen",
        55,
        # "Nordrhein-Westfalen",
        145,
        # "Rheinland-Pfalz",
        54,
        # "Saarland",
        13,
        # "Sachsen-Anhalt",
        83,
        # "Sachsen",
        73,
        # "Schleswig-Holstein",
        45,
        # "Thüringen"
        62
      )
    )

  rechtsextremistische_gewalttaten2019 <-
    tibble(
      land = laender,
      jahr = 2019,
      rechtsextremistische_gewalttaten = c(
        # "Baden-Württemberg",
        39,
        # "Bayern",
        61,
        # "Berlin",
        150,
        # "Brandenburg",
        90,
        # "Bremen",
        3,
        # "Hamburg",
        25,
        # "Hessen",
        31,
        # "Mecklenburg-Vorpommern",
        49,
        # "Niedersachsen",
        48,
        # "Nordrhein-Westfalen",
        158,
        # "Rheinland-Pfalz",
        34,
        # "Saarland",
        11,
        # "Sachsen-Anhalt",
        71,
        # "Sachsen",
        66,
        # "Schleswig-Holstein",
        40,
        # "Thüringen"
        49
      )
    )

  rechtsextremistische_gewalttaten2018 <-
    tibble(
      land = laender,
      jahr = 2018,
      rechtsextremistische_gewalttaten = c(
        # "Baden-Württemberg",
        48,
        # "Bayern",
        63,
        # "Berlin",
        121,
        # "Brandenburg",
        119,
        # "Bremen",
        2,
        # "Hamburg",
        11,
        # "Hessen",
        25,
        # "Mecklenburg-Vorpommern",
        43,
        # "Niedersachsen",
        47,
        # "Nordrhein-Westfalen",
        216,
        # "Rheinland-Pfalz",
        51,
        # "Saarland",
        18,
        # "Sachsen-Anhalt",
        91,
        # "Sachsen",
        138,
        # "Schleswig-Holstein",
        29,
        # "Thüringen"
        66
      )
    )

  rechtsextremistische_gewalttaten2017 <-
    tibble(
      land = laender,
      jahr = 2017,
      rechtsextremistische_gewalttaten = c(
        # "Baden-Württemberg",
        39,
        # "Bayern",
        68,
        # "Berlin",
        100,
        # "Brandenburg",
        121,
        # "Bremen",
        4,
        # "Hamburg",
        15,
        # "Hessen",
        16,
        # "Mecklenburg-Vorpommern",
        84,
        # "Niedersachsen",
        42,
        # "Nordrhein-Westfalen",
        206,
        # "Rheinland-Pfalz",
        30,
        # "Saarland",
        15,
        # "Sachsen-Anhalt",
        101,
        # "Sachsen",
        95,
        # "Schleswig-Holstein",
        47,
        # "Thüringen"
        71
      )
    )

  rechtsextremistische_gewalttaten2016 <-
    tibble(
      land = laender,
      jahr = 2016,
      rechtsextremistische_gewalttaten = c(
        # "Baden-Württemberg",
        44,
        # "Bayern",
        113,
        # "Berlin",
        150,
        # "Brandenburg",
        165,
        # "Bremen",
        12,
        # "Hamburg",
        28,
        # "Hessen",
        23,
        # "Mecklenburg-Vorpommern",
        79,
        # "Niedersachsen",
        101,
        # "Nordrhein-Westfalen",
        381,
        # "Rheinland-Pfalz",
        50,
        # "Saarland",
        8,
        # "Sachsen-Anhalt",
        129,
        # "Sachsen",
        145,
        # "Schleswig-Holstein",
        66,
        # "Thüringen"
        106
      )
    )

  rechtsextremistische_gewalttaten2015 <-
    tibble(
      land = laender,
      jahr = 2015,
      rechtsextremistische_gewalttaten = c(
        # "Baden-Württemberg",
        71,
        # "Bayern",
        91,
        # "Berlin",
        132,
        # "Brandenburg",
        128,
        # "Bremen",
        5,
        # "Hamburg",
        25,
        # "Hessen",
        20,
        # "Mecklenburg-Vorpommern",
        94,
        # "Niedersachsen",
        89,
        # "Nordrhein-Westfalen",
        288,
        # "Rheinland-Pfalz",
        45,
        # "Saarland",
        13,
        # "Sachsen-Anhalt",
        95,
        # "Sachsen",
        201,
        # "Schleswig-Holstein",
        38,
        # "Thüringen"
        73
      )
    )

  official_far_right_violence <-
    rbind(
      rechtsextremistische_gewalttaten2024,
      rechtsextremistische_gewalttaten2023,
      rechtsextremistische_gewalttaten2022,
      rechtsextremistische_gewalttaten2021,
      rechtsextremistische_gewalttaten2020,
      rechtsextremistische_gewalttaten2019,
      rechtsextremistische_gewalttaten2018,
      rechtsextremistische_gewalttaten2017,
      rechtsextremistische_gewalttaten2016,
      rechtsextremistische_gewalttaten2015
    ) |>
    dplyr::mutate(
      state = case_match(
        land,
        "Schleswig-Holstein" ~ "01",
        "Hamburg" ~ "02",
        "Niedersachsen" ~ "03",
        "Bremen" ~ "04",
        "Nordrhein-Westfalen" ~ "05",
        "Hessen" ~ "06",
        "Rheinland-Pfalz" ~ "07",
        "Baden-Württemberg" ~ "08",
        "Bayern" ~ "09",
        "Saarland" ~ "10",
        "Berlin" ~ "11",
        "Brandenburg" ~ "12",
        "Mecklenburg-Vorpommern" ~ "13",
        "Sachsen" ~ "14",
        "Sachsen-Anhalt" ~ "15",
        "Thüringen" ~ "16",
        .default = land
      )
    ) |>
    dplyr::select(
      state_code = state,
      year = jahr,
      official_far_right_violence = rechtsextremistische_gewalttaten
    )
}
