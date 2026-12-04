# Rebuilds expanded_species.csv: one row per research-grade iNaturalist
# observation near each park in park_info.csv (made by Noelle/NPS_API.Rmd).
#
# Output columns match the original file:
#   park_info columns, bounds, findings, scientific_name, common_name,
#   taxon_name, species_guess

library(tidyverse)
library(rinat)

# ---- settings -------------------------------------------------------------
box_half_width <- 0.1   # degrees added around each park's center point
max_obs        <- 200   # observations pulled per park (iNat caps at 10000)
only_np        <- TRUE  # TRUE = only designation "National Park"

# ---- parks ----------------------------------------------------------------
park_info <- read_csv("park_info.csv", show_col_types = FALSE)

parks <- park_info |>
  filter(!is.na(latitude), !is.na(longitude)) |>
  filter(!only_np | designation == "National Park")

# rinat wants bounds as c(south lat, west lng, north lat, east lng)
parks <- parks |>
  mutate(bounds = pmap(
    list(latitude, longitude),
    \(lat, lng) c(lat - box_half_width, lng - box_half_width,
                  lat + box_half_width, lng + box_half_width)
  ))

# ---- iNaturalist pull -----------------------------------------------------
# get_inat_obs() errors when a box has no observations; return NULL instead
get_park_obs <- function(bounds, park) {
  message("Fetching ", park)
  Sys.sleep(1)  # stay under iNat's rate limit
  obs <- tryCatch(
    get_inat_obs(bounds = bounds, quality = "research", maxresults = max_obs),
    error = \(e) NULL
  )
  if (is.null(obs) || nrow(obs) == 0) return(NULL)
  obs |>
    as_tibble() |>
    transmute(scientific_name, common_name,
              taxon_name = iconic_taxon_name, species_guess)
}

parks <- parks |>
  mutate(findings_data = map2(bounds, fullName, get_park_obs))

# ---- one row per observation ----------------------------------------------
expanded_species <- parks |>
  unnest(findings_data) |>
  # bounds/findings were blank columns in the original CSV; keep them so the
  # header matches
  mutate(bounds = NA_character_, findings = NA_character_) |>
  relocate(bounds, findings, .after = designation)

write_csv(expanded_species, "expanded_species.csv")
