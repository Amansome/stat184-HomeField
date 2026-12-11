# Owner Aman Agrawal, analysis Ryan Loven
# Plan only. No code yet.

# Step 1 Shared columns
# Each games table keeps these columns in this order
# sport, season, game_id, game_date, home_team, away_team,
# home_score, away_score, home_win, away_win, draw
# season is text, game_date is a date, win columns are TRUE or FALSE

# Step 2 Stack the games
# Make all_games with bind_rows() from games_nfl, games_premier_league,
# games_nba and games_mlb
# Check column types match and count rows for each sport

# Step 3 Home summary
# Group all_games by sport, season and home_team
# Use the shared function from functions.R
# Keep games, home wins, ties and home win percent
# Ties stay in the games count

# Step 4 Away summary
# Same as the home summary but group by away_team
# Keep games, away wins, ties and away win percent
# Name the team column team in both summaries

# Step 5 Join
# Join home and away summaries by sport, season and team
# This gives one row per team to compare home and away results

# Step 6 Check the join
# No repeat sport, season and team rows in either summary
# anti_join() should give 0 unmatched teams
# Row count of the joined table should equal the number of teams
# Record row counts before and after the join

# Step 7 League summary
# Group all_games by sport
# Add up games, home wins, ties and home win percent
# Use total wins over total games, not an average of team percents

# Step 8 Team types
# Define team types only after the group agrees on the rules
# Do not pick cutoffs after looking at the results
