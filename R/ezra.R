load_ezra <- function() {
  # 2024
  # https://ezra.de/wp-content/uploads/2025/04/2025-04-03_ezra_Jahresstatistik-2024_Pressemappe_ohne-Kontakte.pdf
  jahr2024 <- tibble(
    Erfurt = 46,
    Jena = 22,
    Gera = 19,
    Weimar = 16,
    `Landkreis Sonneberg` = 15,
    `Landkreis Nordhausen` = 10,
    `Saale-Holzland-Kreis` = 10,
    `Altenburger Land` = 9,
    `Ilm-Kreis` = 9,
    Suhl = 8,
    `Saalfeld-Rudolstadt` = 7,
    `Schmalkalden-Meinigen` = 7,
    `Unstrut-Hainich-Kreis` = 6,
    `Landkreis Gotha` = 5,
    Kyffhäuserkreis = 4,
    `Landkreis Hildburghausen` = 3,
    `Saale-Orla-Kreis` = 3,
    `Landkreis Greiz` = 2,
    `Weimarer Land` = 2,
    Eichsfeld = 1,
    Eisenach = 1,
    `Landkreis Sömmerda` = 0,
    Wartburgkreis = 0,
    Unbekannt = 1
  ) |>
    tidyr::pivot_longer(
      Erfurt:Unbekannt,
      names_to = "county",
      values_to = "incidents"
    ) |>
    dplyr::mutate(
      year = 2024,
      organization = "ezra",
      report_title = "Jahresstatistik 2024",
      year_published = 2025,
      url = "https://ezra.de/wp-content/uploads/2025/04/2025-04-03_ezra_Jahresstatistik-2024_Pressemappe_ohne-Kontakte.pdf",
      access_date = "2025-11-20"
    )

  jahr2023 <- tibble(
    Erfurt = 40,
    Jena = 16,
    Gera = 9,
    Weimar = 18,
    `Landkreis Sonneberg` = 20,
    `Landkreis Nordhausen` = 5,
    `Saale-Holzland-Kreis` = 6,
    `Altenburger Land` = 6,
    `Ilm-Kreis` = 8,
    Suhl = 1,
    `Saalfeld-Rudolstadt` = 4,
    `Schmalkalden-Meinigen` = 8,
    `Unstrut-Hainich-Kreis` = 1,
    `Landkreis Gotha` = 4,
    Kyffhäuserkreis = 3,
    `Landkreis Hildburghausen` = 1,
    `Saale-Orla-Kreis` = 2,
    `Landkreis Greiz` = 8,
    `Weimarer Land` = 3,
    Eichsfeld = 4,
    Eisenach = 9,
    `Landkreis Sömmerda` = 1,
    Wartburgkreis = 2,
    Unbekannt = 2
  ) |>
    tidyr::pivot_longer(
      Erfurt:Unbekannt,
      names_to = "county",
      values_to = "incidents"
    ) |>
    dplyr::mutate(
      year = 2023,
      organization = "ezra",
      report_title = "Jahresstatistik 2024",
      year_published = 2025,
      url = "https://ezra.de/wp-content/uploads/2025/04/2025-04-03_ezra_Jahresstatistik-2024_Pressemappe_ohne-Kontakte.pdf",
      access_date = "2025-11-20"
    )

  jahr2022 <- tibble(
    Erfurt = 57,
    Jena = 21,
    Gera = 21,
    Weimar = 16,
    `Landkreis Sonneberg` = 4,
    `Landkreis Nordhausen` = 4,
    `Saale-Holzland-Kreis` = 4,
    `Altenburger Land` = 2,
    `Ilm-Kreis` = 16,
    Suhl = 2,
    `Saalfeld-Rudolstadt` = 7,
    `Schmalkalden-Meinigen` = 2,
    `Unstrut-Hainich-Kreis` = 5,
    `Landkreis Gotha` = 3,
    Kyffhäuserkreis = 0,
    `Landkreis Hildburghausen` = 2,
    `Saale-Orla-Kreis` = 3,
    `Landkreis Greiz` = 1,
    `Weimarer Land` = 3,
    Eichsfeld = 4,
    Eisenach = 4,
    `Landkreis Sömmerda` = 3,
    Wartburgkreis = 3,
    Unbekannt = 2
  ) |>
    tidyr::pivot_longer(
      Erfurt:Unbekannt,
      names_to = "county",
      values_to = "incidents"
    ) |>
    dplyr::mutate(
      year = 2022,
      organization = "ezra",
      report_title = "Opferberatungsstelle ezra registriert deutlich mehr rechte Gewalttaten 2023 in Thüringen als bislang bekannt: Rassistische und antisemitische Gewalt erreichen jeweils einen historischen Höchststand",
      year_published = 2024,
      url = "https://ezra.de/opferberatungsstelle-ezra-registriert-deutlich-mehr-rechte-gewalttaten-2023-in-thueringen-als-bislang-bekannt-rassistische-und-antisemitische-gewalt-erreichen-jeweils-einen-historischen-hoe/",
      access_date = "2025-11-20"
    )

  jahr2021 <- tibble(
    Erfurt = 28,
    Jena = 17,
    Gera = 9,
    Weimar = 11,
    `Landkreis Sonneberg` = 1,
    `Landkreis Nordhausen` = 5,
    `Saale-Holzland-Kreis` = 3,
    `Altenburger Land` = 4,
    `Ilm-Kreis` = 4,
    Suhl = 1,
    `Saalfeld-Rudolstadt` = 6,
    `Schmalkalden-Meinigen` = 4,
    `Unstrut-Hainich-Kreis` = 6,
    `Landkreis Gotha` = 7,
    Kyffhäuserkreis = 2,
    `Landkreis Hildburghausen` = 1,
    `Saale-Orla-Kreis` = 2,
    `Landkreis Greiz` = 3,
    `Weimarer Land` = 1,
    Eichsfeld = 2,
    Eisenach = 3,
    `Landkreis Sömmerda` = 4,
    Wartburgkreis = 0,
    Unbekannt = 0
  ) |>
    tidyr::pivot_longer(
      Erfurt:Unbekannt,
      names_to = "county",
      values_to = "incidents"
    ) |>
    dplyr::mutate(
      year = 2021,
      organization = "ezra",
      report_title = "ezra Jahresstatistik 2022",
      year_published = 2023,
      url = "https://ezra.de/wp-content/uploads/2023/04/Pressemappe-Jahresstatisti-2022.pdf",
      access_date = "2025-11-20"
    )

  jahr2020 <- tibble(
    Erfurt = 29,
    Jena = 13,
    Gera = 6,
    Weimar = 3,
    `Landkreis Sonneberg` = 3,
    `Landkreis Nordhausen` = 2,
    `Saale-Holzland-Kreis` = 3,
    `Altenburger Land` = 4,
    `Ilm-Kreis` = 0,
    Suhl = 6,
    `Saalfeld-Rudolstadt` = 4,
    `Schmalkalden-Meinigen` = 4,
    `Unstrut-Hainich-Kreis` = 3,
    `Landkreis Gotha` = 1,
    Kyffhäuserkreis = 0,
    `Landkreis Hildburghausen` = 1,
    `Saale-Orla-Kreis` = 3,
    `Landkreis Greiz` = 0,
    `Weimarer Land` = 4,
    Eichsfeld = 2,
    Eisenach = 4,
    `Landkreis Sömmerda` = 0,
    Wartburgkreis = 2,
    Unbekannt = 0
  ) |>
    tidyr::pivot_longer(
      Erfurt:Unbekannt,
      names_to = "county",
      values_to = "incidents"
    ) |>
    dplyr::mutate(
      year = 2020,
      organization = "ezra",
      report_title = "Jahresstatistik 2021",
      year_published = 2022,
      url = "https://ezra.de/wp-content/uploads/2022/04/Pressemappe_ezra_Jahresstatistik2021.pdf",
      access_date = "2025-11-20"
    )

  jahr2019 <- tibble(
    Erfurt = 31,
    Jena = 15,
    Gera = 4,
    Weimar = 4,
    `Landkreis Sonneberg` = 1,
    `Landkreis Nordhausen` = 2,
    `Saale-Holzland-Kreis` = 2,
    `Altenburger Land` = 2,
    `Ilm-Kreis` = 6,
    Suhl = 0,
    `Saalfeld-Rudolstadt` = 10,
    `Schmalkalden-Meinigen` = 2,
    `Unstrut-Hainich-Kreis` = 3,
    `Landkreis Gotha` = 5,
    Kyffhäuserkreis = 0,
    `Landkreis Hildburghausen` = 1,
    `Saale-Orla-Kreis` = 6,
    `Landkreis Greiz` = 0,
    `Weimarer Land` = 0,
    Eichsfeld = 2,
    Eisenach = 7,
    `Landkreis Sömmerda` = 1,
    Wartburgkreis = 3,
    Unbekannt = 0
  ) |>
    tidyr::pivot_longer(
      Erfurt:Unbekannt,
      names_to = "county",
      values_to = "incidents"
    ) |>
    dplyr::mutate(
      year = 2019,
      organization = "ezra",
      report_title = "Jahresstatistik 2019",
      year_published = 2020,
      url = "https://ezra.de/wp-content/uploads/2020/03/Pressemappe_ezra_20-03-17_ohne-Handynummer.pdf",
      access_date = "2025-11-20"
    )

  jahr2018 <- tibble(
    Erfurt = 27,
    Jena = 11,
    Gera = 1,
    Weimar = 5,
    `Landkreis Sonneberg` = 7,
    `Landkreis Nordhausen` = 8,
    `Saale-Holzland-Kreis` = 6,
    `Altenburger Land` = 3,
    `Ilm-Kreis` = 9,
    Suhl = 0,
    `Saalfeld-Rudolstadt` = 26,
    `Schmalkalden-Meinigen` = 3,
    `Unstrut-Hainich-Kreis` = 7,
    `Landkreis Gotha` = 4,
    Kyffhäuserkreis = 4,
    `Landkreis Hildburghausen` = 9,
    `Saale-Orla-Kreis` = 3,
    `Landkreis Greiz` = 3,
    `Weimarer Land` = 6,
    Eichsfeld = 6,
    Eisenach = 14,
    `Landkreis Sömmerda` = 4,
    Wartburgkreis = 0,
    Unbekannt = 0
  ) |>
    tidyr::pivot_longer(
      Erfurt:Unbekannt,
      names_to = "county",
      values_to = "incidents"
    ) |>
    dplyr::mutate(
      year = 2018,
      organization = "ezra",
      report_title = "Jahresstatistik 2018",
      year_published = 2019,
      url = "https://ezra.de/jahresstatistik2018/",
      access_date = "2025-11-20"
    )

  jahr2017 <- tibble(
    Erfurt = 41,
    Jena = 18,
    Gera = 9,
    Weimar = 6,
    `Landkreis Sonneberg` = 0,
    `Landkreis Nordhausen` = 5,
    `Saale-Holzland-Kreis` = 7,
    `Altenburger Land` = 1,
    `Ilm-Kreis` = 5,
    Suhl = 1,
    `Saalfeld-Rudolstadt` = 8,
    `Schmalkalden-Meinigen` = 4,
    `Unstrut-Hainich-Kreis` = 3,
    `Landkreis Gotha` = 7,
    Kyffhäuserkreis = 6,
    `Landkreis Hildburghausen` = 0,
    `Saale-Orla-Kreis` = 2,
    `Landkreis Greiz` = 1,
    `Weimarer Land` = 4,
    Eichsfeld = 6,
    Eisenach = 9,
    `Landkreis Sömmerda` = 1,
    Wartburgkreis = 5,
    Unbekannt = 0
  ) |>
    tidyr::pivot_longer(
      Erfurt:Unbekannt,
      names_to = "county",
      values_to = "incidents"
    ) |>
    dplyr::mutate(
      year = 2017,
      organization = "ezra",
      report_title = "Rassistische Gewalt im Jahr 2017 in Thüringen weiter auf Rekordhoch: Opferberatungsstelle ezra veröffentlicht Jahresstatistik",
      year_published = 2018,
      url = "https://ezra.de/wp-content/uploads/2018/03/ezra_diagramme_2017.pdf",
      access_date = "2025-11-20"
    )

  # 2016
  # https://www.idz-jena.de/wsddet/wsd1-9

  jahr2016 <- tibble(
    Erfurt = 31,
    Jena = 16,
    Gera = 8,
    Weimar = 4,
    `Landkreis Sonneberg` = 1,
    `Landkreis Nordhausen` = 7,
    `Saale-Holzland-Kreis` = 6,
    `Altenburger Land` = 7,
    `Ilm-Kreis` = 8,
    Suhl = 0,
    `Saalfeld-Rudolstadt` = 23,
    `Schmalkalden-Meinigen` = 3,
    `Unstrut-Hainich-Kreis` = 2,
    `Landkreis Gotha` = 4,
    Kyffhäuserkreis = 0,
    `Landkreis Hildburghausen` = 1,
    `Saale-Orla-Kreis` = 11,
    `Landkreis Greiz` = 9,
    `Weimarer Land` = 3,
    Eichsfeld = 4,
    Eisenach = 3,
    `Landkreis Sömmerda` = 8,
    Wartburgkreis = 2,
    Unbekannt = 0
  ) |>
    tidyr::pivot_longer(
      Erfurt:Unbekannt,
      names_to = "county",
      values_to = "incidents"
    ) |>
    dplyr::mutate(
      year = 2016,
      organization = "ezra",
      report_title = "Rechte, rassistische und antisemitische Gewalt in Thüringen – Entwicklungen, Analysen und Handlungsfelder für die Unterstützung Betroffener",
      year_published = 2017,
      url = "https://www.idz-jena.de/fileadmin/user_upload/PDFS_WsD1/Artikel_B%C3%BCttner.pdf",
      access_date = "2025-11-20"
    )

  # 2015
  # https://denkbunt-thueringen.de/wp-content/uploads/2016/02/Pressemappe.pdf
  jahr2015 <- tibble(
    Erfurt = 23,
    Jena = 10,
    Gera = 7,
    Weimar = 7,
    `Landkreis Sonneberg` = 2,
    `Landkreis Nordhausen` = 4,
    `Saale-Holzland-Kreis` = 8,
    `Altenburger Land` = 2,
    `Ilm-Kreis` = 3,
    Suhl = 3,
    `Saalfeld-Rudolstadt` = 12,
    `Schmalkalden-Meinigen` = 2,
    `Unstrut-Hainich-Kreis` = 2,
    `Landkreis Gotha` = 7,
    Kyffhäuserkreis = 4,
    `Landkreis Hildburghausen` = 0,
    `Saale-Orla-Kreis` = 1,
    `Landkreis Greiz` = 6,
    `Weimarer Land` = 0,
    Eichsfeld = 6,
    Eisenach = 4,
    `Landkreis Sömmerda` = 7,
    Wartburgkreis = 1,
    Unbekannt = 0
  ) |>
    tidyr::pivot_longer(
      Erfurt:Unbekannt,
      names_to = "county",
      values_to = "incidents"
    ) |>
    dplyr::mutate(
      year = 2015,
      organization = "ezra",
      report_title = "Jahresstatistik 2015",
      year_published = 2016,
      url = "https://denkbunt-thueringen.de/wp-content/uploads/2016/02/Pressemappe.pdf",
      access_date = "2025-11-20"
    )

  ezra <-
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
    )

  ezra <-
    ezra |>
    dplyr::mutate(
      county = case_match(
        county,
        "Erfurt" ~ "Erfurt, Stadt",
        "Jena" ~ "Jena, Stadt",
        "Gera" ~ "Gera, Stadt",
        "Weimar" ~ "Weimar, Stadt",
        "Landkreis Sonneberg" ~ "Sonneberg",
        "Landkreis Nordhausen" ~ "Nordhausen",
        "Suhl" ~ "Suhl, Stadt",
        "Landkreis Gotha" ~ "Gotha",
        "Landkreis Hildburghausen" ~ "Hildburghausen",
        "Landkreis Greiz" ~ "Greiz",
        "Eisenach" ~ "Wartburgkreis",
        "Landkreis Sömmerda" ~ "Sömmerda",
        .default = county
      )
    ) |>
    dplyr::group_by(
      county,
      year,
      organization,
      report_title,
      year_published,
      url,
      access_date
    ) |>
    dplyr::summarise(incidents = sum(incidents, na.rm = TRUE)) |>
    dplyr::ungroup() |>
    dplyr::select(
      county,
      incidents,
      year,
      organization,
      report_title,
      year_published,
      url,
      access_date
    )
}
