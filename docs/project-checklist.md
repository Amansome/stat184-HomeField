# Project checklist

## Decisions before analysis

- [ ] Record exact seasons for all four leagues (target: 2025/2026).
- [ ] Agree regular season, playoffs, neutral venues, and unfinished-game rules.
- [ ] Verify source coverage, terms, and the Retrosheet notice.
- [ ] Define team types, thresholds, and any additional variables needed.
- [ ] Prespecify statistical questions, methods, and assumptions.
- [ ] Clarify fan-attendance wording; do not claim crowd causation from scores.

Draws/ties stay in the denominator of home win percentage. Explain their
frequency and effect across leagues; do not silently remove them.

## Data and code

- [ ] Commit permitted unchanged raw data and provenance records.
- [ ] Use relative paths and local files; report rendering needs no downloads.
- [ ] Check missingness, duplicate game IDs, and completed results.
- [ ] Complete at least three explained wrangling steps.
- [ ] Perform a meaningful join; check keys, unmatched rows, and row counts.
- [ ] Record counts before and after every filter and join.
- [ ] Define a clear function and use it more than once.
- [ ] Use snake_case, <-, and |> consistently; keep lines near 80 characters.
- [ ] Load all packages once in setup; no installation or setwd() in report.

## Report contents

- [ ] Introduction: question, motivation, expectation, approach.
- [ ] Data: sources/collection, row meaning, coverage, inline dimensions,
      actual data glimpse, and variable table (name, type, units, meaning).
- [ ] Wrangling: explanations, code, function use, joins/checks, cleaned glimpse.
- [ ] Exploring: summary table with counts, center/spread, and interpretation.
- [ ] Distribution figure: team home win percentages within each sport;
      describe shape, center, spread, small samples, and unusual values.
- [ ] Analysis: question, hypotheses if testing, method suitability,
      estimate/interval/p-value as applicable, and plain-language conclusion.
- [ ] Comparison figure: league home win percentages, with game counts
      and draw context; explain unequal season lengths.
- [ ] Narrative graphic: team-type comparison with a finding-based title,
      annotation/highlight, and source in caption, chosen after seeing results.
- [ ] Conclusion: direct answer, uncertainty, two limitations, next step.
- [ ] AI Use links to ai-log.md, indexing completed individual ai-logs/ files.
- [ ] References include data, adapted code, and package citations.
- [ ] Every figure/table has label, caption, text reference, and interpretation;
      every figure has alt text, readable axes, and accessible colors.
- [ ] Data-derived prose numbers use inline R and sensible rounding.
- [ ] Keep report near 2–3 pages, or confirm permission for additional pages.

## Submission and collaboration

- [ ] Restart R and render HTML and Word using repository files only.
- [ ] Read/fix meaningful warnings before suppressing them in final output.
- [ ] Commit report.qmd, report.html, report.docx, data, code, and README.
- [ ] Verify repository visibility/instructor access (JakeRCornejo).
- [ ] Each member makes at least three meaningful commits on two days.
- [ ] Supply working AI conversation links and adapted code sources in README.
- [ ] Submit individual reflections and private peer reflections as directed.
- [ ] Confirm dates with instructor: document lists Dec 11 for the final
      submission and Dec 14 for reflections, but contains draft date notes.

The rubric's component table and detailed descriptions disagree on the point
allocation for question/data and wrangling. Cover all stated requirements and
ask the instructor if the allocation matters.
