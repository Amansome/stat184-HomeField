# Takes standardized completed games and returns summaries and join checks.
# Load tidyverse in the report setup before calling this function.
# Required columns: sport, season, game_id, home_team, away_team,
# home_win, away_win, draw. Use FALSE for draws in sports with none.
# All percentages include draws; inputs must have one row per game.
# Both home and away records must exist for each team in each sport/season.
# Use season labels that are consistent within each league.
summarise_home_records <- function(games_clean) {
  # Checks the shared columns before using data from different sports
  required_columns <- c(
    "sport", "season", "game_id", "home_team", "away_team",
    "home_win", "away_win", "draw"
  )
  stopifnot(all(required_columns %in% names(games_clean)))
  stopifnot(!anyNA(games_clean[required_columns]))
  stopifnot(
    all(vapply(
      games_clean[c("home_win", "away_win", "draw")],
      is.logical,
      logical(1)
    )),
    anyDuplicated(games_clean[c("sport", "season", "game_id")]) == 0
  )

  # Checks the results are complete before calculating percentages
  # Missing outcomes should be reviewed, not silently removed with na.rm.
  stopifnot(
    nrow(games_clean) > 0,
    !anyNA(games_clean$home_win),
    !anyNA(games_clean$away_win),
    !anyNA(games_clean$draw),
    all(
      games_clean$home_win + games_clean$away_win +
        games_clean$draw == 1
    )
  )

  # Counts each match once to get the league's overall home win percentage
  # sum() counts TRUE values; n() counts all games, including draws.
  league_summary <- games_clean |>
    group_by(sport, season) |>
    summarise(
      games = n(),
      home_wins = sum(home_win),
      draws = sum(draw),
      away_wins = sum(away_win),
      home_win_pct = 100 * home_wins / games,
      draw_pct = 100 * draws / games,
      away_win_pct = 100 * away_wins / games,
      .groups = "drop"
    )

  # Groups by the home team to get each team's home record
  # An away win in these matches is a loss for the home team.
  home_summary <- games_clean |>
    group_by(sport, season, team = home_team) |>
    summarise(
      home_games = n(),
      home_wins = sum(home_win),
      home_draws = sum(draw),
      home_losses = sum(away_win),
      home_win_pct = 100 * home_wins / home_games,
      .groups = "drop"
    )

  # Groups by the away team to get its record when playing away
  # Home wins in these matches are losses for the away team.
  away_summary <- games_clean |>
    group_by(sport, season, team = away_team) |>
    summarise(
      away_games = n(),
      away_wins = sum(away_win),
      away_draws = sum(draw),
      away_losses = sum(home_win),
      away_win_pct = 100 * away_wins / away_games,
      .groups = "drop"
    )

  # Checks that the join keys identify one row per team in each season
  stopifnot(
    anyDuplicated(home_summary[c("sport", "season", "team")]) == 0,
    anyDuplicated(away_summary[c("sport", "season", "team")]) == 0
  )

  # Checks for teams missing from either summary before joining
  home_without_away <- home_summary |>
    anti_join(away_summary, by = c("sport", "season", "team"))

  away_without_home <- away_summary |>
    anti_join(home_summary, by = c("sport", "season", "team"))

  join_checks <- tibble(
    check = c(
      "Home teams without away records",
      "Away teams without home records"
    ),
    unmatched_teams = c(
      nrow(home_without_away),
      nrow(away_without_home)
    )
  )

  stopifnot(all(join_checks$unmatched_teams == 0))

  # Joins the home and away records so each team can be compared with itself
  # This is a descriptive comparison, not proof that playing at home causes wins.
  team_summary <- home_summary |>
    left_join(away_summary, by = c("sport", "season", "team")) |>
    mutate(home_away_gap_pp = home_win_pct - away_win_pct) |>
    arrange(desc(home_win_pct), team)

  # Shows team counts before and after the join to check for lost or extra rows
  join_row_counts <- tibble(
    stage = c("Home summary", "Away summary", "Joined team summary"),
    teams = c(
      nrow(home_summary),
      nrow(away_summary),
      nrow(team_summary)
    )
  )


  # Checks that team totals still match the original match counts
  # Each match appears in one team's home record and one team's away record.
  stopifnot(
    nrow(team_summary) == nrow(home_summary),
    sum(team_summary$home_games) == nrow(games_clean),
    sum(team_summary$away_games) == nrow(games_clean),
    sum(team_summary$home_wins) == sum(league_summary$home_wins),
    sum(team_summary$away_wins) == sum(league_summary$away_wins),
    all(
      team_summary$home_wins + team_summary$home_draws +
        team_summary$home_losses == team_summary$home_games
    ),
    all(
      team_summary$away_wins + team_summary$away_draws +
        team_summary$away_losses == team_summary$away_games
    )
  )

  # Describes the center and spread of team home win percentages for Exploring
  # This describes teams; the league percentage above is calculated from games.
  team_statistics <- team_summary |>
    group_by(sport, season) |>
    summarise(
      teams = n(),
      mean_home_win_pct = mean(home_win_pct),
      median_home_win_pct = median(home_win_pct),
      sd_home_win_pct = sd(home_win_pct),
      iqr_home_win_pct = IQR(home_win_pct),
      min_home_win_pct = min(home_win_pct),
      max_home_win_pct = max(home_win_pct),
      .groups = "drop"
    )

  # Returns named tables so personal scripts and combined work use one method
  list(
    league_summary = league_summary,
    home_summary = home_summary,
    away_summary = away_summary,
    team_summary = team_summary,
    team_statistics = team_statistics,
    join_checks = join_checks,
    join_row_counts = join_row_counts
  )
}
