load_wzb_data <- function() {
  wzb_data <- readRDS(
    here::here(
      "data",
      "raw",
      "kanol_knoessel_maaß",
      "rwe_data_2023.rds"
    )
  )

  return(wzb_data)
}