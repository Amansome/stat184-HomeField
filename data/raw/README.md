# Original data and provenance

Keep original data unchanged. Record source limitations, including unknown
provider or terms. Avoid committing any file over 50 MB without discussing
options with the instructor.

| Filename and sport | Season / row meaning | Source and retrieval | Terms / limitations |
|---|---|---|---|
| `data/mlb_standings_2026.csv`, MLB | 2026 in filename; one team per row | Supplied directly to the project; original provider and retrieval details were not included | Redistribution terms and exact season/source could not be independently verified. Columns are team, overall wins/losses/percentage, and home/away W-L records. |

If acquisition code is needed, retain it in `R/` separately from report-time
processing. The report should read the saved copy without network access.
