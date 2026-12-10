# Owner: Aman Agrawal; analysis: Ryan Loven
# Shared calculations now live in summarise_home_records() in R/functions.R.
# The report setup sources that file; personal summary scripts call it too.
# TODO: Standardize sport, season, game_id, home_team, away_team, home_win,
# away_win, and draw before stacking. Outcome flags must be TRUE/FALSE;
# use draw = FALSE for completed games in sports with no draws.
# TODO: Validate matching column types before bind_rows() of game tables.
# TODO: Call summarise_home_records(games_combined) on the stacked games.
# It counts each game once, builds league/home/away summaries, checks team
# keys and unmatched teams, and joins home/away records with row counts.
# Use the returned $league_summary, $team_summary, and $team_statistics.
# Display $join_checks and $join_row_counts and explain the join in the report.
# TODO: Use the function for at least two sports, with calls in the report
# workflow. Premier League alone does not meet the repeated-use requirement.
# TODO: Agree team-type definitions before comparisons or hypothesis tests.
# TODO: Call this script from report.qmd after the cleaning scripts are ready.
