load_protests2023_2024 <- function() {
  # 2024 ----
  # Q4
  # https://dserver.bundestag.de/btd/20/146/2014656.pdf
  rechtsextreme_aufmaersche_2024_Q4 <- readxl::read_excel(
    here::here(
      "data",
      "raw",
      "rechtsextreme_aufmaersche",
      "rechtsextreme_aufmaersche_2024_Q4.xlsx"
    ),
    skip = 122
  ) |>
    dplyr::slice(
      1:5,
      9:15,
      17:23,
      25:27
    ) |>
    dplyr::mutate(
      source = "Drucksache 20/14656"
    )

  # Q3
  # https://dserver.bundestag.de/btd/20/135/2013555.pdf
  rechtsextreme_aufmaersche_2024_Q3 <- readxl::read_excel(
    here::here(
      "data",
      "raw",
      "rechtsextreme_aufmaersche",
      "rechtsextreme_aufmaersche_2024_Q3.xlsx"
    ),
    skip = 119
  ) |>
    dplyr::slice(
      1:61
    ) |>
    tidyr::drop_na(Datum) |>
    dplyr::mutate(
      source = "Drucksache 20/13555"
    )

  # Q2
  # https://dserver.bundestag.de/btd/20/124/2012492.pdf
  rechtsextreme_aufmaersche_2024_Q2 <- readxl::read_excel(
    here::here(
      "data",
      "raw",
      "rechtsextreme_aufmaersche",
      "rechtsextreme_aufmaersche_2024_Q2.xlsx"
    ),
    skip = 122
  ) |>
    dplyr::slice(
      1:5,
      8:14,
      17:22,
      25:30,
      33:39,
      42:48,
      51:57,
      60:65,
      68:73,
      76:81,
      84:90,
      93:99,
      102:108,
      111:117,
      120:125,
      128:132
    ) |>
    dplyr::mutate(
      source = "Drucksache 20/12492"
    )

  # Q1
  # https://dserver.bundestag.de/btd/20/113/2011334.pdf
  rechtsextreme_aufmaersche_2024_Q1 <- readxl::read_excel(
    here::here(
      "data",
      "raw",
      "rechtsextreme_aufmaersche",
      "rechtsextreme_aufmaersche_2024_Q1.xlsx"
    ),
    skip = 66
  ) |>
    dplyr::slice(1:12) |>
    dplyr::mutate(
      source = "Drucksache 20/11334"
    )

  # 2023 ----
  # Q4
  rechtsextreme_aufmaersche_2023_Q4 <- data.frame(
    Datum = as.Date(c(
      "2023-10-02", "2023-10-02", "2023-10-03", "2023-10-03", "2023-10-04",
      "2023-10-06", "2023-10-09", "2023-10-09", "2023-10-11", "2023-10-14",
      "2023-10-14", "2023-10-15", "2023-10-16", "2023-10-18", "2023-10-18",
      "2023-10-21", "2023-10-21", "2023-10-21", "2023-10-21", "2023-10-21",
      "2023-10-22", "2023-10-22", "2023-10-22", "2023-10-23", "2023-10-23",
      "2023-10-23", "2023-10-25", "2023-10-25", "2023-10-26", "2023-10-28",
      "2023-10-28", "2023-10-30", "2023-11-01", "2023-11-03", "2023-11-06",
      "2023-11-13", "2023-11-13", "2023-11-15", "2023-11-15", "2023-11-17",
      "2023-11-17", "2023-11-18", "2023-11-19", "2023-11-20", "2023-11-20",
      "2023-11-22", "2023-11-23", "2023-11-25", "2023-11-25", "2023-11-27",
      "2023-11-27", "2023-11-27", "2023-11-29", "2023-12-01", "2023-12-04",
      "2023-12-04", "2023-12-04", "2023-12-04", "2023-12-06", "2023-12-07",
      "2023-12-07", "2023-12-09", "2023-12-11", "2023-12-13", "2023-12-14",
      "2023-12-17", "2023-12-18", "2023-12-18", "2023-12-18", "2023-12-20",
      "2023-12-21"
    )),
    Land = c(
      "SN", "SN", "SN", "BB", "SN",
      "SN", "SN", "SN", "SN", "SN",
      "SN", "SN", "SN", "SN", "SN",
      "SN", "SN", "SH", "NW", "RP",
      "SN", "SN", "SN", "SN", "SN",
      "SN", "SN", "SN", "SN", "SN",
      "TH", "SN", "SN", "SN", "SN",
      "SN", "SN", "SN", "SN", "SN",
      "SN", "TH", "TH", "SN", "SN",
      "SN", "SN", "SN", "SN", "SN",
      "SN", "SN", "SN", "SN", "SN",
      "SN", "SN", "BW", "SN", "SN",
      "SN", "TH", "SN", "SN", "SN",
      "SN", "SN", "SN", "SN", "SN",
      "SN"
    ),
    Ort = c(
      "Crimmitschau", "Bautzen", "Hermsdorf/Erzgeb.", "Cottbus", "Dresden",
      "Grünhain-Beierfeld", "Crimmitschau", "Freiberg", "Dresden", "Schmilka",
      "Meißen", "Pirna", "Crimmitschau", "Dresden", "Dresden",
      "Glauchau", "Döbeln", "Neumünster", "Düsseldorf", "Bingen am Rhein",
      "Dresden", "Leipzig", "Leipzig-Paunsdorf", "Freiberg", "Crimmitschau",
      "Pirna", "Freiberg", "Dresden", "Chemnitz", "Dresden",
      "Erfurt", "Dresden", "Dresden", "Grünhain-Beierfeld", "Dresden",
      "Crimmitschau", "Bad Schandau", "Dresden", "Meißen", "Grünhain-Beierfeld",
      "Pirna", "Schleusingen", "Eisenach/Hötzelsroda", "Oschatz", "Crimmitschau",
      "Dresden", "Meißen", "Crimmitschau", "Annaberg-Buchholz", "Eilenburg",
      "Pirna", "Crimmitschau", "Dresden", "Grünhain-Beierfeld", "Crimmitschau",
      "Freiberg", "Adorf", "Heilbronn", "Dresden", "Freital",
      "Werdau", "Gera", "Crimmitschau", "Dresden", "Dresden",
      "Auerbach/Vogtl.", "Dresden", "Crimmitschau", "Dresden", "Dresden",
      "Chemnitz"
    ),
    Veranstalter = c(
      "Freie Sachsen", "Freie Sachsen", "Freie Sachsen", "Zukunft Heimat", "Freie Sachsen",
      "Freie Sachsen", "Freie Sachsen", "Freie Sachsen", "Freie Sachsen", "Freie Sachsen",
      "Alternative für Deutschland (AfD; Verdachtsfall)", "AfD (Verdachtsfall)", "AfD (Verdachtsfall)", "Freie Sachsen", "Freie Sachsen",
      "Freie Sachsen", "Freie Sachsen", "Die Heimat", "AfD (Verdachtsfall)", "Die Rechte",
      "Freie Sachsen", "Der Dritte Weg", "AfD (Verdachtsfall)", "Freie Sachsen", "Freie Sachsen",
      "AfD (Verdachtsfall)", "Freie Sachsen", "Freie Sachsen", "Freie Sachsen", "Freie Sachsen",
      "AfD (Verdachtsfall)", "Freie Sachsen", "Freie Sachsen", "Freie Sachsen", "PEGIDA Förderverein e.V.",
      "Freie Sachsen", "Freie Sachsen", "Freie Sachsen", "Freie Sachsen", "Freie Sachsen",
      "AfD (Verdachtsfall)", "Einzelperson", "Einzelperson", "Freie Sachsen", "Freie Sachsen",
      "Freie Sachsen", "Freie Sachsen", "Freie Sachsen", "Freie Sachsen", "Freie Sachsen",
      "Freie Sachsen", "Freie Sachsen", "Freie Sachsen", "Freie Sachsen", "Freie Sachsen",
      "Freie Sachsen", "Freie Sachsen", "Freundeskreis Ein Herz für Deutschland, Pforzheim e.V. (FHD)", "Freie Sachsen", "Freie Sachsen",
      "Freie Sachsen", "Einzelperson", "Freie Sachsen", "Freie Sachsen", "Freie Sachsen",
      "Freie Sachsen", "Freie Sachsen", "Freie Sachsen", "PEGIDA Förderverein e.V.", "Freie Sachsen",
      "Freie Sachsen"
    ),
    Zuordnung = c(
      "Partei", "Partei", "Partei", "Rechtsextremismus", "Partei",
      "Partei", "Partei", "Partei", "Partei", "Partei",
      "Partei", "Partei", "Partei", "Partei", "Partei",
      "Partei", "Partei", "Partei", "Partei", "Partei",
      "Partei", "Partei", "Partei", "Partei", "Partei",
      "Partei", "Partei", "Partei", "Partei", "Partei",
      "Partei", "Partei", "Partei", "Partei", "Rechtsextremismus",
      "Partei", "Partei", "Partei", "Partei", "Partei",
      "Partei", "Neonazismus", "Neonazismus", "Partei", "Partei",
      "Partei", "Partei", "Partei", "Partei", "Partei",
      "Partei", "Partei", "Partei", "Partei", "Partei",
      "Partei", "Partei", "Neonazismus", "Partei", "Partei",
      "Partei", "Neonazismus", "Partei", "Partei", "Partei",
      "Partei", "Partei", "Partei", "Rechtsextremismus", "Partei",
      "Partei"
    ),
    Motto = c(
      "Frieden - Freiheit - Selbstbestimmung",
      "Freie Sachsen unterstützen den Montagsprotest in Bautzen",
      "NEIN zum Heim - JA zur Heimat!",
      "Grenzen ziehen! Remigration!",
      "NEIN zum Heim - JA zur Heimat!",
      "Asylflut stoppen!",
      "Frieden - Freiheit - Selbstbestimmung",
      "Freie Sachsen unterstützen den Montagsprotest in Freiberg",
      "NEIN zum Heim - JA zur Heimat!",
      "Es reicht, wir machen die Grenzen dicht! Wir fordern sofortige Grenzkontrollen!",
      "Demonstration gegen Masseneinwanderung",
      "Massenmigration-gegen den großen Austausch",
      "Frieden - Freiheit - Selbstbestimmung",
      "NEIN zum Heim - JA zur Heimat!",
      "NEIN zum Heim - JA zur Heimat!",
      "Für Frieden, Freiheit und Souveränität!",
      "Freie Sachsen klären auf",
      "Stoppt die Gewalt - Kriminelle Ausländer raus!",
      "Protestveranstaltung gegen geplante ZUE Schwannstraße",
      "Multikulti tötet!",
      "Abriss statt Asylheim. Nein zum Heim - JA zur Heimat!",
      "ohne",
      "Asylchaos in Leipzig, Aufnahmestopp jetzt!",
      "Freie Sachsen unterstützen den Montagsprotest in Freiberg",
      "Frieden - Freiheit - Selbstbestimmung",
      "Abschieben und Grenzen schließen",
      "Demokratie verteidigen!",
      "NEIN zum Heim - JA zur Heimat!",
      "Freiheit für Dr. [...]!",
      "Spontanversammlung im Zusammenhang mit der Besetzung einer geplanten Flüchtlingsunterkunft in Dresden",
      "Der Osten steht zusammen!",
      "Gemeinsamer Dresdner Montagsprotest",
      "NEIN zum Heim - JA zur Heimat!",
      "Asylflut stoppen!",
      "n.b.",
      "Frieden - Freiheit - Selbstbestimmung",
      "Keine Ruhe dem Altparteienkartell",
      "NEIN zum Heim - JA zur Heimat!",
      "Junge Flüchtlinge ins Altenpflegeheim? Nicht mit uns!",
      "Asylflut stoppen!",
      "Lochners Zielspurt zur OB-Wahl",
      "Heldengedenken 2023",
      "Heldengedenken",
      "Für mehr Kinderschutz",
      "Frieden - Freiheit - Selbstbestimmung",
      "NEIN zum Heim - JA zur Heimat!",
      "Den großen Austausch stoppen! Keine Flüchtlinge ins Altenheim!",
      "Frieden - Freiheit - Souveränität",
      "Behörden-Willkür und staatliche Gängelung beenden! Die Lichterfahrt durchs Erzgebirge lässt sich nicht verbieten!",
      "Freie Sachsen unterstützen den Montagsprotest, nein zum Heim",
      "Kreistag - Wir kommen! Keine Ruhe den Entscheidungsträgern!",
      "Frieden - Freiheit - Selbstbestimmung",
      "NEIN zum Heim - JA zur Heimat!",
      "Asylflut stoppen!",
      "Frieden - Freiheit - Selbstbestimmung",
      "Freie Sachsen unterstützen den Montagsprotest in Freiberg. [...] sorgt für Zusammenhalt!",
      "Kundgebung mit Infostand",
      "Fackelmahnwache zum Gedenken an die Bombardierung von Heilbronn",
      "NEIN zum Heim - JA zur Heimat!",
      "Zukunft der Kinder und Jugendlichen in Freital, Mobile Jugendarbeit statt Polizei",
      "Aufklärung zu den Freien Sachsen",
      "Gera sagt Nein zum Heim",
      "Frieden - Freiheit - Selbstbestimmung",
      "NEIN zum Heim - JA zur Heimat!",
      "Dresden sagt Nein zum Heim, Ja zur Heimat!",
      "FREIE SACHSEN für Frieden, Freiheit und Souveränität",
      "Freie Sachsen unterstützen PEGIDA und den Dresdner Montagsprotest - mit [...] in die neue Zeit",
      "Frieden - Freiheit - Selbstbestimmung",
      "n.b.",
      "NEIN zum Heim - JA zur Heimat!",
      "Freiheit für Dr. [...] - Weihnachtssingen mit [...]!"
    ),
    Teiln_ca = c(
      NA, NA, 255, 500, 125,
      180, NA, 43, 170, 450,
      200, 120, NA, 145, 145,
      110, 32, 60, 100, NA,
      370, NA, 120, 34, NA,
      NA, 26, 163, 91, 50,
      1000, 300, 152, 188, NA,
      NA, 220, 85, 106, 135,
      120, 95, 42, NA, NA,
      450, 92, 45, 20, NA,
      132, NA, 120, 75, NA,
      20, NA, 30, 150, 20,
      NA, 1250, NA, 170, 40,
      NA, 20, NA, NA, 140,
      55
    ),
    stringsAsFactors = FALSE
  ) |>
    dplyr::mutate(
      source = "BT-Drucksache 20/10512"
    ) |>
    dplyr::mutate(
      Datum = as.character(format(Datum, "%d.%m.%Y"))
    )

  # Q3
  # https://dserver.bundestag.de/btd/20/091/2009182.pdf
  rechtsextreme_aufmaersche_2023_Q3 <- readxl::read_excel(
    here::here(
      "data",
      "raw",
      "rechtsextreme_aufmaersche",
      "rechtsextreme_aufmaersche_2023_Q3.xlsx"
    ),
    skip = 67
  ) |>
    dplyr::slice(1:11) |>
    dplyr::mutate(
      source = "Drucksache 20/09182"
    )

  korrektur_2023_Q3 <- data.frame(
    Datum = as.Date(c(
      "2023-07-03", "2023-07-03", "2023-07-03", "2023-07-05", "2023-07-05",
      "2023-07-06", "2023-07-07", "2023-07-07", "2023-07-10", "2023-07-10",
      "2023-07-10", "2023-07-12", "2023-07-13", "2023-07-14", "2023-07-14",
      "2023-07-17", "2023-07-17", "2023-07-19", "2023-07-21", "2023-07-24",
      "2023-07-24", "2023-07-24", "2023-07-26", "2023-07-31", "2023-07-31",
      "2023-07-31", "2023-08-02", "2023-08-03", "2023-08-04", "2023-08-04",
      "2023-08-07", "2023-08-09", "2023-08-14", "2023-08-14", "2023-08-14",
      "2023-08-16", "2023-08-21", "2023-08-21", "2023-08-22", "2023-08-23",
      "2023-08-25", "2023-08-25", "2023-08-28", "2023-08-28", "2023-08-28",
      "2023-08-30", "2023-08-31", "2023-09-04", "2023-09-04", "2023-09-04",
      "2023-09-06", "2023-09-07", "2023-09-08", "2023-09-10", "2023-09-11",
      "2023-09-11", "2023-09-12", "2023-09-13", "2023-09-14", "2023-09-15",
      "2023-09-18", "2023-09-19", "2023-09-20", "2023-09-20", "2023-09-22",
      "2023-09-25", "2023-09-25", "2023-09-25", "2023-09-27", "2023-09-27",
      "2023-09-30"
    )),
    Land = rep("SN", 71),
    Ort = c(
      "Chemnitz", "Freiberg", "Crimmitschau", "Annaberg-Buchholz", "Dresden",
      "Chemnitz", "Dresden", "Grünhain-Beierfeld", "Crimmitschau", "Bautzen",
      "Chemnitz", "Dresden", "Frankenberg", "Chemnitz", "Penig",
      "Chemnitz", "Crimmitschau", "Dresden", "Grünhain-Beierfeld", "Crimmitschau",
      "Chemnitz", "Roßwein", "Dresden", "Crimmitschau", "Radeberg",
      "Chemnitz", "Dresden", "Chemnitz", "Grünhain-Beierfeld", "Pirna",
      "Crimmitschau", "Dresden", "Sebnitz", "Crimmitschau", "Chemnitz",
      "Dresden", "Chemnitz", "Crimmitschau", "Zwenkau", "Pirna",
      "Grünhain-Beierfeld", "Dresden", "Crimmitschau", "Bautzen", "Chemnitz",
      "Dresden", "Frankenberg", "Chemnitz", "Dresden", "Crimmitschau",
      "Dresden", "Mittweida", "Grünhain-Beierfeld", "Dresden", "Crimmitschau",
      "Freiberg", "Riesa", "Dresden", "Chemnitz", "Dresden",
      "Crimmitschau", "Hermsdorf", "Dresden", "Glauchau", "Grünhain-Beierfeld",
      "Bad Gottleuba-Berggießhübel", "Eilenburg", "Crimmitschau", "Dresden", "Glauchau",
      "Crimmitschau"
    ),
    Veranstalter = rep("Freie Sachsen", 71),
    Zuordnung = rep("Partei", 71),
    Motto = c(
      "Freie Sachsen unterstützen den Montagsprotest in Chemnitz!",
      "Freie Sachsen unterstützen den Montagsprotest in Freiberg",
      "Frieden, Freiheit, Selbstbestimmung",
      "Keine weiteren Asyl-Heime im Erzgebirge!",
      "Nein zum Heim – Ja zur Heimat! – Zentraler Asylprotest Dresden",
      "Freiheit für Dr. [...]",
      "Nein zum Heim – ja zur Heimat! – Brennpunktdemo",
      "Asylflut stoppen!",
      "Frieden – Freiheit – Selbstbestimmung",
      "Freie Sachsen unterstützen den Montagsprotest in Bautzen!",
      "Freie Sachsen unterstützen den Montagsprotest in Chemnitz",
      "Nein zum Heim – Ja zur Heimat!",
      "Keine Asylbewerber in Frankenberg",
      "Grüne an die Ostfront",
      "Habeck und Co – nein, danke!",
      "Freie Sachsen unterstützen den Montagsprotest!",
      "Frieden – Freiheit – Selbstbestimmung",
      "Nein zum Heim – Ja zur Heimat!",
      "Asylflut stoppen!",
      "Frieden – Freiheit – Selbstbestimmung",
      "Freie Sachsen unterstützen den Montagsprotest in Chemnitz!",
      "Freie Sachsen unterstützen den Protest",
      "Nein zum Heim – Ja zur Heimat!",
      "Asylflut Crimmitschau",
      "Freie Sachsen unterstützen den Montagsprotest in Radeberg",
      "Freie Sachsen unterstützen den Montagsprotest in Chemnitz",
      "Nein zum Heim – Ja zur Heimat",
      "Freiheit für Dr. [...]",
      "Asylflut stoppen!",
      "Brennpunkt Protest – Unsere Heimat bekommt ihr nicht!",
      "Asylflut Crimmitschau",
      "Nein zum Heim – Ja zur Heimat",
      "Brennpunkt Sebnitz – eine ganze Stadt schaut nicht mehr weg!",
      "Frieden – Freiheit – Selbstbestimmung",
      "Freie Sachsen unterstützen den Montagsprotest in Chemnitz!",
      "Nein zum Heim – Ja zur Heimat!",
      "Freie Sachsen unterstützen den Montagsprotest in Chemnitz!",
      "Frieden – Freiheit – Selbstbestimmung",
      "Nicht willkommen. Gegen den Besuch des Ministerpräsidenten Michael Kretschmer",
      "Grillen mit Michael Kretschmer",
      "Asylflut stoppen!",
      "KEIN Moschee Neubau in Dresden – Zurück mit euch ins Morgenland!",
      "Frieden – Freiheit – Selbstbestimmung",
      "Freie Sachsen unterstützen den Montagsprotest in Bautzen!",
      "Freie Sachsen unterstützen den Montagsprotest in Chemnitz!",
      "Nein zum Heim – Ja zur Heimat!",
      "Freie Sachsen unterstützen Frankenberg",
      "Freie Sachsen unterstützen den Montagsprotest in Chemnitz",
      "Wer schweigt stimmt zu – Zeit für Bürgerverantwortung!",
      "Asylflut Crimmitschau",
      "Nein zum Heim – Ja zur Heimat!",
      "Solidaritätsaktion für die Betreiberin von russischem Restaurant in Mittweida – es spricht Michael Brück höchstpersönlich!",
      "Asylflut stoppen!",
      "Nein zum Heim – Ja zur Heimat!",
      "Asylflut Crimmitschau",
      "Freie Sachsen unterstützen den Montagsprotest in Freiberg",
      "Altparteien abwracken und Sachsen retten!",
      "Nein zum Heim – Ja zur Heimat!",
      "Freiheit für Dr. [...]",
      "Brennpunktprotest – NoGO Areas zurückerobern!",
      "Frieden – Freiheit – Selbstbestimmung",
      "Freie Sachsen unterstützen den Protest in Hermsdorf – Wir haben Fragen und wollen Antworten!",
      "Nein zum Heim, Ja zur Heimat",
      "Kein Asylheim in der Sachsenlandhalle – der Kreistag muss die Interessen der Bürger vertreten!",
      "Wir sagen lautstark NEIN!!! Asylflut stoppen!",
      "Nein zum Heim – Ja zur Heimat!",
      "Wir unterstützen den Protest!",
      "Frieden – Freiheit – Selbstbestimmung",
      "Nein zum Heim – Ja zur Heimat!",
      "Kein Asylheim in der Sachsenlandhalle!",
      "Frieden – Freiheit – Selbstbestimmung"
    ),
    Teiln_ca = c(
      10, 40, 900, 140, 190,
      107, 120, 420, 80, NA,
      10, 130, 85, 400, 43,
      9, NA, 120, 405, NA,
      8, 3, 145, 60, NA,
      10, 100, 138, 250, 132,
      40, 150, 550, NA, 5,
      125, 10, NA, 80, 200,
      NA, 180, NA, NA, 10,
      130, 600, 10, 398, NA,
      165, 38, 256, 220, NA,
      10, 74, 150, 80, 65,
      NA, 160, NA, 700, 260,
      3000, NA, NA, NA, 220,
      180
    ),
    stringsAsFactors = FALSE
  ) |>
    dplyr::mutate(
      source = "Drucksache 20/9662"
    ) |>
    dplyr::mutate(
      Datum = as.character(format(Datum, "%d.%m.%Y"))
    )

  nachmeldung_2023_Q3 <-
    tibble(
      Datum = c("05.09.2023", "20.09.2023"),
      Land = c("BB", "BB"),
      Ort = c("Zossen", "Ludwigsfelde"),
      Veranstalter = c("„AfD“ (Verdachtsfall)", "„AfD“ (Verdachtsfall)"),
      Zuordnung = c("Partei", "Partei"),
      Motto = c("Der Kanal ist voll - Aufnahmestopp jetzt!", "Der Kanal ist voll - Aufnahmestopp jetzt!"),
      `Teiln. (ca.)` = c(NA, NA),
      source = "BT-Drucksache 20/10512"
    )

  # Q2
  # https://dserver.bundestag.de/btd/20/079/2007991.pdf
  rechtsextreme_aufmaersche_2023_Q2 <- readxl::read_excel(
    here::here(
      "data",
      "raw",
      "rechtsextreme_aufmaersche",
      "rechtsextreme_aufmaersche_2023_Q2.xlsx"
    ),
    skip = 67
  ) |>
    dplyr::slice(1:56) |>
    tidyr::drop_na(Datum) |>
    dplyr::filter(Datum %not_in% "Datum") |>
    dplyr::mutate(
      source = "Drucksache 20/07991"
    )

  # Q1
  # https://dserver.bundestag.de/btd/20/067/2006789.pdf
  rechtsextreme_aufmaersche_2023_Q1 <- readxl::read_excel(
    here::here(
      "data",
      "raw",
      "rechtsextreme_aufmaersche",
      "rechtsextreme_aufmaersche_2023_Q1.xlsx"
    ),
    skip = 67
  ) |>
    dplyr::slice(
      1:21,
      24:42,
      48:65,
      111:112
    ) |>
    dplyr::mutate(
      source = "Drucksache 20/06789"
    )

  rename_columns <- function(data_frames, new_column_names) {
    # Check if the number of columns in each data frame matches the length of new_column_names
    for (df in data_frames) {
      if (ncol(df) != length(new_column_names)) {
        stop("The number of columns in the data frame does not match the length of new_column_names.")
      }
    }

    # Rename columns for each data frame
    renamed_data_frames <- lapply(data_frames, function(df) {
      colnames(df) <- new_column_names
      return(df)
    })

    return(renamed_data_frames)
  }

  new_column_names <- c(
    "date", "state", "location", "organizer",
    "classification", "motto", "participants", "source"
  )

  protests2023_2024 <- list(
    rechtsextreme_aufmaersche_2023_Q1,
    rechtsextreme_aufmaersche_2023_Q2,
    rechtsextreme_aufmaersche_2023_Q3,
    korrektur_2023_Q3,
    nachmeldung_2023_Q3,
    rechtsextreme_aufmaersche_2023_Q4,
    rechtsextreme_aufmaersche_2024_Q1,
    rechtsextreme_aufmaersche_2024_Q2,
    rechtsextreme_aufmaersche_2024_Q3,
    rechtsextreme_aufmaersche_2024_Q4
  )

  protests2023_2024 <- rename_columns(
    protests2023_2024,
    new_column_names
  )

  protests2023_2024 <- lapply(protests2023_2024, function(x) {
    x$participants <- as.character(x$participants)
    return(x)
  })

  protests2023_2024 <-
    protests2023_2024 |>
    purrr::map_dfr(as_tibble) |>
    dplyr::mutate(date = as.character(date))

  return(protests2023_2024)
}
