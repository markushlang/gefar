load_mobile_opferberatung <- function(){
  jahr2024 <- tibble::tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 10L,
    "Anhalt Bitterfeld", 19L,
    "Börde", 8L,
    "Burgenlandkreis", 7L,
    "Harz", 12L,
    "Jerichower Land", 5L,
    "Mansfeld-Südharz", 7L,
    "Saalekreis", 18L,
    "Salzlandkreis", 14L,
    "Stendal", 10L,
    "Wittenberg", 3L,
    "Dessau-Roßlau", 10L,
    "Halle", 83L,
    "Magdeburg", 75L
  ) |> 
    dplyr::mutate(
      year = 2024,
      organization = "Mobile Opferberatung",
      report_title = "Rechte, rassistische, queerfeindliche und antisemitische Gewalt in Sachsen-Anhalt 2024",
      year_published = 2025,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2023 <- tibble::tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 6L,
    "Anhalt Bitterfeld", 12L,
    "Börde", 3L,
    "Burgenlandkreis", 11L,
    "Harz", 19L,
    "Jerichower Land", 6L,
    "Mansfeld-Südharz", 11L,
    "Saalekreis", 16L,
    "Salzlandkreis", 6L,
    "Stendal", 5L,
    "Wittenberg", 6L,
    "Dessau-Roßlau", 11L,
    "Halle", 67L,
    "Magdeburg", 60L
  ) |>
    dplyr::mutate(
      year = 2023,
      organization = "Mobile Opferberatung",
      report_title = "Rechte, rassistische und antisemitische Gewalt in Sachsen-Anhalt 2023",
      year_published = 2024,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2022 <- tibble::tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 6L,
    "Anhalt Bitterfeld", 11L,
    "Börde", 3L,
    "Burgenlandkreis", 10L,
    "Harz", 17L,
    "Jerichower Land", 8L,
    "Mansfeld-Südharz", 5L,
    "Saalekreis", 9L,
    "Salzlandkreis", 2L,
    "Stendal", 3L,
    "Wittenberg", 5L,
    "Dessau-Roßlau", 7L,
    "Halle", 49L,
    "Magdeburg", 32L
  ) |>
    dplyr::mutate(
      year = 2022,
      organization = "Mobile Opferberatung",
      report_title = "Rechte Gewalt in Sachsen-Anhalt 2022",
      year_published = 2023,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2021 <- tibble::tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 9L,
    "Anhalt Bitterfeld", 8L,
    "Börde", 6L,
    "Burgenlandkreis", 7L,
    "Harz", 9L,
    "Jerichower Land", 2L,
    "Mansfeld-Südharz", 5L,
    "Saalekreis", 10L,
    "Salzlandkreis", 8L,
    "Stendal", 13L,
    "Wittenberg", 5L,
    "Dessau-Roßlau", 10L,
    "Halle", 41L,
    "Magdeburg", 32L
  ) |>
    dplyr::mutate(
      year = 2021,
      organization = "Mobile Opferberatung",
      report_title = "Rechte Gewalt in Sachsen-Anhalt 2021",
      year_published = 2022,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2020 <- tibble::tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 6L,
    "Anhalt Bitterfeld", 11L,
    "Börde", 11L,
    "Burgenlandkreis", 4L,
    "Harz", 10L,
    "Jerichower Land", 4L,
    "Mansfeld-Südharz", 4L,
    "Saalekreis", 11L,
    "Salzlandkreis", 1L,
    "Stendal", 5L,
    "Wittenberg", 5L,
    "Dessau-Roßlau", 6L,
    "Halle", 46L,
    "Magdeburg", 42L
  ) |>
    dplyr::mutate(
      year = 2020,
      organization = "Mobile Opferberatung",
      report_title = "Rechte Gewalt in Sachsen-Anhalt 2020",
      year_published = 2021,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2019 <- tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 11,
    "Anhalt Bitterfeld", 6,
    "Börde", 11,
    "Burgenlandkreis", 6,
    "Harz", 3,
    "Jerichower Land", 4,
    "Mansfeld-Südharz", 6,
    "Saalekreis", 7,
    "Salzlandkreis", 5,
    "Stendal", 3,
    "Wittenberg", 14,
    "Dessau-Roßlau", 3,
    "Halle", 51,
    "Magdeburg", 29
  ) |>
    dplyr::mutate(
      year = 2019,
      organization = "Mobile Opferberatung",
      report_title = "Rechte Gewalt in Sachsen-Anhalt 2019",
      year_published = 2020,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2018 <- tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 25,
    "Anhalt Bitterfeld", 10,
    "Börde", 9,
    "Burgenlandkreis", 11,
    "Harz", 8,
    "Jerichower Land", 7,
    "Mansfeld-Südharz", 1,
    "Saalekreis", 6,
    "Salzlandkreis", 8,
    "Stendal", 2,
    "Wittenberg", 6,
    "Dessau-Roßlau", 6,
    "Halle", 43,
    "Magdeburg", 35
  ) |>
    dplyr::mutate(
      year = 2018,
      organization = "Mobile Opferberatung",
      report_title = "Rechte Gewalt in Sachsen-Anhalt 2018",
      year_published = 2019,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2017 <- tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 15,
    "Anhalt Bitterfeld", 15,
    "Börde", 10,
    "Burgenlandkreis", 14,
    "Harz", 8,
    "Jerichower Land", 9,
    "Mansfeld-Südharz", 4,
    "Saalekreis", 6,
    "Salzlandkreis", 7,
    "Stendal", 8,
    "Wittenberg", 12,
    "Dessau-Roßlau", 4,
    "Halle", 47,
    "Magdeburg", 39
  ) |>
    dplyr::mutate(
      year = 2017,
      organization = "Mobile Opferberatung",
      report_title = "Rechte Gewalt in Sachsen-Anhalt 2017",
      year_published = 2018,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2016 <- tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 18,
    "Anhalt Bitterfeld", 18,
    "Börde", 24,
    "Burgenlandkreis", 18,
    "Harz", 2,
    "Jerichower Land", 41,
    "Mansfeld-Südharz", 8,
    "Saalekreis", 21,
    "Salzlandkreis", 8,
    "Stendal", 14,
    "Wittenberg", 10,
    "Dessau-Roßlau", 19,
    "Halle", 50,
    "Magdeburg", 39
  ) |>
    dplyr::mutate(
      year = 2016,
      organization = "Mobile Opferberatung",
      report_title = "Rechte Gewalt in Sachsen-Anhalt 2016",
      year_published = 2017,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2015 <- tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 8,
    "Anhalt Bitterfeld", 22,
    "Börde", 19,
    "Burgenlandkreis", 13,
    "Harz", 8,
    "Jerichower Land", 12,
    "Mansfeld-Südharz", 8,
    "Saalekreis", 14,
    "Salzlandkreis", 7,
    "Stendal", 2,
    "Wittenberg", 4,
    "Dessau-Roßlau", 3,
    "Halle", 76,
    "Magdeburg", 43
  ) |>
    dplyr::mutate(
      year = 2015,
      organization = "Mobile Opferberatung",
      report_title = "Jährliche Statistiken nach Landkreisen 2015",
      year_published = NA,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2014 <- tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 13,
    "Anhalt Bitterfeld", 3,
    "Börde", 4,
    "Burgenlandkreis", 6,
    "Harz", 9,
    "Jerichower Land", 10,
    "Mansfeld-Südharz", 1,
    "Saalekreis", 21,
    "Salzlandkreis", 6,
    "Stendal", 4,
    "Wittenberg", 8,
    "Dessau-Roßlau", 5,
    "Halle", 19,
    "Magdeburg", 11,
  ) |>
    dplyr::mutate(
      year = 2014,
      organization = "Mobile Opferberatung",
      report_title = "Jährliche Statistiken nach Landkreisen 2014",
      year_published = NA,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2013 <- tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 5,
    "Anhalt Bitterfeld", 7,
    "Börde", 9,
    "Burgenlandkreis", 12,
    "Harz", 6,
    "Jerichower Land", 12,
    "Mansfeld-Südharz", 2,
    "Saalekreis", 8,
    "Salzlandkreis", 4,
    "Stendal", 9,
    "Wittenberg", 9,
    "Dessau-Roßlau", 5,
    "Halle", 19,
    "Magdeburg", 34,
  ) |>
    dplyr::mutate(
      year = 2013,
      organization = "Mobile Opferberatung",
      report_title = "Jährliche Statistiken nach Landkreisen 2013",
      year_published = NA,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2012 <- tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 3,
    "Anhalt Bitterfeld", 8,
    "Börde", 14,
    "Burgenlandkreis", 13,
    "Harz", 7,
    "Jerichower Land", 8,
    "Mansfeld-Südharz", 3,
    "Saalekreis", 12,
    "Salzlandkreis", 4,
    "Stendal", 5,
    "Wittenberg", 6,
    "Dessau-Roßlau", 9,
    "Halle", 15,
    "Magdeburg", 11,
  ) |>
    dplyr::mutate(
      year = 2012,
      organization = "Mobile Opferberatung",
      report_title = "Jährliche Statistiken nach Landkreisen 2012",
      year_published = NA,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2011 <- tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 7,
    "Anhalt Bitterfeld", 13,
    "Börde", 7,
    "Burgenlandkreis", 6,
    "Harz", 4,
    "Jerichower Land", 21,
    "Mansfeld-Südharz", 2,
    "Saalekreis", 9,
    "Salzlandkreis", 6,
    "Stendal", 13,
    "Wittenberg", 2,
    "Dessau-Roßlau", 6,
    "Halle", 16,
    "Magdeburg", 33,
  ) |>
    dplyr::mutate(
      year = 2011,
      organization = "Mobile Opferberatung",
      report_title = "Jährliche Statistiken nach Landkreisen 2011",
      year_published = NA,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2010 <- tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 16,
    "Anhalt Bitterfeld", 9,
    "Börde", 9,
    "Burgenlandkreis", 12,
    "Harz", 13,
    "Jerichower Land", 19,
    "Mansfeld-Südharz", 2,
    "Saalekreis", 14,
    "Salzlandkreis", 3,
    "Stendal", 4,
    "Wittenberg", 2,
    "Dessau-Roßlau", 9,
    "Halle", 6,
    "Magdeburg", 17,
  ) |>
    dplyr::mutate(
      year = 2010,
      organization = "Mobile Opferberatung",
      report_title = "Jährliche Statistiken nach Landkreisen 2010",
      year_published = NA,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2009 <- tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 5,
    "Anhalt Bitterfeld", 8,
    "Börde", 12,
    "Burgenlandkreis", 11,
    "Harz", 12,
    "Jerichower Land", 9,
    "Mansfeld-Südharz", 0,
    "Saalekreis", 9,
    "Salzlandkreis", 7,
    "Stendal", 9,
    "Wittenberg", 4,
    "Dessau-Roßlau", 27,
    "Halle", 15,
    "Magdeburg", 15,
  ) |>
    dplyr::mutate(
      year = 2009,
      organization = "Mobile Opferberatung",
      report_title = "Jährliche Statistiken nach Landkreisen 2009",
      year_published = NA,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2008 <- tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 9,
    "Anhalt Bitterfeld", 17,
    "Börde", 12,
    "Burgenlandkreis", 14,
    "Harz", 22,
    "Jerichower Land", 9,
    "Mansfeld-Südharz", 7,
    "Saalekreis", 11,
    "Salzlandkreis", 8,
    "Stendal", 11,
    "Wittenberg", 6,
    "Dessau-Roßlau", 24,
    "Halle", 9,
    "Magdeburg", 26,
  ) |>
    dplyr::mutate(
      year = 2008,
      organization = "Mobile Opferberatung",
      report_title = "Jährliche Statistiken nach Landkreisen 2008",
      year_published = NA,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2007 <- tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 7,
    "Anhalt Bitterfeld", 24,
    "Börde", 12,
    "Burgenlandkreis", 18,
    "Harz", 27,
    "Jerichower Land", 13,
    "Mansfeld-Südharz", 8,
    "Saalekreis", 13,
    "Salzlandkreis", 3,
    "Stendal", 6,
    "Wittenberg", 8,
    "Dessau-Roßlau", 13,
    "Halle", 7,
    "Magdeburg", 18,
  ) |>
    dplyr::mutate(
      year = 2007,
      organization = "Mobile Opferberatung",
      report_title = "Jährliche Statistiken nach Landkreisen 2007",
      year_published = NA,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2006 <- tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 14,
    "Anhalt Bitterfeld", 27,
    "Börde", 11,
    "Burgenlandkreis", 4,
    "Harz", 37,
    "Jerichower Land", 13,
    "Mansfeld-Südharz", 11,
    "Saalekreis", 10,
    "Salzlandkreis", 16,
    "Stendal", 5,
    "Wittenberg", 7,
    "Dessau-Roßlau", 7,
    "Halle", 13,
    "Magdeburg", 27,
  ) |>
    dplyr::mutate(
      year = 2006,
      organization = "Mobile Opferberatung",
      report_title = "Jährliche Statistiken nach Landkreisen 2006",
      year_published = NA,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2005 <- tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 10,
    "Anhalt Bitterfeld", 15,
    "Börde", 5,
    "Burgenlandkreis", 2,
    "Harz", 49,
    "Jerichower Land", 18,
    "Mansfeld-Südharz", 6,
    "Saalekreis", 4,
    "Salzlandkreis", 5,
    "Stendal", 2,
    "Wittenberg", 10,
    "Dessau-Roßlau", 10,
    "Halle", 11,
    "Magdeburg", 23,
  ) |>
    dplyr::mutate(
      year = 2005,
      organization = "Mobile Opferberatung",
      report_title = "Jährliche Statistiken nach Landkreisen 2005",
      year_published = NA,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2004 <- tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 2,
    "Anhalt Bitterfeld", 16,
    "Börde", 4,
    "Burgenlandkreis", 1,
    "Harz", 22,
    "Jerichower Land", 6,
    "Mansfeld-Südharz", 3,
    "Saalekreis", 4,
    "Salzlandkreis", 2,
    "Stendal", 0,
    "Wittenberg", 2,
    "Dessau-Roßlau", 27,
    "Halle", 7,
    "Magdeburg", 11,
  ) |>
    dplyr::mutate(
      year = 2004,
      organization = "Mobile Opferberatung",
      report_title = "Jährliche Statistiken nach Landkreisen 2004",
      year_published = NA,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  jahr2003 <- tribble(
    ~Kreis, ~Zahl,
    "Altmarkkreis Salzwedel", 4,
    "Anhalt Bitterfeld", 9,
    "Börde", 2,
    "Burgenlandkreis", 4,
    "Harz", 7,
    "Jerichower Land", 6,
    "Mansfeld-Südharz", 2,
    "Saalekreis", 1,
    "Salzlandkreis", 3,
    "Stendal", 2,
    "Wittenberg", 6,
    "Dessau-Roßlau", 9,
    "Halle", 10,
    "Magdeburg", 15,
  ) |>
    dplyr::mutate(
      year = 2003,
      organization = "Mobile Opferberatung",
      report_title = "Jährliche Statistiken nach Landkreisen 2003",
      year_published = NA,
      url = "https://www.mobile-opferberatung.de/monitoring/statistiken/",
      access_date = "2025-11-20"
    )
  
  mobile_opferberatung <-
    rbind(
      jahr2024,
      jahr2023,
      jahr2022,
      jahr2021,
      jahr2020,
      jahr2019,
      jahr2018,
      jahr2017,
      jahr2016,
      jahr2015,
      jahr2014,
      jahr2013,
      jahr2012,
      jahr2011,
      jahr2010,
      jahr2009,
      jahr2008,
      jahr2007,
      jahr2006,
      jahr2005,
      jahr2004,
      jahr2003
    )
  
  mobile_opferberatung <- 
    mobile_opferberatung |> 
    dplyr::mutate(
      gebiet_name = case_match(
        Kreis,
        "Anhalt Bitterfeld" ~ "Anhalt-Bitterfeld",
        "Dessau-Roßlau" ~ "Dessau-Roßlau, Stadt",
        "Halle" ~ "Halle (Saale), Stadt",
        "Magdeburg" ~ "Magdeburg, Landeshauptstadt",
        .default = Kreis
      )
    ) |> 
    dplyr::select(
      county = gebiet_name,
      incidents = Zahl,
      year,
      organization,
      report_title,
      year_published,
      url,
      access_date
    )
}