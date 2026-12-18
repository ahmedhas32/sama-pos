## Design decisions (dbt)

The rows extracted from the PDF reports are not ready for analysis. The main obstacle is inconsistent coding: the same thing appears under different names, one name can mean two different things, and the same week appears in several reports. Each problem is solved in a specific layer.

```
raw.sama_pdf_pos_all → stg_sama__pos_report_rows → int_sama__pos_weekly_latest → fct_pos_weekly → Power BI
                                                      ↑ seeds: name_mapping, city_region
```

### 1. `sector` before 2025, `activity` after (staging)

Reports before 2025 call the breakdown *sector*; later reports call it *activity*. Staging merges both into one `dimension` value (`activity`) and keeps the original word in `dimension_reported` in case it is needed. The parser records the word as the report states it, so the merge is a decision written in dbt.

### 2. The same activity or city under different names (staging + intermediate)

Within a dimension, the same activity is written in different ways, for example `food and beverages` and `food & beverages`. This is solved in two steps:

1. **Staging** builds a `name_key`: it removes the `(cid:N)` glyph artifacts left by pdfplumber, lowercases the text, collapses repeated spaces and trims leading and trailing spaces. This removes differences in form only.
2. **Seeds** hold one unified classification for activities (`name_mapping`) and one for cities (`city_region`). Every spelling found in the reports is a row, and all spellings of the same thing share one `code`. They are joined in the intermediate model, each seed to its own dimension only. Seed tests check that every `name_key` is unique and every `parent_code` exists as a `code`.

### 3. One name for two different activities (staging)

The opposite problem: newer reports have two rows called *Others* in the same table, a general one and one inside Transportation. Their position is the only difference, which is why the extractor numbers every row it emits (`row_no`).

Staging uses `lag()` over `row_no`, within the same report and week: if the row before *Others* is one of the Transportation sub-activities (freight, vehicle maintenance, vehicle trade, rentals, airlines), it is renamed `transport others`. Transportation itself is not in the list, because it is the parent row and *Others* comes after its last sub-activity. The seed maps `transport others` to `TRANSPORT_OTHERS`, with `TRANSPORTATION` as its parent.

### 4. The same week in several reports (test + intermediate)

Each report covers four weeks, so a week appears in up to four reports.

- **Check first:** `assert_no_large_revisions` compares the first and the latest published value of every name and week, and flags differences above 0.5%. It returned 30 rows, all in the three weeks around the taxonomy change of 29 June 2025, where the same week was published once under the old classification and once under the new one. The `TOTAL` row never changed. SAMA does not revise its figures, so the test is a warning, not an error.
- **Then deduplicate:** the intermediate model keeps every row of the latest report for each week (`qualify report_date = max(report_date) over (partition by dimension, week_start)`). This also places the transition weeks in the new classification.

### 5. Unified `code`, then aggregation (intermediate)

After the mapping, the city or activity name is unified under `code`. The model then sums the transactions (`n_transactions_k`) and the values (`value_k_sar`) by week, dimension, `code` and `parent_code`. `parent_code` is the parent activity; for example, Transportation splits into several sub-activities, one of them *Others*. The `TOTAL` row is kept as the reference for the tests. The order is: deduplicate, join the seeds, unify the code, sum.

### 6. The table used for analysis (marts)

The intermediate result holds `TOTAL`, parent activities and their sub-activities together; summing all activity rows would count Transportation once as a parent and again through its sub-activities. `fct_pos_weekly` is therefore the table used for analysis and for Power BI. It adds the standard names and regions, plus:

| Column | Meaning |
|---|---|
| `is_total` | The `TOTAL` row of the week |
| `activity_level` | 0 = total, 1 = top-level activity, 2 = sub-activity; empty for cities |
| `is_leaf` | An activity with no sub-activities in that week. Summing leaves gives the total without double counting |

`assert_parts_equal_total` checks that, every week, the leaf activities and the cities each add up to `TOTAL` within 0.5%. The mart is also tested for one row per dimension, code and week, and for a region on every city. A post-hook exports it to `exports/fct_pos_weekly.parquet`.

### Open items

- Make `assert_parts_equal_total` an error, so a break stops the build.
- A bridge between the old and new classifications (Transportation was widened in June 2025), for comparisons across the change.
- Check the first and last week of every city.
- 13 missing weeks, and a reconciliation with the KAPSARC copy.
