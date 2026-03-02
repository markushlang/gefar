load_opferberatung_rheinland <- function() {
  # https://www.opferberatung-rheinland.de/fileadmin/user_upload/pdf/OBR_Hintergrundpapier_Monitoring_2024_Langfassung.pdf
  opferberatung_rheinland <-
    tibble(
      # Rheinland
      Kleve = 1,
      Wesel = 16,
      `Duisburg, Stadt` = 13,
      `Krefeld, Stadt` = 7,
      `Viersen` = 5,
      `Mönchengladbach, Stadt` = 15,
      `Rhein-Kreis Neuss` = 4,
      `Düsseldorf, Stadt` = 37,
      Heinsberg = 7,
      `Rhein-Erft-Kreis` = 3,
      `Städteregion Aachen` = 15 + 19,
      `Düren` = 2,
      `Essen, Stadt` = 26,
      `Mühlheim an der Ruhr, Stadt` = 4,
      `Wuppertal, Stadt` = 14,
      `Mettmann` = 10,
      `Remscheid, Stadt` = 5,
       Solingen = 8,
      `Leverkusen, Stadt` = 3,
      `Oberbergischer Kreis` = 2,
      `Rhein.-Bergischer Kreis` = 3,
      `Rhein-Sieg-Kreis` = 17,
      `Bonn, Stadt` = 18,
      `Köln, Stadt` = 75,
      Euskirchen = 1,
      # Westfalen
      Steinfurt = 6,
      `Münster, Stadt` = 12,
      Coesfeld = 4,
      Borken = 2,
      Recklinghausen = 18,
      `Dortmund,Stadt` = 43,
      `Herne, Stadt` = 5,
      `Oberhausen, Stadt` = 4 + 3,
      `Gelsenkirchen, Stadt` = 8,
      `Bochum, Stadt` = 12,
      `Ennepe-Ruhr-Kreis` = 2,
       Hagen = 3,
      `Märkischer Kreis` = 9,
      Gütersloh = 3,
      `Minden-Lübbecke` = 4,
      Herford = 11,
      Lippe = 5,
      `Bielefeld, Stadt` = 7,
      Paderborn = 6,
      Soest = 4,
      `Hamm, Stadt` = 5,
      Unna = 5,
      Hochsauerlandkreis = 3,
      Olpe = 2,
      `Siegen-Wittgenstein` = 9
    ) |>
    tidyr::pivot_longer(
      Kleve:`Siegen-Wittgenstein`,
      names_to = "county",
      values_to = "incidents"
    ) |> 
    dplyr::mutate(
      year = 2024,
      organization = "Opferberatung Rheinland",
      report_title = "Jahresbilanz rechter Gewalt 2024: Ein neuer Höchststand in NRW",
      year_published = 2024,
      url = "https://www.opferberatung-rheinland.de/fileadmin/user_upload/pdf/OBR_Hintergrundpapier_Monitoring_2024_Langfassung.pdf",
      access_date = "2025-11-20"
    )
}
