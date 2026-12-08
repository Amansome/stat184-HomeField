# Owner: Ryan Loven

#Reading the CSV and saving into a table
prem_raw <- read_csv(
  "data/raw/premier_league_2025_26.csv"
)

#shows column names, types, example values
glimpse(prem_raw)

#checks the size (should be 380 x 22)
nrow(prem_raw)
ncol(prem_raw)

