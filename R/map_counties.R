# https://gdz.bkg.bund.de/index.php/default/verwaltungsgebiete-1-5-000-000-stand-31-12-vg5000-12-31.html
load_map_counties <- function() {
  map_counties <- sf::read_sf(
    here::here(
      "data",
      "raw",
      "bundesamt_fuer_kartographie_und_geodaesie",
      "vg5000_ebenen_1231",
      "VG5000_KRS.shp"
    )
  ) |> 
    sf::st_transform(4326)
}