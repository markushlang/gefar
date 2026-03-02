load_opferperspektive <- function(){
  i <- 2024:2002
  header <- paste0("year",i)
  
  opferperspektive <- tibble::tribble(
    ~V1,   ~V2,   ~V3,   ~V4,   ~V5,   ~V6,   ~V7,   ~V8,   ~V9,  ~V10,  ~V11,  ~V12,  ~V13,  ~V14,  ~V15,  ~V16,  ~V17,  ~V18,  ~V19,  ~V20,  ~V21,  ~V22,  ~V23,  ~V24,
    "Landkreis / Kreisfreie Stadt", 2024L, 2023L, 2022L, 2021L, 2020L, 2019L, 2018L, 2017L, 2016L, 2015L, 2014L, 2013L, 2012L, 2011L, 2010L, 2009L, 2008L, 2007L, 2006L, 2005L, 2004L, 2003L, 2002L,
    "Barnim",   21L,   16L,   10L,    9L,    7L,    9L,   13L,   11L,    5L,    6L,    8L,    6L,    6L,    4L,    2L,    3L,    2L,    5L,    7L,    6L,    3L,    6L,   10L,
    "Brandenburg an der Havel, Stadt",    2L,    1L,   10L,    7L,    3L,    7L,    6L,    5L,    5L,    5L,    2L,    4L,    3L,    2L,    2L,    0L,    3L,    1L,    1L,    2L,    2L,    1L,    1L,
    "Cottbus, Stadt",   30L,   19L,   19L,   16L,   12L,   14L,   35L,   32L,   41L,   28L,   10L,    5L,    7L,   10L,   19L,   13L,    5L,   13L,    7L,    9L,    9L,    9L,   13L,
    "Dahme-Spreewald",   18L,   24L,    7L,   16L,    5L,    6L,   10L,    4L,    4L,   10L,    4L,    0L,    4L,    3L,    3L,    4L,    4L,    6L,   13L,    9L,    7L,    3L,   12L,
    "Elbe-Elster",    8L,    5L,    1L,    5L,    7L,    1L,    2L,    5L,    5L,    5L,    4L,    1L,    0L,    1L,    3L,    2L,    1L,   10L,    1L,    5L,    1L,    2L,    1L,
    "Frankfurt (Oder), Stadt",   18L,   16L,    6L,    4L,    1L,    3L,    6L,    5L,   16L,    8L,    3L,    2L,    6L,   11L,    0L,    5L,    5L,    9L,   13L,    2L,    6L,    7L,    5L,
    "Havelland",    5L,    9L,    4L,    5L,    6L,    6L,    3L,    2L,   11L,    9L,    4L,    0L,    3L,    2L,    2L,   10L,    6L,   13L,   11L,   17L,   24L,   18L,   14L,
    "Märkisch-Oderland",   14L,   22L,   17L,    8L,    7L,    9L,    9L,    2L,   13L,    9L,    3L,    4L,    2L,    7L,    7L,    8L,    8L,    9L,    3L,    6L,   15L,    7L,    4L,
    "Oberhavel",   29L,   25L,    7L,   10L,    7L,   18L,   18L,   12L,   11L,   17L,    7L,    1L,    3L,    4L,    8L,    1L,    8L,   12L,   10L,    7L,    5L,    6L,    6L,
    "Oberspreewald-Lausitz",    5L,    6L,    2L,    7L,    0L,    1L,    5L,    7L,    6L,    5L,    5L,    2L,    6L,    3L,    2L,    4L,    2L,    3L,    2L,    4L,    4L,    1L,    7L,
    "Oder-Spree",   23L,   12L,    9L,    6L,    8L,    7L,    2L,    9L,    9L,    7L,    6L,    2L,    5L,    5L,    3L,    3L,    6L,    9L,    7L,   15L,   12L,    1L,    3L,
    "Ostprignitz-Ruppin",   15L,   19L,   12L,    5L,   10L,    5L,    4L,   16L,   21L,   16L,    3L,    4L,    9L,   13L,   15L,    7L,    6L,    8L,    7L,    9L,    7L,    6L,    9L,
    "Potsdam, Stadt",   21L,   11L,   11L,   18L,   15L,   17L,   11L,   11L,    9L,   13L,    8L,   12L,   10L,    7L,    7L,   12L,   17L,   14L,   22L,   27L,   15L,   15L,   12L,
    "Potsdam-Mittelmark",   10L,   10L,    4L,    2L,    8L,    6L,    5L,    7L,    6L,    5L,    3L,    2L,    2L,    3L,    3L,    4L,    2L,    8L,    9L,    8L,    7L,    6L,    2L,
    "Prignitz",   10L,    7L,    3L,    4L,    4L,    5L,    5L,    8L,    5L,    7L,    3L,    3L,    2L,    1L,    4L,    3L,    4L,    3L,    2L,    3L,    1L,    5L,    4L,
    "Spree-Neiße",    7L,    8L,    5L,    8L,    7L,    2L,    7L,    8L,   27L,   29L,    9L,   20L,   10L,    4L,   16L,    8L,   10L,   13L,    7L,    0L,    1L,    5L,   15L,
    "Teltow-Fläming",   13L,   11L,    3L,   11L,    5L,    8L,    6L,   14L,   11L,    8L,    4L,    4L,    8L,    2L,    7L,    6L,    4L,    9L,   10L,    5L,   10L,    4L,    3L,
    "Uckermark",   24L,   21L,    8L,    9L,   18L,   18L,   27L,   13L,   16L,   16L,    6L,    6L,   10L,    5L,    5L,    6L,    9L,   14L,    8L,    6L,    8L,   15L,    8L
  ) |> 
    dplyr::slice(2:19) |> 
    dplyr::rename_with(~ c("Kreis",header), .cols = everything())  |> 
    tidyr::pivot_longer(
      year2002:year2024,
      names_to = "year",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = as.numeric(str_remove_all(year, "year"))
    ) |> 
    dplyr::mutate(
      organization = "Opferperspektive",
      report_title = "Zahl rechter Gewalttaten nach Landkreisen und kreisfreien Städten",
      year_published = 2025,
      url = "https://www.opferperspektive.de/rechte-angriffe/statistik-brandenburg/statistik-rechter-gewalt",
      access_date = "2025-11-20"
    ) |> 
    dplyr::select(
      county = Kreis,
      incidents,
      year,
      organization,
      report_title,
      year_published,
      url,
      access_date
    )
}