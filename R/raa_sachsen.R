load_raa_sachsen <- function(){
  jahr2024 <- tibble::tribble(
    ~county, ~`2023`, ~`2024`, ~`Veränderung zum Vorjahr`,
    "Stadt Leipzig", 70L, 74L, "6%",
    "LK Nordsachsen", 11L, 13L, "18%",
    "LK Leipzig", 17L, 23L, "35%",
    "Stadt Chemnitz", 23L, 26L, "13%",
    "LK Mittelsachsen", 8L, 18L, "125%",
    "LK Zwickau", 21L, 22L, "5%",
    "Erzgebirgskreis", 9L, 10L, "11%",
    "Vogtlandkreis", 2L, 4L, "100%",
    "Stadt Dresden", 42L, 54L, "29%",
    "LK Meißen", 3L, 18L, "500%",
    "LK Sächsische Schweiz - Osterzgebirge", 8L, 13L, "63%",
    "LK Bautzen", 17L, 26L, "53%",
    "LK Görlitz", 17L, 27L, "59%"
  ) |> 
    dplyr::select(
      county,
      incidents = `2024`
    ) |> 
    dplyr::mutate(
      year = 2024,
      organization = "RAA Sachsen",
      report_title = "Jährliche Statistik zu rechtsmotivierten und rassistischen Angriffen und Beratungsfällen",
      year_published = 2025,
      url = "https://www.raa-sachsen.de/support/statistik/statistiken/rechtsmotivierte-rassistische-und-antisemitische-gewalt-in-sachsen-2024-9433",
      access_date = "2025-11-20"
    )

  jahr2023 <- tibble(
    county = c(
      "Stadt Leipzig",
      "LK Nordsachsen",
      "LK Leipzig",
      "LK Mittelsachsen",
      "Stadt Chemnitz",
      "LK Zwickau",
      "Erzgebirgskreis",
      "Vogtlandkreis",
      "Stadt Dresden",
      "LK Meißen",
      "LK Sächsische Schweiz - Osterzgebirge",
      "LK Bautzen",
      "LK Görlitz"
    ),
    incidents = c(70, 11, 17, 8, 23, 21, 9, 2, 42, 3, 8, 17, 17)
  ) |> 
    dplyr::mutate(
      year = 2023,
      organization = "RAA Sachsen",
      report_title = "Jährliche Statistik zu rechtsmotivierten und rassistischen Angriffen und Beratungsfällen",
      year_published = 2024,
      url = "https://www.raa-sachsen.de/support/statistik/statistiken/rechtsmotivierte-rassistische-und-antisemitische-gewalt-in-sachsen-2023-8207",
      access_date = "2025-11-20"
    )
  
  jahr2022 <- tibble(
    county = c(
      "Stadt Leipzig",
      "LK Nordsachsen",
      "LK Leipzig",
      "LK Mittelsachsen",
      "Stadt Chemnitz",
      "LK Zwickau",
      "Erzgebirgskreis",
      "Vogtlandkreis",
      "Stadt Dresden",
      "LK Meißen",
      "LK Sächsische Schweiz - Osterzgebirge",
      "LK Bautzen",
      "LK Görlitz"
    ),
    incidents = c(50, 14, 10, 7, 14, 13, 1, 6, 64, 5, 2, 13, 6)
  ) |> 
    dplyr::mutate(
      year = 2022,
      organization = "RAA Sachsen",
      report_title = "Jährliche Statistik zu rechtsmotivierten und rassistischen Angriffen und Beratungsfällen",
      year_published = 2023,
      url = "https://www.raa-sachsen.de/support/statistik/statistiken/rechtsmotivierte-rassistische-und-antisemitische-gewalt-in-sachsen-2022-6968",
      access_date = "2025-11-20"
    )
  
  jahr2021 <- tibble(
    county = c(
      "Stadt Leipzig",
      "LK Nordsachsen",
      "LK Leipzig",
      "LK Mittelsachsen",
      "Stadt Chemnitz",
      "LK Zwickau",
      "Erzgebirgskreis",
      "Vogtlandkreis",
      "Stadt Dresden",
      "LK Meißen",
      "LK Sächsische Schweiz - Osterzgebirge",
      "LK Bautzen",
      "LK Görlitz"
    ),
    incidents = c(46, 12, 13, 1, 16, 13, 7, 6, 49, 6, 9, 8, 3)
  ) |> 
    dplyr::mutate(
      year = 2021,
      organization = "RAA Sachsen",
      report_title = "Jährliche Statistik zu rechtsmotivierten und rassistischen Angriffen und Beratungsfällen",
      year_published = 2022,
      url = "https://www.raa-sachsen.de/support/statistik/statistiken/rechtsmotivierte-rassistische-und-antisemitische-gewalt-in-sachsen-2021-5979",
      access_date = "2025-11-20"
    )
  
  jahr2020 <- tibble(
    county = c(
      "Stadt Leipzig",
      "LK Nordsachsen",
      "LK Leipzig",
      "LK Mittelsachsen",
      "Stadt Chemnitz",
      "LK Zwickau",
      "Erzgebirgskreis",
      "Vogtlandkreis",
      "Stadt Dresden",
      "LK Meißen",
      "LK Sächsische Schweiz - Osterzgebirge",
      "LK Bautzen",
      "LK Görlitz"
    ),
    incidents = c(66, 6, 18, 5, 16, 13, 3, 5, 52, 2, 8, 7, 7)
  ) |> 
    dplyr::mutate(
      year = 2020,
      organization = "RAA Sachsen",
      report_title = "Jährliche Statistik zu rechtsmotivierten und rassistischen Angriffen und Beratungsfällen",
      year_published = 2021,
      url = "https://www.raa-sachsen.de/support/statistik/statistiken/rechtsmotivierte-und-rassistische-gewalt-in-sachsen-2020-5145",
      access_date = "2025-11-20"
    )
  
  jahr2019 <- tibble(
    county = c(
      "Stadt Leipzig",
      "LK Nordsachsen",
      "LK Leipzig",
      "LK Mittelsachsen",
      "Stadt Chemnitz",
      "LK Zwickau",
      "Erzgebirgskreis",
      "Vogtlandkreis",
      "Stadt Dresden",
      "LK Meißen",
      "LK Sächsische Schweiz - Osterzgebirge",
      "LK Bautzen",
      "LK Görlitz"
    ),
    incidents = c(62, 13, 20, 3, 19, 9, 12, 5, 53, 3, 8, 12, 7)
  ) |> 
    dplyr::mutate(
      year = 2019,
      organization = "RAA Sachsen",
      report_title = "Jährliche Statistik zu rechtsmotivierten und rassistischen Angriffen und Beratungsfällen",
      year_published = 2020,
      url = "https://www.raa-sachsen.de/support/statistik/statistiken/rechtsmotivierte-und-rassistische-gewalt-in-sachsen-2019-4494",
      access_date = "2025-11-20"
    )
  
  jahr2018 <- tibble(
    county = c(
      "Stadt Leipzig",
      "LK Nordsachsen",
      "LK Leipzig",
      "LK Mittelsachsen",
      "Stadt Chemnitz",
      "LK Zwickau",
      "Erzgebirgskreis",
      "Vogtlandkreis",
      "Stadt Dresden",
      "LK Meißen",
      "LK Sächsische Schweiz - Osterzgebirge",
      "LK Bautzen",
      "LK Görlitz"
    ),
    incidents = c(60, 23, 24, 6, 79, 9, 4, 16, 60, 4, 11, 13, 8)
  ) |> 
    dplyr::mutate(
      year = 2018,
      organization = "RAA Sachsen",
      report_title = "Jährliche Statistik zu rechtsmotivierten und rassistischen Angriffen und Beratungsfällen",
      year_published = 2019,
      url = "https://www.raa-sachsen.de/support/statistik/statistiken/rechtsmotivierte-und-rassistische-gewalt-in-sachen-2018-3882",
      access_date = "2025-11-20"
    )
  
  jahr2017 <- tibble(
    county = c(
      "Stadt Leipzig",
      "LK Nordsachsen",
      "LK Leipzig",
      "LK Mittelsachsen",
      "Stadt Chemnitz",
      "LK Zwickau",
      "Erzgebirgskreis",
      "Vogtlandkreis",
      "Stadt Dresden",
      "LK Meißen",
      "LK Sächsische Schweiz - Osterzgebirge",
      "LK Bautzen",
      "LK Görlitz"
    ),
    incidents = c(36, 7, 22, 7, 20, 16, 18, 11, 52, 9, 8, 17, 6)
  ) |> 
    dplyr::mutate(
      year = 2017,
      organization = "RAA Sachsen",
      report_title = "Jährliche Statistik zu rechtsmotivierten und rassistischen Angriffen und Beratungsfällen",
      year_published = 2018,
      url = "https://www.raa-sachsen.de/support/statistik/statistiken/rechtsmotivierte-und-rassistische-gewalt-in-sachsen-2017-14",
      access_date = "2025-11-20"
    )
  
  jahr2016 <- tibble(
    county = c(
      "Stadt Leipzig",
      "LK Nordsachsen",
      "LK Leipzig",
      "LK Mittelsachsen",
      "Stadt Chemnitz",
      "LK Zwickau",
      "Erzgebirgskreis",
      "Vogtlandkreis",
      "Stadt Dresden",
      "LK Meißen",
      "LK Sächsische Schweiz - Osterzgebirge",
      "LK Bautzen",
      "LK Görlitz"
    ),
    incidents = c(50, 9, 45, 16, 32, 24, 23, 10, 114, 12, 36, 51, 15)
  ) |> 
    dplyr::mutate(
      year = 2016,
      organization = "RAA Sachsen",
      report_title = "Jährliche Statistik zu rechtsmotivierten und rassistischen Angriffen und Beratungsfällen",
      year_published = 2017,
      url = "https://www.raa-sachsen.de/support/statistik/statistiken/rechtsmotivierte-und-rassistische-gewalt-in-sachsen-2016-4076",
      access_date = "2025-11-20"
    )
  
  jahr2015 <- tibble(
    county = c(
      "Stadt Leipzig",
      "LK Nordsachsen",
      "LK Leipzig",
      "LK Mittelsachsen",
      "Stadt Chemnitz",
      "LK Zwickau",
      "Erzgebirgskreis",
      "Vogtlandkreis",
      "Stadt Dresden",
      "LK Meißen",
      "LK Sächsische Schweiz - Osterzgebirge",
      "LK Bautzen",
      "LK Görlitz"
    ),
    incidents = c(77, 9, 56, 28, 31, 14, 38, 10, 116, 17, 55, 17, 9)
  ) |> 
    dplyr::mutate(
      year = 2015,
      organization = "RAA Sachsen",
      report_title = "Jährliche Statistik zu rechtsmotivierten und rassistischen Angriffen und Beratungsfällen",
      year_published = 2016,
      url = "https://www.raa-sachsen.de/support/statistik/statistiken/rechtsmotivierte-und-rassistische-gewalt-in-sachsen-2015-4100",
      access_date = "2025-11-20"
    )
  
  jahr2014 <- tibble(
    county = c(
      "Stadt Leipzig",
      "LK Nordsachsen",
      "LK Leipzig",
      "LK Mittelsachsen",
      "Stadt Chemnitz",
      "LK Zwickau",
      "Erzgebirgskreis",
      "Vogtlandkreis",
      "Stadt Dresden",
      "LK Meißen",
      "LK Sächsische Schweiz - Osterzgebirge",
      "LK Bautzen",
      "LK Görlitz"
    ),
    incidents = c(57, 21, 20, 7, 21, 11, 25, 6, 48, 5, 15, 15, 6)
  ) |> 
    dplyr::mutate(
      year = 2014,
      organization = "RAA Sachsen",
      report_title = "Jährliche Statistik zu rechtsmotivierten und rassistischen Angriffen und Beratungsfällen",
      year_published = 2015,
      url = "https://www.raa-sachsen.de/support/statistik/statistiken/jahresstatistik-der-ostdeutschen-bundeslaender-2014-4101",
      access_date = "2025-11-20"
    )
  
  jahr2013 <- tibble(
    county = c(
      "Stadt Leipzig",
      "LK Nordsachsen",
      "LK Leipzig",
      "LK Mittelsachsen",
      "Stadt Chemnitz",
      "LK Zwickau",
      "Erzgebirgskreis",
      "Vogtlandkreis",
      "Stadt Dresden",
      "LK Meißen",
      "LK Sächsische Schweiz - Osterzgebirge",
      "LK Bautzen",
      "LK Görlitz"
    ),
    incidents = c(58, 21, 4, 17, 18, 10, 32, 1, 33, 1, 17, 7, 4)
  ) |> 
    dplyr::mutate(
      year = 2013,
      organization = "RAA Sachsen",
      report_title = "Jährliche Statistik zu rechtsmotivierten und rassistischen Angriffen und Beratungsfällen",
      year_published = 2014,
      url = "https://www.raa-sachsen.de/support/statistik/statistiken/jahresstatistik-2013-4212",
      access_date = "2025-11-20"
    )
  
  jahr2012 <- tibble(
    county = c(
      "Stadt Leipzig",
      "LK Nordsachsen",
      "LK Leipzig",
      "LK Mittelsachsen",
      "Stadt Chemnitz",
      "LK Zwickau",
      "Erzgebirgskreis",
      "Vogtlandkreis",
      "Stadt Dresden",
      "LK Meißen",
      "LK Sächsische Schweiz - Osterzgebirge",
      "LK Bautzen",
      "LK Görlitz"
    ),
    incidents = c(23, 11, 17, 14, 7, 16, 3, 3, 23, 8, 10, 17, 3)
  ) |> 
    dplyr::mutate(
      year = 2012,
      organization = "RAA Sachsen",
      report_title = "Jährliche Statistik zu rechtsmotivierten und rassistischen Angriffen und Beratungsfällen",
      year_published = 2013,
      url = "https://www.raa-sachsen.de/media/385/Statistik_2012.pdf",
      access_date = "2025-11-20"
    )
  
  jahr2011 <- tibble(
    county = c(
      "Stadt Leipzig",
      "LK Nordsachsen",
      "LK Leipzig",
      "LK Mittelsachsen",
      "Stadt Chemnitz",
      "LK Zwickau",
      "Erzgebirgskreis",
      "Vogtlandkreis",
      "Stadt Dresden",
      "LK Meißen",
      "LK Sächsische Schweiz - Osterzgebirge",
      "LK Bautzen",
      "LK Görlitz"
    ),
    incidents = c(36, 13, 11, 19, 11, 16, 4, 16, 40, 4, 5, 6, 5)
  ) |> 
    dplyr::mutate(
      year = 2011,
      organization = "RAA Sachsen",
      report_title = "Jährliche Statistik zu rechtsmotivierten und rassistischen Angriffen und Beratungsfällen",
      year_published = 2012,
      url = "https://www.raa-sachsen.de/media/386/statistik_2011.pdf",
      access_date = "2025-11-20"
    )
  
  jahr2010 <- tibble(
    county = c(
      "Stadt Leipzig",
      "LK Nordsachsen",
      "LK Leipzig",
      "LK Mittelsachsen",
      "Stadt Chemnitz",
      "LK Zwickau",
      "Erzgebirgskreis",
      "Vogtlandkreis",
      "Stadt Dresden",
      "LK Meißen",
      "LK Sächsische Schweiz - Osterzgebirge",
      "LK Bautzen",
      "LK Görlitz"
    ),
    incidents = c(44, 19, 31, 18, 9, 18, 9, 11, 35, 5, 16, 7, 17)
  ) |> 
    dplyr::mutate(
      year = 2010,
      organization = "RAA Sachsen",
      report_title = "Jährliche Statistik zu rechtsmotivierten und rassistischen Angriffen und Beratungsfällen",
      year_published = 2011,
      url = "https://www.raa-sachsen.de/media/389/statistik_2010.pdf",
      access_date = "2025-11-20"
    )
  
  jahr2009 <- tibble(
    county = c(
      "Stadt Leipzig",
      "LK Nordsachsen",
      "LK Leipzig",
      "LK Mittelsachsen",
      "Stadt Chemnitz",
      "LK Zwickau",
      "Erzgebirgskreis",
      "Vogtlandkreis",
      "Stadt Dresden",
      "LK Meißen",
      "LK Sächsische Schweiz - Osterzgebirge",
      "LK Bautzen",
      "LK Görlitz"
    ),
    incidents = c(50, 37, 25, 21, 16, 19, 8, 11, 36, 6, 13, 10, 11)
  ) |> 
    dplyr::mutate(
      year = 2009,
      organization = "RAA Sachsen",
      report_title = "Jährliche Statistik zu rechtsmotivierten und rassistischen Angriffen und Beratungsfällen",
      year_published = 2010,
      url = "https://www.raa-sachsen.de/media/392/statistik_2009.pdf",
      access_date = "2025-11-20"
    )
  
  jahr2008 <- tibble(
    county = c(
      "Stadt Leipzig",
      "LK Nordsachsen",
      "LK Leipzig",
      "LK Mittelsachsen",
      "Stadt Chemnitz",
      "LK Zwickau",
      "Erzgebirgskreis",
      "Vogtlandkreis",
      "Stadt Dresden",
      "LK Meißen",
      "LK Sächsische Schweiz - Osterzgebirge",
      "LK Bautzen",
      "LK Görlitz"
    ),
    incidents = c(64,20,27,45,15,27,21,11,66,10,20,25,49)
  ) |> 
    dplyr::mutate(
      year = 2008,
      organization = "RAA Sachsen",
      report_title = "Jährliche Statistik zu rechtsmotivierten und rassistischen Angriffen und Beratungsfällen",
      year_published = 2009,
      url = "https://www.raa-sachsen.de/media/394/statistik_sachsen_2008.pdf",
      access_date = "2025-11-20"
    )
  
  raa_sachsen <- 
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
      jahr2008
    )
  
  raa_sachsen <- 
    raa_sachsen |> 
    dplyr::mutate(
      county = case_match(
        county,
        "Stadt Leipzig" ~  "Leipzig, Stadt",
        "LK Nordsachsen" ~ "Nordsachsen",
        "LK Leipzig" ~ "Leipzig",
        "LK Mittelsachsen" ~ "Mittelsachsen",
        "Stadt Chemnitz" ~ "Chemnitz, Stadt",
        "LK Zwickau" ~ "Zwickau",
        "Stadt Dresden" ~ "Dresden, Stadt",
        "LK Meißen" ~ "Meißen",
        "LK Sächsische Schweiz - Osterzgebirge" ~ "Sächsische Schweiz-Osterzgebirge",
        "LK Bautzen" ~ "Bautzen",
        "LK Görlitz" ~ "Görlitz",
        .default = county
      )
    ) 
}
