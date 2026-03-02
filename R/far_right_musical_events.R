load_raw_far_right_music_events <- function() {
  # Musikveranstaltungen der extrem Rechten
  # Informationen über eine offene Ankündigung bzw. Durchführung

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

  nachmeldungen_sonstige_musikveranstaltungen_2024_Q4 <-
    tibble(
      Datum = c(
        "15.10.2024",
        "02.11.2024",
        "15.11.2024",
        "22.11.2024",
        "15.12.2024",
        "18.12.2024",
        "20.12.2024"
      ),
      Ort = c(
        "unbekannt",
        "Raum Südbaden/Bodensee",
        "Raum Nordsachsen",
        "keine offenen Erkenntnisse",
        "Auengrund-Brattendorf",
        "vermutlich Schmölln",
        "Raum Nord-Brandenburg"
      ),
      Land = c(
        "BW",
        "BW",
        "SN",
        "SN",
        "TH",
        "TH",
        "BB"
      ),
      Organisator = c(
        "unbekannt",
        "Der III. Weg",
        "unbekannt",
        "unbekannt",
        "Einzelperson",
        "unbekannt",
        "unbekannt"
      ),
      Auftretende = c(
        "Einzelperson",
        "keine offenen Erkenntnisse",
        "Einzelperson",
        "Einzelperson",
        "Einzelperson",
        "Einzelperson",
        "Einzelperson"
      ),
      Quelle = "Drucksache 21/1023",
      Art = "sonstige Musikveranstaltung"
    )

  sonstige_musikveranstaltungen2024_Q4 <-
    rbind(
      sonstige_musikveranstaltungen2024_Q4,
      nachmeldungen_sonstige_musikveranstaltungen_2024_Q4
    )

  gesamtzahlen2024_Q3 <- tibble(
    musikveranstaltungen = 35,
    zahl_der_konzerte = 7,
    zahl_der_konzerte_mit_teilnehmerzahl = 6,
    konzerte_teilnehmerzahl = 283,
    durchschnittliche_zahl_der_konzertteilnehmer = 47,
    zahl_der_liederabende = 28,
    zahl_der_liederabende_mit_teilnehmerzahl = 17,
    liederabende_teilnehmerzahl = 682,
    durchschnittliche_zahl_der_liederabendteilnehmer = 40,
    zahl_der_sonstigen_veranstaltungen = 36,
    zahl_der_sonstigen_veranstaltungen_mit_teilnehmerzahl = 26,
    sonstige_veranstaltungen_teilnehmerzahl = 1874,
    durchschnittliche_zahl_der_sonstige_musikveranstaltungen_teilnehmer = 72
  ) |>
    dplyr::mutate(
      Quartal = "2024-3"
    )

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

  # 2023-Q4 - BT-Drucksache 20/1051 ----
  # https://petra-pau.eu/wp-content/uploads/2024/04/KA-20_10512-003.pdf
  konzerte2023_Q4 <- tibble(
    Datum = c(
      "Oktober 2023",
      "04.10.2023",
      "07.10.2023",
      "20.10.2023",
      "20.10.2023",
      "20.10.2023",
      "21.10.2023",
      "21.10.2023",
      "28.10.2023",
      "28.10.2023",
      "11.11.2023",
      "18.11.2023",
      "18.11.2023",
      "02.12.2023",
      "49. KW 2023",
      "15.12.2023",
      "29.12.2023"
    ),
    Ort = c(
      "Erfurt",
      "Dortmund",
      "Eisenach",
      "Zeitz",
      "Chemnitz",
      "Forst",
      "Zeulenroda",
      "Suhl",
      "Gelsenkirchen",
      "Dortmund",
      "Aue",
      "Sonneberg",
      "unbekannt",
      "Lauchhammer",
      "Brandenburg",
      "Kloster Veßra",
      "Hoppegarten-Hönow"
    ),
    Land = c(
      "TH",
      "NW",
      "TH",
      "ST",
      "SN",
      "BB",
      "TH",
      "TH",
      "NW",
      "NW",
      "SN",
      "TH",
      "TH",
      "BB",
      "BB",
      "TH",
      "BB"
    ),
    Auftretende = c(
      "Visionär",
      "Lunikoff",
      "F.I.E.L.",
      "Einzelperson",
      "keine offenen Erkenntnisse",
      "Hausmannskost, SPN-S, Spreewehr",
      "zwei Einzelpersonen",
      "Einzelperson",
      "Sturmwehr, Hier und Jetzt",
      "keine offenen Erkenntnisse",
      "FreilichFrei",
      "keine offenen Erkenntnisse",
      "FreilichFrei",
      "keine offenen Erkenntnisse",
      "rechtsextremistische Liedermacherin",
      "Kategorie C, Heureka",
      "mehrere rechtsextremistische Liedermacher"
    )
  ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/10512",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2023_Q4 <- tibble(
    Datum = c(
      "02.10.2023",
      "03.10.2023",
      "07.10.2023",
      "14.10.2023",
      "24.10.2023",
      "30.10.2023",
      "November 2023",
      "18.11.2023",
      "25.11.2023",
      "25.11.2023",
      "Dezember 2023",
      "08.12.2023",
      "09.12.2023",
      "10.12.2023",
      "17.12.2023",
      "21.12.2023",
      "23.12.2023",
      "30.12.2023",
      "30./31.12.2023"
    ),
    Ort = c(
      "Pritzwalk-Alt Krüssow",
      "Hermsdorf",
      "Pirna",
      "Raum Magdeburg",
      "Raum Mittelsachsen",
      "Plauen",
      "Raum Havelland",
      "Schleusingen",
      "Eisenach",
      "unbekannt",
      "Landkreis Märkisch-Oderland",
      "Ohrdruf",
      "Hilchenbach",
      "Lutherstadt Wittenberg",
      "Kloster Veßra",
      "unbekannt",
      "Eschede",
      "Süd-Brandenburg",
      "vermutl. Eisenhüttenstadt"
    ),
    Land = c(
      "BB",
      "SN",
      "SN",
      "ST",
      NA,
      "SN",
      "BB",
      "TH",
      "TH",
      "ST",
      "BB",
      "TH",
      "NW",
      "ST",
      "TH",
      NA,
      "NI",
      "BB",
      "BB"
    ),
    Organisator = c(
      "Der Dritte Weg",
      "Freie Sachsen",
      "Einzelperson",
      "unbekannt",
      "unbekannt",
      "Der Dritte Weg",
      "unbekannt",
      "Einzelperson",
      "Die Heimat",
      "unbekannt",
      "AO Strausberg",
      "Der Dritte Weg",
      "Der Dritte Weg",
      "Die Heimat KV Wittenberg",
      "Einzelperson",
      "unbekannt",
      "Die Heimat",
      "Die Heimat",
      "Wolfsschaf"
    ),
    Auftretende = c(
      "FreilichFrei, Varghona",
      "Kavalier",
      "Katastrof",
      "FreilichFrei",
      "FreilichFrei",
      "Lunikoff",
      "u. a. Liedermacherin aus MV",
      "Einzelperson",
      "Einzelperson",
      "FreilichFrei",
      "regionale Band (BB)",
      "zwei Einzelpersonen",
      "Proto, Makss Damage, Kavalier",
      "zwei Einzelpersonen",
      "Einzelperson",
      "FreilichFrei",
      "Kavalier",
      "regionale Liedermacher (BB)",
      "Hoffnungsträger"
    )
  ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/10512",
      Art = "sonstige Musikveranstaltung"
    )

  nachmeldungen_sonstige_musikveranstaltungen_2023_Q4_1 <-
    tibble(
      Datum = c("23.07.2023", "02.09.2023"),
      Ort = c("Zeulenroda", "unbekannt"),
      Land = c("TH", "ST"),
      Organisator = c("Einzelperson", "unbekannt"),
      Auftretende = c("Barny", "FreilichFrei, Biertrinkerz"),
      Quelle = "BT-Drucksache 20/10512",
      Art = "sonstige Musikveranstaltung"
    )

  nachmeldungen_sonstige_musikveranstaltungen_2023_Q4_2 <-
    tibble(
      Datum = "07.10.2023",
      Ort = "unbekannt",
      Land = "unbekannt",
      Organisator = "unbekannt",
      Auftretende = "Hoffnungsträger",
      Quelle = "Drucksache 20/11331",
      Art = "sonstige Musikveranstaltung"
    )

  sonstige_musikveranstaltungen2023_Q4 <-
    rbind(
      sonstige_musikveranstaltungen2023_Q4,
      nachmeldungen_sonstige_musikveranstaltungen_2023_Q4_1,
      nachmeldungen_sonstige_musikveranstaltungen_2023_Q4_2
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

  nachmeldungen_konzerte_2023_Q3 <-
    tibble(
      Datum = c(
        "21.07.2023",
        "22.07.2023",
        "22.07.2023",
        "22.07.2023",
        "September 2023",
        "30.09.2023 "
      ),
      Ort = c(
        "unbekannt, Raum Ostsachsen",
        "Raum Südbayern",
        "Raum Erzgebirge",
        "unbekannt",
        "Chemnitz",
        "unbekannt "
      ),
      Land = c("SN", "BY", "SN", "TH", "SN", "SN"),
      Auftretende = c(
        "FreilichFrei",
        "FreilichFrei",
        "Einzelperson",
        "Einzelperson",
        "Visionär",
        "FreilichFrei, Hoffnungsträger, zwei Einzelpersonen"
      ),
      Quelle = "BT-Drucksache 20/10512",
      Art = "Konzert"
    )

  konzerte2023_Q3 <-
    rbind(
      konzerte2023_Q3,
      nachmeldungen_konzerte_2023_Q3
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
      Land = "RP",
      Organisator = "NPD Kreisverband Trier",
      Auftretende = "„Mjöllnir“",
      Quelle = "BT-Drucksache 20/6802",
      Art = "sonstige Musikveranstaltung"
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
      Datum = "17.09.2022",
      Ort = "Gülzow-Prüzen",
      Land = "Mecklenburg-Vorpommern",
      Organisator = "unbekannt",
      Interpreten = "„Ungebetene Gäste“, „DJT 88“, unbekannter Liedermacher",
      Quelle = "BT-Drucksache 20/5712",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "12.11.2022",
      Ort = "Tier",
      Land = "Rheinland-Pfalz",
      Organisator = "unbekannt",
      Interpreten = "Mjöllnir",
      Quelle = "Drucksache 20/6802",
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
    ) |>
    tibble::add_row(
      Datum = "06.08.2022",
      Ort = "Guben",
      Land = "Brandenburg",
      Organisator = "unbekannt",
      Auftretende = "Unbekannter Liedermacher",
      Quelle = "Drucksache 20/5712",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "17.09.2022",
      Ort = "Neukirch",
      Land = "Sachsen",
      Organisator = "unbekannt",
      Auftretende = "Unbekannte Liedermacher",
      Quelle = "Drucksache 20/5712",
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

  gesamtzahlen2022_Q2 <- tibble(
    musikveranstaltungen = 7 + 19,
    zahl_der_konzerte = 7,
    zahl_der_konzerte_mit_teilnehmerzahl = 7,
    konzerte_teilnehmerzahl = 1080,
    durchschnittliche_zahl_der_konzertteilnehmer = 154,
    zahl_der_liederabende = 19,
    zahl_der_liederabende_mit_teilnehmerzahl = 15,
    liederabende_teilnehmerzahl = 738,
    durchschnittliche_zahl_der_liederabendteilnehmer = 49,
    zahl_der_sonstigen_veranstaltungen = 25,
    zahl_der_sonstigen_veranstaltungen_mit_teilnehmerzahl = 21,
    sonstige_veranstaltungen_teilnehmerzahl = 1195,
    durchschnittliche_zahl_der_sonstige_musikveranstaltungen_teilnehmer = 57
  ) |>
    dplyr::mutate(
      Quelle = "Drucksache 20/3000",
      Quartal = "2022-2"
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
    ) |>
    tibble::add_row(
      Datum = "25.09.2021",
      Ort = "Neumünster",
      Land = "Schleswig-Holstein",
      Organisator = "unbekannt",
      Auftretende = "unbekannt",
      Quelle = "Drucksache 20/1924",
      Art = "Konzert"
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
      Auftretende = ifelse(
        Datum == "07.08.2021",
        "„True Aggression“, „Überzeugungstäter Vogtland“,„Volksnah“",
        Auftretende
      )
    ) |>
    tidyr::drop_na(Datum) |>
    tibble::add_row(
      Datum = "28.08.2021",
      Ort = "Landkreis Oder-Spree",
      Land = "BB",
      Auftretende = "Oldschool Rockerz",
      Quelle = "Drucksache 20/676",
      Art = "sonstige Musikveranstaltung"
    )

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
    tidyr::drop_na(Datum) |>
    tibble::add_row(
      Datum = "31.07.2021",
      Ort = "Gransee",
      Land = "Brandenburg",
      Organisator = "Hammerskins",
      Auftretende = "ein Liedermacher",
      Quelle = "Drucksache 20/676",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "September 2021",
      Ort = "Landkreis Oder-Spree",
      Land = "Brandenburg",
      Organisator = "Kameradschaft Kommando Wehrwolf",
      Auftretende = "Resolut",
      Quelle = "Drucksache 20/676",
      Art = "sonstige Musikveranstaltung"
    )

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

  sonstige_musikveranstaltungen2019_Q4 <-
    musikveranstaltungen2019_Q4[[4]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/18206",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "Anfang Januar 2019",
      Ort = "Schwürbitz",
      Land = "BY",
      Organisator = "NPD KV Lichtenfels-Kronach",
      Auftretende = "Frank Rennicke",
      Quelle = "BT-Drucksache 19/18206",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "19.01.2019",
      Ort = "Bad Belzig",
      Land = "BB",
      Organisator = "unbekannt",
      Auftretende = "FreilichFrei",
      Quelle = "BT-Drucksache 19/18206",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "24.08.2019",
      Ort = "unbekannt",
      Land = "BB",
      Organisator = "unbekannt",
      Auftretende = "FreilichFrei",
      Quelle = "BT-Drucksache 19/18206",
      Art = "sonstige Musikveranstaltung"
    ) |>
    tibble::add_row(
      Datum = "24.08.2019",
      Ort = "Memmingen",
      Land = "BY",
      Organisator = "Schanddiktat",
      Auftretende = "Schanddiktat",
      Quelle = "BT-Drucksache 19/18206",
      Art = "sonstige Musikveranstaltung"
    )

  nachmeldungen2019_Q4_konzert <-
    musikveranstaltungen2019_Q4[[6]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/18206",
      Art = "Konzert"
    )

  nachmeldungen2019_Q4_konzert2 <-
    musikveranstaltungen2019_Q4[[7]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/18206",
      Art = "Konzert"
    ) |>
    dplyr::select(
      Datum,
      Ort,
      Land,
      Auftretende,
      Quelle,
      Art
    )

  nachmeldungen2019_Q4_konzert3 <-
    musikveranstaltungen2019_Q4[[8]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 19/18206",
      Art = "Konzert"
    ) |>
    dplyr::select(
      Datum,
      Ort,
      Land,
      Auftretende,
      Quelle,
      Art
    )

  konzerte2019_Q4 <-
    rbind(
      konzerte2019_Q4,
      konzerte2019_Q4_ergaenzung,
      nachmeldungen2019_Q4_konzert,
      nachmeldungen2019_Q4_konzert2,
      nachmeldungen2019_Q4_konzert3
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
      `...5` = ifelse(
        Datum == "13.04.2019",
        "„Painful Awakening“, „Thoytonia“, „LTW“, „Ultimo Regni“, „Old-school Rockers“",
        `...5`
      ),
      `...5` = ifelse(
        Datum == "27.04.2019" & `...2` == "Torgau-Staupitz",
        "„Code 291“, „Thumbsrcew“, „Überzeugungstäter Vogtland“, „Radikahl“",
        `...5`
      ),
      `...5` = ifelse(
        Datum == "04.05.2019" & `...2` == "Torgau-Staupitz",
        "„Brainwash“, „Sledgehammer“, „Mistreat“, „Brainwash“, „True Aggression“",
        `...5`
      ),
      `...5` = ifelse(
        Datum == "25.05.2019" & `...2` == "Kirchheim",
        "„KdF“, „Berlin Breed“, „Kommando Skin“, „True Aggression“, „Eskalation“",
        `...5`
      )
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
      `...5` = ifelse(
        Datum == "21./22. 06. 2019",
        "„Griffin“, Ken McLelllan, „Frontfeuer“, „Haus-
mannskost“, Frank Rennicke, Axel Schlimper,
„Frontalkraft“, „Brutal Attack“, „Die Lunikoff-
Verschwörung“, „Radikahl“, „LTW“, „Kategorie
C“, „Sons of Odin“, „Flak“",
        `...5`
      )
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
      Auftretende = ifelse(
        Datum == "07.08.2021",
        "„True Aggression“, „Überzeugungstäter Vogtland“, „Volksnah“",
        Auftretende
      )
    ) |>
    tidyr::drop_na(Datum)

  sonstige_musikveranstaltungen2018_Q3 <-
    musikveranstaltungen2018_Q3[[2]] |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 20/121",
      Art = "sonstige Musikveranstaltung"
    ) |>
    dplyr::mutate(
      Ort = ifelse(
        Datum == "03.07.2021" & Land == "BY/TH",
        "Raum Franken/Südthüringen",
        Ort
      ),
      Ort = ifelse(
        Datum == "27.08.2021" & Land == "ST",
        "Thale OT Friedrichsbrunn",
        Ort
      )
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
      Auftretende = ifelse(
        Datum == "13.04.2019",
        "„Painful Awakening“, „Thoytonia“, „LTW“, „Ultimo Regni“, „Oldschool Rockers“",
        Auftretende
      ),
      Auftretende = ifelse(
        Datum == "27.04.2019" & Ort == "Torgau-Staupitz",
        "„Code 291“, „Thumbsrcew“, „Überzeugungstäter Vogtland“, „Radikahl“",
        Auftretende
      ),
      Auftretende = ifelse(
        Datum == "27.04.2019" & Ort == "Kirchheim",
        "Scott McGuiness, Steve, „Kraftschlag“, „Killuminati“, „Notwehr“, „Snöfrid“",
        Auftretende
      ),
      Auftretende = ifelse(
        Datum == "04.05.2019",
        "„Brainwash“, „Sledgehammer“, „Mistreat“, „Brainwash“, „True Aggression“",
        Auftretende
      ),
      Auftretende = ifelse(
        Datum == "25.05.2019",
        "„KdF“, „Berlin Breed“, „Kommando Skin“, „True Aggression“, „Eskalation“",
        Auftretende
      ),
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
      `...5` = ifelse(
        Datum == "21./22. 06. 2019" & Land == "BY/TH",
        "„Griffin“, Ken McLelllan, „Frontfeuer“, „Hausmannskost“, Frank Rennicke, Axel Schlimper, „Frontalkraft“, „Brutal Attack“, „Die Lunikoff-Verschwörung“, „Radikahl“, „LTW“, „Kategorie C“, „Sons of Odin“, „Flak“",
        `...5`
      )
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
    purrr::map(
      ~ .x %>%
        dplyr::select(1:2) |>
        setNames(new_column_names)
    ) |>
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
      Land = stringr::str_extract(
        Ort,
        regex("\\(([^)]+)\\)", ignore_case = TRUE)
      ),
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
      Auftretende = ifelse(
        Datum == "16.07.2016",
        "„Die Lunikoff-Verschwörung“, „Randgruppe Deutsch“, Frank Rennicke, „Nahkampf“",
        Auftretende
      ),
      Auftretende = ifelse(
        Datum == "13.08.2016",
        "„Brauni“, “Hermunduren”, „Toitonicus“, „Marci“, „Maik S aus MD“, „Resistentia“, „FreilichFrei“",
        Auftretende
      ),
      Auftretende = ifelse(
        Datum == "20.08.2016" & Ort == "Torgau-Staupitz",
        "„Mistreat“, „I.C. 1“, „Non Plus Ultra“, „W.U.T.“",
        Auftretende
      ),
      Auftretende = ifelse(
        Datum == "20.08.2016" & Ort == "Kirchheim",
        "„Lunikoff-Verschwörung“, „Frontfeuer“, „Tätervolk“, „Treueorden“, „Uwocaust“, „Makss Damage",
        Auftretende
      )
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
      Auftretende = ifelse(
        Datum == "14.05.2016",
        "„Halgadom“, „Flak“, „Sleipnir“, „Klavierfront“",
        Auftretende
      ),
      Auftretende = ifelse(
        Datum == "25.06.2016",
        "„Endless Struggle“, „Selbssteller“, „Barricades“, „Sista Bateljen“",
        Auftretende
      ),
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
    ~Datum       , ~Ort                , ~Land , ~Auftretende                                                                                                                                                                    ,
    "02.04.2016" , "Sonneberg"         , "TH"  , "12 Golden Years, Old Glory, Unbeliebte Jungs, TIC TAC 18"                                                                                                                      ,
    "02.04.2016" , "Dortmund"          , "NW"  , "Flak"                                                                                                                                                                          ,
    "08.04.2016" , "Erfurt"            , "TH"  , "Kategorie C"                                                                                                                                                                   ,
    "09.04.2016" , "Eisenach"          , "TH"  , "Oidoxie"                                                                                                                                                                       ,
    "09.04.2016" , "Bad Wildbad"       , "BW"  , "Renitenz, Überzeugungstäter Vogtland"                                                                                                                                          ,
    "16.04.2016" , "Torgau-Staupitz"   , "SN"  , "Naked but armed, Frontalkraft, Bronson, Nemesis"                                                                                                                               ,
    "16.04.2016" , "Bad Wildbad"       , "BW"  , "F.I.E.L."                                                                                                                                                                      ,
    "23.04.2016" , "Eisenach"          , "TH"  , "Zeitnah, Hermunduren, Varghona"                                                                                                                                                ,
    "23.04.2016" , "Kirchheim"         , "TH"  , "Painful Awakening, Daily Broken Dream, 2nd Class Citizen, Fight Tonight, Blindfolded"                                                                                          ,
    "30.04.2016" , "Kämpfelbach"       , "BW"  , "Kategorie C, Match Retour"                                                                                                                                                     ,
    "30.04.2016" , "Erfurt"            , "TH"  , "FreilichFrei, Freya, Neubeginn"                                                                                                                                                ,
    "07.05.2016" , "Hildburghausen"    , "TH"  , "Übermensch, Blitzkrieg, Sleipnir, Act of Violence, Blutbanner, Stahlfaust"                                                                                                     ,
    "14.05.2016" , "Kirchheim"         , "TH"  , "KdF, Faustrecht, Smart Violence, Treueorden, Abtrimo"                                                                                                                          ,
    "14.05.2016" , "Dessau-Roßlau"     , "ST"  , "F.I.E.L., Flak"                                                                                                                                                                ,
    "14.05.2016" , "Sonneberg"         , "TH"  , "Ewiges Reich, Permafrost, Circle of Dawn, Sielunvihollinen"                                                                                                                    ,
    "15.05.2016" , "Torgau-Staupitz"   , "SN"  , "Aggroknuckle, Uwocaust und Helfershelfer, Faustrecht, Abtrimo"                                                                                                                 ,
    "27.05.2016" , "Kloster Veßra"     , "TH"  , "Freiheitskämpfer"                                                                                                                                                              ,
    "28.05.2016" , "Torgau-Staupitz"   , "SN"  , "Skalinger, Confident of Victory, PWA, Freicore"                                                                                                                                ,
    "04.06.2016" , "Heinsberg"         , "NW"  , "Kategorie C"                                                                                                                                                                   ,
    "04.06.2016" , "Grevesmühlen"      , "MV"  , "Exzess, Timebomb, Hausmannskost"                                                                                                                                               ,
    "11.06.2016" , "Koberg"            , "SH"  , "Kategorie C"                                                                                                                                                                   ,
    "17.06.2016" , "Karlsruhe"         , "BW"  , "Der Rebell, Freiheitskämpfer"                                                                                                                                                  ,
    "18.06.2016" , "Niepars-Zansebuhr" , "MV"  , "H8Machine, MakssDamage, Second Class Citizen, Acciaio Vicente +Metalcore-Projekt, Blindfolded, Eternal Bleeding, Fight Tonight, Mortuary, Old Firm, Painful Awakening, Thrima" ,
    "25.06.2016" , "Kieselbronn"       , "BW"  , "Sturmbrüder, Kommando 192, Non Plus Ultra, Codex Frei"                                                                                                                         ,
    "25.06.2016" , "Kirchheim"         , "TH"  , "Amok, Ex umbra in solem, DST, Legion of Thor"
  ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/9313",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2016_Q2 <- tribble(
    ~Datum       , ~Ort        , ~Land , ~Auftretende                                                             , ~Organisator                       ,
    "07.05.2016" , "Eisenach"  , "TH"  , "Torstein"                                                               , "NPD-Landesverband Thüringen"      ,
    "18.05.2016" , "Murnau"    , "BY"  , "Michael Regener"                                                        , "NPD-Bezirksverband Oberbayern"    ,
    "28.05.2016" , "Leinefeld" , "TH"  , "Tätervolk/Söhne Potsdams, Frank Rennicke, Jens von Sturmwehr, Nahkampf" , "NPD-Kreisverband Eichsfeld"       ,
    "11.06.2016" , "Sömmerda"  , "TH"  , "Nordglanz, Sachsenblut, Mortuary"                                       , "NPD-Kreisverband Kyffhäuserkreis" ,
    "02.04.2016" , "Oelsnitz"  , "SN"  , "Frank Rennicke"                                                         , "DIE RECHTE Landesverband Sachsen"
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
    ~Datum       , ~Ort              , ~Land , ~Auftretende                                                              ,
    "06.01.2016" , "Bad Wildbad"     , "BW"  , "Michael REGENER"                                                         ,
    "09.01.2016" , "Ueckermünde"     , "MV"  , "Tätervolk, Frontfeuer"                                                   ,
    "09.01.2016" , "Bremen"          , "HB"  , "Schuldig"                                                                ,
    "15.01.2016" , "Bad Wildbad"     , "BW"  , "Kategorie C"                                                             ,
    "16.01.2016" , "Bad Wildbad"     , "BW"  , "Kategorie C, MakssDamage"                                                ,
    "16.01.2016" , "Salzgitter"      , "NI"  , "David BRADDON, Max HIRSCH"                                               ,
    "16.01.2016" , "Raum Hamm"       , "NW"  , "Sänger von Projekt Chaos, Zeitnah"                                       ,
    "23.01.2016" , "Waibstadt"       , "BW"  , "Aria S., Barny"                                                          ,
    "23.01.2016" , "Lalendorf"       , "MV"  , "Frontfeuer, Exzess, Zeitnah"                                             ,
    "29.01.2016" , "Raum Anklam"     , "MV"  , "Barny, RAC n´Roll-Teufel"                                                ,
    "30.01.2016" , "unbekannt"       , "SN"  , "Thematik 25"                                                             ,
    "30.01.2016" , "Raum Leipzig"    , "SN"  , "Treueorden, Unbeliebte Jungs, Stahlfront"                                ,
    "30.01.2016" , "Erfurt"          , "TH"  , "Toitonicus, Zeitnah, FreilichFrei"                                       ,
    "30.01.2016" , "Raum Anklam"     , "MV"  , "Barny, RAC n´Roll-Teufel"                                                ,
    "06.02.2016" , "Torgau-Staupitz" , "SN"  , "Überzeugungstäter, Sniper, Sachsonia, Heiliges Reich"                    ,
    "20.02.2016" , "Torgau-Staupitz" , "SN"  , "Hate for breakfast, Green Arrows, Freicore, Eternal Bleeding, Deathfeud" ,
    "27.02.2016" , "Kirchheim"       , "TH"  , "Ex umbra in solem, Frontalkraft, Exzess, Old Glory"                      ,
    "04.03.2016" , "Ludwigshafen"    , "RP"  , "Flak"                                                                    ,
    "12.03.2016" , "Kirchheim"       , "TH"  , "Blackout, Selbststeller, Kodex Frei, Confident of Victory"               ,
    "24.03.2016" , "Raum Karlsruhe"  , "BW"  , "Michael REGENER"                                                         ,
    "21.03.2016" , "Torgau-Staupitz" , "SN"  , "Endstufe, Kraft durch Froide, Punkfront"                                 ,
    # Nachmeldungen
    "03.10.2015" , "Gütersloh"       , "NW"  , "Marco Bartsch"                                                           ,
    "24.10.2015" , "Raum Northeim"   , "NI"  , "ein Liedermacher"                                                        ,
    "22.12.2015" , "Oberlungwitz"    , "SN"  , "Michael Regener"
  ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/8381",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2016_Q1 <- tribble(
    ~Datum       , ~Ort          , ~Land , ~Auftretende                   , ~Organisator                                 ,
    "10.02.2016" , "Saarbrücken" , "SL"  , "Frank Rennicke"               , "NPD-Landesverband Saarland"                 ,
    "21.02.2016" , "Waldbronn"   , "BW"  , "Freiheitskämpfer"             , "DIE RECHTE Landesverband Baden-Württemberg" ,
    "19.03.2016" , "Bruchsal"    , "BW"  , "Freiheitskämpfer, Der Rebell" , "DIE RECHTE Landesverband Baden-Württemberg" ,
    "26.03.2016" , "Oelsnitz"    , "SN"  , "Frank Rennicke"               , "DIE RECHTE Landesverband Sachsen"
  ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/8381",
      Art = "sonstige Musikveranstaltung"
    )

  # 2015-Q4 - BT-Drucksache 18/7447 ----
  # https://dserver.bundestag.de/btd/18/074/1807447.pdf
  musikveranstaltungen2015_Q4 <-
    here::here(
      "data",
      "raw",
      "musikveranstaltungen_der_extremen_rechten",
      "1807447.pdf"
    )

  konzerte2015_Q4 <- tribble(
    ~Datum       , ~Ort                    , ~Land , ~Auftretende                                                                                   ,
    "03.10.2015" , "Torgau-Staupitz"       , "SN"  , "Blutzeugen, DST, Legion of Thor, Fight Tonight, 2nd Class Citizen"                            ,
    "03.10.2015" , "Allstedt-Sotterhausen" , "ST"  , "Treueorden, Exzess, W.U.T."                                                                   ,
    "10.10.2015" , "Kirchheim"             , "TH"  , "Treueorden, Feindbild Deutsch, Schlachtruf Germania, Überzeugungstäter Vogtland, Sturmbrüder" ,
    "17.10.2015" , "Sonneberg"             , "TH"  , "Liedermacher Barney"                                                                          ,
    "18.10.2015" , "Sinsheim"              , "BW"  , "Frank Rennicke"                                                                               ,
    "23.10.2015" , "Ballstädt"             , "TH"  , "Zeitnah, FreilichFrei, Liedermacherin Freya"                                                  ,
    "24.10.2015" , "Feilitzsch"            , "BY"  , "Frank Rennicke, Axel Schlimper"                                                               ,
    "26.10.2015" , "Uelzen"                , "NI"  , "Michael Regener"                                                                              ,
    "27.10.2015" , "Dortmund"              , "NW"  , "Michael Regener"                                                                              ,
    "30.10.2015" , "Torgau-Staupitz"       , "SN"  , "Bound for glory, Radikahl, Sista Bataljen"                                                    ,
    "31.10.2015" , "Kirchheim"             , "TH"  , "Stonehammer, Treueorden, Heiliges Reich, Hausmannskost, Feindbild Deutsch"                    ,
    "07.11.2015" , "Eisenach"              , "TH"  , "Fylgien, Liedermacher Barney, RAC n Roll Teufel, Zeitnah, Rocker-Rolf"                        ,
    "07.11.2015" , "Elbe"                  , "ST"  , "DST, Prora, Stimme der Vergeltung, Helle und die RACker, Uwocaust"                            ,
    "09.11.2015" , "Bad Wildbad"           , "BW"  , "Michael Regener"                                                                              ,
    "14.11.2015" , "Torgau-Staupitz"       , "SN"  , "Sleipnir, MPU, Sista Bataljen, Wafflor Waffen"                                                ,
    "14.11.2015" , "Kirchheim"             , "TH"  , "Die Lunikoff Verschwörung, Ostfront, Treueorden"                                              ,
    "14.11.2015" , "Kloster Veßra"         , "TH"  , "Axel Schlimper"                                                                               ,
    "21.11.2015" , "Kloster Veßra"         , "TH"  , "Kategorie C"                                                                                  ,
    "05.12.2015" , "Torgau-Staupitz"       , "SN"  , "Blitzkrieg, Frontalkraft, Division Germania, DST, Deathfeud/Murdersquad, Verszerödes"         ,
    "11.12.2015" , "Eisenach"              , "TH"  , "Kategorie C"                                                                                  ,
    "12.12.2015" , "Kirchheim"             , "TH"  , "Barbarossa, Killuminati, Kommando 192, Carpe Diem, Codex Frei, Tätervolk, Devils Project"     ,
    "12.12.2015" , "Murnau"                , "BY"  , "Division Voran"                                                                               ,
    "12.12.2015" , "Niesky"                , "SN"  , "Blitzkrieg, Confident of Victory, Frontalkraft"                                               ,
    # Nachmeldungen
    "01.08.2015" , "Salchow"               , "MV"  , "Blitzkrieg, Blutzeugen"                                                                       ,
    "12.09.2015" , "Einbeck"               , "NI"  , "Notensturm, Wut aus Liebe, Gassenraudi, FreilichFrei, Reichstrunkenbold"                      ,
    "12.09.2015" , "Sonneberg"             , "TH"  , "Jens Brucherseifer"                                                                           ,
    "29.09.2015" , "Berlin"                , "BR"  , "Michael Regener"
  ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/7447",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2015_Q4 <- tribble(
    ~Datum       , ~Ort        , ~Land , ~Auftretende                                         , ~Organisator                          ,
    "unbekannt"  , "unbekannt" , "BY"  , "unbekannt"                                          , "NPD-Bezirksverband Oberbayern"       ,
    "03.10.2015" , "Pirna"     , "SN"  , "Agharta"                                            , "NPD-Kreisverband Sächsische Schweiz" ,
    "09.10.2015" , "Riesa"     , "SN"  , "Kraftschlag, Heiliges Reich, Kratcky Procez, Oiram" , "Junge Nationalisten"                 ,
    # Nachmeldungen
    "12.07.2015" , "Büdingen"  , "HE"  , "Frank Rennicke"                                     , "NPD-Landesverband Hessen"            ,
    "22.08.2015" , "Riesa"     , "SN"  , "Aria S., FreilichFrei"                              , "NPD-Landesverband Sachsen"           ,
    "22.09.2015" , "Lübeck"    , "SH"  , "Frank Rennicke"                                     , "NPD-Kreisverband Lübeck-Ostholstein"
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
    ~Datum       , ~Ort                , ~Land , ~Auftretende                                                                    ,
    "04.07.2015" , "Salzgitter"        , "NI"  , "zwei Liedermacher"                                                             ,
    "06.07.2015" , "Murnau"            , "BY"  , "Michael Regener"                                                               ,
    "25.07.2015" , "Büchenbach"        , "BY"  , "A3stus, Hermunduren, ein Liedermacher"                                         ,
    "01.08.2015" , "Klein-Bünzow"      , "MV"  , "Blutzeugen, Blitzkrieg"                                                        ,
    "08.08.2015" , "Torgau-Staupitz"   , "SN"  , "Frontalkraft, Kommando Skin, Sachsonia, Confident of Victory"                  ,
    "15.08.2015" , "Berlin"            , "BR"  , "Michael Regener, Diggi und Klampfe"                                            ,
    "29.08.2015" , "Torgau-Staupitz"   , "SN"  , "Abtrimo, Selbststeller, Verboten, Mistreat"                                    ,
    "29.08.2015" , "Roden-Ansbach"     , "BY"  , "Kommando 192, Feindbild Deutsch, Überzeugungstäter"                            ,
    "05.09.2015" , "Neuensalz-Zobes"   , "SN"  , "Die Lunikoff-Verschwörung, Sachsonia, Tätervolk, Uwocaust, Überzeugungstäter"  ,
    "12.09.2015" , "Borken"            , "NW"  , "zwei Musikgruppen"                                                             ,
    "12.09.2015" , "Kirchheim"         , "TH"  , "Blutzeugen, Hope for the weak, Helle und die RACker, Thematik 25, Blindfolded" ,
    "12.09.2015" , "Süd-Niedersachsen" , "NI"  , "Notensturm, Wut aus Liebe, Gassenraudi, Freilich.Frei, Reichstrunkenbold"      ,
    "18.09.2015" , "Wetzlar"           , "HE"  , "Kategorie C"
  ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/6554",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2015_Q3 <- tribble(
    ~Datum       , ~Ort               , ~Land , ~Auftretende                                                    , ~Organisator                                 ,
    "06.07.2015" , "Murnau"           , "BY"  , "Michael Regener"                                               , "NPD-Bezirksverband Oberbayern"              ,
    "18.07.2015" , "Büdingen"         , "HE"  , "Frank Rennicke"                                                , "NPD-Landesverband Hessen"                   ,
    "25.07.2015" , "Raum Algermissen" , "NI"  , "Wut aus Liebe, Terroritorium, ein Liedermacher aus Österreich" , "Die Rechte Kreisverband Hildesheim"         ,
    "01.08.2015" , "Görlitz"          , "SN"  , "ein Liedermacher"                                              , "Die Rechte Landesverband Sachsen"           ,
    "28.08.2015" , "Karlsruhe"        , "BW"  , "Aria S."                                                       , "Die Rechte Landesverband Baden-Württemberg"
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
      Auftretende = "„Agharta“",
      Quelle = "BT-Drucksache 18/5687",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2015_Q2 <-
    musikveranstaltungen2015_Q2[[2]] |>
    dplyr::mutate(
      Organisator = "NPD"
    )

  sonstige_musikveranstaltungen2015_Q2_ergaenzung <-
    tribble(
      ~Datum       , ~Ort                   , ~Land , ~Auftretende                       , ~Organisator ,
      "24.05.2015" , "Kolitzheim-Stammheim" , "BY"  , "Wut aus Liebe, Preußen Standarte" , "Die Rechte" ,
      # Nachmeldungen
      "24.01.2015" , "Raum Karlsruhe"       , "BW"  , "Aria S."                          , "Die Rechte"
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
      ~Datum       , ~Ort                       , ~Land , ~Auftretende                                                                    ,
      "03.10.2014" , "Rastatt"                  , "BW"  , "Resistentia, ein Liedermacher aus Ulm"                                         ,
      "04.10.2014" , "Kirchheim"                , "TH"  , "Confident of Victory, Brainwash, Überzeugungstäter Vogtland, Kommando 192"     ,
      "14.10.2014" , "Schwerte"                 , "NW"  , "Michael Regener"                                                               ,
      "18.10.2014" , "Karlsruhe"                , "BW"  , "Torsten Hering"                                                                ,
      "25.10.2014" , "Eisenach"                 , "TH"  , "FreilichFrei"                                                                  ,
      "31.10.2014" , "Greifswald"               , "MV"  , "Path of Resistance, PWA, Sniper, Heiliger Krieg, Überzeugungstäter"            ,
      "01.11.2014" , "Raum Nordbaden"           , "BW"  , "Torstein"                                                                      ,
      "01.11.2014" , "Torgau"                   , "SN"  , "Heiliger Krieg, Confident of Victory, Überzeugungstäter Vogtland, Sniper, PWA" ,
      "08.11.2014" , "Neuensalz"                , "SN"  , "Nahkampf, Die Lunikoff Verschwörung, Stonehammer"                              ,
      "22.11.2014" , "unbekannt"                , "TH"  , "FreilichFrei"                                                                  ,
      "05.12.2014" , "Kirchheim"                , "TH"  , "Act of Violence, Sachsonia, Brutal Attack"                                     ,
      "20.12.2014" , "Neuwitznitz"              , "SN"  , "zwei Liedermacher"                                                             ,
      "27.12.2014" , "Torgau"                   , "SN"  , "White Resistance, Tätervolk, Frontfeuer, Hausmannskost"                        ,
      # Nachmeldungen
      "01.06.2014" , "Raum Heidelberg/Sinsheim" , "BW"  , "FreilichFrei"                                                                  ,
      "23.08.2014" , "Hildburghausen"           , "TH"  , "Terroritorium, Terrorsphära, Feindbild Deutschland, Nordglanz"                 ,
      "20.09.2014" , "Pforzheim"                , "BW"  , "zwei Liedermacher"
    ) |>
    dplyr::mutate(
      Quelle = " BT-Drucksache 18/3983",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2014_Q4 <-
    tribble(
      ~Datum       , ~Ort        , ~Land , ~Auftretende        ,
      "03.10.2014" , "Eisenach"  , "TH"  , "Frank Rennicke"    ,
      "04.10.2014" , "Döbeln"    , "SN"  , "Wut aus Liebe"     ,
      "29.11.2014" , "Murnau"    , "BY"  , "Torstein, Fregeos" ,
      "06.12.2014" , "Eisenach"  , "TH"  , "Resistentia"       ,
      "13.12.2014" , "Murnau"    , "BY"  , "Fregeos"           ,
      # Nachmeldungen
      "22.03.2014" , "Kirchheim" , "TH"  , "Jan Haentzschel"   ,
      "23.05.2014" , "Leipzig"   , "SN"  , "Sebastian Döhring" ,
      "31.05.2014" , "Erfurt"    , "TH"  , "Diggi und Klampfe"
    ) |>
    dplyr::mutate(
      Organisator = "NPD"
    )

  sonstige_musikveranstaltungen2014_Q4_ergaenzung <-
    tribble(
      ~Datum       , ~Ort               , ~Land , ~Auftretende , ~Organisator ,
      "29.11.2014" , "Rhein-Erft-Kreis" , "NW"  , "unbekannt"  , "Die Rechte"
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
      ~Datum       , ~Ort         , ~Land , ~Auftretende                                                        ,
      "05.07.2014" , "Gera"       , "TH"  , "Motor of hate, Heiliges Reich, Halle und die RACer, Tobias Winter" ,
      "12.07.2014" , "Neumünster" , "SH"  , "F.I.E.L., Mit erhobener Stimme, Pommernklang, Sturmgewehr"         ,
      "19.07.2014" , "Erfurt"     , "TH"  , "Oiram, Diggi und Klampfe, Fylgien, Söhne Germaniens"               ,
      "19.07.2014" , "Torgau"     , "SN"  , "Path of Resistance, Burn Down, Radikahl, 12 Golden Years"          ,
      "19.07.2014" , "Heidelberg" , "BW"  , "Werdandi"                                                          ,
      "08.09.2014" , "Hungen"     , "HE"  , "Michael Regner"                                                    ,
      "09.09.2014" , "Erfurt"     , "TH"  , "Michael Regner, FreilichFrei"                                      ,
      "13.09.2014" , "Torgau"     , "SN"  , "Selbsteller, Kommando Skin, Gesta Bellica, Acciaio Vicente"        ,
      "13.09.2014" , "Karlsruhe"  , "BW"  , "Schweizer Liedermacher"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/3034",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2014_Q3 <-
    tribble(
      ~Datum       , ~Ort               , ~Land , ~Auftretende           ,
      "12.07.2014" , "Pirmasens"        , "RP"  , "Liederbarde Piattmar" ,
      "27.07.2014" , "Rhein-Sieg-Kreis" , "NW"  , "Frank Rennicke"       ,
      "02.08.2014" , "Berlin"           , "BE"  , "Oiram, A3stus"        ,
      "09.08.2014" , "Sondershausen"    , "TH"  , "Feindbild Deutsch"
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
      ~Datum       , ~Ort                    , ~Land , ~Auftretende                                                                                 ,
      "05.04.2014" , "Torgau-Staupitz"       , "SN"  , "Confident of Victory, Heiliger Krieg, Frontalkraft"                                         ,
      "05.04.2014" , "Rostock"               , "MV"  , "A3stus"                                                                                     ,
      "26.04.2014" , "Gommern"               , "ST"  , "zwei Liedermacher"                                                                          ,
      "03.05.2014" , "Torgau-Staupitz"       , "SN"  , "Blackout, Sachsonia, Legion of Thor, Mirko SZYDLOWSKI"                                      ,
      "09.05.2014" , "Karlsruhe"             , "BW"  , "Resistentia"                                                                                ,
      "17.05.2014" , "Kirchheim"             , "TH"  , "Hausmannskost, Exzess, Frontfeuer"                                                          ,
      "17.05.2014" , "Ilsfeld"               , "BW"  , "Kommando 192, Untergrundwehr, Feindbild Deutsch"                                            ,
      "31.05.2014" , "Crimmitschau"          , "SN"  , "March or die, Sachsen blut, Überzeugungstäter Vogtland, Stevie"                             ,
      "06.06.2014" , "Vallstedt"             , "NI"  , "David BRADDON, Ken McLELLAN"                                                                ,
      "28.06.2014" , "Schwanebeck-Nienhagen" , "ST"  , "Gesta Bellica, I.C.1, Pitbullfarm, Kommando Skin, Faustrecht, Kraft durch Froi de, Abtrimo"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/2280",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2014_Q2 <-
    tribble(
      ~Datum               , ~Ort          , ~Land , ~Auftretende                                                        , ~Organisator                                        ,
      "nicht spezifiziert" , "Leinefelde"  , "TH"  , "Sturmwehr, Tätervolk, Hausmannskost, Priorität 18, Frank Rennicke" , "NPD-Kreisverband Eichsfeld"                        ,
      "21.06.2014"         , "Hückeswagen" , "NW"  , "nicht spezifiziert"                                                , "Die Rechte (Kreisverbände Wuppertal und Oberberg)"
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
      ~Datum       , ~Ort                    , ~Land , ~Auftretende            ,
      "01.02.2014" , "Raum Wolfenbüttel"     , "NI"  , "Rene Schulze"          ,
      "08.02.2014" , "Halle"                 , "ST"  , "Forbidden Rage"        ,
      "15.02.2014" , "Essen"                 , "NW"  , "zwei Bands"            ,
      "01.03.2014" , "Raum Hildesheim"       , "NI"  , "Lars Hildebrandt"      ,
      "22.03.2014" , "Gommern"               , "ST"  , "eine Band aus Leipzig" ,
      "26.03.2014" , "Regnitzlosau-Oberprex" , "BY"  , "Michael Regener"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/1314",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2014_Q1 <-
    tribble(
      ~Datum       , ~Ort        , ~Land , ~Auftretende     , ~Organisator                           ,
      "06.01.2014" , "Michelau"  , "BY"  , "Frank Rennicke" , "NPD-Kreisverband Kronach/Lichtenfels" ,
      "08.02.2014" , "Murnau"    , "BY"  , "Frank Rennicke" , "NPD-Kreisverband Oberland/Oberbayern" ,
      "15.03.2014" , "Kirchheim" , "TH"  , "Frank Rennicke" , "NPD Thüringen"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/1314",
      Art = "sonstige Musikveranstaltung"
    )

  # 2013-Q4 - BT-Drucksache 18/519 ----
  # https://dserver.bundestag.de/btd/18/005/1800519.pdf
  konzerte2013_Q4 <-
    tribble(
      ~Datum       , ~Ort           , ~Land , ~Auftretende                                                                                                               ,
      "05.10.2013" , "Erfurt"       , "TH"  , "Marco BARTSCH"                                                                                                            ,
      "05.10.2013" , "Rheinmünster" , "BW"  , "Codex Frei, Überzeugungstäter, Kommando 192, zwei Liedermacher aus Berlin"                                                ,
      "10.10.2013" , "Groß Berßen"  , "NI"  , "Michael REGENER"                                                                                                          ,
      "12.10.2013" , "Scheinfeld"   , "BY"  , "Nordglanz, Überzeugungstäter, Act of Violence, White Resistance, Sachsonia"                                               ,
      "15.10.2013" , "München"      , "BY"  , "Michael REGENER"                                                                                                          ,
      "17.10.2013" , "Veitsbronn"   , "BY"  , "Michael REGENER"                                                                                                          ,
      "19.10.2013" , "Torgau"       , "SN"  , "Still Burning Youth, Two minutes warning, Hope for the weak, Feher Törveny"                                               ,
      "21.10.2013" , "Kerpen"       , "NW"  , "Michael REGENER"                                                                                                          ,
      "22.10.2013" , "Schwerte"     , "NW"  , "Michael REGENER"                                                                                                          ,
      "25.10.2013" , "Pasewalk"     , "MV"  , "Helle und die RACer, Pitbullfarm"                                                                                         ,
      "02.11.2013" , "Finowfurt"    , "BB"  , "Leichenzug, Stahlfront, Waffenträger Luzifers, Sakrista, Whiskey Ritual, Forgotten Tomb, Funeral Winds, The true endless" ,
      "09.11.2013" , "Rheinmünster" , "BW"  , "Confident of Victory, Kommando Skin, Blutzeugen, Frontfeuer, Heiliger Krieg, Carpe Diem"                                  ,
      "16.11.2013" , "Rheinmünster" , "BW"  , "Lunikoff, Sachsonia, Klänge des Blutes"                                                                                   ,
      "16.11.2013" , "Kirchheim"    , "TH"  , "Fear rains down, Brainwash, Legion of Thor, Painful Life"                                                                 ,
      "23.11.2013" , "Torgau"       , "SN"  , "Frontalkraft, Überzeugungstäter, Verboten"                                                                                ,
      "23.11.2013" , "Koberg"       , "SH"  , "Abtrimo, Burn Down, Confident of Victory, Heiliger Krieg, Legion of Thor, Path of Resistance, Uwocaust, X. x. X."         ,
      "31.12.2013" , "Erfurt"       , "TH"  , "Resistentia, Brauni und Klampfe, Steven HINRICHS"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/519",
      Art = "Konzert"
    )

  sonstige_musikveranstaltungen2013_Q4 <-
    tribble(
      ~Datum       , ~Ort          , ~Land , ~Auftretende     , ~Organisator               ,
      "28.11.2013" , "Forchheim"   , "BY"  , "Frank Rennicke" , "NPD-Kreisverband Bamberg" ,
      "01.12.2013" , "Saarbrücken" , "SL"  , "Frank Rennicke" , "NPD"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/519",
      Art = "sonstige Musikveranstaltung"
    )

  # 2013-Q3 - BT-Drucksache 18/169 ----
  # https://dserver.bundestag.de/btd/18/001/1800169.pdf

  sonstige_musikveranstaltungen2013_Q3 <-
    tribble(
      ~Datum       , ~Ort    , ~Land , ~Auftretende                                                                                  , ~Organisator                                                ,
      "06.07.2013" , "Gera"  , "TH"  , "Die Lunikoff-Verschwörung, Stimme der Vergeltung, Exzess, Frontfeuer"                        , "NPD-Kreisverband Gera"                                     ,
      "10.08.2013" , "Berga" , "ST"  , "Frank Rennicke, Kraftschlag, Oidoxie, Painful Awakening, Strafmass, Kinderzimmerterroristen" , "NPD-Kreisverband Kyffhäuserkreis"                          ,
      "06.07.2013" , "Herne" , "NW"  , "zwei rechtsextremistische Bands"                                                             , "Landesverband Nordrhein-Westfalen der Partei 'Die Rechte'"
    ) |>
    dplyr::mutate(
      Quelle = "BT-Drucksache 18/169",
      Art = "sonstige Musikveranstaltung"
    )

  # 2013-Q2 - BT-Drucksache 17/14644 ----
  # https://dserver.bundestag.de/btd/17/146/1714644.pd
  konzerte2013_Q2 <-
    tribble(
      ~Datum       , ~Ort                    , ~Land , ~Auftretende ,
      "25.05.2013" , "Schwanebeck-Nienhagen" , "ST"  , "unbekannt"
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
      konzerte2023_Q4,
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
      sonstige_musikveranstaltungen2023_Q4,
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

  raw_far_right_music_events <-
    rbind(
      konzerte,
      sonstige_musikveranstaltungen,
      nachmeldungen2009_2016
    )
}

clean_far_right_music_events <- function(raw_far_right_music_events) {
  cleaned_far_right_music_events <-
    raw_far_right_music_events |>
    dplyr::mutate(
      state_clean = case_match(
        Land,
        "Sachsen" ~ "SN",
        "Thüringen" ~ "TH",
        "Brandenburg" ~ "BB",
        "n. b." ~ NA,
        "Niedersachsen" ~ "NI",
        "Bayern" ~ "BY",
        "Sachsen-Anhalt" ~ "ST",
        c("Baden-Württemberg", "Baden-\rWürttemberg") ~ "BW",
        "Nordrhein-Westfalen" ~ "NW",
        "BY/TH" ~ "BY",
        "Hessen" ~ "HE",
        "Mecklenburg-Vorpommern" ~ "MV",
        c("Nordrhein- Westfalen", "Nordrhein-\rWestfalen") ~ "NW",
        "Rheinland-Pfalz" ~ "RP",
        "unbekannt" ~ NA,
        "–" ~ NA,
        "Baden- Württemberg" ~ "BW",
        "Berlin" ~ "BE",
        "erstreckt sich auf\rNiedersachsen/\rSachsen-Anhalt/\rThüringen" ~ "NI",
        "keine offenen Erkenntnisse" ~ NA,
        "N" ~ "SN",
        "Saarland" ~ "SL",
        "Schleswig-Holstein" ~ "SH",
        "keine offenen\rErkenntnisse" ~ NA,
        .default = Land
      )
    ) |>
    dplyr::mutate(
      state_clean = if_else(state_clean == "BR", "BE", state_clean),
      state_clean = if_else(Ort == "Berlin", "BE", state_clean)
    ) |>
    dplyr::filter(
      Land %not_in%
        c(
          "CZE",
          "HUN",
          "UKR"
        )
    ) |>
    dplyr::mutate(
      location_clean = case_match(
        Ort,
        "unbekannt" ~ NA,
        "Unbekannt" ~ NA,
        "keine offenen Erkenntnisse" ~ NA,
        "keine offenen Erkenntnisse*" ~ NA,
        "Keine offenen Er- kenntnisse*" ~ NA,
        "Keine offenen Er-\rkenntnisse*" ~ NA,
        "nicht bekannt" ~ NA,
        "keine offenen\rErkenntnisse" ~ NA,
        "keine offenen Erkennt-\rnisse" ~ NA,
        "Raum Württem-\rberg, keine offe-\rnen Erkenntnis-\rse zum Veran-\rstaltungsort" ~ "Raum Württemberg",
        .default = Ort
      )
    ) |>
    dplyr::mutate(
      date_clean = stringr::str_remove_all(Datum, "\\*"),
      date_clean = stringr::str_remove_all(date_clean, "[\\r\\n\\t]"),
      date_clean = case_match(
        date_clean,
        "nicht spezifiziert" ~ NA,
        "unbekannt" ~ NA,
        # Deal with date ranges
        "22. oder 23.11.2024" ~ "22.11.2024",
        "23./24.11.2024" ~ "23.11.2024",
        "17.05.–19.05.2024" ~ "17.05.2024",
        "21./22.06.2024" ~ "21.06.2024",
        "05./06.07.2019" ~ "05.07.2019",
        "08./09. 06. 2019" ~ "08.06.2019",
        "21./22. 06. 2019" ~ "21.06.2019",
        "05./06.10.2018" ~ "05.10.2018",
        "02./03.11.2018" ~ "02.11.2018",
        "21./22. 06. 2019" ~ "21.06.2019",
        "08./09. 06. 2019" ~ "08.06.2019",
        "13. oder 14.09.2024" ~ "13.09.2024",
        "13. oder14.07.2024" ~ "13.07.2024",
        "30./31.12.2023" ~ "30.12.2023",
        .default = date_clean
      )
    ) |>
    dplyr::mutate(
      date_clean = case_when(
        # First variant
        str_detect(date_clean, "Januar") ~ str_replace(
          date_clean,
          " Januar ",
          "02."
        ),
        str_detect(date_clean, "Februar") ~ str_replace(
          date_clean,
          " Februar ",
          "02."
        ),
        str_detect(date_clean, "März") ~ str_replace(
          date_clean,
          " März ",
          "03."
        ),
        str_detect(date_clean, "April") ~ str_replace(
          date_clean,
          " April ",
          "04."
        ),
        str_detect(date_clean, "Mai") ~ str_replace(date_clean, " Mai ", "05."),
        str_detect(date_clean, "Juni") ~ str_replace(
          date_clean,
          " Juni ",
          "06."
        ),
        str_detect(date_clean, "Juli") ~ str_replace(
          date_clean,
          " Juli ",
          "07."
        ),
        str_detect(date_clean, "August") ~ str_replace(
          date_clean,
          " August ",
          "08."
        ),
        str_detect(date_clean, "September") ~ str_replace(
          date_clean,
          " September ",
          "09."
        ),
        str_detect(date_clean, "Oktober") ~ str_replace(
          date_clean,
          " Oktober ",
          "10."
        ),
        str_detect(date_clean, "November") ~ str_replace(
          date_clean,
          " November ",
          "11."
        ),
        str_detect(date_clean, "Dezember") ~ str_replace(
          date_clean,
          " Dezember ",
          "12."
        ),
        TRUE ~ date_clean
      ),
      date_clean = case_match(
        date_clean,
        "00.11.2018" ~ "11.2018",
        "31.122012" ~ "31.12.2012",
        "49. KW 2023" ~ "12.2023",
        "Anfang02.2019" ~ "02.2019",
        "April 2019" ~ "04.2019",
        "August 2024" ~ "08.2024",
        "August2022  " ~ "08.2022",
        "Dezember 2023" ~ "12.2023",
        "Ende August 2024" ~ "08.2024",
        "Januar 2024" ~ "01.2024",
        "November 2014" ~ "09.2014",
        "November 2023" ~ "11.2023",
        "Oktober 2023" ~ "10.2023",
        "September 2021" ~ "09.2021",
        "September 2023" ~ "09.2023",
        "Anfang Januar 2019" ~ "01.2019",
        "August2022 *" ~ "08.2022",
        "August2022 " ~ "08.2022",
        "30.09.2023 " ~ "30.09.2023",
        "05.122015" ~ "05.12.2015",
        "Ende August2024" ~ "08.2024",
        .default = date_clean
      )
    ) |>
    # Location cleaning
    dplyr::mutate(
      location_clean = if_else(
        location_clean == "unbekannt",
        NA,
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Torgau-Staupitz",
        "Staupitz (Torgau)",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Torgau- Staupitz",
        "Staupitz (Torgau)",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Torgau-\rStaupitz",
        "Staupitz (Torgau)",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Tarnow-Zernin",
        "Tarnow",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Gramzow-Lützlow",
        "Gramzow",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Allstedt-Sotterhausen",
        "Sotterhausen",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Allstedt-Sotter-\rhausen",
        "Sotterhausen",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Allstedt-\rSotterhausen",
        "Sotterhausen",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Allstedt- Sotterhausen",
        "Sotterhausen",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Altkreis Delitzsch-Eilenburg",
        "Landkreis Nordsachsen",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Eckentahl ",
        "Eckental",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Ehringhausen ",
        "Ehringshausen",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Klein Bünzow-\rSalchow",
        "Klein Bünzow",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Landkreis Oberspree-wald-Lausitz",
        "Senftenberg",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Leinefeld",
        "Leinefelde",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Leubsdorf-Schellenberg",
        "Schellenberg (Leubsdorf)",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Mandelbachtal-\rHeckendahlheim",
        "Mandelbachtal",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Markneukir-\rchen",
        "Markneukirchen",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Neunkirchen-Wellersweiler",
        "Wellesweiler",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Neuwitznitz",
        "Borna",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Niepars-Zansebuhr",
        "Niepars",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Nord-Württem- berg",
        "Nord-Württemberg",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Oberharz-\rBenneckenstein",
        "Benneckenstein",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Obhausen-Döcklitz",
        "Döcklitz",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Perleberg- Spiegelhagen",
        "Spiegelhagen",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Pritzwalk-Alt Krüssow",
        "Alt Krüssow",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Algermissen",
        "Algermissen",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Anklam",
        "Anklam",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Bad Segeberg ",
        "Bad Segeberg",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Bruchsal",
        "Bruchsal",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Braunschweig",
        "Braunschweig",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Erlbach ",
        "Erlbach",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Hamm ",
        "Hamm",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Heidelberg/Sinsheim",
        "Heidelberg",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Hildburghausen",
        "Hildburghausen",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Hildesheim",
        "Hildesheim",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Jever ",
        "Jever",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Kahla",
        "Kahla",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Langmühle ",
        "Langmühle",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Pirmasens",
        "Pirmasens",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Pirna",
        "Pirna ",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Prenzlau",
        "Prenzlau",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Römhild ",
        "Römhild",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Wilster",
        "Wilster",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Wolfenbüttel",
        "Wolfenbüttel",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Zweibrücken",
        "Zweibrücken",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Zwönitz ",
        "Zwönitz",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Sonneberg",
        "Sonneberg",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Göttingen",
        "Göttingen",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Rittersgrün",
        "Rittersgrün",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Bonn",
        "Bonn",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Enzkreis",
        "Enzkreis",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Karlsruhe",
        "Karlsruhe",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Lambrecht",
        "Lambrecht",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Magdeburg",
        "Magdeburg",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Meißen",
        "Meißen",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Northeim",
        "Northeim",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Ostprignitz-Ruppin",
        "Ostprignitz-Ruppin",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Prignitz",
        "Prignitz",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Wetzlar",
        "Wetzlar",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Regnitzlosau-Oberprex",
        "Oberprex,",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Römerberg-Berg- hausen",
        "Berghausen (Römerberg),",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Rotten-\rburg",
        "Rottenburg,",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Salzatal OT Schiepzig",
        "Salzatal",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Schwanebeck-Nienhagen",
        "Schwanebeck",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Sibesse-Almstedt",
        "Almstedt",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Söllingen-Dobbeln",
        "Dobbeln",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Sonneberg-Haselbach",
        "Haselbach (Sonneberg)",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Steinigtwolms-\rdorf-Weifa",
        "Weifa",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Straufhain-Stressenhausen",
        "Stressenhausen",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Thale OT Friedrichsbrunn",
        "Friedrichsbrunn",
        location_clean
      ),
      state_clean = if_else(
        location_clean == "Themar" & state_clean == "SN",
        "TH",
        state_clean
      ),
      location_clean = if_else(
        location_clean == "Uckerland-\rKutzerow",
        "Kutzerow",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "vermutl. Eisenhüttenstadt",
        "Eisenhüttenstadt",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "vermutlich Schmölln",
        "Schmölln",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Vierkirchen-\rArnsdorf",
        "Arnsdorf",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Wandlitz-Klosterfelde",
        "Klosterfelde",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Weißenberg-Nostitz",
        "Nostitz",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Wendefurt ",
        "Wendefurth",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Rottalmünster ",
        "Rotthalmünster",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Römerberg-Berg-\rhausen",
        "Berghausen (Römerberg)",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Perleberg-\rSpiegelhagen",
        "Spiegelhagen",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Leisning",
        "Leisnig",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Kolitzheim-Stammheim",
        "Stammheim (Kolitzheim)",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Ilfed ",
        "Illfed",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Gohrisch-\rKleinhennersdorf ",
        "Kleinhennersdorf",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Riese",
        "Riesa",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Tier",
        "Trier",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Guthmanns-\rhausen",
        "Guthmannshausen",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Bad Harzburg",
        "Bad Harzburg",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Braunschweig",
        "Braunschweig",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Eichsfeld",
        "Eichsfeld",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Hamm",
        "Hamm",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Jena",
        "Jena",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Kaiserslautern",
        "Kaiserslautern",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Raum Wetzlar",
        "Wetzlar",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Gohrisch-\rKleinhennersdorf",
        "Kleinhennersdorf",
        location_clean
      ),
      location_clean = if_else(
        location_clean == "Ilfed",
        "Ilfeld",
        location_clean
      )
    ) |>
    dplyr::mutate(
      state_name_temp = case_match(
        state_clean,
        "BW" ~ "Baden-Württemberg",
        "BY" ~ "Bayern",
        c("BE", "BR") ~ "Berlin",
        "BB" ~ "Brandenburg",
        "HB" ~ "Bremen",
        "HH" ~ "Hamburg",
        "HE" ~ "Hessen",
        "MV" ~ "Mecklenburg-Vorpommern",
        "NI" ~ "Niedersachsen",
        "NW" ~ "Nordrhein-Westfalen",
        "RP" ~ "Rheinland-Pfalz",
        "SL" ~ "Saarland",
        "SN" ~ "Sachsen",
        "ST" ~ "Sachsen-Anhalt",
        "SH" ~ "Schleswig-Holstein",
        "TH" ~ "Thüringen"
      )
    ) |>
    dplyr::mutate(
      location_query = paste0(
        location_clean,
        ", ",
        state_name_temp,
        ", ",
        "Deutschland"
      )
    )

  cleaned_far_right_music_events <-
    cleaned_far_right_music_events |>
    dplyr::mutate(
      location_for_geocode = location_clean
    ) |>
    dplyr::mutate(
      location_for_geocode = case_when(
        # Freiberg: could be in Sachsen or Baden-Württemberg
        location_for_geocode == "Freiberg" &
          state_clean == "SN" ~ "Freiberg, Sachsen",
        location_for_geocode == "Freiberg" &
          state_clean == "BW" ~ "Freiberg am Neckar",

        # Frankfurt: two major cities
        location_for_geocode == "Frankfurt" &
          state_clean == "HE" ~ "Frankfurt am Main",
        location_for_geocode == "Frankfurt" &
          state_clean == "BB" ~ "Frankfurt (Oder)",
        location_for_geocode == "Frankfurt/Oder" ~ "Frankfurt (Oder)",

        # Neustadt: multiple cities with this name
        location_for_geocode == "Neustadt" &
          state_clean == "RP" ~ "Neustadt an der Weinstraße",
        location_for_geocode == "Neustadt" &
          state_clean == "SN" ~ "Neustadt in Sachsen",
        # Frankenthal
        location_for_geocode == "Frankenthal" &
          state_clean == "RP" ~ "Frankenthal (Pfalz)",
        # Schwerin
        location_for_geocode == "Schwerin" &
          state_clean == "MV" ~ "Schwerin, Mecklenburg",
        # Weimar
        location_for_geocode == "Weimar" &
          state_clean == "TH" ~ "Weimar, Thüringen",
        # Wangen im Allgäu
        location_for_geocode == "Wangen" &
          state_clean == "BY" ~ "Wangen im Allgäu",
        # Langwedel
        location_for_geocode == "Langwedel" &
          state_clean == "NI" ~ "Langwedel, Kreis Verden, Aller",
        # Eisenach
        location_for_geocode == "Eisenach" &
          state_clean == "TH" ~ "Eisenach, Thüringen",
        # Grünau
        location_for_geocode == "Grünau" &
          state_clean == "TH" ~ "Leutenberg, Thüringen",
        # Schönberg
        location_for_geocode == "Schönberg" &
          state_clean == "MV" ~ "Schönberg, Mecklenburg",
        # Ronneburg
        location_for_geocode == "Ronneburg" &
          state_clean == "TH" ~ "Ronneburg, Thüringen",
        # Reichenbach
        location_for_geocode == "Reichenbach" &
          state_clean == "SN" ~ "Reichenbach/Oberlausitz",
        # Landsberg
        location_for_geocode == "Landsberg" &
          state_clean == "BY" ~ "Landsberg am Lech",
        # Weiden
        location_for_geocode == "Weiden" &
          state_clean == "BY" ~ "Weiden in der Opferpfalz",
        # Wittenberg
        location_for_geocode == "Wittenberg" &
          state_clean == "BB" ~ "Lutherstadt Wittenberg",
        location_for_geocode == "Wittenberg" &
          state_clean == "ST" ~ "Lutherstadt Wittenberg",
        # Friedland
        location_for_geocode == "Friedland" &
          state_clean == "NI" ~ "Friedland, Kreis Göttingen",
        # Buchholz
        location_for_geocode == "Buchholz" &
          state_clean == "NI" ~ "Buchholz (Aller)",
        # Roden
        location_for_geocode == "Roden" &
          state_clean == "BY" ~ "Roden, Unterfranken",
        # Landau
        location_for_geocode == "Landau" &
          state_clean == "RP" ~ "Landau in der Pfalz",
        # Allendorf
        location_for_geocode == "Allendorf" &
          state_clean == "HE" ~ "Allendorf (Lumda)",
        # Fürstenwalde
        location_for_geocode == "Fürstenwalde" &
          state_clean == "BB" ~ "Fürstenwalde/Spree",
        # Lichtenfels
        location_for_geocode == "Lichtenfels" &
          state_clean == "BY" ~ "Lichtenfels, Bayern",
        # Eisenberg
        location_for_geocode == "Eisenberg" &
          state_clean == "TH" ~ "Eisenberg, Thüringen",
        # Oberhausen
        location_for_geocode == "Oberhausen" &
          state_clean == "NW" ~ "Oberhausen, Rheinland",
        # Mühlhausen
        location_for_geocode == "Mühlhausen" &
          state_clean == "TH" ~ "Mühlhausen/Thüringen",
        # Hagen
        location_for_geocode == "Hagen" &
          state_clean == "NW" ~ "Hagen, Westfalen",
        # Bergheim
        location_for_geocode == "Bergheim" &
          state_clean == "NW" ~ "Bergheim, Erft",
        # Birkenfeld
        location_for_geocode == "Birkenfeld" &
          state_clean == "RP" ~ "Birkenfeld, Nahe",
        # Sulzbach
        location_for_geocode == "Sulzbach" &
          state_clean == "SL" ~ "Sulzbach, Saar",
        # Klingenberg
        location_for_geocode == "Klingenberg" &
          state_clean == "SN" ~ "Klingenberg, Sachsen",
        # Schmölln
        location_for_geocode == "Schmölln" &
          state_clean == "TH" ~ "Schmölln, Thüringen",
        # Böhlen
        location_for_geocode == "Böhlen" &
          state_clean == "TH" ~ "Böhlen bei Leipzig",
        # Hermsdorf
        location_for_geocode == "Hermsdorf" &
          state_clean == "TH" ~ "Hermsdorf, Thüringen",
        location_for_geocode == "Hermsdorf" &
          state_clean == "SN" ~ "Hermsdorf/Erzgebirge",
        # Kirchheim
        location_for_geocode == "Kirchheim" &
          state_clean == "TH" ~ "Amt Wachsenburg",
        # Neunkirchen
        location_for_geocode == "Neunkirchen" &
          state_clean == "SL" ~ "Neunkirchen, Saar",
        # Jonsdorf
        location_for_geocode == "Jonsdorf" &
          state_clean == "SN" ~ "Kurort Jonsdorf",
        # Bingen
        location_for_geocode == "Bingen" &
          state_clean == "RP" ~ "Bingen am Rhein",
        # Halle
        location_for_geocode == "Halle" &
          state_clean == "ST" ~ "Halle (Saale)",
        # Rügen
        location_for_geocode == "Rügen" &
          state_clean == "MV" ~ "Bergen auf Rügen",
        # Leubsdorf
        location_for_geocode == "Leubsdorf" &
          state_clean == "SN" ~ "Leubsdorf, Sachsen",
        # Pariser Platz
        location_for_geocode == "Pariser Platz" &
          state_clean == "BR" ~ "Berlin",
        # Albersdorf
        location_for_geocode == "Albersdorf " &
          state_clean == "SH" ~ "Albersdorf, Holst",
        location_for_geocode == "Albersdorf " &
          state_clean == "SN" ~ "Markranstädt",
        # Altenstadt
        location_for_geocode == "Altenstadt " &
          state_clean == "HE" ~ "Altenstadt, Hess",
        location_for_geocode == "Altenstadt" &
          state_clean == "HE" ~ "Altenstadt, Hess",
        # Birkenfeld
        location_for_geocode == "Birkenfeld " &
          state_clean == "BW" ~ "Birkenfeld, Württemberg",
        # Dahme
        location_for_geocode == "Dahme" &
          state_clean == "SH" ~ "Dahme, Holst",
        # Eisenach
        location_for_geocode == "Eisenach" &
          state_clean == "TH" ~ "Eisenach, Thüringen",
        location_for_geocode == "Eisenach " &
          state_clean == "TH" ~ "Eisenach, Thüringen",
        # Eisenberg
        location_for_geocode == "Eisenberg" &
          state_clean == "TH" ~ "Eisenberg, Thüringen",
        # Enzkreis
        location_for_geocode == "Enzkreis" &
          state_clean == "BW" ~ "Mühlacker",
        # Eulowitz
        location_for_geocode == "Eulowitz " &
          state_clean == "SN" ~ "Großpostwitz/Oberlausitz",
        # Forst
        location_for_geocode == "Forst" &
          state_clean == "BB" ~ "Forst (Lausitz)",
        location_for_geocode == "Forst" &
          state_clean == "BW" ~ "Forst, Baden",
        # Fürstenau
        location_for_geocode == "Fürstenau" &
          state_clean == "BB" ~ "Boitzenburger Land",
        # Hainichen
        location_for_geocode == "Hainichen" &
          state_clean == "SN" ~ "Hainichen, Sachsen",
        # Halle
        location_for_geocode == "Halle" &
          state_clean == "ST" ~ "Halle (Saale)",
        location_for_geocode == "Halle " &
          state_clean == "ST" ~ "Halle (Saale)",
        # Hermsdorf
        location_for_geocode == "Hermsdorf" &
          state_clean == "SN" ~ "Hermsdorf/Erzgebirge",
        # Hohenstein
        location_for_geocode == "Hohenstein " &
          state_clean == "SN" ~ "Hohnstein",
        # Karow
        location_for_geocode == "Karow " &
          state_clean == "ST" ~ "Bergen auf Rügen",
        # Kirchheim
        location_for_geocode == "Kirchheim" &
          state_clean == "TH" ~ "Amt Wachsenburg",
        location_for_geocode == "Kirchheim " &
          state_clean == "TH" ~ "Amt Wachsenburg",
        # Landkreis Barnim
        location_for_geocode == "Landkreis Barnim" &
          state_clean == "BB" ~ "Eberswalde",
        # Landkreis Märkisch-Oberland
        location_for_geocode == "Landkreis Märkisch-Oberland" &
          state_clean == "BB" ~ "Strausberg",
        # Landkreis Nordsachsen
        location_for_geocode == "Landkreis Nordsachsen" &
          state_clean == "SN" ~ "Torgau",
        # Landkreis Oberhavel
        location_for_geocode == "Landkreis Oberhavel" &
          state_clean == "BB" ~ "Gransee",
        # Landkreis Oberspree-Lausitz
        location_for_geocode == "Landkreis Oberspree-Lausitz" &
          state_clean == "BB" ~ "Senftenberg",
        # Landkreis Oder-Spree
        location_for_geocode == "Landkreis Oder-Spree" &
          state_clean == "BB" ~ "Fürstenwalde/Spree",
        # Laubach
        location_for_geocode == "Laubach " &
          state_clean == "HE" ~ "Laubach, Hess",
        # Lauertal
        location_for_geocode == "Lauertal " &
          state_clean == "BY" ~ "Lautertal, Oberfr",
        # Main-Kinzig-Kreis
        location_for_geocode == "Main-Kinzig-Kreis" &
          state_clean == "HE" ~ "Bad Orb",
        # Mittelhessen
        location_for_geocode == "Mittelhessen" &
          state_clean == "HE" ~ NA,
        # Neuhof
        location_for_geocode == "Neuhof " &
          state_clean == "HE" ~ "Neuhof, Kreis Fulda",
        # Neukirchen
        location_for_geocode == "Neukirchen" &
          state_clean == "BY" ~ "Neukirchen a. Teisenberg",
        # Niederlausitz
        location_for_geocode == "Niederlausitz" &
          state_clean == "BB" ~ NA,
        location_for_geocode == "Raum\rNiederlausitz" &
          state_clean == "BB" ~ NA,
        # Oberhausen
        location_for_geocode == "Oberhausen " &
          state_clean == "NW" ~ "Oberhausen, Rheinland",
        # Obrigheim
        location_for_geocode == "Obrigheim " &
          state_clean == "BW" ~ "Obrigheim, Baden",
        # Ostprignitz-Ruppin
        location_for_geocode == "Ostprignitz-Ruppin" &
          state_clean == "BB" ~ "Neuruppin",
        # Raum Berlin
        location_for_geocode == "Raum Berlin" &
          state_clean == "BB" ~ NA,
        # Raum Franken
        location_for_geocode == "Raum Franken" &
          state_clean == "BY" ~ NA,
        # Raum Franken/Südthüringen
        location_for_geocode == "Raum Franken/Südthüringen" &
          state_clean == "BY" ~ NA,
        location_for_geocode == "Raum Franken/Südthüringen" &
          state_clean == "SN" ~ NA,
        # Raum Friesland
        location_for_geocode == "Raum Friesland" &
          state_clean == "NI" ~ NA,
        # Raum Niedersachsen
        location_for_geocode == "Raum Niedersachsen" &
          state_clean == "NI" ~ NA,
        # Raum Nordsachsen
        location_for_geocode == "Raum Nordsachsen" &
          state_clean == "SN" ~ NA,
        location_for_geocode == "Raum Nordsachsen " &
          state_clean == "SN" ~ NA,
        # Raum Oberhavel
        location_for_geocode == "Raum Oberhavel" &
          state_clean == "BB" ~ NA,
        # Raum Ostsachsen
        location_for_geocode == "Raum Ostsachsen" &
          state_clean == "SN" ~ NA,
        # Raum Ostwestfalen
        location_for_geocode == "Raum Ostwestfalen " &
          state_clean == "NW" ~ NA,
        # Raum Rennsteig
        location_for_geocode == "Raum Rennsteig " &
          state_clean == "TH" ~ NA,
        # Raum Rhein-Neckar
        location_for_geocode == "Raum Rhein-Neckar" &
          state_clean == "BW" ~ NA,
        # Raum Südbaden/Bodensee
        location_for_geocode == "Raum Südbaden/Bodensee" &
          state_clean == "BW" ~ NA,
        # Raum Südbayern
        location_for_geocode == "Raum Südbayern" &
          state_clean == "BY" ~ NA,
        # Rhein-Erft-Kreis
        location_for_geocode == "Rhein-Erft-Kreis" ~ "Erftstadt",
        location_for_geocode == "Rhein-Erft-Kreis " ~ "Erftstadt",
        # Rhein-Sieg-Kreis
        location_for_geocode == "Rhein-Sieg-Kreis" &
          state_clean == "NW" ~ "Rheinbach",
        location_for_geocode == "Rhein-Sieg-Kreis " &
          state_clean == "NW" ~ "Rheinbach",
        # Roden
        location_for_geocode == "Roden " &
          state_clean == "BY" ~ "Roden, Unterfranken",
        location_for_geocode == "Roden-Ansbach" &
          state_clean == "BY" ~ "Roden, Unterfranken",
        # Ronneburg
        location_for_geocode == "Ronneburg" &
          state_clean == "TH" ~ "Ronneburg, Thüringen",
        location_for_geocode == "Ronneburg " &
          state_clean == "TH" ~ "Ronneburg, Thüringen",
        # Saarland
        location_for_geocode == "Saarland" &
          state_clean == "SL" ~ NA,
        # Schellenberg (Leubsdorf)
        location_for_geocode == "Schellenberg (Leubsdorf)" &
          state_clean == "SN" ~ "Leubsdorf, Sachsen",
        # Schmölln
        location_for_geocode == "Schmölln" &
          state_clean == "TH" ~ "Schmölln, Thüringen",
        # Schmücke
        location_for_geocode == "Schmücke " &
          state_clean == "TH" ~ "Suhl",
        # Staupitz (Torgau)
        location_for_geocode == "Staupitz (Torgau)" &
          state_clean == "SN" ~ "Torgau",
        # Steinheim
        location_for_geocode == "Steinheim " &
          state_clean == "NW" ~ "Steinheim, Westfalen",
        # Süd-Brandenburg
        location_for_geocode == "Süd-Brandenburg" &
          state_clean == "BB" ~ NA,
        # Wallhausen
        location_for_geocode == "Wallhausen " &
          state_clean == "RP" ~ "Wallhausen, Kreis Bad Kreuznach",
        # Weißenbach
        location_for_geocode == "Weißenbach " &
          state_clean == "BW" ~ "Amtzell",
        location_for_geocode == "Weißenbach " &
          state_clean == "BY" ~ "Wirsberg",
        # Westsachsen
        location_for_geocode == "Westsachsen" &
          state_clean == "SN" ~ NA,
        # Wittenberg
        location_for_geocode == "Wittenberg" &
          state_clean == "ST" ~ "Lutherstadt Wittenberg",
        # unbekannt
        location_for_geocode == "unbekannt " ~ NA,
        location_for_geocode == "unbekannt, Raum Ostsachsen" ~ NA,
        # Raum Erlbach
        location_for_geocode == "Raum Erlbach " &
          state_clean == "SN" ~ "Erlbach (Markneukirchen)",
        # Elbe
        location_for_geocode == "Elbe" ~ "Elbe (Niedersachsen)",
        # Rheinland
        location_for_geocode == "Rheinland" ~ NA,
        # Ruhrgebiet
        location_for_geocode == "Ruhrgebiet" ~ NA,
        # Add more ambiguous cases as discovered
        TRUE ~ location_for_geocode
      )
    )
}

load_geocoded_music_events <- function() {
  geocoded_music_events <-
    readr::read_delim(
      here::here(
        "data",
        "output",
        "cleaned_far_right_music_events_1770135583034.csv"
      ),
      delim = ";"
    ) |>
    tidyr::drop_na(location_for_geocode) |>
    dplyr::filter(
      location_for_geocode %not_in%
        c(
          "Großraum Leipzig",
          "Raum Allgäu",
          "Raum Erzgebirge",
          "Raum Harz",
          "Raum Havelland",
          "Raum Hohenlohe",
          "Raum Kraichgau",
          "Raum Mittelsachsen",
          "Raum Niederrhein",
          "Raum Nord-Brandenburg",
          "Raum Nordbaden",
          "Raum Oberfranken",
          "Raum Ost-Würt-\rtemberg",
          "Raum Pfalz",
          "Raum Schwarzwald",
          "Raum Schwarzwald ",
          "Raum Spreewald",
          "Raum Uckermark ",
          "Raum Vogtland",
          "Raum Württemberg",
          "Raum westliche Altmark"
        )
    )
}

standardize_org_names <- function(org_string) {
  if_else(
    is.na(org_string) | str_detect(str_to_lower(org_string), "^unbekannt$"),
    NA_character_,
    org_string |>
      str_squish() |>
      str_replace_all("--+", "-") |>
      str_replace_all("„", "") |>
      str_replace_all("“", "")
  )
}

handle_music_event_duplicates <- function(cleaned_far_right_music_events) {
  standardized <- cleaned_far_right_music_events |>
    dplyr::mutate(
      Auftretende = standardize_org_names(Auftretende),
      Organisator = standardize_org_names(Organisator)
    )

  # Helper mit Deduplizierung
  combine_with_priority <- function(x) {
    known_values <- x[!is.na(x) & !str_detect(str_to_lower(x), "^unbekannt$")]

    if (length(known_values) == 0) {
      return(NA_character_)
    }

    # Teile bereits kombinierte Werte auf
    all_values <- unlist(str_split(known_values, ";\\s*"))
    all_values <- str_trim(all_values)

    # Entferne Duplikate (case-insensitive)
    unique_values <- all_values[!duplicated(str_to_lower(all_values))]

    paste(unique_values, collapse = ", ")
  }

  combine_event_types <- function(x) {
    unique_types <- unique(x[!is.na(x)])

    if (length(unique_types) == 0) {
      return(NA_character_)
    }

    if ("Konzert" %in% unique_types) {
      return("Konzert")
    }

    return(unique_types[1])
  }

  duplicates <- standardized |>
    dplyr::group_by(location_for_geocode, date_clean) |>
    dplyr::filter(n() > 1) |>
    dplyr::ungroup()

  resolved_duplicates <- duplicates |>
    dplyr::group_by(location_for_geocode, date_clean) |>
    dplyr::summarize(
      Auftretende = combine_with_priority(Auftretende),
      Organisator = combine_with_priority(Organisator),
      Art = combine_event_types(Art),

      n_sources = n(),
      sources = paste(unique(na.omit(Quelle)), collapse = ", "),

      date_original = first(Datum),
      location_original = first(na.omit(Ort)),
      state_original = first(na.omit(Land)),
      date_clean = first(date_clean),

      .groups = "drop"
    )

  non_duplicates <- standardized |>
    dplyr::group_by(location_for_geocode, date_clean) |>
    dplyr::filter(n() == 1) |>
    dplyr::ungroup() |>
    dplyr::mutate(
      n_sources = 1,
      sources = Quelle
    ) |>
    # Select only the columns that match resolved_duplicates
    dplyr::select(
      location_for_geocode,
      date_clean,
      Auftretende,
      Organisator,
      Art,
      n_sources,
      sources,
      date_original = Datum,
      location_original = Ort,
      state_original = Land
    )

  deduplicated_music_events <-
    bind_rows(resolved_duplicates, non_duplicates) |>
    dplyr::arrange(date_clean, date_clean, location_for_geocode) |>
    dplyr::mutate(
      year = as.numeric(str_sub(date_clean, -4)),
      month = stringr::str_sub(date_clean, -7, -6),
      month = if_else(date_clean == "13.122014", "12", month),
      month = if_else(date_clean == "05.122015", "12", month),
      month = as.numeric(month),
      date_clean = if_else(nchar(date_clean) <= 7, NA, date_clean),
      date_precision = case_when(
        !is.na(date_clean) ~ "exact", # Full date
        !is.na(year) & !is.na(month) ~ "month",
        !is.na(year) ~ "year_only",
        TRUE ~ "missing"
      ),
      date_clean = as.Date(date_clean, "%d.%m.%Y")
    )
}

assign_music_events <- function(
  deduplicated_music_events,
  geocoded_music_events,
  map_counties
) {
  music_events_sf <-
    geocoded_music_events |>
    dplyr::filter(!is.na(gc_xwert), !is.na(gc_ywert)) |>
    sf::st_as_sf(
      coords = c("gc_xwert", "gc_ywert"),
      crs = 4326,
      remove = FALSE
    )

  music_events_joined <- sf::st_join(
    music_events_sf,
    map_counties |> dplyr::select(AGS, GEN),
    join = st_intersects
  ) |>
    sf::st_drop_geometry()

  final_music_events <-
    deduplicated_music_events |>
    dplyr::left_join(
      music_events_joined,
      by = "location_for_geocode"
    ) |>
    dplyr::distinct() |>
    dplyr::arrange(date_clean, location_for_geocode) |>
    dplyr::mutate(event_id = paste0("music_", sprintf("%05d", row_number()))) |>
    dplyr::mutate(
      has_date = !is.na(date),
      # Convert state names to abbreviations
      state_clean = case_match(
        gc_bundesland,
        "Baden-Württemberg" ~ "BW",
        "Bayern" ~ "BY",
        "Berlin" ~ "BE",
        "Brandenburg" ~ "BB",
        "Bremen" ~ "HB",
        "Hamburg" ~ "HH",
        "Hessen" ~ "HE",
        "Mecklenburg-Vorpommern" ~ "MV",
        "Niedersachsen" ~ "NI",
        "Nordrhein-Westfalen" ~ "NW",
        "Rheinland-Pfalz" ~ "RP",
        "Saarland" ~ "SL",
        "Freistaat Sachsen" ~ "SN",
        "Sachsen" ~ "SN",
        "Sachsen-Anhalt" ~ "ST",
        "Schleswig-Holstein" ~ "SH",
        "Thüringen" ~ "TH"
      ),
      # Now comparison makes sense
      state_was_cleaned = if_else(
        state_original != state_clean,
        TRUE,
        FALSE
      ),
      event_type = if_else(Art == "Konzert", "concert", "other music event"),
      has_coordinates = !is.na(gc_xwert) & !is.na(gc_ywert),
      location_was_corrected = location_original != gc_ort,
      date_was_adjusted = format(date_clean, "%d.%m.%Y") != date_original
    ) |>
    # Structure protest event dataset
    dplyr::select(
      # Identifiers
      event_id,
      event_type,

      # Temporal
      date = date_clean,
      year,
      month,
      date_precision,
      date_was_adjusted,

      # Location (original)
      location_original,
      state_original,

      # Location (cleaned/corrected)
      location_clean = gc_ort,
      state_clean,
      state_was_cleaned,

      # Geocoding
      longitude = gc_xwert,
      latitude = gc_ywert,

      # County assignment
      county_code = AGS,
      county_name = GEN,

      # Original variables
      organizer = Organisator,
      musicians = Auftretende,

      # Data sources
      n_sources,
      sources,

      # Quality flags
      has_coordinates,
      location_was_corrected
    ) |>
    dplyr::mutate(
      sources = stringr::str_remove_all(sources, "BT-")
    )
}

aggregate_music_events_by_county_year <- function(
  final_music_events,
  map_counties
) {
  aggregated_music_events_by_county_year <-
    final_music_events |>
    # Exclude problematic data
    dplyr::filter(date_precision != "missing") |>
    dplyr::filter(!is.na(county_code)) |>

    # Aggregate by county-year
    dplyr::group_by(county_code, year) |>
    dplyr::summarize(
      # Basic counts
      n_concerts = sum(event_type == "concert", na.rm = TRUE),
      n_other_music_events = sum(
        event_type == "other music event",
        na.rm = TRUE
      ),
      n_music_events_total = n(),

      # Date precision
      n_exact_date = sum(date_precision == "exact", na.rm = TRUE),
      n_month_only = sum(date_precision == "month", na.rm = TRUE),
      n_year_only = sum(date_precision == "year_only", na.rm = TRUE),
      pct_exact_date = mean(date_precision == "exact", na.rm = TRUE) * 100,

      # Data quality
      pct_location_corrected = mean(location_was_corrected, na.rm = TRUE) * 100,
      pct_state_corrected = mean(state_was_cleaned, na.rm = TRUE) * 100,
      pct_with_coordinates = mean(has_coordinates, na.rm = TRUE) * 100,
      n_data_sources = n_distinct(sources),

      .groups = "drop"
    ) |>

    # Add county metadata
    left_join(
      map_counties |>
        sf::st_drop_geometry() |>
        dplyr::select(county_code = AGS, county_name = GEN, state = SN_L),
      by = "county_code"
    ) |>

    # Reorder columns logically
    select(
      # Geographic identifiers
      county_code,
      county_name,
      state,
      year,

      # Event counts
      n_music_events_total,
      n_concerts,
      n_other_music_events,

      # Date precision
      n_exact_date,
      n_month_only,
      n_year_only,
      pct_exact_date,

      # Data quality
      pct_location_corrected,
      pct_state_corrected,
      pct_with_coordinates,
      n_data_sources
    )
}
