# Ryan Loven - AI use log

See [the shared log instructions](../ai-log.md). Number each conversation
sequentially and copy the entry template for additional conversations.

## Conversation 1 — Project scaffold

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

Follow-up: Split AI documentation into individual logs to accommodate
multiple conversations per person and reduce simultaneous edits.

Follow-up (2026-12-08): Asked Codex to complete the Premier League cleaning
script using my short section-comment style and the project requirements.
Used explicit date parsing, missingness and fixture checks, descriptive
column names, outcome indicators that retain draws, and row-count checks.
Codex ran the script against the saved CSV: all 380 games were retained and
all validation checks passed. Personal review and report integration remain
pending; team summaries, the shared function, and joins are later steps.


Follow-up (2026-12-10): Asked Codex to create a Premier League summary
script with the same short explanatory section comments as the cleaning
script. Used league outcome counts, home and away team summaries, a checked
join of team records, and descriptive statistics for team home win
percentages. Draws remain in all win-percentage denominators. Team types,
hypothesis tests, and cross-sport comparisons are still pending.
Codex ran the cleaning and summary scripts together in R; checks confirmed
380 games, 20 joined team records, and no unmatched teams. The league
outcome totals matched the cleaned data. R emitted locale startup warnings
but no script errors. Report integration remains pending.

Follow-up (2026-12-10): Asked Codex to move common summary calculations
into R/functions.R and make the personal Premier League script call the
shared function. Updated the combine-data comments to explain its input
columns and returned tables. Verified the Premier League results match
the previous script, checked a synthetic no-draw league and combined input,
and confirmed missing outcomes and duplicate games stop for review.
The synthetic checks are development checks, not actual second-sport data
or fulfillment of the rubric's repeated-use requirement in the final report.

## Entry template (copy for each additional conversation)

### Conversation N - Title

- Link:
- Tool:
- Date:
- Group member(s) who used it:
- What we asked for:
- What we used, changed or rejected, and why:
