# Harsha Seeram - AI use log

See [the shared log instructions](../ai-log.md). Number each conversation
sequentially and copy the entry template for additional conversations.

Project planning and the latest data-cleaning conversation are summarized
below; add share links when available.

### Conversation 3 - Clean MLB standings data

- Link: Not available for this API session; no shareable transcript link was
  provided by the environment.
- Tool: Copilot SDK in VS Code
- Date: 2026-12-10
- Group member(s) who used it: Harsha Seeram
- What we asked for: Clean `data/mlb_standings_2026.csv` and save a reproducible
  cleaned version in the project.
- What we used, changed or rejected, and why: Implemented validation and
  cleaning in `R/clean_mlb.R`, writing one typed row per team to
  `data/clean/mlb_standings_2026_clean.csv`. Parsed home/away W-L records,
  derived game counts and home/away winning percentages, and checked row
  uniqueness and consistency against overall records. Kept the supplied input
  unchanged and documented that its original source was not provided.

## Entry template (copy for each additional conversation)

### Conversation N - Title

Link: TODO add share link or saved transcript
Tool: Claude
Date: 2026-12-03 to 2026-12-10
Group member(s) who used it: Harsha Seeram
What we asked for: A project outline, how to handle ties, and links to MLB team data.
What we used, changed or rejected, and why: Used the outline and code ideas, which the professor approved. Used the data links to find 2026 MLB team stats. Skipped the tie advice because MLB has no ties. I am doing the data collection and analysis myself.


### Conversation N - Title

- Link:
- Tool:
- Date:
- Group member(s) who used it:
- What we asked for:
- What we used, changed or rejected, and why:
