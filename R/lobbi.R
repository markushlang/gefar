load_lobbi <- function(){
  jahr2024 <- tibble(
    Nordwestmecklenburg = 19,
    Schwerin = 10,
    `Ludwigslust-Parchim` = 8,
    `Landkreis Rostock` = 17,
    Rostock = 33,
    `Mecklenburgische Seenplatte` = 20,
    `Vorpommern-Rügen` = 22,
    `Vorpommern-Greifswald` = 21
  ) |> 
    tidyr::pivot_longer(
      Nordwestmecklenburg:`Vorpommern-Greifswald`,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2024,
      organization = "LOBBI",
      report_title = "Rechte Gewalt in Mecklenburg-Vorpommern 2024",
      year_published = 2025,
      url = "https://lobbi-mv.de/wp-content/uploads/2025/04/2025-04-04_LOBBI-Pressemitteilung-Jahresstatistik-Hintergrundpapier-2024.pdf",
      access_date = "2025-11-20"
    )
  
  # https://lobbi-mv.oopen.de/wp-content/uploads/2024/03/LOBBI-Rechte_Gewalt_MV-2023-scaled.jpg
  jahr2023 <- tibble(
    Nordwestmecklenburg = 18,
    Schwerin = 14,
    `Ludwigslust-Parchim` = 11,
    `Landkreis Rostock` = 11,
    Rostock = 16,
    `Mecklenburgische Seenplatte` = 18,
    `Vorpommern-Rügen` = 7,
    `Vorpommern-Greifswald` = 18
  ) |> 
    tidyr::pivot_longer(
      Nordwestmecklenburg:`Vorpommern-Greifswald`,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2023,
      organization = "LOBBI",
      report_title = "Rechte Gewalt in Mecklenburg-Vorpommern 2023",
      year_published = 2024,
      url = "https://lobbi-mv.oopen.de/wp-content/uploads/2024/03/LOBBI-Rechte_Gewalt_MV-2023-scaled.jpg",
      access_date = "2025-11-20"
    )
  
  # https://lobbi-mv.oopen.de/wp-content/uploads/2023/04/Statistik-PM-2022-Uebersicht-Grafik-2022-scaled.jpg
  jahr2022 <- tibble(
    Nordwestmecklenburg = 22,
    Schwerin = 10,
    `Ludwigslust-Parchim` = 8,
    `Landkreis Rostock` = 8,
    Rostock = 34,
    `Mecklenburgische Seenplatte` = 11,
    `Vorpommern-Rügen` = 8,
    `Vorpommern-Greifswald` = 13
  ) |> 
    tidyr::pivot_longer(
      Nordwestmecklenburg:`Vorpommern-Greifswald`,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2022,
      organization = "LOBBI",
      report_title = "Rechte Gewalt in Mecklenburg-Vorpommern 2022",
      year_published = 2023,
      url = "https://lobbi-mv.oopen.de/wp-content/uploads/2023/04/Statistik-PM-2022-Uebersicht-Grafik-2022-scaled.jpg",
      access_date = "2025-11-20"
    )
  
  # https://lobbi-mv.oopen.de/wp-content/uploads/2022/03/Statistik-PM-2021-Uebersicht-Grafik-2021-1.jpg
  jahr2021 <- tibble(
    Nordwestmecklenburg = 10,
    Schwerin = 13,
    `Ludwigslust-Parchim` = 4,
    `Landkreis Rostock` = 8,
    Rostock = 21,
    `Mecklenburgische Seenplatte` = 1,
    `Vorpommern-Rügen` = 3,
    `Vorpommern-Greifswald` = 5
  ) |> 
    tidyr::pivot_longer(
      Nordwestmecklenburg:`Vorpommern-Greifswald`,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2021,
      organization = "LOBBI",
      report_title = "Rechte Gewalt in Mecklenburg-Vorpommern 2021",
      year_published = 2022,
      url = "https://lobbi-mv.oopen.de/wp-content/uploads/2022/03/Statistik-PM-2021-Uebersicht-Grafik-2021-1.jpg",
      access_date = "2025-11-20"
    )
  
  # https://lobbi-mv.de/rechte-gewalt-2020/
  jahr2020 <- tibble(
    Nordwestmecklenburg = 3,
    Schwerin = 7,
    `Ludwigslust-Parchim` = 9,
    `Landkreis Rostock` = 10,
    Rostock = 27,
    `Mecklenburgische Seenplatte` = 13,
    `Vorpommern-Rügen` = 11,
    `Vorpommern-Greifswald` = 13
  ) |> 
    tidyr::pivot_longer(
      Nordwestmecklenburg:`Vorpommern-Greifswald`,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2020,
      organization = "LOBBI",
      report_title = "Rechte Gewalt in Mecklenburg-Vorpommern – LOBBI veröffentlicht Zahlen für 2020",
      year_published = 2021,
      url = "https://lobbi-mv.de/rechte-gewalt-2020/",
      access_date = "2025-11-20"
    )
  
  # https://lobbi-mv.de/rechte-gewalt-in-mecklenburg-vorpommern-2019-gefaehrliche-gewoehnung/
  jahr2019 <- tibble(
    Nordwestmecklenburg = 11,
    Schwerin = 9,
    `Ludwigslust-Parchim` = 6,
    `Landkreis Rostock` = 12,
    Rostock = 23,
    `Mecklenburgische Seenplatte` = 11,
    `Vorpommern-Rügen` = 6,
    `Vorpommern-Greifswald` = 11
  ) |> 
    tidyr::pivot_longer(
      Nordwestmecklenburg:`Vorpommern-Greifswald`,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2019,
      organization = "LOBBI",
      report_title = "Rechte Gewalt in Mecklenburg-Vorpommern 2019 – Gefährliche Gewöhnung",
      year_published = 2020,
      url = "https://lobbi-mv.de/rechte-gewalt-in-mecklenburg-vorpommern-2019-gefaehrliche-gewoehnung/",
      access_date = "2025-11-20"
    )
  
  # https://lobbi-mv.de/wp-content/uploads/2024/11/Rechte_Gewalt_2018_-_Hintergrundpapier.pdf
  jahr2018 <- tibble(
    Nordwestmecklenburg = 8,
    Schwerin = 2,
    `Ludwigslust-Parchim` = 3,
    `Landkreis Rostock` = 10,
    Rostock = 35,
    `Mecklenburgische Seenplatte` = 10,
    `Vorpommern-Rügen` = 17,
    `Vorpommern-Greifswald` = 11
  ) |> 
    tidyr::pivot_longer(
      Nordwestmecklenburg:`Vorpommern-Greifswald`,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2018,
      organization = "LOBBI",
      report_title = "Rechte Gewalt 2018 - Hintergrundpapier",
      year_published = 2024,
      url = "https://lobbi-mv.de/wp-content/uploads/2024/11/Rechte_Gewalt_2018_-_Hintergrundpapier.pdf",
      access_date = "2025-11-20"
    )
  
  # https://lobbi-mv.de/rechte-gewalt-in-m-v-weiter-auf-hohem-niveau-lobbi-veroeffentlicht-zahlen-fuer-2017/
  jahr2017 <- tibble(
    Nordwestmecklenburg = NA,
    Schwerin = 17,
    `Ludwigslust-Parchim` = 18,
    `Landkreis Rostock` = NA,
    Rostock = 18,
    `Mecklenburgische Seenplatte` = 23,
    `Vorpommern-Rügen` = NA,
    `Vorpommern-Greifswald` = NA
  ) |> 
    tidyr::pivot_longer(
      Nordwestmecklenburg:`Vorpommern-Greifswald`,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2017,
      organization = "LOBBI",
      report_title = "Rechte Gewalt in M-V weiter auf hohem Niveau – LOBBI veröffentlicht Zahlen für 2017",
      year_published = 2018,
      url = "https://lobbi-mv.de/rechte-gewalt-in-m-v-weiter-auf-hohem-niveau-lobbi-veroeffentlicht-zahlen-fuer-2017/",
      access_date = "2025-11-20"
    )
  
  # https://lobbi-mv.de/erneute-zunahme-rechter-gewalt-lobbi-veroeffentlicht-zahlen-fuer-2016/
  jahr2016 <- tibble(
    Nordwestmecklenburg = NA,
    Schwerin = 18,
    `Ludwigslust-Parchim` = NA,
    `Landkreis Rostock` = NA,
    Rostock = 25,
    `Mecklenburgische Seenplatte` = 22,
    `Vorpommern-Rügen` = NA,
    `Vorpommern-Greifswald` = 28
  ) |> 
    tidyr::pivot_longer(
      Nordwestmecklenburg:`Vorpommern-Greifswald`,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2016,
      organization = "LOBBI",
      report_title = "Erneute Zunahme rechter Gewalt – LOBBI veröffentlicht Zahlen für 2016",
      year_published = 2017,
      url = "https://lobbi-mv.de/erneute-zunahme-rechter-gewalt-lobbi-veroeffentlicht-zahlen-fuer-2016/",
      access_date = "2025-11-20"
    )
  
  # https://lobbi-mv.de/wer-schweigt-stimmt-zu/
  jahr2015 <- tibble(
    Nordwestmecklenburg = NA,
    Schwerin = NA,
    `Ludwigslust-Parchim` = NA,
    `Landkreis Rostock` = 17,
    Rostock = 21,
    `Mecklenburgische Seenplatte` = NA,
    `Vorpommern-Rügen` = 20,
    `Vorpommern-Greifswald` = 23
  ) |> 
    tidyr::pivot_longer(
      Nordwestmecklenburg:`Vorpommern-Greifswald`,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2015,
      organization = "LOBBI",
      report_title = "Wer schweigt, stimmt zu",
      year_published = 2016,
      url = "https://lobbi-mv.de/wer-schweigt-stimmt-zu/",
      access_date = "2025-11-20"
    )
  
  # https://lobbi-mv.de/rechte-gewalt-in-mecklenburg-vorpommern-lobbi-veroeffentlicht-zahlen-fuer-2014/
  jahr2014 <- tibble(
    Nordwestmecklenburg = NA,
    Schwerin = 12,
    `Ludwigslust-Parchim` = NA,
    `Landkreis Rostock` = 10,
    Rostock = NA,
    `Mecklenburgische Seenplatte` = 12,
    `Vorpommern-Rügen` = 11,
    `Vorpommern-Greifswald` = 23
  ) |> 
    tidyr::pivot_longer(
      Nordwestmecklenburg:`Vorpommern-Greifswald`,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2014,
      organization = "LOBBI",
      report_title = "Rechte Gewalt in Mecklenburg-Vorpommern – LOBBI veröffentlicht Zahlen für 2014",
      year_published = 2015,
      url = "https://lobbi-mv.de/rechte-gewalt-in-mecklenburg-vorpommern-lobbi-veroeffentlicht-zahlen-fuer-2014/",
      access_date = "2025-11-20"
    )
  
  # https://lobbi-mv.de/rechte-gewalt-in-mecklenburg-vorpommern-lobbi-veroeffentlicht-zahlen-fuer-2013/
  jahr2013 <- tibble(
    Nordwestmecklenburg = 13,
    Schwerin = 3,
    `Ludwigslust-Parchim` = 83 - 13 - 3 - 23 - 12 - 4 - 6 - 13,
    `Landkreis Rostock` = 23,
    Rostock = 12,
    `Mecklenburgische Seenplatte` = 4,
    `Vorpommern-Rügen` = 6,
    `Vorpommern-Greifswald` = 13
  ) |> 
    tidyr::pivot_longer(
      Nordwestmecklenburg:`Vorpommern-Greifswald`,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2013,
      organization = "LOBBI",
      report_title = "Rechte Gewalt in Mecklenburg-Vorpommern – LOBBI veröffentlicht Zahlen für 2013",
      year_published = 2014,
      url = "https://lobbi-mv.de/rechte-gewalt-in-mecklenburg-vorpommern-lobbi-veroeffentlicht-zahlen-fuer-2013/",
      access_date = "2025-11-20"
    )
  
  lobbi_kreise <- 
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
      jahr2013
    ) 
}