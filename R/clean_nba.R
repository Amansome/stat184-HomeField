# Clean the 2025-26 NBA regular season into one row per game.
# In:  data/raw/nba_team_box_2026.csv (two rows per game, one per team)
#      data/raw/nba_schedule_2026.csv (one row per game, has neutral_site)
# Out: data/clean/nba_games_2025.csv   (one row per game, home team view)
#      data/clean/nba_season_2025.csv  (one row: home win rate for the season)

library(tidyverse)

nba_box_raw <- read_csv("data/raw/nba_team_box_2026.csv",
                        show_col_types = FALSE)
nba_schedule_raw <- read_csv("data/raw/nba_schedule_2026.csv",
                             show_col_types = FALSE)

nrow(nba_box_raw)

# 1. Only regular season games; 2 = regular season, 3 = playoffs, 5 = play-in
# All-Star is marked as regular season, but team ids aren't between 1-30
nba_regular <- nba_box_raw %>%
  filter(
    season_type == 2,
    team_id %in% 1:30,
    opponent_team_id %in% 1:30
  )

nrow(nba_regular)

# 2. Keep only home team row (no double-counting games)
nba_home_rows <- nba_regular %>%
  filter(team_home_away == "home")

nrow(nba_home_rows)
sum(duplicated(nba_home_rows$game_id)) # should be 0

# 3. Join the neutral_site flag from nba_schedule_raw
# Games in Mexico City, Berlin, London and the NBA Cup semifinals and
# final in Las Vegas have a listed "home" team that is not at home.
nba_neutral_flag <- nba_schedule_raw %>%
  select(game_id, neutral_site, venue_full_name, venue_address_city)

nba_joined <- nba_home_rows %>%
  left_join(nba_neutral_flag, by = "game_id")

nrow(nba_joined)                   # same as before: no rows added
sum(is.na(nba_joined$neutral_site)) # every game found in the schedule
nba_joined %>%
  filter(neutral_site) %>%
  select(game_date, team_display_name, opponent_team_display_name,
         venue_address_city)

# Step 4: drop neutral site games, build the columns the group needs
nba_games <- nba_joined %>%
  filter(
    !neutral_site,
    team_score != opponent_team_score
  ) %>%
  mutate(
    sport = "NBA",
    season = "2025",
    season_label = "2025-26",
    game_id = as.character(game_id),
    home_win = team_score > opponent_team_score,
    away_win = team_score < opponent_team_score,
    draw = FALSE,
    point_diff = team_score - opponent_team_score
  ) %>%
  select(
    sport,
    season,
    season_label,
    game_id,
    game_date,
    home_team = team_display_name,
    away_team = opponent_team_display_name,
    home_score = team_score,
    away_score = opponent_team_score,
    home_win,
    away_win,
    draw,
    point_diff
  ) %>%
  arrange(game_date)

nrow(nba_games)
colSums(is.na(nba_games))   
glimpse(nba_games)

# Step 5: one row for the season
nba_season_summary <- nba_games %>%
  group_by(sport, season, season_label) %>%
  summarise(
    games = n(),
    home_wins = sum(home_win),
    home_win_pct = round(100 * home_wins / games, 2),
    mean_point_diff = round(mean(point_diff), 2),
    .groups = "drop"
  )

nba_season_summary

write_csv(nba_games, "data/clean/nba_games_2025.csv")
write_csv(nba_season_summary, "data/clean/nba_season_2025.csv")
