# Home Field: Home Team Win Percentages Across Four Sports

STAT 184, Section 004 — Fall 2026

## Question and scope

How does home team win percentage vary across teams in the NFL, Premier
League, NBA, and MLB in the 2025/2026 study period, and which types of teams
win most often at home?

Home win percentage is home wins divided by **all completed home games**,
multiplied by 100. Draws and ties remain in the denominator. We will explain
their effect on comparisons in the report. League percentages count each
game once; team percentages use each team's home games. Missing scores and
unfinished games are not draws.

Exact league seasons and regular-season eligibility still need to be agreed
and recorded. NFL and MLB use single-year season labels; NBA and Premier
League span two years. Do not silently substitute a different season.
This project describes associations, not the causal effect of fans.

## Members and responsibilities

| Member | Data responsibility | Shared project responsibility |
|---|---|---|
| Aman Agrawal | NFL | Combine and join the tables |
| Ryan Loven | Premier League | Statistical analysis |
| Blake Gray | NBA | Graphics |
| Harsha Seeram | MLB | Lead the write-up |

Each member reviews their own work and makes meaningful commits from their
own account. The rubric asks for at least three commits on two different days
per member. This scaffold does not fulfill those individual contributions.

## Written plan

1. Confirm the exact season for each league, data availability, redistribution
   terms, and treatment of regular season, playoffs, and neutral venues.
2. Save permitted original source files unchanged under `data/raw/` and record
   their provenance. The report must read local files, without downloads.
3. Inspect columns, missingness, duplicate game IDs, and score validity.
4. Clean each sport separately: filter eligible games, standardize variables,
   and create home-win, away-win, and draw/tie indicators. Record row counts
   before and after every filter and join.
5. Agree on a common game schema: `sport`, `season`, `game_id`, `game_date`,
   `home_team`, `away_team`, `home_score`, `away_score`, and `home_win`.
   Record score units for each sport. Preserve intermediate objects.
6. Stack standardized games using `bind_rows()`. Summarize league and team
   home records. Write a shared summary function and use it for at least two
   sports. Implement a meaningful join, such as joining one-row-per-team away
   summaries to home summaries on sport, season, and team; validate key
   uniqueness, unmatched keys, and row counts. Stacking alone is not a join.
7. Define measurable team types before testing them. Consider away performance
   as a strength measure; overall records already include home wins. Decide
   thresholds and required extra variables before interpreting differences.
8. Explore distributions and summary statistics. Plan three figures and two
   tables as listed in `docs/project-checklist.md`.
9. Select an introductory statistical method that answers a prespecified
   question. Explain assumptions, uncertainty, and repeated teams/opponents.
   Do not automatically treat 50% as a no-advantage benchmark with draws.
10. Write conclusions, limitations, references, and AI disclosures; render
    HTML and Word from a clean R session and commit both outputs.

## Candidate data sources

These are proposal sources, not verified downloads or license approvals.
Confirm 2025/2026 coverage before choosing files.

| Sport | Candidate source | License/terms status |
|---|---|---|
| NBA | [hoopR team box scores](https://search.r-project.org/CRAN/refmans/hoopR/html/load_nba_team_box.html) | TODO: verify data terms; package licensing does not establish data rights. |
| NFL | [nflreadr schedules](https://cloud.r-project.org/web/packages/nflreadr/vignettes/dictionary_schedules.html) | TODO: verify underlying data redistribution terms. |
| Premier League | [DataHub / Football Data UK results](https://datahub.io/core/english-premier-league) | Proposal lists ODC-PDDL; TODO: verify chosen files and original source terms. |
| MLB | [Retrosheet CSV downloads](https://www.retrosheet.org/downloads/csvdownloads.html) | TODO: verify availability/terms and include the required Retrosheet notice verbatim from the source. |

For each file, record source URL, collector/provider, retrieval date, season,
units, row meaning, license, and exclusions in `data/raw/README.md`.

## Setup and render

Open `stat184-HomeField.Rproj` in RStudio or Posit Cloud. Install R, Quarto,
and the planned packages `tidyverse` and `knitr` outside the report. All package
loads belong in the report's setup chunk; add others there if needed.

Restart R, then Render `report.qmd`, or run from the repository root:

```sh
quarto render report.qmd --to html
quarto render report.qmd --to docx
```

The current report is a planning scaffold with no data or results. Its setup
loads the planned packages and function file; remaining chunks are comments.
The final report must render using repository files alone. Commit the actual
`report.html` and `report.docx` after rendering; empty output files are not
substitutes. Target 2–3 pages, or ask the instructor about additional space.

## Files

| Path | Purpose |
|---|---|
| `report.qmd` | Single report, writing prompts, and labeled code placeholders |
| `R/functions.R` | Shared league/team summaries and checked home-away join |
| `R/clean_*.R` | Sport-specific cleaning plans |
| `R/summarise_premier_league.R` | Calls the shared function for Premier League checks |
| `R/combine_data.R` | Stacking, checked joins, and summaries plan |
| `data/raw/` | Unmodified source files and provenance |
| `data/clean/` | Optional derived data with generating code retained |
| `docs/project-checklist.md` | Deliverables, decisions, and verification |
| `docs/reflection-template.md` | Individual contribution reflection prompts |
| `ai-log.md` | Index linking to each member's AI log |
| `ai-logs/` | Individual logs with numbered conversation entries |

## Collaboration and attribution

Ryan's scaffold work is on `ryans-branch`. Pull before working, push when
finished, and review branch changes before merging. Do not commit secrets,
private personal data, or R session files. Keep data files below GitHub size
limits; consult the instructor if files exceed 50 MB or cannot be shared.

Record **every member's** AI conversations in their individual log, linked
from [ai-log.md](ai-log.md). Conversation links and external code citations still
need to be supplied; none are invented here. List them here as well:

- [Ryan's log](ai-logs/ryan.md): TODO — add conversation share links.
- [Aman's log](ai-logs/aman.md): TODO — document individual AI use.
- [Blake's log](ai-logs/blake.md): TODO — document individual AI use.
- [Harsha's log](ai-logs/harsha.md): TODO — document individual AI use.
- Other adapted code: TODO — cite sources, or confirm none used.
