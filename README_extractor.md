## How the extractor works

`extract/sama_pos.py` turns SAMA's weekly point-of-sale PDF reports into rows in DuckDB. It runs as three chains, each started by a command:

```
python extract/sama_pos.py download   # cmd_download → collect_links → links_from_listing_html
python extract/sama_pos.py parse      # cmd_parse    → parse_pdf     → parse_text → emit
python extract/sama_pos.py load       # cmd_load     → DuckDB schema raw
```

The word after the file name picks the chain: `main()` maps each word to its `cmd_` function.

### 1. Download

- **`links_from_listing_html`** reads the content of one listing page and finds every PDF link on it (`"FileRef"\s*:\s*"([^"]+?\.pdf)"`). It also finds the link to the next page (`NextHref`). SAMA's site is SharePoint: the links sit inside a JavaScript object, ten per page, with `/` written as `/`.
- **`collect_links`** takes the start URL, opens each page and hands its content to `links_from_listing_html`, collecting the links as it goes. It stops when there is no `NextHref`, when a page was already opened, or after 100 pages.
- **`cmd_download`** takes the collected links, makes sure the download folder exists, and skips any file that is already there. It downloads the rest; if the site does not answer for 120 seconds, that file is skipped and the next one starts, and it will be fetched on the next run.
- It waits one second between pages (in `collect_links`) and between files (in `cmd_download`) so the site does not block us.

Because existing files are skipped, the script can be run every week and only fetches the new report.

### 2. Parse

`cmd_parse` loops over `data/pdf/*.pdf` and calls `parse_pdf` for each file. `parse_pdf` opens the PDF with pdfplumber, extracts the text of every page, and passes it to `parse_text` together with the file name (stored as `source_file`).

`parse_text` walks the text line by line. Each line goes through these questions in order:

1. Empty? Skip.
2. Does it start a new section (activity, sector or city)? Store it and keep checking the same line.
3. Is it the header with the week ranges (two or more ranges)? Store the weeks and clear anything pending, because a new table starts. One range is not enough: a report title can carry a single date.
4. Are the weeks **or** the section still missing, from this line or any earlier one? Skip. Both are needed before a row can be recorded, and the order differs: in 2026 reports the section comes first, in 2022 reports the weeks come before the `Sectors` header.
5. Only numbers, exactly `2 × weeks + 2` of them? Store them as `pending`, together with the line before them.
6. An English name right after pending numbers? Emit the row and clear `pending`. If the next line is not an English name, `pending` is dropped without emitting, on purpose, and the line carries on to step 7.
7. A name and numbers on the same line? Emit the row.

Steps 5 and 6 exist because in the activity table of the newer reports (2025 onward) pdfplumber splits each row over three lines: the Arabic name, then the numbers, then the English name. Cities in every report, and sectors in the reports before 2025, keep the names and numbers on one line, which `split_row` reads by counting the numbers from the end of the line (four weeks × count and value, plus two weekly-change columns = 10).

`emit` writes one row per week and numbers each emitted row (`row_no`). The newer reports have two rows called *Others* in the same table, one under Transportation and one general row at the end; their position is the only difference, so dbt uses `row_no` to tell them apart.

`parse_text` records `sector` and `activity` separately, as the report states them. Merging the two classifications is a decision taken later in dbt.

### 3. Load

`cmd_load` loads the CSVs into DuckDB schema `raw`, where dbt reads them through `source()`.

- Every column is loaded as text (`all_varchar`); types are set in the staging models, where they are written down and tested.
- Tables are created with `create or replace`, so a rerun replaces them.
- The file is written with `storage_compatibility_version = v1.0.0`, because the Python `duckdb` package was newer than the DuckDB bundled with dbt, and dbt could not read the file otherwise.

### Design choices in the extractor

| Choice | Why |
|---|---|
| Read the PDFs as text, not as tables | The table layout changed several times between 2020 and 2026; the text is more stable than the cell borders. |
| Count numbers from the end of the line | Names vary in length, numbers do not. A number inside a name stays part of the name. |
| `pending` for activity rows | Newer reports split each activity row over three lines. |
| Singular and plural table headers | Reports from 2020–2024 have no "Table" title, only a `Sectors` or `Cities` line. Without the plural, 222 reports produced zero rows. |
| `sector` kept apart from `activity` | They are two different classifications; the parser records what the report says. |
| `row_no` | Two *Others* rows in the same table can only be told apart by position. |
| Keep every row, no deduplication | A week appears in up to four reports. Choosing which one to keep is a business decision, made in dbt on a cleaned name. |

### Coverage

320 reports, 299 weeks from December 2020 to November 2026. Still open: 13 missing weeks, and the September–November 2020 reports, which use another layout.
