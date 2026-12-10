# AI use log

Maintain entries under each member. Add every conversation used for planning,
code, writing, or debugging. Test share links while logged out. If a tool
cannot share a conversation, preserve its prompts and responses here or in a
linked repository file. Do not claim a transcript is saved until it is.

## Ryan Loven

### Conversation 1 — Project scaffold

- Link: TODO — supply this conversation's share link; if unavailable, save
  the prompts and responses and link that file.
- Tool: OpenAI Codex
- Date: 2026-12-03
- Group member(s) who used it: Ryan Loven
- What we asked for: Review the rubric and proposal, plan a repository
  baseline, and create placeholders on a separate branch after approval.
- What we used, changed or rejected, and why: Used a Quarto report scaffold,
  file structure, role assignments, and rubric checklist. Retained draws/ties
  in the home win percentage denominator following Ryan's clarification.
  Deferred data collection, statistical results, team-type definitions, and
  fan-attendance claims. Group review and render verification remain pending.

## Aman Agrawal

TODO — add each conversation using the template below, or state none used
after confirming your individual use.

## Blake Gray

TODO — add each conversation using the template below, or state none used
after confirming your individual use.

## Harsha Seeram

### Conversation 1 — Extract MLB standings

- Link: Not available for this API session; no shareable transcript link was
  provided by the environment.
- Tool: Copilot SDK in VS Code
- Date: 2026-12-10
- Group member(s) who used it: Harsha Seeram
- What we asked for: Download and extract the MLB standings from the supplied
  MLB link into the project folders, add it to the AI log, and keep the work
  on a separate Git branch.
- What we used, changed or rejected, and why: Created branch
  `feature/mlb-standings-extraction`; preserved the official MLB Stats API JSON
  unchanged in `data/raw/`; implemented `R/clean_mlb.R` to read that saved JSON
  and write `data/clean/mlb_standings_2026.csv`; updated raw/clean provenance
  notes and the Quarto MLB chunk. Verified 30 unique team rows across six
  divisions and that every team's games played equals wins plus losses. Kept
  standings data separate from game-level project data because a standings
  payload does not provide one row per game.

### Conversation 2 — Add supplied home/away records

- Link: Not available for this API session; no shareable transcript link was
  provided by the environment.
- Tool: Copilot SDK in VS Code
- Date: 2026-12-10
- Group member(s) who used it: Harsha Seeram
- What we asked for: Push the provided `mlb_standings_2026.csv` data to the
  separate MLB branch.
- What we used, changed or rejected, and why: Copied the supplied CSV unchanged
  to `data/clean/mlb_home_away_records_2026.csv`, keeping it separate from the
  API-generated file because its schema includes home/away W-L records and does
  not include the API file's team IDs/division fields. Documented that its
  original source was not included. Verified 30 unique teams and reconciled
  overall wins/losses and winning percentages against home/away records.

## Entry template

- Link:
- Tool:
- Date:
- Group member(s) who used it:
- What we asked for:
- What we used, changed or rejected, and why:
