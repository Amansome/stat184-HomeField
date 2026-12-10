# Original data and provenance

Keep downloaded originals unchanged. Data acquisition is kept separate from
cleaning; the MLB cleaning script reads this saved copy without network access.

| Field | Value |
|---|---|
| Filename and sport | `mlb_standings_2026.json`, Major League Baseball |
| Exact league season | 2026 regular season |
| Source URL and original provider/collector | MLB standings page: https://www.mlb.com/standings/mlb<br>Official API payload: https://statsapi.mlb.com/api/v1/standings?leagueId=103,104&season=2026&standingsTypes=regularSeason&hydrate=division |
| Retrieval date and collection method | 2026-12-10; downloaded with `curl -L --fail` |
| License/redistribution terms and required notice | The payload states: "Copyright 2026 MLB Advanced Media, L.P. Use of any content on this page acknowledges agreement to the terms posted here http://gdx.mlb.com/components/copyright.txt" |
| One row represents | One team in one division in the 2026 MLB regular-season standings |
| Variable units and source definitions | Wins, losses, and games played are counts; winning percentage is wins divided by games played; games back is in games; runs scored and allowed are run counts; run differential is runs scored minus runs allowed |
| Known exclusions/coverage limitations | The file contains only the American and National League regular-season standings requested by the API call. It is standings data, not one row per game |

If acquisition code is needed, retain it in `R/` separately from report-time
processing. The report should read the saved copy without network access.
