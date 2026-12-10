# Owner: Harsha Seeram
# Reads the saved MLB standings payload and creates one row per team.
# This script does not download data or manually edit standings values.

library(jsonlite)

find_project_root <- function() {
  candidates <- c(".", "..")
  for (candidate in candidates) {
    if (file.exists(file.path(candidate, "data/raw/mlb_standings_2026.json"))) {
      return(normalizePath(candidate))
    }
  }
  stop("Could not find data/raw/mlb_standings_2026.json")
}

root <- find_project_root()
raw_path <- file.path(root, "data/raw/mlb_standings_2026.json")
clean_path <- file.path(root, "data/clean/mlb_standings_2026.csv")

standings <- fromJSON(raw_path, simplifyVector = FALSE)

`%||%` <- function(x, y) if (is.null(x)) y else x

scalar <- function(x, missing = NA) {
  if (is.null(x) || length(x) == 0) {
    missing
  } else {
    x[[1]]
  }
}

rows <- lapply(standings$records, function(record) {
  division_name <- record$division$name
  league_name <- if (record$division$league$id == 103) {
    "American League"
  } else {
    "National League"
  }
  season <- record$division$season

  lapply(record$teamRecords, function(team_record) {
    data.frame(
      season = as.integer(season %||% team_record$season),
      league = league_name,
      division = division_name,
      team_id = as.integer(scalar(team_record$team$id)),
      team_name = scalar(team_record$team$name),
      team_abbreviation = scalar(team_record$team$abbreviation),
      games_played = as.integer(scalar(team_record$gamesPlayed)),
      wins = as.integer(scalar(team_record$wins)),
      losses = as.integer(scalar(team_record$losses)),
      winning_percentage = as.numeric(scalar(team_record$winningPercentage)),
      division_rank = as.integer(scalar(team_record$divisionRank)),
      league_rank = as.integer(scalar(team_record$leagueRank)),
      games_back = scalar(team_record$gamesBack),
      wildcard_games_back = scalar(team_record$wildCardGamesBack),
      runs_scored = as.integer(scalar(team_record$runsScored)),
      runs_allowed = as.integer(scalar(team_record$runsAllowed)),
      run_differential = as.integer(scalar(team_record$runDifferential)),
      streak = scalar(team_record$streak$streakCode),
      division_leader = as.logical(scalar(team_record$divisionLeader, FALSE)),
      clinched = as.logical(scalar(team_record$clinched, FALSE)),
      stringsAsFactors = FALSE
    )
  })
})

rows <- unlist(rows, recursive = FALSE)
mlb_standings <- do.call(rbind.data.frame, c(rows, stringsAsFactors = FALSE))

if (anyDuplicated(mlb_standings$team_id)) {
  stop("Cleaning produced duplicate MLB team IDs")
}

dir.create(dirname(clean_path), recursive = TRUE, showWarnings = FALSE)
write.csv(
  mlb_standings,
  clean_path,
  row.names = FALSE,
  na = ""
)

message(
  "Wrote ", nrow(mlb_standings),
  " MLB team rows to ", clean_path
)
