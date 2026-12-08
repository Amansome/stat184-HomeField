# Download the 2025 NFL schedule
nfl_raw <- nflreadr::load_schedules(2025)
readr::write_csv(nfl_raw, "data/raw/nfl_schedules_2025.csv")
