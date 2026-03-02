load_zebra <- function(){
  jahr2024 <- tibble(
    Nordfriesland = 7,
    `Schleswig-Flensburg` = 6,
    Flensburg = 9,
    Dithmarschen = 8,
    Steinburg = 8,
    `Rendsburg-Eckernförde` = 8,
    Kiel = 25,
    Plön = 5,
    Segeberg = 4,
    Pinneberg = 27,
    Ostholstein = 6,
    Lübeck = 21,
    Stormarn = 18,
    `Herzogtum Lauenburg` = 4,
    Neumünster = 9
  ) |> 
    tidyr::pivot_longer(
      Nordfriesland:Neumünster,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2024,
      organization = "ZEBRA",
      report_title = "Monitoring 2024",
      year_published = 2025,
      url = "https://www.zebraev.de/monitoring-2024/",
      access_date = "2025-11-20"
    )
  
  jahr2023 <- tibble(
    Nordfriesland = 5,
    `Schleswig-Flensburg` = 6,
    Flensburg = 15,
    Dithmarschen = 2,
    Steinburg = 6,
    `Rendsburg-Eckernförde` = 6,
    Kiel = 25,
    Plön = 1,
    Segeberg = 7,
    Pinneberg = 22,
    Ostholstein = 8,
    Lübeck = 12,
    Stormarn = 8,
    `Herzogtum Lauenburg` = 7,
    Neumünster = 6
  ) |> 
    tidyr::pivot_longer(
      Nordfriesland:Neumünster,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2023,
      organization = "ZEBRA",
      report_title = "Monitoring 2023",
      year_published = 2024,
      url = "https://www.zebraev.de/monitoring2023/",
      access_date = "2025-11-20"
    )
  
  jahr2022 <- tibble(
    Nordfriesland = 3 + 4,
    `Schleswig-Flensburg` = 0,
    Flensburg = 3 + 14 + 1,
    Dithmarschen = 1 + 1,
    Steinburg = 6,
    `Rendsburg-Eckernförde` = 6 + 1,
    Kiel = 11 + 5 + 2,
    Plön = 1,
    Segeberg = 1 + 1,
    Pinneberg = 14,
    Ostholstein = 3 + 1,
    Lübeck = 6 + 5 + 1,
    Stormarn = 2 + 1,
    `Herzogtum Lauenburg` = 4 + 2 + 1,
    Neumünster = 2 + 1
  ) |> 
    tidyr::pivot_longer(
      Nordfriesland:Neumünster,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2022,
      organization = "ZEBRA",
      report_title = "Monitoring 2022",
      year_published = 2023,
      url = "https://www.zebraev.de/monitoring-2022/",
      access_date = "2025-11-20"
    )
  
  jahr2021 <- tibble(
    Nordfriesland = 3,
    `Schleswig-Flensburg` = 1 + 1,
    Flensburg = 4 + 1 + 1 + 1,
    Dithmarschen = 1,
    Steinburg = 4,
    `Rendsburg-Eckernförde` = 4,
    Kiel = 9 + 6,
    Plön = 1,
    Segeberg = 2 + 4 + 1,
    Pinneberg = 4 + 1,
    Ostholstein = 3 + 1,
    Lübeck = 6 + 3 + 1,
    Stormarn = 1,
    `Herzogtum Lauenburg` = 2 + 4,
    Neumünster = 4 + 3 + 1
  ) |> 
    tidyr::pivot_longer(
      Nordfriesland:Neumünster,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2021,
      organization = "ZEBRA",
      report_title = "Monitoring 2021",
      year_published = 2023,
      url = "https://www.zebraev.de/monitoring-2021/",
      access_date = "2025-11-20"
    )
  
  jahr2020 <- tibble(
    Nordfriesland = 5,
    `Schleswig-Flensburg` = 1 + 1,
    Flensburg = 3 + 1,
    Dithmarschen = 2 + 1 + 1,
    Steinburg = 3 + 1,
    `Rendsburg-Eckernförde` = 3 + 1,
    Kiel = 10 + 4 + 1 + 1,
    Plön = 3 + 1 + 1,
    Segeberg = 3 + 4 + 1,
    Pinneberg = 3 + 2,
    Ostholstein = 3,
    Lübeck = 1 + 3,
    Stormarn = 4 + 4,
    `Herzogtum Lauenburg` = 0,
    Neumünster = 4 + 1 + 2
  ) |> 
    tidyr::pivot_longer(
      Nordfriesland:Neumünster,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2020,
      organization = "ZEBRA",
      report_title = "Monitoring 2020",
      year_published = 2021,
      url = "https://www.zebraev.de/monitoring-2020/",
      access_date = "2025-11-20"
    )
  
  jahr2019 <- tibble(
    Nordfriesland = 1 + 1,
    `Schleswig-Flensburg` = 0,
    Flensburg = 2 + 3 + 1 + 1,
    Dithmarschen = 2,
    Steinburg = 1 + 1,
    `Rendsburg-Eckernförde` = 5,
    Kiel = 5 + 5 + 1,
    Plön = 2 + 1,
    Segeberg = 7 + 5,
    Pinneberg = 3 + 1,
    Ostholstein = 1,
    Lübeck = 2 + 1,
    Stormarn = 1 + 1,
    `Herzogtum Lauenburg` = 1,
    Neumünster = 1 + 1
  ) |> 
    tidyr::pivot_longer(
      Nordfriesland:Neumünster,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2019,
      organization = "ZEBRA",
      report_title = "Monitoring 2019",
      year_published = 2020,
      url = "https://www.zebraev.de/monitoring-2019/",
      access_date = "2025-11-20"
    )
  
  jahr2018 <- tibble(
    Nordfriesland = 3,
    `Schleswig-Flensburg` = 1,
    Flensburg = 1 + 1,
    Dithmarschen = 5,
    Steinburg = 5,
    `Rendsburg-Eckernförde` = 0,
    Kiel = 3 + 5 + 1,
    Plön = 0,
    Segeberg = 1 + 1 + 1,
    Pinneberg = 3 + 3 + 1,
    Ostholstein = 1,
    Lübeck = 3 + 2 + 1 + 1,
    Stormarn = 1 + 2,
    `Herzogtum Lauenburg` = 1,
    Neumünster = 4
  ) |> 
    tidyr::pivot_longer(
      Nordfriesland:Neumünster,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2018,
      organization = "ZEBRA",
      report_title = "Monitoring 2018",
      year_published = 2019,
      url = "https://www.zebraev.de/monitoring-2018/",
      access_date = "2025-11-20"
    )
  
  zebra <- 
    rbind(
      jahr2024,
      jahr2023,
      jahr2022,
      jahr2021,
      jahr2020,
      jahr2019,
      jahr2018
    )
  
  zebra <- 
    zebra |> 
    dplyr::mutate(
      county = case_match(
        county,
        "Flensburg" ~ "Flensburg, Stadt",
        "Kiel" ~ "Kiel, Landeshauptstadt",
        "Lübeck" ~ "Lübeck, Hansestadt",
        "Neumünster" ~ "Neumünster, Stadt",
        .default = county
      )
    ) |> 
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