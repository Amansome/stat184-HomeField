# Owner: Ryan Loven

# Reading the CSV and saving into a table
# Run the report setup or library(tidyverse) before running this script.
prem_raw <- read_csv(
  "data/raw/premier_league_2025_26.csv",
  col_types = cols(Date = col_date(format = "%Y-%m-%d"))
)

# Shows column names, types, example values
glimpse(prem_raw)

# Checks the size (should be 380 x 22)
nrow(prem_raw)
ncol(prem_raw)

# Checks missing values before cleaning so nothing gets dropped silently
prem_missing_values <- prem_raw |>
  summarise(across(everything(), ~ sum(is.na(.x))))

print(prem_missing_values)

# Stops if dates or other columns did not read correctly
stopifnot(nrow(problems(prem_raw)) == 0)

# Keeps the game results and stats we might use to compare team types
# Half-time results and referee names are not needed for our question.
prem_selected <- prem_raw |>
  select(
    game_date = Date,
    home_team = HomeTeam,
    away_team = AwayTeam,
    home_score = FTHG,
    away_score = FTAG,
    result = FTR,
    home_shots = HS,
    away_shots = AS,
    home_shots_on_target = HST,
    away_shots_on_target = AST,
    home_fouls = HF,
    away_fouls = AF,
    home_corners = HC,
    away_corners = AC,
    home_yellow_cards = HY,
    away_yellow_cards = AY,
    home_red_cards = HR,
    away_red_cards = AR
  )

# Checks the fields needed to count a completed game
# Missing extra stats do not make a completed result unusable.
prem_missing_results <- prem_selected |>
  filter(
    is.na(game_date) | is.na(home_team) | is.na(away_team) |
      is.na(home_score) | is.na(away_score) | is.na(result) |
      str_trim(home_team) == "" | str_trim(away_team) == ""
  )

# Checks duplicate fixtures instead of deleting repeated rows automatically
prem_duplicate_games <- prem_selected |>
  count(game_date, home_team, away_team, name = "rows_per_game") |>
  filter(rows_per_game > 1)

# Checks scores, season dates, team names, and whether results match scores
# These are diagnostic tables; they do not remove games from our data.
prem_invalid_games <- prem_selected |>
  filter(
    home_score < 0 | away_score < 0 |
      home_score != floor(home_score) |
      away_score != floor(away_score) |
      home_team == away_team |
      game_date < as.Date("2025-08-15") |
      game_date > as.Date("2026-05-24") |
      !(result %in% c("H", "D", "A")) |
      (result == "H" & home_score <= away_score) |
      (result == "D" & home_score != away_score) |
      (result == "A" & home_score >= away_score)
  )

prem_validation_counts <- tibble(
  check = c("Missing result fields", "Duplicate fixtures", "Invalid games"),
  rows_flagged = c(
    nrow(prem_missing_results),
    nrow(prem_duplicate_games),
    nrow(prem_invalid_games)
  )
)

print(prem_validation_counts)

# Stops for review if a game fails a check, rather than guessing a fix
stopifnot(all(prem_validation_counts$rows_flagged == 0))

# Adds labels so our games can be combined with the other sports later
# Draws count as completed games, but do not count as home or away wins.
games_premier_league <- prem_selected |>
  mutate(
    sport = "Premier League",
    season = "2025/2026",
    game_id = paste("EPL", game_date, home_team, away_team, sep = "_"),
    home_win = result == "H",
    away_win = result == "A",
    draw = result == "D",
    .before = 1
  ) |>
  arrange(game_date, home_team)

# Checks home and away schedules so a partial season does not go unnoticed
prem_home_counts <- games_premier_league |>
  count(home_team, name = "home_games")

prem_away_counts <- games_premier_league |>
  count(away_team, name = "away_games")

stopifnot(
  nrow(games_premier_league) == 380,
  nrow(prem_home_counts) == 20,
  nrow(prem_away_counts) == 20,
  all(prem_home_counts$home_games == 19),
  all(prem_away_counts$away_games == 19),
  setequal(prem_home_counts$home_team, prem_away_counts$away_team),
  n_distinct(games_premier_league$game_id) == 380
)

# Shows that selecting columns and adding variables did not remove games
prem_row_counts <- tibble(
  stage = c("Raw", "Selected columns", "Cleaned games"),
  games = c(
    nrow(prem_raw),
    nrow(prem_selected),
    nrow(games_premier_league)
  )
)

print(prem_row_counts)

# Shows the cleaned structure and a small preview, as required in the report
glimpse(games_premier_league)
head(games_premier_league)
