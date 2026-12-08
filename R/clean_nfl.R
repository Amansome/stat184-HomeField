# NFL games, Aman Agrawal

nfl <- read_csv("data/raw/nfl_schedules_2025.csv")
nfl_regular <- filter(nfl, game_type == "REG")
nfl_home <- filter(nfl_regular, location == "Home")
nfl_scored <- filter(nfl_home, !is.na(home_score), !is.na(away_score))

nfl_row_counts <- data.frame(
  step = c("raw", "regular season", "home site", "has score"),
  rows = c(nrow(nfl), nrow(nfl_regular), nrow(nfl_home), nrow(nfl_scored))
)

# Add the game results and keep the columns we need
games_nfl <- nfl_scored %>%
  mutate(
    sport = "NFL",
    season = as.character(season),
    game_date = gameday,
    home_win = home_score > away_score,
    away_win = away_score > home_score,
    draw = home_score == away_score
  ) %>%
  select(
    sport, season, game_id, game_date, home_team, away_team,
    home_score, away_score, home_win, away_win, draw
  )

# Check for duplicate games
sum(duplicated(games_nfl$game_id))