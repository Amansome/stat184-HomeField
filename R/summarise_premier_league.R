# Owner: Ryan Loven

# Run library(tidyverse), source("R/functions.R"), and the cleaning script first.
# The report setup already loads the shared function file.

# Uses the same summary function that the other sports will use
# The result is a list of named tables, with draws kept in the denominator.
prem_summaries <- summarise_home_records(games_premier_league)

# Gives the returned tables Premier League names for checking and plotting
# The $ selects one named table from the list without recalculating it.
prem_league_summary <- prem_summaries$league_summary
prem_home_summary <- prem_summaries$home_summary
prem_away_summary <- prem_summaries$away_summary
prem_team_summary <- prem_summaries$team_summary
prem_team_statistics <- prem_summaries$team_statistics
prem_join_checks <- prem_summaries$join_checks
prem_join_row_counts <- prem_summaries$join_row_counts

# Shows the join checks so missing teams or changed row counts stay visible
print(prem_join_checks)
print(prem_join_row_counts)

# Shows previews; the report will format tables with captions and rounding
print(prem_league_summary)
head(prem_team_summary)
print(prem_team_statistics)
