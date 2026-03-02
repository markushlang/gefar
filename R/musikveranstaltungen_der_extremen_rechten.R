load_far_right_musical_events <- function() {
  # Musikveranstaltungen der extrem Rechten
  # Informationen über eine offene Ankündigung bzw. Durchführung

  # 2013-Q2-2024-Q4

  # 2024-Q4 - BT-Drucksache 20/14657 ----
  # https://dserver.bundestag.de/btd/20/146/2014657.pdf
  musikveranstaltungen2024_Q4 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "2014657.pdf"
    )

  musikveranstaltungen2024_Q4 <-
    musikveranstaltungen2024_Q4 |>
    tabulapdf::extract_tables()

  konzerte2024_Q4 <-
    musikveranstaltungen2024_Q4[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/14657",
      Art = "Konzert"
    ) |>
    dplyr::rename(Auftretende = Akteure)

  sonstige_musikveranstaltungen2024_Q4 <-
    musikveranstaltungen2024_Q4[[2]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/14657",
      Art = "sonstige Musikveranstaltung"
    ) |>
    dplyr::rename(Auftretende = Akteure)

  # 2024-Q3 - BT-Drucksache 20/13557 ----
  # https://dserver.bundestag.de/btd/20/135/2013557.pdf
  musikveranstaltungen2024_Q3 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "2013557.pdf"
    )

  musikveranstaltungen2024_Q3 <-
    musikveranstaltungen2024_Q3 |>
    tabulapdf::extract_tables()

  konzerte2024_Q3 <-
    musikveranstaltungen2024_Q3[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/13557",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2024_Q3 <-
    musikveranstaltungen2024_Q3[[3]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/13557",
      Art = "sonstige Musikveranstaltung"
    )

  # 2024-Q2 - BT-Drucksache 20/12531 ----
  musikveranstaltungen2024_Q2 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "2012531.pdf"
    )

  musikveranstaltungen2024_Q2 <-
    musikveranstaltungen2024_Q2 |>
    tabulapdf::extract_tables()

  konzerte2024_Q2 <-
    musikveranstaltungen2024_Q2[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/12531",
      Art = "Konzert"
    ) |>
    dplyr::rename(Auftretende = Auftritt)

  sonstige_musikveranstaltungen2024_Q2 <-
    musikveranstaltungen2024_Q2[[3]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/12531",
      Art = "sonstige Musikveranstaltung"
    ) |>
    dplyr::rename(Auftretende = Auftritt)

  # 2024-Q1 - BT-Drucksache 20/11331 ----
  musikveranstaltungen2024_Q1 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "2011331.pdf"
    )

  musikveranstaltungen2024_Q1 <-
    musikveranstaltungen2024_Q1 |>
    tabulapdf::extract_tables()

  konzerte2024_Q1 <-
    musikveranstaltungen2024_Q1[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/11331",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2024_Q1 <-
    musikveranstaltungen2024_Q1[[3]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/11331",
      Art = "sonstige Musikveranstaltung"
    )

  # 2023-Q3 - BT-Drucksache 20/9180 ----
  # https://dserver.bundestag.de/btd/20/091/2009180.pdf
  musikveranstaltungen2023_Q3 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "2009180.pdf"
    )

  musikveranstaltungen2023_Q3 <-
    musikveranstaltungen2023_Q3 |>
    tabulapdf::extract_tables()

  konzerte2023_Q3 <-
    musikveranstaltungen2023_Q3[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/9180",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2023_Q3 <-
    musikveranstaltungen2023_Q3[[3]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/9180",
      Art = "sonstige Musikveranstaltung"
    )

  sonstige_musikveranstaltungen2023_Q3_ergaenzung <-
    tibble(
      Datum = c(
        "01.07.2023",
        "07.07.2023",
        "16.07.2023",
        "22.07.2023",
        "29.07.2023",
        "05.08.2023",
        "11.08.2023",
        "12.08.2023"
      ),
      Ort = c(
        "Riesa",
        "Gera-Leumnitz",
        "Schwanebeck",
        "Grünewald",
        "Raum Erzgebirge",
        "Sankt Georgen",
        "Region Altmark",
        "Berlin"
      ),
      Land = c(
        "SN",
        "TH",
        "ST",
        "BB",
        "SN",
        "BW",
        "ST",
        "BE"
      ),
      Organisator = c(
        "„Deutsche Stimme Verlag“",
        "Einzelperson",
        "Einzelperson",
        "Einzelperson",
        "„Junge Nationalisten“ (JN)",
        "„Brothers of Honour“",
        "unbekannt",
        "Einzelperson"
      ),
      Auftretende = c(
        "„Kavalier“, Einzelperson",
        "Einzelperson",
        "„Eidstreu“",
        "„Kavalier“",
        "Einzelperson",
        "Keine offenen Erkenntnisse",
        "„Visionär“",
        "„Lunikoff“, „Unbeliebte
Jungs“, „Farmer John“,
„Griffin“"
      )
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/9180",
      Art = "sonstige Musikveranstaltung"
    )

  sonstige_musikveranstaltungen2023_Q3 <-
    rbind(
      sonstige_musikveranstaltungen2023_Q3_ergaenzung,
      sonstige_musikveranstaltungen2023_Q3
    )

  # 2023-Q2 - BT-Drucksache 20/8010 ----
  # https://dserver.bundestag.de/btd/20/080/2008010.pdf
  musikveranstaltungen2023_Q2 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "2008010.pdf"
    )

  musikveranstaltungen2023_Q2 <-
    musikveranstaltungen2023_Q2 |>
    tabulapdf::extract_tables()

  konzerte2023_Q2 <-
    musikveranstaltungen2023_Q2[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/8010",
      Art = "Konzert"
    ) |>
    # Nachmeldungen
    tibble::add_row(
      Datum = "18.02.2023",
      Ort = "Öhringen",
      Land = "Baden-Württemberg",
      Auftretende = "„Hard & Smart“",
      Quelle = "BT-Drucksache 20/8010",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2023_Q2 <-
    musikveranstaltungen2023_Q2[[3]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/8010",
      Art = "sonstige Musikveranstaltung"
    )

  # 2023-Q1 - BT-Drucksache 20/6802 ----
  # https://dserver.bundestag.de/btd/20/068/2006802.pdf
  musikveranstaltungen2023_Q1 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "2006802.pdf"
    )

  musikveranstaltungen2023_Q1 <-
    musikveranstaltungen2023_Q1 |>
    tabulapdf::extract_tables()

  konzerte2023_Q1 <-
    musikveranstaltungen2023_Q1[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/6802",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2023_Q1 <-
    musikveranstaltungen2023_Q1[[3]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/6802",
      Art = "sonstige Musikveranstaltung"
    ) |>
    # Nachmeldungen
    tibble::add_row(
      Datum = "12.11.2022",
      Ort = "Trier",
      Land = "Rheinland-Pfalz",
      Organisator = "NPD Kreisverband Trier",
      Auftretende = "„Mjöllnir“",
      Quelle = "BT-Drucksache 20/5712",
      Art = "Konzert"
    )

  # 2022-Q4 - BT-Drucksache 20/5712 ----
  # https://dserver.bundestag.de/btd/20/057/2005712.pdf
  musikveranstaltungen2022_Q4 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "2005712.pdf"
    )

  musikveranstaltungen2022_Q4 <-
    musikveranstaltungen2022_Q4 |>
    tabulapdf::extract_tables()

  konzerte2022_Q4 <-
    musikveranstaltungen2022_Q4[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/5712",
      Art = "Konzert"
    ) |>
    dplyr::rename(Auftretende = Interpreten)

  sonstige_musikveranstaltungen2022_Q4 <-
    musikveranstaltungen2022_Q4[[3]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/5712",
      Art = "sonstige Musikveranstaltung"
    )

  sonstige_musikveranstaltungen2022_Q4_ergaenzung <-
    musikveranstaltungen2022_Q4[[4]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/5712",
      Art = "sonstige Musikveranstaltung"
    )


  sonstige_musikveranstaltungen2022_Q4 <-
    rbind(
      sonstige_musikveranstaltungen2022_Q4,
      sonstige_musikveranstaltungen2022_Q4_ergaenzung
    )

  sonstige_musikveranstaltungen2022_Q4 <-
    sonstige_musikveranstaltungen2022_Q4 |>
    # Nachmeldungen
    tibble::add_row(
      Datum = "06.08.2022",
      Ort = "Guben",
      Land = "Brandenburg",
      Organisator = "unbekannt",
      Interpreten = "Unbekannter Liedermacher",
      Quelle = "BT-Drucksache 20/5712",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "17.09.2022",
      Ort = "Neukirch",
      Land = "Sachsen-Anhalt",
      Organisator = "unbekannt",
      Interpreten = "Mehrere Solo-Interpretinnen/-Interpreten",
      Quelle = "BT-Drucksache 20/5712",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "17.09.2022",
      Ort = "Gülzow-Prüzen",
      Land = "Mecklenburg-Vorpommern",
      Organisator = "unbekannt",
      Interpreten = "„Ungebetene Gäste“, „DJT 88“, unbekannter Liedermacher",
      Quelle = "BT-Drucksache 20/5712",
      Art = "sonstige Musikveranstaltung"
    ) |>
    dplyr::rename(Auftretende = Interpreten)

  # 2022-Q3 - BT-Drucksache 20/4245 ----
  # https://dserver.bundestag.de/btd/20/042/2004245.pdf
  musikveranstaltungen2022_Q3 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "2004245.pdf"
    )

  musikveranstaltungen2022_Q3 <-
    musikveranstaltungen2022_Q3 |>
    tabulapdf::extract_tables()

  konzerte2022_Q3 <-
    musikveranstaltungen2022_Q3[[2]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/4245",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2022_Q3 <-
    musikveranstaltungen2022_Q3[[3]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/4245",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "14.05.2022",
      Ort = "Schwedt",
      Land = "Brandenburg",
      Organisator = "unbekannt",
      Auftretende = "unbekannt",
      Quelle = "BT-Drucksache 20/4245",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "30.06.2022",
      Ort = "Raum Enzkreis",
      Land = "Baden-Württemberg",
      Organisator = "unbekannt",
      Auftretende = "„Mjölnir“",
      Quelle = "BT-Drucksache 20/4245",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "14.05.2022",
      Ort = "Hemer",
      Land = "Nordrhein-Westfalen",
      Organisator = "Voice of Anger",
      Auftretende = "„Non Plus Ultra“, „Defender“, eine weitere Band",
      Quelle = "BT-Drucksache 20/4245",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "17.06.2022",
      Ort = "Eschede",
      Land = "Niedersachsen",
      Organisator = "JN Niedersachsen",
      Auftretende = "Unbekannter Liedermacher",
      Quelle = "BT-Drucksache 20/4245",
      Art = "sonstige Musikveranstaltung"
    )

  # 2022-Q2 - BT-Drucksache 20/3000 ----
  # https://dserver.bundestag.de/btd/20/030/2003000.pdf
  musikveranstaltungen2022_Q2 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "2003000.pdf"
    )

  musikveranstaltungen2022_Q2 <-
    musikveranstaltungen2022_Q2 |>
    tabulapdf::extract_tables()

  konzerte2022_Q2 <-
    musikveranstaltungen2022_Q2[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/3000",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2022_Q2 <-
    musikveranstaltungen2022_Q2[[2]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/4245",
      Art = "sonstige Musikveranstaltung"
    )

  # 2022-Q1 - BT-Drucksache 20/1924 ----
  # https://dserver.bundestag.de/btd/20/019/2001924.pdf
  musikveranstaltungen2022_Q1 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "2001924.pdf"
    )

  musikveranstaltungen2022_Q1 <-
    musikveranstaltungen2022_Q1 |>
    tabulapdf::extract_tables()

  konzerte2022_Q1 <-
    musikveranstaltungen2022_Q1[[2]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/1924",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2022_Q1 <-
    musikveranstaltungen2022_Q1[[3]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/1924",
      Art = "sonstige Musikveranstaltung"
    ) |>
    # Nachmeldungen
    tibble::add_row(
      Datum = "04.09.2021",
      Ort = "Frankenberg",
      Land = "Sachsen",
      Organisator = "unbekannt",
      Auftretende = "Kategorie C",
      Quelle = "BT-Drucksache 20/1924",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "25.09.2021",
      Ort = "Neumünster",
      Land = "Schleswig-Holstein",
      Organisator = "unbekannt",
      Auftretende = "unbekannt",
      Quelle = "BT-Drucksache 20/1924",
      Art = "Konzert"
    )

  # 2021-Q4 - BT-Drucksache 20/676 ----
  # https://dserver.bundestag.de/btd/20/006/2000676.pdf
  musikveranstaltungen2021_Q4 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "2000676.pdf"
    )

  musikveranstaltungen2021_Q4 <-
    musikveranstaltungen2021_Q4 |>
    tabulapdf::extract_tables()

  konzerte2021_Q4 <-
    musikveranstaltungen2021_Q4[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/676",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2021_Q4 <-
    musikveranstaltungen2021_Q4[[2]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/676",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "28.08.2021",
      Ort = "Landkreis Oder-Spree",
      Land = "Brandenburg",
      Organisator = "unbekannt",
      Auftretende = "Oldschool Rockerz",
      Quelle = "BT-Drucksache 20/676",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "31.07.2021",
      Ort = "Gransee",
      Land = "Brandenburg",
      Organisator = "Hammerskins",
      Auftretende = "ein Liedermacher",
      Quelle = "BT-Drucksache 20/676",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "September 2021",
      Ort = "Landkreis Oder-Spree",
      Land = "Brandenburg",
      Organisator = "Kameradschaft Kommando Wehrwolf",
      Auftretende = "Resolut",
      Quelle = "BT-Drucksache 20/676",
      Art = "sonstige Musikveranstaltung"
    )

  # 2021-Q3 - BT-Drucksache 20/121 ----
  # https://dserver.bundestag.de/btd/20/001/2000121.pdf
  musikveranstaltungen2021_Q3 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "2000121.pdf"
    )

  musikveranstaltungen2021_Q3 <-
    musikveranstaltungen2021_Q3 |>
    tabulapdf::extract_tables()

  konzerte2021_Q3 <-
    musikveranstaltungen2021_Q3[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/121",
      Art = "Konzert"
    ) |>
    dplyr::mutate(
      Auftretende = ifelse(Datum == "07.08.2021", "„True Aggression“, „Überzeugungstäter Vogtland“,„Volksnah“", Auftretende)
    ) |>
    tidyr::drop_na(Datum)

  sonstige_musikveranstaltungen2021_Q3 <-
    musikveranstaltungen2021_Q3[[2]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/121",
      Art = "sonstige Musikveranstaltung"
    ) |>
    dplyr::mutate(
      Ort = ifelse(Datum == "03.07.2021", "Raum Franken/Südthüringen", Ort),
      Ort = ifelse(Datum == "27.08.2021", "Thale OT Friedrichsbrunn", Ort)
    ) |>
    tidyr::drop_na(Datum)

  # 2021-Q2 - BT-Drucksache 19/32159 ----
  # https://dserver.bundestag.de/btd/19/321/1932159.pdf
  musikveranstaltungen2021_Q2 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1932159.pdf"
    )

  musikveranstaltungen2021_Q2 <-
    musikveranstaltungen2021_Q2 |>
    tabulapdf::extract_tables()


  sonstige_musikveranstaltungen2021_Q2 <-
    tibble(
      Datum = c(
        "19.06.2021",
        "24.06.2021"
      ),
      Ort = c(
        "unbekannt",
        "Sonneberg-Haselbach"
      ),
      Land = c(
        "Sachsen-Anhalt",
        "Thüringen"
      ),
      Organisator = c(
        "JN Sachsen-Anhalt",
        "Frank Rennicke"
      ),
      Auftretende = c(
        "unbekannt",
        "Frank Rennicke"
      ),
      Quelle = c(
        "BT-Drucksache 19/32159",
        "BT-Drucksache 19/32159"
      ),
      Art = c(
        "sonstige Musikveranstaltung",
        "sonstige Musikveranstaltung"
      )
    )

  # 2021-Q1 - BT-Drucksache 19/29341 ----
  # https://dserver.bundestag.de/btd/19/293/1929341.pdf
  musikveranstaltungen2021_Q1 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1929341.pdf"
    )

  musikveranstaltungen2021_Q1 <-
    musikveranstaltungen2021_Q1 |>
    tabulapdf::extract_tables()

  sonstige_musikveranstaltungen2021_Q1 <-
    tibble(
      Datum = c(
        "27.02.2021"
      ),
      Ort = c(
        "Altenstadt"
      ),
      Land = c(
        "Hessen"
      ),
      Organisator = c(
        "NPD Wetterau-Kinzig"
      ),
      Auftretende = c(
        "Frank Rennicke"
      ),
      Quelle = c(
        "BT-Drucksache 19/29341"
      ),
      Art = c(
        "sonstige Musikveranstaltung"
      )
    )

  # 2020-Q4 - BT-Drucksache 19/27077 ----
  # https://dserver.bundestag.de/btd/19/270/1927077.pdf
  musikveranstaltungen2020_Q4 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1927077.pdf"
    )

  musikveranstaltungen2020_Q4 <-
    musikveranstaltungen2020_Q4 |>
    tabulapdf::extract_tables()

  konzerte2020_Q4 <-
    musikveranstaltungen2020_Q4[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/27077",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2020_Q4 <-
    tibble(
      Datum = c(
        "24.10.2020"
      ),
      Ort = c(
        "unbekannt"
      ),
      Land = c(
        "Sachsen-Anhalt"
      ),
      Organisator = c(
        "JN Sachsen-Anhalt"
      ),
      Auftretende = c(
        "unbekannt"
      ),
      Quelle = c(
        "BT-Drucksache 19/27077"
      ),
      Art = c(
        "sonstige Musikveranstaltung"
      )
    ) |>
    # Nachmeldungen
    tibble::add_row(
      Datum = "27.06.2020",
      Ort = "unbekannt",
      Land = "Sachsen-Anhalt",
      Organisator = "unbekannt",
      Auftretende = "FreilichFrei",
      Quelle = "BT-Drucksache 19/27077",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "01.05.2020",
      Ort = "unbekannt",
      Land = "Hessen",
      Organisator = "Burschenschaft Germania Marburg",
      Auftretende = "unbekannt",
      Quelle = "BT-Drucksache 19/27077",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "17.06.2020",
      Ort = "Dresden",
      Land = "Sachsen",
      Organisator = "NPD",
      Auftretende = "unbekannter Liedermacher",
      Quelle = "BT-Drucksache 19/27077",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "18.07.2020",
      Ort = "Riesa",
      Land = "Sachsen",
      Organisator = "unbekannt",
      Auftretende = "unbekannter Liedermacher",
      Quelle = "BT-Drucksache 19/27077",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "01.08.2020",
      Ort = "Pirna",
      Land = "Sachsen",
      Organisator = "unbekannt",
      Auftretende = "Zeitnah",
      Quelle = "BT-Drucksache 19/27077",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "04.08.2020",
      Ort = "unbekannt",
      Land = "unbekannt",
      Organisator = "unbekannt",
      Auftretende = "Artam",
      Quelle = "BT-Drucksache 19/27077",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "12.09.2020",
      Ort = "Burgkunstadt",
      Land = "Bayern",
      Organisator = "unbekannt",
      Auftretende = "Frank Rennicke",
      Quelle = "BT-Drucksache 19/27077",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "19.09.2020",
      Ort = "Allstedt-Sotterhausen",
      Land = "Sachsen-Anhalt",
      Organisator = "unbekannt",
      Auftretende = "unbekannt",
      Quelle = "BT-Drucksache 19/27077",
      Art = "Konzert"
    )


  # 2020-Q3 - BT-Drucksache 19/24109 ----
  # https://dserver.bundestag.de/btd/19/241/1924109.pdf
  musikveranstaltungen2020_Q3 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1924109.pdf"
    )

  musikveranstaltungen2020_Q3 <-
    musikveranstaltungen2020_Q3 |>
    tabulapdf::extract_tables()

  konzerte2020_Q3 <-
    musikveranstaltungen2020_Q3[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/24109",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2020_Q3 <-
    musikveranstaltungen2020_Q3[[2]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/24109",
      Art = "sonstige Musikveranstaltung"
    ) |>
    # Nachmeldungen
    tibble::add_row(
      Datum = "01.02.2020",
      Ort = "Murnau",
      Land = "Bayern",
      Organisator = "NPD Bayern",
      Auftretende = "F.I.E.L.",
      Quelle = "BT-Drucksache 19/24109",
      Art = "sonstige Musikveranstaltung"
    )

  # 2020-Q2 - BT-Drucksache 19/21629 ----
  # https://dserver.bundestag.de/btd/19/216/1921629.pdf
  musikveranstaltungen2020_Q2 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1921629.pdf"
    )

  musikveranstaltungen2020_Q2 <-
    musikveranstaltungen2020_Q2 |>
    tabulapdf::extract_tables()

  konzerte2020_Q2 <-
    musikveranstaltungen2020_Q2[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/21629",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2020_Q2 <-
    musikveranstaltungen2020_Q2[[2]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/21629",
      Art = "sonstige Musikveranstaltung"
    )

  # 2020-Q1 - BT-Drucksache 19/19465 ----
  # https://dserver.bundestag.de/btd/19/194/1919465.pdf
  musikveranstaltungen2020_Q1 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1919465.pdf"
    )

  musikveranstaltungen2020_Q1 <-
    musikveranstaltungen2020_Q1 |>
    tabulapdf::extract_tables()

  konzerte2020_Q1 <-
    musikveranstaltungen2020_Q1[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/19465",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2020_Q1 <-
    musikveranstaltungen2020_Q1[[3]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/19465",
      Art = "sonstige Musikveranstaltung"
    ) |>
    # Nachmeldungen
    tibble::add_row(
      Datum = "13.10.2019",
      Ort = "Sonneberg",
      Land = "Thüringen",
      Organisator = "unbekannt",
      Auftretende = "Frank Rennicke",
      Quelle = "BT-Drucksache 19/19465",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "16.11.2019",
      Ort = "Löcknitz",
      Land = "Mecklenburg-Vorpommern",
      Organisator = "unbekannt",
      Auftretende = "drei rechtsextreme Musikgruppen",
      Quelle = "BT-Drucksache 19/19465",
      Art = "Konzert"
    )

  # 2019-Q4 - BT-Drucksache 19/18206 ----
  # https://dserver.bundestag.de/btd/19/182/1918206.pdf
  musikveranstaltungen2019_Q4 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1918206.pdf"
    )

  musikveranstaltungen2019_Q4 <-
    musikveranstaltungen2019_Q4 |>
    tabulapdf::extract_tables()

  konzerte2019_Q4 <-
    musikveranstaltungen2019_Q4[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/18206",
      Art = "Konzert"
    )

  konzerte2019_Q4_ergaenzung <-
    musikveranstaltungen2019_Q4[[2]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/18206",
      Art = "Konzert"
    )

  nachmeldungen2019_Q4_konzert <-
    musikveranstaltungen2019_Q4[[6]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/19465",
      Art = "Konzert"
    )

  konzerte2019_Q4 <-
    rbind(
      konzerte2019_Q4,
      konzerte2019_Q4_ergaenzung,
      nachmeldungen2019_Q4_konzert
    )

  sonstige_musikveranstaltungen2019_Q4 <-
    musikveranstaltungen2019_Q4[[4]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/19465",
      Art = "sonstige Musikveranstaltung"
    )

  nachmeldungen2019_Q4_sonstige_musikveranstaltung <-
    musikveranstaltungen2019_Q4[[7]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/19465",
      Art = "sonstige Musikveranstaltung"
    ) |>
    dplyr::mutate(Organisator = "unbekannt") |>
    dplyr::select(
      Datum,
      Ort,
      Land,
      Organisator,
      Auftretende,
      Quelle,
      Art
    )

  sonstige_musikveranstaltungen2019_Q4 <-
    rbind(
      sonstige_musikveranstaltungen2019_Q4,
      nachmeldungen2019_Q4_sonstige_musikveranstaltung
    )

  # 2019-Q3 - BT-Drucksache 19/15318 ----
  # https://dserver.bundestag.de/btd/19/153/1915318.pdf
  musikveranstaltungen2019_Q3 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1915318.pdf"
    )

  musikveranstaltungen2019_Q3 <-
    musikveranstaltungen2019_Q3 |>
    tabulapdf::extract_tables()

  konzerte2019_Q3 <-
    musikveranstaltungen2019_Q3[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/15318",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2019_Q3 <-
    musikveranstaltungen2019_Q3[[3]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/15318",
      Art = "sonstige Musikveranstaltung"
    )

  # 2019-Q2 - BT-Drucksache 19/12785 ----
  # https://dserver.bundestag.de/btd/19/127/1912785.pdf
  musikveranstaltungen2019_Q2 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1912785.pdf"
    )

  musikveranstaltungen2019_Q2 <-
    musikveranstaltungen2019_Q2 |>
    tabulapdf::extract_tables()

  konzerte2019_Q2 <-
    musikveranstaltungen2019_Q2[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/12785",
      Art = "Konzert"
    ) |>
    dplyr::mutate(
      `...5` = ifelse(Datum == "13.04.2019", "„Painful Awakening“, „Thoytonia“, „LTW“, „Ultimo Regni“, „Old-school Rockers“", `...5`),
      `...5` = ifelse(Datum == "27.04.2019" & `...2` == "Torgau-Staupitz", "„Code 291“, „Thumbsrcew“, „Überzeugungstäter Vogtland“, „Radikahl“", `...5`),
      `...5` = ifelse(Datum == "04.05.2019" & `...2` == "Torgau-Staupitz", "„Brainwash“, „Sledgehammer“, „Mistreat“, „Brainwash“, „True Aggression“", `...5`),
      `...5` = ifelse(Datum == "25.05.2019" & `...2` == "Kirchheim", "„KdF“, „Berlin Breed“, „Kommando Skin“, „True Aggression“, „Eskalation“", `...5`)
    ) |>
    tidyr::drop_na(Datum) |>
    dplyr::select(-Auftretende) |>
    dplyr::select(
      Datum,
      Ort = `...2`,
      Land,
      Auftretende = `...5`,
      Quelle,
      Art
    )

  sonstige_musikveranstaltungen2019_Q2 <-
    musikveranstaltungen2019_Q2[[4]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/12785",
      Art = "sonstige Musikveranstaltung"
    ) |>
    dplyr::mutate(
      `...5` = ifelse(Datum == "21./22. 06. 2019", "„Griffin“, Ken McLelllan, „Frontfeuer“, „Haus-
mannskost“, Frank Rennicke, Axel Schlimper,
„Frontalkraft“, „Brutal Attack“, „Die Lunikoff-
Verschwörung“, „Radikahl“, „LTW“, „Kategorie
C“, „Sons of Odin“, „Flak“", `...5`)
    ) |>
    dplyr::select(-Auftretende) |>
    tidyr::drop_na(Datum) |>
    dplyr::mutate(Organisator = "unbekannt") |>
    dplyr::select(
      Datum,
      Ort,
      Land,
      Organisator,
      Auftretende = `...5`,
      Quelle,
      Art
    )

  # 2019-Q1 - BT-Drucksache 19/10326 ----
  # https://dserver.bundestag.de/btd/19/103/1910326.pdf
  musikveranstaltungen2019_Q1 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1910326.pdf"
    )

  musikveranstaltungen2019_Q1 <-
    musikveranstaltungen2019_Q1 |>
    tabulapdf::extract_tables()

  konzerte2019_Q1 <-
    musikveranstaltungen2019_Q1[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/10326",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2019_Q1 <-
    musikveranstaltungen2019_Q1[[3]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/10326",
      Art = "sonstige Musikveranstaltung"
    )

  # 2018-Q4 - BT-Drucksache 19/8345 ----
  # https://dserver.bundestag.de/btd/19/083/1908345.pdf
  musikveranstaltungen2018_Q4 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1908345.pdf"
    )

  musikveranstaltungen2018_Q4 <-
    musikveranstaltungen2018_Q4 |>
    tabulapdf::extract_tables()

  konzerte2018_Q4 <-
    musikveranstaltungen2018_Q4[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/8345",
      Art = "Konzert"
    ) |>
    dplyr::select(-`...1`)

  konzerte2018_Q4_ergaenzung <-
    musikveranstaltungen2018_Q4[[2]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/8345",
      Art = "Konzert"
    )

  konzerte2018_Q4 <-
    rbind(
      konzerte2018_Q4,
      konzerte2018_Q4_ergaenzung
    ) |>
    # Nachmeldung
    tibble::add_row(
      Datum = "24.03.2018",
      Ort = "Sebnitz",
      Land = "Sachsen",
      Auftretende = "„Sleipnir solo“, „Exzess“, „True Agression“, „NAPOLA“",
      Quelle = "BT-Drucksache 19/8345",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2018_Q4 <-
    musikveranstaltungen2018_Q4[[4]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/8345",
      Art = "sonstige Musikveranstaltung"
    )

  nachmeldungen2018_Q4_sonstige_musikveranstaltungen <-
    musikveranstaltungen2018_Q4[[7]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/8345",
      Art = "sonstige Musikveranstaltung"
    )

  nachmeldungen2018_Q4_zusaetzliche_musikveranstaltungen <-
    musikveranstaltungen2018_Q4[[8]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/8345",
      Art = "Konzert"
    ) |>
    dplyr::mutate(Organisator = "unbekannt") |>
    dplyr::select(
      Datum,
      Ort,
      Land,
      Organisator,
      Auftretende,
      Quelle,
      Art
    ) |>
    tibble::add_row(
      Datum = "15.04.2018",
      Ort = "Kloster Veßra",
      Land = "Thüringen",
      Organisator = "Tommy Frenck",
      Auftretende = "Axel Schlimper",
      Quelle = "BT-Drucksache 19/8345",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "28.04.2018",
      Ort = "Striegistal",
      Land = "Sachsen",
      Organisator = "unbekannt",
      Auftretende = "FreilichFrei",
      Quelle = "BT-Drucksache 19/8345",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "30.06.2018",
      Ort = "Nürnberg",
      Land = "Bayern",
      Organisator = "Angela Schaller",
      Auftretende = "Axel Schlimper",
      Quelle = "BT-Drucksache 19/8345",
      Art = "sonstige Musikveranstaltung"
    )

  sonstige_musikveranstaltungen2018_Q4 <-
    rbind(
      sonstige_musikveranstaltungen2018_Q4,
      nachmeldungen2018_Q4_sonstige_musikveranstaltungen,
      nachmeldungen2018_Q4_zusaetzliche_musikveranstaltungen
    )

  # 2018-Q3 - BT-Drucksache 20/121 ----
  # https://dserver.bundestag.de/btd/20/001/2000121.pdf
  musikveranstaltungen2018_Q3 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "2000121.pdf"
    )

  musikveranstaltungen2018_Q3 <-
    musikveranstaltungen2018_Q3 |>
    tabulapdf::extract_tables()

  konzerte2018_Q3 <-
    musikveranstaltungen2018_Q3[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/121",
      Art = "Konzert"
    ) |>
    dplyr::mutate(
      Auftretende = ifelse(Datum == "07.08.2021", "„True Aggression“, „Überzeugungstäter Vogtland“, „Volksnah“", Auftretende)
    ) |>
    tidyr::drop_na(Datum)

  sonstige_musikveranstaltungen2018_Q3 <-
    musikveranstaltungen2018_Q3[[2]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/121",
      Art = "sonstige Musikveranstaltung"
    ) |>
    dplyr::mutate(
      Ort = ifelse(Datum == "03.07.2021" & Land == "BY/TH", "Raum Franken/Südthüringen", Ort),
      Ort = ifelse(Datum == "27.08.2021" & Land == "ST", "Thale OT Friedrichsbrunn", Ort)
    ) |>
    tidyr::drop_na(Datum)

  # 2018-Q2 - BT-Drucksache 19/12785 ----
  # https://dserver.bundestag.de/btd/19/127/1912785.pdf
  musikveranstaltungen2018_Q2 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1912785.pdf"
    )

  musikveranstaltungen2018_Q2 <-
    musikveranstaltungen2018_Q2 |>
    tabulapdf::extract_tables()

  konzerte2018_Q2 <-
    musikveranstaltungen2018_Q2[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/12785",
      Art = "Konzert"
    ) |>
    dplyr::mutate(
      Auftretende = ifelse(Datum == "13.04.2019", "„Painful Awakening“, „Thoytonia“, „LTW“, „Ultimo Regni“, „Oldschool Rockers“", Auftretende),
      Auftretende = ifelse(Datum == "27.04.2019" & Ort == "Torgau-Staupitz", "„Code 291“, „Thumbsrcew“, „Überzeugungstäter Vogtland“, „Radikahl“", Auftretende),
      Auftretende = ifelse(Datum == "27.04.2019" & Ort == "Kirchheim", "Scott McGuiness, Steve, „Kraftschlag“, „Killuminati“, „Notwehr“, „Snöfrid“", Auftretende),
      Auftretende = ifelse(Datum == "04.05.2019", "„Brainwash“, „Sledgehammer“, „Mistreat“, „Brainwash“, „True Aggression“", Auftretende),
      Auftretende = ifelse(Datum == "25.05.2019", "„KdF“, „Berlin Breed“, „Kommando Skin“, „True Aggression“, „Eskalation“", Auftretende),
      Auftretende = ifelse(is.na(Auftretende), `...5`, Auftretende)
    ) |>
    tidyr::drop_na(Datum) |>
    dplyr::select(-Ort) |>
    dplyr::select(
      Datum,
      Ort = `...2`,
      Land,
      Auftretende,
      Quelle,
      Art
    )

  sonstige_musikveranstaltungen2018_Q2 <-
    musikveranstaltungen2018_Q2[[4]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/12785",
      Art = "sonstige Musikveranstaltung"
    ) |>
    dplyr::mutate(
      `...5` = ifelse(Datum == "21./22. 06. 2019" & Land == "BY/TH", "„Griffin“, Ken McLelllan, „Frontfeuer“, „Hausmannskost“, Frank Rennicke, Axel Schlimper, „Frontalkraft“, „Brutal Attack“, „Die Lunikoff-Verschwörung“, „Radikahl“, „LTW“, „Kategorie C“, „Sons of Odin“, „Flak“", `...5`)
    ) |>
    tidyr::drop_na(Datum) |>
    dplyr::select(-Auftretende) |>
    dplyr::select(
      Datum,
      Ort,
      Land,
      Organisator,
      Auftretende = `...5`,
      Quelle,
      Art
    )

  # 2018-Q1 - BT-Drucksache 19/10326 ----
  # https://dserver.bundestag.de/btd/19/103/1910326.pdf
  musikveranstaltungen2018_Q1 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1910326.pdf"
    )

  musikveranstaltungen2018_Q1 <-
    musikveranstaltungen2018_Q1 |>
    tabulapdf::extract_tables()

  konzerte2018_Q1 <-
    musikveranstaltungen2018_Q1[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/10326",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2018_Q1 <-
    musikveranstaltungen2018_Q1[[3]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/10326",
      Art = "sonstige Musikveranstaltung"
    )

  # 2017-Q4 - BT-Drucksache 19/914 ----
  # https://dserver.bundestag.de/btd/19/009/1900914.pdf
  musikveranstaltungen2017_Q4 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1900914.pdf"
    )

  musikveranstaltungen2017_Q4 <-
    musikveranstaltungen2017_Q4 |>
    tabulapdf::extract_tables()

  konzerte2017_Q4 <-
    musikveranstaltungen2017_Q4[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/914",
      Art = "Konzert"
    )

  konzerte2017_Q4_ergaenzung <-
    musikveranstaltungen2017_Q4[[2]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/914",
      Art = "Konzert"
    )

  konzerte2017_Q4 <-
    rbind(
      konzerte2017_Q4,
      konzerte2017_Q4_ergaenzung
    )

  sonstige_musikveranstaltungen2017_Q4 <-
    musikveranstaltungen2017_Q4[[3]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/914",
      Art = "sonstige Musikveranstaltung"
    )

  sonstige_musikveranstaltungen2017_Q4_ergaenzung <-
    musikveranstaltungen2017_Q4[[4]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/914",
      Art = "sonstige Musikveranstaltung"
    )

  sonstige_musikveranstaltungen2017_Q4 <-
    rbind(
      sonstige_musikveranstaltungen2017_Q4,
      sonstige_musikveranstaltungen2017_Q4_ergaenzung
    ) |>
    tibble::add_row(
      Datum = "14.01.2017",
      Ort = "Saarbrücken",
      Land = "Saarland",
      Organisator = "unbekannt",
      Auftretende = "Frank Rennicke",
      Quelle = "BT-Drucksache 19/914",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "27.05.2017",
      Ort = "unbekannt",
      Land = "Rheinland-Pfalz",
      Organisator = "unbekannt",
      Auftretende = "Renitenz",
      Quelle = "BT-Drucksache 19/914",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "08.07.2017",
      Ort = "Dortmund",
      Land = "Nordrhein-Westfalen",
      Organisator = "unbekannt",
      Auftretende = "Michael Regener, FLAK solo",
      Quelle = "BT-Drucksache 19/914",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "14.07.2017",
      Ort = "Leverkusen",
      Land = "Nordrhein-Westfalen",
      Organisator = "unbekannt",
      Auftretende = "Chris Ares",
      Quelle = "BT-Drucksache 19/914",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "16.09.2017",
      Ort = "Braunschweig",
      Land = "Niedersachsen",
      Organisator = "unbekannt",
      Auftretende = "Fylgien",
      Quelle = "BT-Drucksache 19/914",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "30.09.2017",
      Ort = "Ganderkesee",
      Land = "Niedersachsen",
      Organisator = "unbekannt",
      Auftretende = "Frank Rennicke",
      Quelle = "BT-Drucksache 19/914",
      Art = "Konzert"
    )


  # 2017-Q3 - BT-Drucksache 19/157 ----
  # https://dserver.bundestag.de/btd/19/001/1900157.pdf
  musikveranstaltungen2017_Q3 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1900157.pdf"
    )

  musikveranstaltungen2017_Q3 <-
    musikveranstaltungen2017_Q3 |>
    tabulapdf::extract_tables()

  konzerte2017_Q3 <-
    musikveranstaltungen2017_Q3[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/157",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2017_Q3 <-
    musikveranstaltungen2017_Q3[[2]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/157",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "20.05.2017",
      Ort = "Ganderkesee",
      Land = "Niedersachsen",
      Organisator = "unbekannt",
      Auftretende = "Wut aus Liebe",
      Quelle = "BT-Drucksache 19/157",
      Art = "Konzert"
    )

  # 2017-Q2 - BT-Drucksache 18/13256 ----
  # https://dserver.bundestag.de/btd/18/132/1813256.pdf
  musikveranstaltungen2017_Q2 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1813256.pdf"
    )

  musikveranstaltungen2017_Q2 <-
    musikveranstaltungen2017_Q2 |>
    tabulapdf::extract_tables()

  konzerte2017_Q2 <-
    musikveranstaltungen2017_Q2[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/13256",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2017_Q2 <-
    musikveranstaltungen2017_Q2[[3]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/13256",
      Art = "sonstige Musikveranstaltung"
    ) |>
    # Nachmeldungen
    tibble::add_row(
      Datum = "21.07.2017",
      Ort = "Dresden",
      Land = "Sachsen",
      Organisator = "unbekannt",
      Auftretende = "unbekannt",
      Quelle = "BT-Drucksache 18/13256",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "18.02.2017",
      Ort = "Kloster Veßra",
      Land = "Thüringen",
      Organisator = "unbekannt",
      Auftretende = "F.I.E.L. solo",
      Quelle = "BT-Drucksache 18/13256",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "25.03.2017",
      Ort = "Aue",
      Land = "Sachsen",
      Organisator = "unbekannt",
      Auftretende = "„Ad Hominem“, „Ahnenerbe“, „Camulos“, „Stahlfront“",
      Quelle = "BT-Drucksache 18/13256",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "04.03.2017",
      Ort = "Aue",
      Land = "Sachsen",
      Organisator = "Wir für Deutschland",
      Auftretende = "Villain051",
      Quelle = "BT-Drucksache 18/13256",
      Art = "sonstige Musikveranstaltung"
    )

  # Nachmeldungen 2009-2016-Q4 - BT-Drucksache 18/13256 ----
  indices <- c(7:38)
  new_column_names <- c("Datum", "Ort")

  nachmeldungen2009_2016 <-
    musikveranstaltungen2017_Q2[indices] |>
    purrr::map(~ .x %>%
      dplyr::select(1:2) |>
      setNames(new_column_names)) |>
    bind_rows() |>
    dplyr::mutate(
      Jahr = ifelse(between(row_number(), 1, 42), 2009, NA),
      Jahr = ifelse(between(row_number(), 43, 113), 2010, Jahr),
      Jahr = ifelse(between(row_number(), 114, 170), 2011, Jahr),
      Jahr = ifelse(between(row_number(), 171, 219), 2012, Jahr),
      Jahr = ifelse(between(row_number(), 220, 267), 2013, Jahr),
      Jahr = ifelse(between(row_number(), 268, 313), 2014, Jahr),
      Jahr = ifelse(between(row_number(), 314, 384), 2015, Jahr),
      Jahr = ifelse(between(row_number(), 385, 448), 2016, Jahr)
    ) |>
    mutate(
      Land = stringr::str_extract(Ort, regex("\\(([^)]+)\\)", ignore_case = TRUE)),
      Land = stringr::str_replace_all(Land, "\\(|\\)", ""),
      Ort = stringr::str_remove_all(Ort, "\\([^)]+\\)"),
      Datum = paste0(Datum, Jahr),
      Organisator = "unbekannt",
      Auftretende = "unbekannt",
      Quelle = "BT-Drucksache 18/13256",
      Art = "sonstige Musikveranstaltung"
    ) |>
    dplyr::select(
      Datum,
      Ort,
      Land,
      Organisator,
      Auftretende,
      Quelle,
      Art
    ) |>
    dplyr::mutate(
      Land = ifelse(Ort == "Murnau (BY", "BY", Land),
      Ort = ifelse(Ort == "Murnau (BY", "Murnau", Ort)
    )

  # 2017-Q1 - BT-Drucksache 18/12264 ----
  # https://dserver.bundestag.de/btd/18/122/1812264.pdf
  musikveranstaltungen2017_Q1 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1812264.pdf"
    )

  musikveranstaltungen2017_Q1 <-
    musikveranstaltungen2017_Q1 |>
    tabulapdf::extract_tables()

  konzerte2017_Q1 <-
    musikveranstaltungen2017_Q1[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/12264",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2017_Q1 <-
    musikveranstaltungen2017_Q1[[2]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/12264",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "08.10.2016",
      Ort = "Kirchheim",
      Land = "Thüringen",
      Organisator = "unbekannt",
      Auftretende = "„Sniper“, „Killuminati“, „Barbarossa“, „Kraftschlag“",
      Quelle = "BT-Drucksache 18/12264",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "30.10.2016",
      Ort = "unbekannt",
      Land = "Sachsen",
      Organisator = "unbekannt",
      Auftretende = "„Barny“, „Rommel“",
      Quelle = "BT-Drucksache 18/12264",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "12.11.2016",
      Ort = "Wandlitz",
      Land = "Brandenburg",
      Organisator = "unbekannt",
      Auftretende = "„Villain051“, „F.I.E.L.“",
      Quelle = "BT-Drucksache 18/12264",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "10.12.2016",
      Ort = "Chemnitz",
      Land = "Sachsen",
      Organisator = "JN Chemnitz",
      Auftretende = "unbekannt",
      Quelle = "BT-Drucksache 18/12264",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "10.12.2016",
      Ort = "Murnau",
      Land = "Bayern",
      Organisator = "NPD Bezirksverband Oberbayern",
      Auftretende = "F.I.E.L.",
      Quelle = "BT-Drucksache 18/12264",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "17.12.2016",
      Ort = "Eschede",
      Land = "Niedersachsen",
      Organisator = "NPD Niedersachsen",
      Auftretende = "unbekannt",
      Quelle = "BT-Drucksache 18/12264",
      Art = "sonstige Musikveranstaltung"
    )

  # 2016-Q4 - BT-Drucksache 18/11301 ----
  # https://dserver.bundestag.de/btd/18/113/1811301.pdf
  musikveranstaltungen2016_Q4 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1811301.pdf"
    )

  musikveranstaltungen2016_Q4 <-
    musikveranstaltungen2016_Q4 |>
    tabulapdf::extract_tables()

  konzerte2016_Q4 <-
    musikveranstaltungen2016_Q4[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/11301",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2016_Q4 <-
    tibble(
      Datum = "16.12.2016",
      Ort = "Prenzlau",
      Land = "Brandenburg",
      Auftretende = "Fylgien",
      Quelle = "BT-Drucksache 18/11301",
      Art = "sonstige Musikveranstaltung"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/11301",
      Art = "sonstige Musikveranstaltung"
    ) |>
    # Nachmeldungen
    tibble::add_row(
      Datum = "20.08.2016",
      Ort = "Sankt Georgen",
      Land = "Baden-Württemberg",
      Auftretende = "„F.I.E.L.“, „Villain051“",
      Quelle = "BT-Drucksache 18/12264",
      Art = "Konzert"
    ) |>
    tibble::add_row(
      Datum = "16.09.2016",
      Ort = "Dresden",
      Land = "Sachsen",
      Auftretende = "„Fylgien“",
      Quelle = "BT-Drucksache 18/12264",
      Art = "Konzert"
    ) |>
    dplyr::mutate(Organisator = "unbekannt") |>
    dplyr::select(
      Datum,
      Ort,
      Land,
      Auftretende,
      Organisator,
      Quelle,
      Art
    )

  # 2016-Q3 - BT-Drucksache 18/10215 ----
  # https://dserver.bundestag.de/btd/18/102/1810215.pdf
  musikveranstaltungen2016_Q3 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1810215.pdf"
    )

  musikveranstaltungen2016_Q3 <-
    musikveranstaltungen2016_Q3 |>
    tabulapdf::extract_tables()

  konzerte2016_Q3 <-
    musikveranstaltungen2016_Q3[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/10215",
      Art = "Konzert"
    ) |>
    dplyr::mutate(
      Auftretende = ifelse(Datum == "16.07.2016", "„Die Lunikoff-Verschwörung“, „Randgruppe Deutsch“, Frank Rennicke, „Nahkampf“", Auftretende),
      Auftretende = ifelse(Datum == "13.08.2016", "„Brauni“, “Hermunduren”, „Toitonicus“, „Marci“, „Maik S aus MD“, „Resistentia“, „FreilichFrei“", Auftretende),
      Auftretende = ifelse(Datum == "20.08.2016" & Ort == "Torgau-Staupitz", "„Mistreat“, „I.C. 1“, „Non Plus Ultra“, „W.U.T.“", Auftretende),
      Auftretende = ifelse(Datum == "20.08.2016" & Ort == "Kirchheim", "„Lunikoff-Verschwörung“, „Frontfeuer“, „Tätervolk“, „Treueorden“, „Uwocaust“, „Makss Damage", Auftretende)
    ) |>
    tidyr::drop_na(Datum)

  sonstige_musikveranstaltungen2016_Q3 <-
    # Nachmeldungen
    musikveranstaltungen2016_Q3[[3]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/10215",
      Art = "sonstige Musikveranstaltung"
    ) |>
    dplyr::mutate(
      Auftretende = ifelse(Datum == "14.05.2016", "„Halgadom“, „Flak“, „Sleipnir“, „Klavierfront“", Auftretende),
      Auftretende = ifelse(Datum == "25.06.2016", "„Endless Struggle“, „Selbssteller“, „Barricades“, „Sista Bateljen“", Auftretende),
      Ort = ifelse(Datum == "25.06.2016", "Raum Ostsachsen", Ort)
    ) |>
    tidyr::drop_na(Datum) |>
    dplyr::mutate(Organisator = "unbekannt") |>
    dplyr::select(
      Datum,
      Ort,
      Land,
      Auftretende,
      Organisator,
      Quelle,
      Art
    )

  # 2016-Q2 - BT-Drucksache 18/9313 ----
  # https://dserver.bundestag.de/btd/18/093/1809313.pdf
  musikveranstaltungen2016_Q2 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1809313.pdf"
    )

  konzerte2016_Q2 <- tribble(
    ~Datum, ~Ort, ~Land, ~Auftretende,
    "02.04.2016", "Sonneberg", "TH", "12 Golden Years, Old Glory, Unbeliebte Jungs, TIC TAC 18",
    "02.04.2016", "Dortmund", "NW", "Flak",
    "08.04.2016", "Erfurt", "TH", "Kategorie C",
    "09.04.2016", "Eisenach", "TH", "Oidoxie",
    "09.04.2016", "Bad Wildbad", "BW", "Renitenz, Überzeugungstäter Vogtland",
    "16.04.2016", "Torgau-Staupitz", "SN", "Naked but armed, Frontalkraft, Bronson, Nemesis",
    "16.04.2016", "Bad Wildbad", "BW", "F.I.E.L.",
    "23.04.2016", "Eisenach", "TH", "Zeitnah, Hermunduren, Varghona",
    "23.04.2016", "Kirchheim", "TH", "Painful Awakening, Daily Broken Dream, 2nd Class Citizen, Fight Tonight, Blindfolded",
    "30.04.2016", "Kämpfelbach", "BW", "Kategorie C, Match Retour",
    "30.04.2016", "Erfurt", "TH", "FreilichFrei, Freya, Neubeginn",
    "07.05.2016", "Hildburghausen", "TH", "Übermensch, Blitzkrieg, Sleipnir, Act of Violence, Blutbanner, Stahlfaust",
    "14.05.2016", "Kirchheim", "TH", "KdF, Faustrecht, Smart Violence, Treueorden, Abtrimo",
    "14.05.2016", "Dessau-Roßlau", "ST", "F.I.E.L., Flak",
    "14.05.2016", "Sonneberg", "TH", "Ewiges Reich, Permafrost, Circle of Dawn, Sielunvihollinen",
    "15.05.2016", "Torgau-Staupitz", "SN", "Aggroknuckle, Uwocaust und Helfershelfer, Faustrecht, Abtrimo",
    "27.05.2016", "Kloster Veßra", "TH", "Freiheitskämpfer",
    "28.05.2016", "Torgau-Staupitz", "SN", "Skalinger, Confident of Victory, PWA, Freicore",
    "04.06.2016", "Heinsberg", "NW", "Kategorie C",
    "04.06.2016", "Grevesmühlen", "MV", "Exzess, Timebomb, Hausmannskost",
    "11.06.2016", "Koberg", "SH", "Kategorie C",
    "17.06.2016", "Karlsruhe", "BW", "Der Rebell, Freiheitskämpfer",
    "18.06.2016", "Niepars-Zansebuhr", "MV", "H8Machine, MakssDamage, Second Class Citizen, Acciaio Vicente +Metalcore-Projekt, Blindfolded, Eternal Bleeding, Fight Tonight, Mortuary, Old Firm, Painful Awakening, Thrima",
    "25.06.2016", "Kieselbronn", "BW", "Sturmbrüder, Kommando 192, Non Plus Ultra, Codex Frei",
    "25.06.2016", "Kirchheim", "TH", "Amok, Ex umbra in solem, DST, Legion of Thor"
  ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/9313",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2016_Q2 <- tribble(
    ~Datum, ~Ort, ~Land, ~Auftretende, ~Organisator,
    "07.05.2016", "Eisenach", "TH", "Torstein", "NPD-Landesverband Thüringen",
    "18.05.2016", "Murnau", "BY", "Michael Regener", "NPD-Bezirksverband Oberbayern",
    "28.05.2016", "Leinefeld", "TH", "Tätervolk/Söhne Potsdams, Frank Rennicke, Jens von Sturmwehr, Nahkampf", "NPD-Kreisverband Eichsfeld",
    "11.06.2016", "Sömmerda", "TH", "Nordglanz, Sachsenblut, Mortuary", "NPD-Kreisverband Kyffhäuserkreis",
    "02.04.2016", "Oelsnitz", "SN", "Frank Rennicke", "DIE RECHTE Landesverband Sachsen"
  ) |>
    # Nachmeldung
    tibble::add_row(
      Datum = "20.02.2016",
      Ort = "Allstedt-Sotterhausen",
      Land = "ST",
      Auftretende = "„Endlöser“, „Zeitnah“, „Randgruppe Deutsch“, „Ex umbra in solem“",
      Organisator = "unbekannt"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/9313",
      Art = "sonstige Musikveranstaltung"
    )


  # 2016-Q1 - BT-Drucksache 18/8381 ----
  musikveranstaltungen2016_Q1 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1808381.pdf"
    )

  konzerte2016_Q1 <- tribble(
    ~Datum, ~Ort, ~Land, ~Auftretende,
    "06.01.2016", "Bad Wildbad", "BW", "Michael REGENER",
    "09.01.2016", "Ueckermünde", "MV", "Tätervolk, Frontfeuer",
    "09.01.2016", "Bremen", "HB", "Schuldig",
    "15.01.2016", "Bad Wildbad", "BW", "Kategorie C",
    "16.01.2016", "Bad Wildbad", "BW", "Kategorie C, MakssDamage",
    "16.01.2016", "Salzgitter", "NI", "David BRADDON, Max HIRSCH",
    "16.01.2016", "Raum Hamm", "NW", "Sänger von Projekt Chaos, Zeitnah",
    "23.01.2016", "Waibstadt", "BW", "Aria S., Barny",
    "23.01.2016", "Lalendorf", "MV", "Frontfeuer, Exzess, Zeitnah",
    "29.01.2016", "Raum Anklam", "MV", "Barny, RAC n´Roll-Teufel",
    "30.01.2016", "unbekannt", "SN", "Thematik 25",
    "30.01.2016", "Raum Leipzig", "SN", "Treueorden, Unbeliebte Jungs, Stahlfront",
    "30.01.2016", "Erfurt", "TH", "Toitonicus, Zeitnah, FreilichFrei",
    "30.01.2016", "Raum Anklam", "MV", "Barny, RAC n´Roll-Teufel",
    "06.02.2016", "Torgau-Staupitz", "SN", "Überzeugungstäter, Sniper, Sachsonia, Heiliges Reich",
    "20.02.2016", "Torgau-Staupitz", "SN", "Hate for breakfast, Green Arrows, Freicore, Eternal Bleeding, Deathfeud",
    "27.02.2016", "Kirchheim", "TH", "Ex umbra in solem, Frontalkraft, Exzess, Old Glory",
    "04.03.2016", "Ludwigshafen", "RP", "Flak",
    "12.03.2016", "Kirchheim", "TH", "Blackout, Selbststeller, Kodex Frei, Confident of Victory",
    "24.03.2016", "Raum Karlsruhe", "BW", "Michael REGENER",
    "21.03.2016", "Torgau-Staupitz", "SN", "Endstufe, Kraft durch Froide, Punkfront",
    # Nachmeldungen
    "03.10.2015", "Gütersloh", "NW", "Marco Bartsch",
    "24.10.2015", "Raum Northeim", "NI", "ein Liedermacher",
    "22.12.2015", "Oberlungwitz", "SN", "Michael Regener"
  ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/8381",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2016_Q1 <- tribble(
    ~Datum, ~Ort, ~Land, ~Auftretende, ~Organisator,
    "10.02.2016", "Saarbrücken", "SL", "Frank Rennicke", "NPD-Landesverband Saarland",
    "21.02.2016", "Waldbronn", "BW", "Freiheitskämpfer", "DIE RECHTE Landesverband Baden-Württemberg",
    "19.03.2016", "Bruchsal", "BW", "Freiheitskämpfer, Der Rebell", "DIE RECHTE Landesverband Baden-Württemberg",
    "26.03.2016", "Oelsnitz", "SN", "Frank Rennicke", "DIE RECHTE Landesverband Sachsen"
  ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/8381",
      Art = "sonstige Musikveranstaltung"
    )

  # 2025-Q4 - BT-Drucksache 18/7447 ----
  # https://dserver.bundestag.de/btd/18/074/1807447.pdf
  musikveranstaltungen2015_Q4 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1807447.pdf"
    )

  konzerte2015_Q4 <- tribble(
    ~Datum, ~Ort, ~Land, ~Auftretende,
    "03.10.2015", "Torgau-Staupitz", "SN", "Blutzeugen, DST, Legion of Thor, Fight Tonight, 2nd Class Citizen",
    "03.10.2015", "Allstedt-Sotterhausen", "ST", "Treueorden, Exzess, W.U.T.",
    "10.10.2015", "Kirchheim", "TH", "Treueorden, Feindbild Deutsch, Schlachtruf Germania, Überzeugungstäter Vogtland, Sturmbrüder",
    "17.10.2015", "Sonneberg", "TH", "Liedermacher Barney",
    "18.10.2015", "Sinsheim", "BW", "Frank Rennicke",
    "23.10.2015", "Ballstädt", "TH", "Zeitnah, FreilichFrei, Liedermacherin Freya",
    "24.10.2015", "Feilitzsch", "BY", "Frank Rennicke, Axel Schlimper",
    "26.10.2015", "Uelzen", "NI", "Michael Regener",
    "27.10.2015", "Dortmund", "NW", "Michael Regener",
    "30.10.2015", "Torgau-Staupitz", "SN", "Bound for glory, Radikahl, Sista Bataljen",
    "31.10.2015", "Kirchheim", "TH", "Stonehammer, Treueorden, Heiliges Reich, Hausmannskost, Feindbild Deutsch",
    "07.11.2015", "Eisenach", "TH", "Fylgien, Liedermacher Barney, RAC n Roll Teufel, Zeitnah, Rocker-Rolf",
    "07.11.2015", "Elbe", "ST", "DST, Prora, Stimme der Vergeltung, Helle und die RACker, Uwocaust",
    "09.11.2015", "Bad Wildbad", "BW", "Michael Regener",
    "14.11.2015", "Torgau-Staupitz", "SN", "Sleipnir, MPU, Sista Bataljen, Wafflor Waffen",
    "14.11.2015", "Kirchheim", "TH", "Die Lunikoff Verschwörung, Ostfront, Treueorden",
    "14.11.2015", "Kloster Veßra", "TH", "Axel Schlimper",
    "21.11.2015", "Kloster Veßra", "TH", "Kategorie C",
    "05.12.2015", "Torgau-Staupitz", "SN", "Blitzkrieg, Frontalkraft, Division Germania, DST, Deathfeud/Murdersquad, Verszerödes",
    "11.12.2015", "Eisenach", "TH", "Kategorie C",
    "12.12.2015", "Kirchheim", "TH", "Barbarossa, Killuminati, Kommando 192, Carpe Diem, Codex Frei, Tätervolk, Devils Project",
    "12.12.2015", "Murnau", "BY", "Division Voran",
    "12.12.2015", "Niesky", "SN", "Blitzkrieg, Confident of Victory, Frontalkraft",
    # Nachmeldungen
    "01.08.2015", "Salchow", "MV", "Blitzkrieg, Blutzeugen",
    "12.09.2015", "Einbeck", "NI", "Notensturm, Wut aus Liebe, Gassenraudi, FreilichFrei, Reichstrunkenbold",
    "12.09.2015", "Sonneberg", "TH", "Jens Brucherseifer",
    "29.09.2015", "Berlin", "BR", "Michael Regener"
  ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/7447",
      Art = "Konzert"
    )


  sonstige_musikveranstaltungen2015_Q4 <- tribble(
    ~Datum, ~Ort, ~Land, ~Auftretende, ~Organisator,
    "unbekannt", "unbekannt", "BY", "unbekannt", "NPD-Bezirksverband Oberbayern",
    "03.10.2015", "Pirna", "SN", "Agharta", "NPD-Kreisverband Sächsische Schweiz",
    "09.10.2015", "Riesa", "SN", "Kraftschlag, Heiliges Reich, Kratcky Procez, Oiram", "Junge Nationalisten",
    # Nachmeldungen
    "12.07.2015", "Büdingen", "HE", "Frank Rennicke", "NPD-Landesverband Hessen",
    "22.08.2015", "Riesa", "SN", "Aria S., FreilichFrei", "NPD-Landesverband Sachsen",
    "22.09.2015", "Lübeck", "SH", "Frank Rennicke", "NPD-Kreisverband Lübeck-Ostholstein"
  ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/7447",
      Art = "sonstige Musikveranstaltung"
    )

  # 2015-Q3 - BT-Drucksache 18/6554 ----
  # https://dserver.bundestag.de/btd/18/065/1806554.pdf
  musikveranstaltungen2015_Q3 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1806554.pdf"
    )

  konzerte2015_Q3 <- tribble(
    ~Datum, ~Ort, ~Land, ~Auftretende,
    "04.07.2015", "Salzgitter", "NI", "zwei Liedermacher",
    "06.07.2015", "Murnau", "BY", "Michael Regener",
    "25.07.2015", "Büchenbach", "BY", "A3stus, Hermunduren, ein Liedermacher",
    "01.08.2015", "Klein-Bünzow", "MV", "Blutzeugen, Blitzkrieg",
    "08.08.2015", "Torgau-Staupitz", "SN", "Frontalkraft, Kommando Skin, Sachsonia, Confident of Victory",
    "15.08.2015", "Berlin", "BR", "Michael Regener, Diggi und Klampfe",
    "29.08.2015", "Torgau-Staupitz", "SN", "Abtrimo, Selbststeller, Verboten, Mistreat",
    "29.08.2015", "Roden-Ansbach", "BY", "Kommando 192, Feindbild Deutsch, Überzeugungstäter",
    "05.09.2015", "Neuensalz-Zobes", "SN", "Die Lunikoff-Verschwörung, Sachsonia, Tätervolk, Uwocaust, Überzeugungstäter",
    "12.09.2015", "Borken", "NW", "zwei Musikgruppen",
    "12.09.2015", "Kirchheim", "TH", "Blutzeugen, Hope for the weak, Helle und die RACker, Thematik 25, Blindfolded",
    "12.09.2015", "Süd-Niedersachsen", "NI", "Notensturm, Wut aus Liebe, Gassenraudi, Freilich.Frei, Reichstrunkenbold",
    "18.09.2015", "Wetzlar", "HE", "Kategorie C"
  ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/6554",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2015_Q3 <- tribble(
    ~Datum, ~Ort, ~Land, ~Auftretende, ~Organisator,
    "06.07.2015", "Murnau", "BY", "Michael Regener", "NPD-Bezirksverband Oberbayern",
    "18.07.2015", "Büdingen", "HE", "Frank Rennicke", "NPD-Landesverband Hessen",
    "25.07.2015", "Raum Algermissen", "NI", "Wut aus Liebe, Terroritorium, ein Liedermacher aus Österreich", "Die Rechte Kreisverband Hildesheim",
    "01.08.2015", "Görlitz", "SN", "ein Liedermacher", "Die Rechte Landesverband Sachsen",
    "28.08.2015", "Karlsruhe", "BW", "Aria S.", "Die Rechte Landesverband Baden-Württemberg"
  ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/6554",
      Art = "sonstige Musikveranstaltung"
    )

  # 2015-Q2 - BT-Drucksache 18/5687 ----
  # https://dserver.bundestag.de/btd/18/056/1805687.pdf
  musikveranstaltungen2015_Q2 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1805687.pdf"
    )

  musikveranstaltungen2015_Q2 <-
    musikveranstaltungen2015_Q2 |>
    tabulapdf::extract_tables()

  konzerte2015_Q2 <-
    musikveranstaltungen2015_Q2[[1]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/5687",
      Art = "Konzert"
    ) |>
    # Nachmeldung
    tibble::add_row(
      Datum = "21.02.2015",
      Ort = "Chemnitz",
      Land = "SN",
      Auftretende = "„Agharta“"
    )

  sonstige_musikveranstaltungen2015_Q2 <-
    musikveranstaltungen2015_Q2[[2]] |>
    dplyr::mutate(
      Organisator = "NPD"
    )

  sonstige_musikveranstaltungen2015_Q2_ergaenzung <-
    tribble(
      ~Datum, ~Ort, ~Land, ~Auftretende, ~Organisator,
      "24.05.2015", "Kolitzheim-Stammheim", "BY", "Wut aus Liebe, Preußen Standarte", "Die Rechte",
      # Nachmeldungen
      "24.01.2015", "Raum Karlsruhe", "BW", "Aria S.", "Die Rechte"
    )

  sonstige_musikveranstaltungen2015_Q2 <-
    rbind(
      sonstige_musikveranstaltungen2015_Q2,
      sonstige_musikveranstaltungen2015_Q2_ergaenzung
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/5687",
      Art = "sonstige Musikveranstaltung"
    )

  # 2015-Q1 - BT-Drucksache 18/4847 ----
  # https://dserver.bundestag.de/btd/18/048/1804847.pdf
  musikveranstaltungen2015_Q1 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1804847.pdf"
    )

  musikveranstaltungen2015_Q1 <-
    musikveranstaltungen2015_Q1 |>
    tabulapdf::extract_tables()

  konzerte2015_Q1 <-
    musikveranstaltungen2015_Q1[[1]] |>
    # Nachmeldungen
    tibble::add_row(
      Datum = "November 2014",
      Ort = "Raum Ostprignitz-Ruppin",
      Land = "BB",
      Auftretende = "unbekannt"
    ) |>
    tibble::add_row(
      Datum = "08.11.2014",
      Ort = "Salchow",
      Land = "MV",
      Auftretende = "„Schlachtruf Germania“, „Motor of Hate“, „Blue Eyed
Devils“, „Tätervolk“, „Painful Awakening“"
    ) |>
    tibble::add_row(
      Datum = "06.12.2014",
      Ort = "Torgau",
      Land = "SN",
      Auftretende = "„Act of Violence“, „Brutal Attack“, „Smart Violence“"
    ) |>
    tibble::add_row(
      Datum = "16.12.2014",
      Ort = "Suhl",
      Land = "TH",
      Auftretende = "Michael Regener"
    ) |>
    tibble::add_row(
      Datum = "27.12.2014",
      Ort = "Kirchheim",
      Land = "TH",
      Auftretende = "„Heiliges Reich“, „Tätervolk“, „Exzess“, „Treueorden“,
„Frontfeuer“"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/4847",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2015_Q1 <-
    musikveranstaltungen2015_Q1[[2]] |>
    dplyr::mutate(
      Organisator = "NPD"
    ) |>
    tibble::add_row(
      Datum = "28.03.2015",
      Ort = "Dortmund",
      Land = "NW",
      Auftretende = "„Lunikoff-Verschwörung“,„Renitenz“.",
      Organisator = "Die Rechte"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/4847",
      Art = "sonstige Musikveranstaltung"
    )

  # 2014-Q4 - BT-Drucksache 18/3983 ----
  # https://dserver.bundestag.de/btd/18/039/1803983.pdf
  musikveranstaltungen2014_Q4 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1803983.pdf"
    )

  konzerte2014_Q4 <-
    tribble(
      ~Datum, ~Ort, ~Land, ~Auftretende,
      "03.10.2014", "Rastatt", "BW", "Resistentia, ein Liedermacher aus Ulm",
      "04.10.2014", "Kirchheim", "TH", "Confident of Victory, Brainwash, Überzeugungstäter Vogtland, Kommando 192",
      "14.10.2014", "Schwerte", "NW", "Michael Regener",
      "18.10.2014", "Karlsruhe", "BW", "Torsten Hering",
      "25.10.2014", "Eisenach", "TH", "FreilichFrei",
      "31.10.2014", "Greifswald", "MV", "Path of Resistance, PWA, Sniper, Heiliger Krieg, Überzeugungstäter",
      "01.11.2014", "Raum Nordbaden", "BW", "Torstein",
      "01.11.2014", "Torgau", "SN", "Heiliger Krieg, Confident of Victory, Überzeugungstäter Vogtland, Sniper, PWA",
      "08.11.2014", "Neuensalz", "SN", "Nahkampf, Die Lunikoff Verschwörung, Stonehammer",
      "22.11.2014", "unbekannt", "TH", "FreilichFrei",
      "05.12.2014", "Kirchheim", "TH", "Act of Violence, Sachsonia, Brutal Attack",
      "20.12.2014", "Neuwitznitz", "SN", "zwei Liedermacher",
      "27.12.2014", "Torgau", "SN", "White Resistance, Tätervolk, Frontfeuer, Hausmannskost",
      # Nachmeldungen
      "01.06.2014", "Raum Heidelberg/Sinsheim", "BW", "FreilichFrei",
      "23.08.2014", "Hildburghausen", "TH", "Terroritorium, Terrorsphära, Feindbild Deutschland, Nordglanz",
      "20.09.2014", "Pforzheim", "BW", "zwei Liedermacher"
    ) |>
    dplyr::mutate(
      Quelle = " BT-Drucksache 18/3983",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2014_Q4 <-
    tribble(
      ~Datum, ~Ort, ~Land, ~Auftretende,
      "03.10.2014", "Eisenach", "TH", "Frank Rennicke",
      "04.10.2014", "Döbeln", "SN", "Wut aus Liebe",
      "29.11.2014", "Murnau", "BY", "Torstein, Fregeos",
      "06.12.2014", "Eisenach", "TH", "Resistentia",
      "13.12.2014", "Murnau", "BY", "Fregeos",
      # Nachmeldungen
      "22.03.2014", "Kirchheim", "TH", "Jan Haentzschel",
      "23.05.2014", "Leipzig", "SN", "Sebastian Döhring",
      "31.05.2014", "Erfurt", "TH", "Diggi und Klampfe"
    ) |>
    dplyr::mutate(
      Organisator = "NPD"
    )

  sonstige_musikveranstaltungen2014_Q4_ergaenzung <-
    tribble(
      ~Datum, ~Ort, ~Land, ~Auftretende, ~Organisator,
      "29.11.2014", "Rhein-Erft-Kreis", "NW", "unbekannt", "Die Rechte"
    )

  sonstige_musikveranstaltungen2014_Q4 <-
    rbind(
      sonstige_musikveranstaltungen2014_Q4,
      sonstige_musikveranstaltungen2014_Q4_ergaenzung
    ) |>
    dplyr::mutate(
      Quelle = " BT-Drucksache 18/3983",
      Art = "sonstige Musikveranstaltung"
    )

  # 2014-Q3 - BT-Drucksache 18/3034 ----
  # https://dserver.bundestag.de/btd/18/030/1803034.pdf
  musikveranstaltungen2014_Q3 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1803034.pdf"
    )

  konzerte2014_Q3 <-
    tribble(
      ~Datum, ~Ort, ~Land, ~Auftretende,
      "05.07.2014", "Gera", "TH", "Motor of hate, Heiliges Reich, Halle und die RACer, Tobias Winter",
      "12.07.2014", "Neumünster", "SH", "F.I.E.L., Mit erhobener Stimme, Pommernklang, Sturmgewehr",
      "19.07.2014", "Erfurt", "TH", "Oiram, Diggi und Klampfe, Fylgien, Söhne Germaniens",
      "19.07.2014", "Torgau", "SN", "Path of Resistance, Burn Down, Radikahl, 12 Golden Years",
      "19.07.2014", "Heidelberg", "BW", "Werdandi",
      "08.09.2014", "Hungen", "HE", "Michael Regner",
      "09.09.2014", "Erfurt", "TH", "Michael Regner, FreilichFrei",
      "13.09.2014", "Torgau", "SN", "Selbsteller, Kommando Skin, Gesta Bellica, Acciaio Vicente",
      "13.09.2014", "Karlsruhe", "BW", "Schweizer Liedermacher"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/3034",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2014_Q3 <-
    tribble(
      ~Datum, ~Ort, ~Land, ~Auftretende,
      "12.07.2014", "Pirmasens", "RP", "Liederbarde Piattmar",
      "27.07.2014", "Rhein-Sieg-Kreis", "NW", "Frank Rennicke",
      "02.08.2014", "Berlin", "BE", "Oiram, A3stus",
      "09.08.2014", "Sondershausen", "TH", "Feindbild Deutsch"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/3034",
      Art = "sonstige Musikveranstaltung"
    ) |>
    dplyr::mutate(Organisator = "unbekannt") |>
    dplyr::select(
      Datum,
      Ort,
      Land,
      Auftretende,
      Organisator,
      Quelle,
      Art
    )

  # 2014-Q2 - BT-Drucksache 18/2280 ----
  # https://dserver.bundestag.de/btd/18/022/1802280.pdf
  musikveranstaltungen2014_Q2 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1802280.pdf"
    )

  konzerte2014_Q2 <-
    tribble(
      ~Datum, ~Ort, ~Land, ~Auftretende,
      "05.04.2014", "Torgau-Staupitz", "SN", "Confident of Victory, Heiliger Krieg, Frontalkraft",
      "05.04.2014", "Rostock", "MV", "A3stus",
      "26.04.2014", "Gommern", "ST", "zwei Liedermacher",
      "03.05.2014", "Torgau-Staupitz", "SN", "Blackout, Sachsonia, Legion of Thor, Mirko SZYDLOWSKI",
      "09.05.2014", "Karlsruhe", "BW", "Resistentia",
      "17.05.2014", "Kirchheim", "TH", "Hausmannskost, Exzess, Frontfeuer",
      "17.05.2014", "Ilsfeld", "BW", "Kommando 192, Untergrundwehr, Feindbild Deutsch",
      "31.05.2014", "Crimmitschau", "SN", "March or die, Sachsen blut, Überzeugungstäter Vogtland, Stevie",
      "06.06.2014", "Vallstedt", "NI", "David BRADDON, Ken McLELLAN",
      "28.06.2014", "Schwanebeck-Nienhagen", "ST", "Gesta Bellica, I.C.1, Pitbullfarm, Kommando Skin, Faustrecht, Kraft durch Froi de, Abtrimo"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/2280",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2014_Q2 <-
    tribble(
      ~Datum, ~Ort, ~Land, ~Auftretende, ~Organisator,
      "nicht spezifiziert", "Leinefelde", "TH", "Sturmwehr, Tätervolk, Hausmannskost, Priorität 18, Frank Rennicke", "NPD-Kreisverband Eichsfeld",
      "21.06.2014", "Hückeswagen", "NW", "nicht spezifiziert", "Die Rechte (Kreisverbände Wuppertal und Oberberg)"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/2280",
      Art = "sonstige Musikveranstaltung"
    )

  # 2014-Q1 - BT-Drucksache 18/1314 ----
  # https://dserver.bundestag.de/btd/18/013/1801314.pdf
  musikveranstaltungen2014_Q1 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1801314.pdf"
    )

  konzerte2014_Q1 <-
    tribble(
      ~Datum, ~Ort, ~Land, ~Auftretende,
      "01.02.2014", "Raum Wolfenbüttel", "NI", "Rene Schulze",
      "08.02.2014", "Halle", "ST", "Forbidden Rage",
      "15.02.2014", "Essen", "NW", "zwei Bands",
      "01.03.2014", "Raum Hildesheim", "NI", "Lars Hildebrandt",
      "22.03.2014", "Gommern", "ST", "eine Band aus Leipzig",
      "26.03.2014", "Regnitzlosau-Oberprex", "BY", "Michael Regener"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/1314",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2014_Q1 <-
    tribble(
      ~Datum, ~Ort, ~Land, ~Auftretende, ~Organisator,
      "06.01.2014", "Michelau", "BY", "Frank Rennicke", "NPD-Kreisverband Kronach/Lichtenfels",
      "08.02.2014", "Murnau", "BY", "Frank Rennicke", "NPD-Kreisverband Oberland/Oberbayern",
      "15.03.2014", "Kirchheim", "TH", "Frank Rennicke", "NPD Thüringen"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/1314",
      Art = "sonstige Musikveranstaltung"
    )

  # 2013-Q4 - BT-Drucksache 18/519 ----
  # https://dserver.bundestag.de/btd/18/005/1800519.pdf
  konzerte2013_Q4 <-
    tribble(
      ~Datum, ~Ort, ~Land, ~Auftretende,
      "05.10.2013", "Erfurt", "TH", "Marco BARTSCH",
      "05.10.2013", "Rheinmünster", "BW", "Codex Frei, Überzeugungstäter, Kommando 192, zwei Liedermacher aus Berlin",
      "10.10.2013", "Groß Berßen", "NI", "Michael REGENER",
      "12.10.2013", "Scheinfeld", "BY", "Nordglanz, Überzeugungstäter, Act of Violence, White Resistance, Sachsonia",
      "15.10.2013", "München", "BY", "Michael REGENER",
      "17.10.2013", "Veitsbronn", "BY", "Michael REGENER",
      "19.10.2013", "Torgau", "SN", "Still Burning Youth, Two minutes warning, Hope for the weak, Feher Törveny",
      "21.10.2013", "Kerpen", "NW", "Michael REGENER",
      "22.10.2013", "Schwerte", "NW", "Michael REGENER",
      "25.10.2013", "Pasewalk", "MV", "Helle und die RACer, Pitbullfarm",
      "02.11.2013", "Finowfurt", "BB", "Leichenzug, Stahlfront, Waffenträger Luzifers, Sakrista, Whiskey Ritual, Forgotten Tomb, Funeral Winds, The true endless",
      "09.11.2013", "Rheinmünster", "BW", "Confident of Victory, Kommando Skin, Blutzeugen, Frontfeuer, Heiliger Krieg, Carpe Diem",
      "16.11.2013", "Rheinmünster", "BW", "Lunikoff, Sachsonia, Klänge des Blutes",
      "16.11.2013", "Kirchheim", "TH", "Fear rains down, Brainwash, Legion of Thor, Painful Life",
      "23.11.2013", "Torgau", "SN", "Frontalkraft, Überzeugungstäter, Verboten",
      "23.11.2013", "Koberg", "SH", "Abtrimo, Burn Down, Confident of Victory, Heiliger Krieg, Legion of Thor, Path of Resistance, Uwocaust, X. x. X.",
      "31.12.2013", "Erfurt", "TH", "Resistentia, Brauni und Klampfe, Steven HINRICHS"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/519",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2013_Q4 <-
    tribble(
      ~Datum, ~Ort, ~Land, ~Auftretende, ~Organisator,
      "28.11.2013", "Forchheim", "BY", "Frank Rennicke", "NPD-Kreisverband Bamberg",
      "01.12.2013", "Saarbrücken", "SL", "Frank Rennicke", "NPD"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/519",
      Art = "sonstige Musikveranstaltung"
    )

  # 2013-Q3 - BT-Drucksache 18/169 ----
  # https://dserver.bundestag.de/btd/18/001/1800169.pdf

  sonstige_musikveranstaltungen2013_Q3 <-
    tribble(
      ~Datum, ~Ort, ~Land, ~Auftretende, ~Organisator,
      "06.07.2013", "Gera", "TH", "Die Lunikoff-Verschwörung, Stimme der Vergeltung, Exzess, Frontfeuer", "NPD-Kreisverband Gera",
      "10.08.2013", "Berga", "ST", "Frank Rennicke, Kraftschlag, Oidoxie, Painful Awakening, Strafmass, Kinderzimmerterroristen", "NPD-Kreisverband Kyffhäuserkreis",
      "06.07.2013", "Herne", "NW", "zwei rechtsextremistische Bands", "Landesverband Nordrhein-Westfalen der Partei 'Die Rechte'"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/169",
      Art = "sonstige Musikveranstaltung"
    )

  # 2013-Q2 - BT-Drucksache 17/14644 ----
  # https://dserver.bundestag.de/btd/17/146/1714644.pd
  konzerte2013_Q2 <-
    tribble(
      ~Datum, ~Ort, ~Land, ~Auftretende,
      "25.05.2013", "Schwanebeck-Nienhagen", "ST", "unbekannt"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 17/14644",
      Art = "Konzert"
    )

  # 2013-Q1 - BT-Drucksache 17/13386 ----
  # https://dserver.bundestag.de/btd/17/133/1713386.pdf

  # keine genaueren Angaben

  # 2012-Q4 - BT-Drucksache 17/12275 ----

  # keine genaueren Angaben

  # 2012-Q3 - BT-Drucksache 17/11304 ----

  # keine genaueren Angaben

  # 2012-Q2 - BT-Drucksache 17/11494 ----

  # keine genaueren Angaben

  # 2012-Q1 - BT-Drucksache 17/9532 ----

  # keine genaueren Angaben

  # 2011-Q4 - BT-Drucksache 17/8546 ----

  # keine genaueren Angaben

  konzerte <-
    rbind(
      # 2024
      konzerte2024_Q4,
      konzerte2024_Q3,
      konzerte2024_Q2,
      konzerte2024_Q1,
      # 2023
      konzerte2023_Q3,
      konzerte2023_Q2,
      konzerte2023_Q1,
      # 2022
      konzerte2022_Q4,
      konzerte2022_Q3,
      konzerte2022_Q2,
      konzerte2022_Q1,
      # 2021
      konzerte2021_Q4,
      konzerte2021_Q3,
      # 2020
      konzerte2020_Q4,
      konzerte2020_Q3,
      konzerte2020_Q2,
      konzerte2020_Q1,
      # 2019
      konzerte2019_Q4,
      konzerte2019_Q3,
      konzerte2019_Q2,
      konzerte2019_Q1,
      # 2018
      konzerte2018_Q4,
      konzerte2018_Q3,
      konzerte2018_Q2,
      konzerte2018_Q1,
      # 2017
      konzerte2017_Q4,
      konzerte2017_Q3,
      konzerte2017_Q2,
      konzerte2017_Q1,
      # 2016
      konzerte2016_Q4,
      konzerte2016_Q3,
      konzerte2016_Q2,
      konzerte2016_Q1,
      # 2015
      konzerte2015_Q4,
      konzerte2015_Q3,
      konzerte2015_Q2,
      konzerte2015_Q1,
      # 2014
      konzerte2014_Q4,
      konzerte2014_Q3,
      konzerte2014_Q2,
      konzerte2014_Q1,
      # 2013
      konzerte2013_Q4,
      konzerte2013_Q2
    ) |>
    dplyr::mutate(Organisator = "unbekannt") |>
    dplyr::select(
      Datum,
      Ort,
      Land,
      Organisator,
      Auftretende,
      Quelle,
      Art
    )

  sonstige_musikveranstaltungen <-
    rbind(
      # 2024
      sonstige_musikveranstaltungen2024_Q4,
      sonstige_musikveranstaltungen2024_Q3,
      sonstige_musikveranstaltungen2024_Q2,
      sonstige_musikveranstaltungen2024_Q1,
      # 2023
      sonstige_musikveranstaltungen2023_Q3,
      sonstige_musikveranstaltungen2023_Q2,
      sonstige_musikveranstaltungen2023_Q1,
      # 2022
      sonstige_musikveranstaltungen2022_Q4,
      sonstige_musikveranstaltungen2022_Q3,
      sonstige_musikveranstaltungen2022_Q2,
      sonstige_musikveranstaltungen2022_Q1,
      # 2021
      sonstige_musikveranstaltungen2021_Q4,
      sonstige_musikveranstaltungen2021_Q3,
      sonstige_musikveranstaltungen2021_Q2,
      sonstige_musikveranstaltungen2021_Q1,
      # 2020
      sonstige_musikveranstaltungen2020_Q4,
      sonstige_musikveranstaltungen2020_Q3,
      sonstige_musikveranstaltungen2020_Q2,
      sonstige_musikveranstaltungen2020_Q1,
      # 2019
      sonstige_musikveranstaltungen2019_Q4,
      sonstige_musikveranstaltungen2019_Q3,
      sonstige_musikveranstaltungen2019_Q2,
      sonstige_musikveranstaltungen2019_Q1,
      # 2018
      sonstige_musikveranstaltungen2018_Q4,
      sonstige_musikveranstaltungen2018_Q3,
      sonstige_musikveranstaltungen2018_Q2,
      sonstige_musikveranstaltungen2018_Q1,
      # 2017
      sonstige_musikveranstaltungen2017_Q4,
      sonstige_musikveranstaltungen2017_Q3,
      sonstige_musikveranstaltungen2017_Q2,
      sonstige_musikveranstaltungen2017_Q1,
      # 2016
      sonstige_musikveranstaltungen2016_Q4,
      sonstige_musikveranstaltungen2016_Q3,
      sonstige_musikveranstaltungen2016_Q2,
      sonstige_musikveranstaltungen2016_Q1,
      # 2015
      sonstige_musikveranstaltungen2015_Q4,
      sonstige_musikveranstaltungen2015_Q3,
      sonstige_musikveranstaltungen2015_Q2,
      sonstige_musikveranstaltungen2015_Q1,
      # 2014
      sonstige_musikveranstaltungen2014_Q4,
      sonstige_musikveranstaltungen2014_Q3,
      sonstige_musikveranstaltungen2014_Q2,
      sonstige_musikveranstaltungen2014_Q1,
      # 2013
      sonstige_musikveranstaltungen2013_Q4,
      sonstige_musikveranstaltungen2013_Q3
    )

  right_wing_musical_events <-
    rbind(
      konzerte,
      sonstige_musikveranstaltungen
    )
}

correct_far_right_musical_events <- function(far_right_musical_events){
  corrected_far_right_musical_events <- 
    far_right_musical_events |> 
    dplyr::filter(
      Ort %not_in% c(
        "Pilsen",
        "Budapest"
        ),
      Land %not_in% c(
        "erstreckt sich auf Niedersachsen/ Sachsen-Anhalt/ Thüringen",
        "BY/TH"
        )
    ) |> 
    dplyr::mutate(
      Land = case_match(
        Land,
        "–" ~ NA,
        "unbekannt" ~ NA,
        "n. b." ~ NA,
        "keine offenen Erkenntnisse" ~ NA,
        "erstreckt sich auf Niedersachsen/ Sachsen-Anhalt/ Thüringen" ~ NA,
        "TH" ~ "Thüringen",
        "ST" ~"Sachsen-Anhalt",
        "SN" ~ "Sachsen",
        "SL" ~ "Saarland",
        "SH" ~ "Schleswig-Holstein",
        "RP" ~ "Rheinland-Pfalz",
        "NW" ~ "Nordrhein-Westfalen",
        "Nordrhein- Westfalen" ~ "Nordrhein-Westfalen",
        "NI" ~ "Niedersachsen",
        "MV" ~ "Mecklenburg-Vorpommern",
        "HE" ~ "Hessen",
        "HB" ~ "Bremen",
        "BY" ~ "Bayern",
        "BW" ~ "Baden-Württemberg",
        "Baden- Württemberg" ~ "Baden-Württemberg",
        "BB" ~ "Brandenburg",
        "BR" ~ "Berlin"
      )
    ) |> 
    dplyr::filter(
      Ort %not_in% c(
        "unbekannt",
        "Unbekannt",
        "keine offenen Erkenntnisse",
        "keine offenen Erkenntnisse*",
        "Keine offenen Er- kenntnisse*",
        "nicht bekannt",
        "Bayerischer Wald")
    ) |> 
    dplyr::filter(
      Datum %not_in% c(
        "nicht spezifiziert"
      )
    ) |> 
    dplyr::mutate(
      Datum = stringr::str_remove_all(Datum, "\\*"),
      Auftretende = stringr::str_remove_all(Auftretende, "\\„"),
      Auftretende = stringr::str_remove_all(Auftretende, "\\“")
      ) |> 
    tidyr::drop_na(Datum) |> 
    dplyr::mutate(
      Datum = ifelse(Datum == "22. oder 23.11.2024","22.11.2024",Datum),
      Datum = ifelse(Datum == "23./24.11.2024","23.11.2024",Datum),
      Datum = ifelse(Datum == "17.05.–19.05.2024","17.05.2024",Datum),
      Datum = ifelse(Datum == "21./22.06.2024","21.06.2024", Datum),
      Datum = ifelse(Datum == "05./06.07.2019","05.07.2019", Datum),
      Datum = ifelse(Datum == "08./09. 06. 2019","08.06.2019", Datum),
      Datum = ifelse(Datum == "21./22. 06. 2019","21.06.2019", Datum),
      Datum = ifelse(Datum == "05./06.10.2018","05.10.2018",Datum),
      Datum = ifelse(Datum == "02./03.11.2018","02.11.2018", Datum),
      Datum = ifelse(Datum == "21./22. 06. 2019","21.06.2019",Datum),
      Datum = ifelse(Datum == "08./09. 06. 2019","08.06.2019",Datum)
    ) |> 
    dplyr::mutate(
      date = dmy(Datum, locale = "de"),
      approximate_date = ifelse(Datum == "April 2019","01.04.2019",Datum),
      approximate_date = ifelse(Datum == "August 2022 ","01.08.2022",approximate_date),
      approximate_date = ifelse(Datum == "August 2024 ","01.08.2024",approximate_date),
      approximate_date = ifelse(Datum == "Ende August 2024","31.08.2024",approximate_date),
      approximate_date = ifelse(Datum == "Januar 2024","01.01.2024",approximate_date),
      approximate_date = ifelse(Datum == "November 2014","01.11.2014",approximate_date),
      approximate_date = ifelse(Datum == "September 2021","01.09.2021",approximate_date),
      approximate_date = dmy(approximate_date, locale = "de")
      ) |> 
    dplyr::mutate(
      address = paste0(Ort, ", ", Land)
    ) |> 
    dplyr::select(
      precise_date = date,
      approximate_date,
      address,
      place = Ort,
      state = Land,
      organizer = Organisator,
      actors = Auftretende,
      type = Art,
      source = Quelle
    )
}

geocode_far_right_musical_events <- function(corrected_far_right_musical_events) {
  corrected_far_right_musical_events_geocoded <-
    corrected_far_right_musical_events |>
    dplyr::mutate(
      coded_address = furrr::future_map(
        address,
        geocode_locations
      )
    )
}

update_far_right_musical_events <- function(corrected_far_right_musical_events_geocoded) {
  # 2017-Q2 - BT-Drucksache 18/13256 ----
  # https://dserver.bundestag.de/btd/18/132/1813256.pdf
  musikveranstaltungen2017_Q2 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1813256.pdf"
    )

  musikveranstaltungen2017_Q2 <-
    musikveranstaltungen2017_Q2 |>
    tabulapdf::extract_tables()

  # Nachmeldungen 2009-2016-Q4 - BT-Drucksache 18/13256 ----
  indices <- c(7:38)
  new_column_names <- c("Datum", "Ort")

  nachmeldungen2009_2016 <-
    musikveranstaltungen2017_Q2[indices] |>
    purrr::map(~ .x %>%
      dplyr::select(1:2) |>
      setNames(new_column_names)) |>
    bind_rows() |>
    dplyr::mutate(
      Jahr = ifelse(between(row_number(), 1, 42), 2009, NA),
      Jahr = ifelse(between(row_number(), 43, 113), 2010, Jahr),
      Jahr = ifelse(between(row_number(), 114, 170), 2011, Jahr),
      Jahr = ifelse(between(row_number(), 171, 219), 2012, Jahr),
      Jahr = ifelse(between(row_number(), 220, 267), 2013, Jahr),
      Jahr = ifelse(between(row_number(), 268, 313), 2014, Jahr),
      Jahr = ifelse(between(row_number(), 314, 384), 2015, Jahr),
      Jahr = ifelse(between(row_number(), 385, 448), 2016, Jahr)
    ) |>
    mutate(
      Land = stringr::str_extract(Ort, regex("\\(([^)]+)\\)", ignore_case = TRUE)),
      Land = stringr::str_replace_all(Land, "\\(|\\)", ""),
      Ort = stringr::str_remove_all(Ort, "\\([^)]+\\)"),
      Datum = paste0(Datum, Jahr),
      Organisator = "unbekannt",
      Auftretende = "unbekannt",
      Quelle = "BT-Drucksache 18/13256",
      Art = "sonstige Musikveranstaltung"
    ) |>
    dplyr::select(
      Datum,
      Ort,
      Land,
      Organisator,
      Auftretende,
      Quelle,
      Art
    ) |>
    dplyr::mutate(
      Land = ifelse(Ort == "Murnau (BY", "BY", Land),
      Ort = ifelse(Ort == "Murnau (BY", "Murnau", Ort)
    )
  
  nachmeldungen2009_2016 <-
    nachmeldungen2009_2016 |> 
    dplyr::mutate(
      Land = case_match(
        Land,
        "BB" ~ "Brandenburg",
        "BE" ~ "Berlin",
        "BW" ~ "Baden-Württemberg",
        "BY" ~ "Bayern",
        "HE" ~ "Hessen",
        "MV" ~ "Mecklenburg-Vorpommern",
        c("N","TH") ~ "Thüringen",
        "NI" ~ "Niedersachsen",
        "NW" ~ "Nordrhein-Westfalen",
        "RP" ~ "Rheinland-Pfalz",
        "SH" ~ "Schleswig-Holstein",
        "SL" ~ "Saarland",
        "SN" ~ "Sachsen",
        "ST" ~ "Sachsen-Anhalt",
        NA ~ NA
      )
    ) |> 
    dplyr::mutate(
      Ort = str_trim(Ort),
      adresse = paste0(Ort,", ",Land)
    ) |> 
    tidygeocoder::geocode(
      adresse,
      method = "osm"
    ) |> 
    dplyr::mutate(
      # Wendefurt -> Wendefurth?
      lat = if_else(Ort == "Wendefurt ",51.7413,lat),
      long = if_else(Ort == "Wendefurt ",10.9224,long),
      # Raum Langmühle
      lat = if_else(Ort == "Raum Langmühle ",49.159582,lat),
      long = if_else(Ort == "Raum Langmühle ",7.67123,long),
      # Raum Bad Segeberg
      lat = if_else(Ort == "Raum Bad Segeberg ",53.93591,lat),
      long = if_else(Ort == "Raum Bad Segeberg ",10.30967,long),
      # Raum Wilster
      lat = if_else(Ort == "Raum Wilster",53.92247,lat),
      long = if_else(Ort == "Raum Wilster",9.37444,long),
      # Raum Erlbach
      lat = if_else(Ort == "Raum Erlbach ",50.311944,lat),
      long = if_else(Ort == "Raum Erlbach ",12.373889,long),
      # Rottalmünster
      lat = if_else(Ort == "Rottalmünster ",48.359722,lat),
      long = if_else(Ort == "Rottalmünster ",13.202778,long),
      # Eckentahl
      lat = if_else(Ort == "Eckentahl ",49.582778,lat),
      long = if_else(Ort == "Eckentahl ",11.218611,long),
      # Raum Zwönitz 
      lat = if_else(Ort == "Raum Zwönitz ",50.630278,lat),
      long = if_else(Ort == "Raum Zwönitz ",12.813333,long),
      # Raum Römhild 
      lat = if_else(Ort == "Raum Römhild ",50.396389,lat),
      long = if_else(Ort == "Raum Römhild ",10.538056,long),
      # Raum Jever 
      lat = if_else(Ort == "Raum Jever ",53.57382,lat),
      long = if_else(Ort == "Raum Jever ",7.89998,long),
      # Ilfed 
      lat = if_else(Ort == "Ilfed ",51.576944,lat),
      long = if_else(Ort == "Ilfed ",10.786944,long)
    ) |> 
    tidyr::drop_na(lat,long) |> 
    dplyr::mutate(
      precise_date = lubridate::dmy(Datum),
      approximate_date = precise_date
    ) |> 
    dplyr::select(
      precise_date,
      approximate_date,
      place = Ort,
      organizer = Organisator,
      actors = Auftretende,
      type = Art,
      source = Quelle,
      long,
      lat
    )
  
  corrected_far_right_musical_events_geocoded <- 
    corrected_far_right_musical_events_geocoded |> 
    tidyr::drop_na(precise_date) |> 
    dplyr::filter(
      place %not_in% c(
        "keine offenen Erkenntnisse",
        "keine offenen\rErkenntnisse",
        "Keine offenen Er- kenntnisse*",
        "keine offenen Erkennt- nisse"
      )
    ) |> 
    tidyr::separate_wider_delim(
      coded_address,
      names = c("long","lat"),
      delim = ",",
      too_many = "merge"
    ) |> 
    dplyr::select(
      precise_date,
      approximate_date,
      place,
      organizer,
      actors,
      type,
      source,
      long,
      lat
    ) |> 
    dplyr::mutate(
      long = stringr::str_remove_all(long, "long: "),
      long = stringr::str_remove_all(long, "`"),
      lat = stringr::str_remove_all(lat, "lat: "),
      lat = stringr::str_remove_all(lat, "`"),
      lat = if_else(place == "Berlin","52.5200", lat),
      long = if_else(place == "Berlin","13.4050", long),
      lat = if_else(place == "Allstedt-Sotterhausen","51.45", lat),
      long = if_else(place == "Allstedt-Sotterhausen","11.4", long),
      lat = as.numeric(lat),
      long = as.numeric(long)
    ) 
  
  updated_far_right_musical_events <- 
    rbind(
      corrected_far_right_musical_events_geocoded,
      nachmeldungen2009_2016
    ) |> 
    # Entferne Dopplung
    dplyr::slice(-1323) |> 
    dplyr::mutate(
      # Forst
      long = if_else(place == "Forst",8.584167,long),
      lat = ifelse(place == "Forst",49.153333,lat),
      # Ostritz
      long = if_else(place == "Ostritz",14.932222,long),
      lat = ifelse(place == "Ostritz",51.014722,lat),
      # Neukirch
      long = if_else(place == "Neukirch",14.298611,long),
      lat = ifelse(place == "Neukirch",51.099167,lat),
      # St Georgen
      long = if_else(place == "Sankt Georgen",8.330833,long),
      lat = ifelse(place == "Sankt Georgen",48.124722,lat),
      # Pirmasens
      long = if_else(place == "Pirmasens",7.608056,long),
      lat = ifelse(place == "Pirmasens",49.197222,lat)
    ) 
}


add_kreise_far_right_musical_events <- function(
    updated_far_right_musical_events,
    map_kreise) {

  updated_far_right_musical_events <-
    updated_far_right_musical_events |>
    sf::st_as_sf(
      coords = c("long", "lat"),
      crs = 4326
    )

  if (st_crs(updated_far_right_musical_events) != sf::st_crs(map_kreise)) {
    updated_far_right_musical_events <-
      sf::st_transform(
        updated_far_right_musical_events,
        sf::st_crs(map_kreise)
      )
  }

  far_right_musical_events_kreise <-
    sf::st_join(
      updated_far_right_musical_events,
      map_kreise,
      join = st_intersects
    ) |>
    dplyr::mutate(
      jahr = as.numeric(str_sub(approximate_date,1,4))
    ) |> 
    tidyr::drop_na(type) |>
    dplyr::select(
      gebiet_id,
      gebiet_name,
      jahr,
      type
    ) |>
    dplyr::count(
      gebiet_id,
      gebiet_name,
      jahr,
      type
    ) |>
    sf::st_drop_geometry() |>
    tidyr::pivot_wider(
      names_from = type,
      values_from = n
    ) |> 
    dplyr::mutate(
      far_right_musical_events_total = rowSums(across(c(`sonstige Musikveranstaltung`,Konzert)), na.rm = TRUE)
    ) |> 
    dplyr::select(
      gebiet_id,
      jahr,
      far_right_other_musical_events = `sonstige Musikveranstaltung`,
      far_right_concert = Konzert,
      far_right_musical_events_total
    )
}

