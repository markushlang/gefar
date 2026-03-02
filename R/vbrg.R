load_vbrg <- function() {
  jahr2024 <- tibble(
    `Schleswig-Holstein` = 82,
    Hamburg = 176,
    `Nordrhein-Westfalen` = 294,
    Hessen = 103,
    Bayern = 211,
    `Baden-Württemberg` = 66,
    `Mecklenburg-Vorpommern` = 104,
    Berlin = 366,
    Brandenburg = 153,
    `Sachsen-Anhalt` = 178,
    Sachsen = 213,
    Thüringen = 123
  ) |>
    tidyr::pivot_longer(
      `Schleswig-Holstein`:Thüringen,
      names_to = "gebiet_name",
      values_to = "zahl"
    ) |>
    dplyr::mutate(
      jahr = 2024
    ) |>
    dplyr::select(
      gebiet_name,
      jahr,
      zahl
    ) |> 
    dplyr::mutate(
      organization = "VBRG",
      report_title = "Rechte, rassistische und antisemitische Gewalt 2024",
      year_published = 2025,
      url = "https://verband-brg.de/wp-content/uploads/2025/05/VBRG-Rechte-Gewalt-2024-Einzelgrafiken-Jahresstatistik.pdf",
      access_date = "2025-11-20"
    )
  
  jahr2023 <- tibble(
    `Schleswig-Holstein` = 77,
    Hamburg = 100,
    `Nordrhein-Westfalen` = 207,
    Hessen = NA,
    Bayern = 104,
    `Baden-Württemberg` = 58,
    `Mecklenburg-Vorpommern` = 82,
    Berlin = 308,
    Brandenburg = 142,
    `Sachsen-Anhalt` = 144,
    Sachsen = 160,
    Thüringen = 86
  ) |>
    tidyr::pivot_longer(
      `Schleswig-Holstein`:Thüringen,
      names_to = "gebiet_name",
      values_to = "zahl"
    ) |>
    dplyr::mutate(
      jahr = 2023
    ) |>
    dplyr::select(
      gebiet_name,
      jahr,
      zahl
    ) |> 
    dplyr::mutate(
      organization = "VBRG",
      report_title = "Rechte, rassistische und antisemitische Gewalt 2024",
      year_published = 2025,
      url = "https://verband-brg.de/wp-content/uploads/2025/05/VBRG-Rechte-Gewalt-2024-Einzelgrafiken-Jahresstatistik.pdf",
      access_date = "2025-11-20"
    )
  
  jahr2022 <- tibble(
    `Schleswig-Holstein` = 68,
    Hamburg = 101,
    `Nordrhein-Westfalen` = 224,
    Hessen = NA,
    Bayern = NA,
    `Baden-Württemberg` = 42,
    `Mecklenburg-Vorpommern` = 89,
    Berlin = 292,
    Brandenburg = 108,
    `Sachsen-Anhalt` = 136,
    Sachsen = 154,
    Thüringen = 126
  ) |>
    tidyr::pivot_longer(
      `Schleswig-Holstein`:Thüringen,
      names_to = "gebiet_name",
      values_to = "zahl"
    ) |>
    dplyr::mutate(
      jahr = 2022
    ) |>
    dplyr::select(
      gebiet_name,
      jahr,
      zahl
    ) |> 
    dplyr::mutate(
      organization = "VBRG",
      report_title = "Rechte, rassistische und antisemitische Gewalt 2024",
      year_published = 2025,
      url = "https://verband-brg.de/wp-content/uploads/2025/05/VBRG-Rechte-Gewalt-2024-Einzelgrafiken-Jahresstatistik.pdf",
      access_date = "2025-11-20"
    )
  
  jahr2021 <- tibble(
    `Schleswig-Holstein` = 57,
    Hamburg = NA,
    `Nordrhein-Westfalen` = 179,
    Hessen = NA,
    Bayern = NA,
    `Baden-Württemberg` = 48,
    `Mecklenburg-Vorpommern` = 57,
    Berlin = 322,
    Brandenburg = 116,
    `Sachsen-Anhalt` = 135,
    Sachsen = 150,
    Thüringen = 87
  ) |>
    tidyr::pivot_longer(
      `Schleswig-Holstein`:Thüringen,
      names_to = "gebiet_name",
      values_to = "zahl"
    ) |>
    dplyr::mutate(
      jahr = 2021
    ) |>
    dplyr::select(
      gebiet_name,
      jahr,
      zahl
    ) |> 
    dplyr::mutate(
      organization = "VBRG",
      report_title = "Rechte, rassistische und antisemitische Gewalt 2023",
      year_published = 2024,
      url = "https://verband-brg.de/wp-content/uploads/2024/05/VBRG-Monitoring-2023_FINAL.pdf",
      access_date = "2025-11-20"
    )
  
  jahr2020 <- tibble(
    `Schleswig-Holstein` = 59,
    Hamburg = NA,
    `Nordrhein-Westfalen` = 174,
    Hessen = NA,
    Bayern = NA,
    `Baden-Württemberg` = NA,
    `Mecklenburg-Vorpommern` = 63,
    Berlin = 302,
    Brandenburg = 105,
    `Sachsen-Anhalt` = 131,
    Sachsen = 151,
    Thüringen = 71
  ) |>
    tidyr::pivot_longer(
      `Schleswig-Holstein`:Thüringen,
      names_to = "gebiet_name",
      values_to = "zahl"
    ) |>
    dplyr::mutate(
      jahr = 2020
    ) |>
    dplyr::select(
      gebiet_name,
      jahr,
      zahl
    ) |> 
    dplyr::mutate(
      organization = "VBRG",
      report_title = "Rechte, rassistische und antisemitische Gewalt 2022",
      year_published = 2023,
      url = "https://verband-brg.de/wp-content/uploads/2023/05/VBRG_Jahresbilanz_2022_gesamtuebersicht.pdf",
      access_date = "2025-11-20"
    )
  
  jahr2019 <- tibble(
    `Schleswig-Holstein` = 57,
    Hamburg = NA,
    `Nordrhein-Westfalen` = 202,
    Hessen = NA,
    Bayern = NA,
    `Baden-Württemberg` = NA,
    `Mecklenburg-Vorpommern` = 89,
    Berlin = 390,
    Brandenburg = 142,
    `Sachsen-Anhalt` = 133,
    Sachsen = 226,
    Thüringen = 108
  ) |>
    tidyr::pivot_longer(
      `Schleswig-Holstein`:Thüringen,
      names_to = "gebiet_name",
      values_to = "zahl"
    ) |>
    dplyr::mutate(
      jahr = 2019
    ) |>
    dplyr::select(
      gebiet_name,
      jahr,
      zahl
    ) |> 
    dplyr::mutate(
      organization = "VBRG",
      report_title = "Rechte, rassistische und antisemitische Gewalt 2021",
      year_published = 2022,
      url = "https://verband-brg.de/wp-content/uploads/2022/05/A4_Web_VergleichDerBundeslaender.pdf",
      access_date = "2025-11-20"
    )
  
  jahr2018 <- tibble(
    `Schleswig-Holstein` = 51,
    Hamburg = NA,
    `Nordrhein-Westfalen` = 232,
    Hessen = NA,
    Bayern = NA,
    `Baden-Württemberg` = NA,
    `Mecklenburg-Vorpommern` = 96,
    Berlin = 309,
    Brandenburg = 174,
    `Sachsen-Anhalt` = 154,
    Sachsen = 317,
    Thüringen = 162
  ) |>
    tidyr::pivot_longer(
      `Schleswig-Holstein`:Thüringen,
      names_to = "gebiet_name",
      values_to = "zahl"
    ) |>
    dplyr::mutate(
      jahr = 2018
    ) |>
    dplyr::select(
      gebiet_name,
      jahr,
      zahl
    ) |> 
    dplyr::mutate(
      organization = "VBRG",
      report_title = "Rechte, rassistische und antisemitische Gewalt 2020",
      year_published = 2021,
      url = "https://verband-brg.de/wp-content/uploads/2021/05/VBRG-Bilanz-rechte-Gewalt-2020-A4_web_Bundeslaender.pdf",
      access_date = "2025-11-20"
    )
  
  jahr2017 <- tibble(
    `Schleswig-Holstein` = 62,
    Hamburg = NA,
    `Nordrhein-Westfalen` = 209,
    Hessen = NA,
    Bayern = NA,
    `Baden-Württemberg` = NA,
    `Mecklenburg-Vorpommern` = 109,
    Berlin = 267,
    Brandenburg = 171,
    `Sachsen-Anhalt` = 198,
    Sachsen = 229,
    Thüringen = 149
  ) |>
    tidyr::pivot_longer(
      `Schleswig-Holstein`:Thüringen,
      names_to = "gebiet_name",
      values_to = "zahl"
    ) |>
    dplyr::mutate(
      jahr = 2017
    ) |>
    dplyr::select(
      gebiet_name,
      jahr,
      zahl
    ) |> 
    dplyr::mutate(
      organization = "VBRG",
      report_title = "Rechte, rassistische und antisemitische Gewalt 2020",
      year_published = 2020,
      url = "https://verband-brg.de/wp-content/uploads/2020/05/Rechte-Gewalt-2019-Vergleich-der-Bundesl%C3%A4nder.pdf",
      access_date = "2025-11-20"
    )
  
  jahr2016 <- tibble(
    `Schleswig-Holstein` = NA,
    Hamburg = NA,
    `Nordrhein-Westfalen` = 335,
    Hessen = NA,
    Bayern = NA,
    `Baden-Württemberg` = NA,
    `Mecklenburg-Vorpommern` = 149,
    Berlin = 381,
    Brandenburg = 221,
    `Sachsen-Anhalt` = 265,
    Sachsen = 437,
    Thüringen = 160
  ) |>
    tidyr::pivot_longer(
      `Schleswig-Holstein`:Thüringen,
      names_to = "gebiet_name",
      values_to = "zahl"
    ) |>
    dplyr::mutate(
      jahr = 2016
    ) |>
    dplyr::select(
      gebiet_name,
      jahr,
      zahl
    ) |> 
    dplyr::mutate(
      organization = "VBRG",
      report_title = "Jahresbilanz 2016 des VBRG: 1948 rechter, rassistischer und antisemitisch motivierter Gewalt in Ostdeutschland, Berlin und NRW",
      year_published = 2017,
      url = "https://verband-brg.de/pressemitteilung-27042017-jahresstatistik-2016-der-opferberatungen-rechte-gewalt/",
      access_date = "2025-11-20"
    )
  
  jahr2015 <- tibble(
    `Schleswig-Holstein` = NA,
    Hamburg = NA,
    `Nordrhein-Westfalen` = 279,
    Hessen = NA,
    Bayern = NA,
    `Baden-Württemberg` = NA,
    `Mecklenburg-Vorpommern` = 130,
    Berlin = 320,
    Brandenburg = 203,
    `Sachsen-Anhalt` = 217,
    Sachsen = 477,
    Thüringen = 121
  ) |>
    tidyr::pivot_longer(
      `Schleswig-Holstein`:Thüringen,
      names_to = "gebiet_name",
      values_to = "zahl"
    ) |>
    dplyr::mutate(
      jahr = 2015
    ) |>
    dplyr::select(
      gebiet_name,
      jahr,
      zahl
    ) |> 
    dplyr::mutate(
      organization = "VBRG",
      report_title = "Jahresbilanz 2016 des VBRG: 1948 rechter, rassistischer und antisemitisch motivierter Gewalt in Ostdeutschland, Berlin und NRW",
      year_published = 2017,
      url = "https://verband-brg.de/pressemitteilung-27042017-jahresstatistik-2016-der-opferberatungen-rechte-gewalt/",
      access_date = "2025-11-20"
    )
  
  vbrg <-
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
      jahr2015
    ) |>
    dplyr::select(
      state = gebiet_name,
      incidents = zahl,
      year = jahr,
      organization,
      report_title,
      year_published,
      url,
      access_date
    )
}
