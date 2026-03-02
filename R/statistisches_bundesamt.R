load_population <- function() {
  population <-
    read_delim(
      here::here(
        "data",
        "raw",
        "statistisches_bundesamt",
        "12411-0015_de_flat.csv"
      ),
      delim = ";"
    )
}
