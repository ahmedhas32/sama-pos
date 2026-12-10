"""
SAMA Weekly Points-of-Sale (POS) extractor
==========================================

Four sub-commands:

  python sama_pos.py kapsarc            # 1) download KAPSARC's structured copy (history)
  python sama_pos.py download           # 2) download SAMA weekly PDFs listed on SAMA's POS page
  python sama_pos.py parse              # 3) parse every PDF in data/pdf/ into tidy CSVs
  python sama_pos.py load               # 4) load the CSVs into sama_pos.duckdb (schema raw)

Outputs (data/raw/):
  kapsarc_pos_raw.csv          KAPSARC export, untouched
  sama_pos_long_all.csv        every row from every PDF (incl. overlapping weeks)
  sama_pos_long.csv            one row per (dimension, name, week) - latest report wins
  sama_pos_revisions.csv       weeks whose numbers changed between reports
  sama_pos_checks.csv          sum-of-parts vs Total per report/section/week
  sama_pos_parse_log.csv       rows parsed per PDF (0 rows = format not recognised)

Requirements:  pip install requests pdfplumber pandas duckdb
"""

from __future__ import annotations

import argparse
import re
import sys
import time
from datetime import date, datetime
from pathlib import Path
from urllib.parse import urljoin

_HERE = Path(__file__).resolve().parent
BASE_DIR = _HERE.parent if _HERE.name == "extract" else _HERE   # project root
DB_PATH = BASE_DIR / "sama_pos.duckdb"
PDF_DIR = BASE_DIR / "data" / "pdf"
RAW_DIR = BASE_DIR / "data" / "raw"

KAPSARC_CSV = (
    "https://datasource.kapsarc.org/api/explore/v2.1/catalog/datasets/"
    "point-of-sale-transactions-by-sector-and-city/exports/csv?delimiter=%2C"
)
SAMA_LISTING_PAGES = [
    "https://www.sama.gov.sa/en-US/Statistics/Indices/Pages/POS.aspx",
    "https://www.sama.gov.sa/ar-sa/Statistics/Indices/Pages/POS.aspx",
]
HEADERS = {"User-Agent": "Mozilla/5.0 (personal research; POS time series)"}

MONTHS = {m: i for i, m in enumerate(
    ["jan", "feb", "mar", "apr", "may", "jun", "jul", "aug", "sep", "oct", "nov", "dec"], 1)}

# "08 Feb,26  -  14 Feb,26"  /  "1 Mar,26 - 7 Mar,26"
WEEK_RE = re.compile(
    r"(\d{1,2})\s*([A-Za-z]{3})\s*,\s*(\d{2})\s*-\s*(\d{1,2})\s*([A-Za-z]{3})\s*,\s*(\d{2})")
# 1,032,893 | -3.3 | 12 | (8.0)
NUM_RE = re.compile(r"\(?-?\d[\d,]*(?:\.\d+)?\)?")
ARABIC_RE = re.compile(r"[؀-ۿ][؀-ۿ\s]*")
ENGLISH_RE = re.compile(r"[A-Za-z][A-Za-z&,'./\-\s]*[A-Za-z.]|[A-Za-z]")


# --------------------------------------------------------------------------- helpers
def _d(day: str, mon: str, yy: str) -> date:
    return date(2000 + int(yy), MONTHS[mon.lower()], int(day))


def parse_weeks(line: str) -> list[tuple[date, date]]:
    return [(_d(a, b, c), _d(d, e, f)) for a, b, c, d, e, f in WEEK_RE.findall(line)]


def _num(tok: str) -> float:
    neg = tok.startswith("(") and tok.endswith(")")
    v = float(tok.strip("()").replace(",", ""))
    return -v if neg else v


def split_row(line: str, n_weeks: int):
    """Return (label_text, numbers) if the line ends with 2*n_weeks + 2 numbers, else None."""
    expected = 2 * n_weeks + 2
    tokens = line.split()
    nums: list[str] = []
    i = len(tokens) - 1
    while i >= 0 and NUM_RE.fullmatch(tokens[i]):
        nums.append(tokens[i])
        i -= 1
    nums.reverse()
    if len(nums) < expected:
        return None
    nums = nums[-expected:]                     # numeric junk inside a label stays in the label
    label = " ".join(tokens[: len(tokens) - expected]).strip()
    if not re.search(r"[A-Za-z؀-ۿ]", label):
        return None
    return label, [_num(t) for t in nums]


def clean_en(label: str) -> str:
    parts = [p.strip(" ,") for p in ENGLISH_RE.findall(label)]
    return " ".join(p for p in parts if p).strip()


def clean_ar(label: str) -> str:
    m = ARABIC_RE.findall(label)
    return " ".join(x.strip() for x in m if x.strip())[::-1]


def detect_section(line: str, current: str | None) -> str | None:
    low = line.lower()
    stripped = low.strip()
    if re.search(r"by\s+sector", low) or stripped in {"sector", "sectors"}:
        return "sector"
    if re.search(r"by\s+activit", low) or stripped in {"activity", "activities"}:
        return "activity"
    if re.search(r"table\s*2(\.\d)?\b|by\s+cit", low) or stripped in {"city", "cities"}:
        return "city"
    if re.search(r"table\s*1\b", low):
        return "activity"
    return current
# --------------------------------------------------------------------------- parsing

def numbers_only(line: str, n_weeks: int):
    tokens = line.split()
    if len(tokens) == 2 * n_weeks + 2 and all(NUM_RE.fullmatch(t) for t in tokens):
        return [_num(t) for t in tokens]
    return None


def parse_text(text_pages: list[str], source: str) -> list[dict]:
    rows: list[dict] = []
    section: str | None = None
    weeks: list[tuple[date, date]] = []
    prev_line = ""
    pending: tuple[list[float], str] | None = None      # (numbers, arabic line) awaiting the english name

    row_no = 0
    def emit(name_en, name_ar, nums, page_no):
        nonlocal row_no
        row_no += 1
        for k, (ws, we) in enumerate(weeks):
            rows.append({
                "source_file": source,
                "page": page_no,
                "dimension": section,
                "row_no": row_no,
                "name_en": name_en,
                "name_ar": name_ar,
                "week_start": ws.isoformat(),
                "week_end": we.isoformat(),
                "n_transactions_k": nums[2 * k],
                "value_k_sar": nums[2 * k + 1],
            })

    for page_no, text in enumerate(text_pages, 1):
        for raw in text.splitlines():
            line = raw.strip()
            if not line:
                continue
            section = detect_section(line, section)
            found = parse_weeks(line)
            if len(found) >= 2:
                weeks, pending = found, None
                prev_line = line
                continue
            if not weeks or section is None:
                prev_line = line
                continue

            # case 1: three-line row (arabic / numbers / english)
            nums = numbers_only(line, len(weeks))
            if nums is not None:
                pending = (nums, prev_line)
                prev_line = line
                continue
            if pending is not None:
                name_en = clean_en(line)
                if name_en and not re.search(r"\d", line):
                    emit(name_en, clean_ar(pending[1]), pending[0], page_no)
                    pending = None
                    prev_line = line
                    continue
                pending = None

            # case 2: one-line row (name + numbers), e.g. the city table
            hit = split_row(line, len(weeks))
            if hit is None:
                prev_line = line
                continue
            label, nums = hit
            name_en = clean_en(label)
            name_ar = clean_ar(label) or clean_ar(prev_line)
            if name_en:
                emit(name_en, name_ar, nums, page_no)
            prev_line = line
    return rows


def parse_pdf(path: Path) -> list[dict]:
    import pdfplumber
    with pdfplumber.open(path) as pdf:
        pages = [(p.extract_text() or "") for p in pdf.pages]
    return parse_text(pages, path.name)


# --------------------------------------------------------------------------- commands
def cmd_kapsarc(_args):
    import requests
    RAW_DIR.mkdir(parents=True, exist_ok=True)
    out = RAW_DIR / "kapsarc_pos_raw.csv"
    r = requests.get(KAPSARC_CSV, headers=HEADERS, timeout=120)
    r.raise_for_status()
    out.write_bytes(r.content)
    import pandas as pd
    df = pd.read_csv(out)
    print(f"saved {out}  rows={len(df):,}  cols={list(df.columns)}")
    for c in df.columns:
        if "date" in c.lower():
            print(f"  {c}: {df[c].min()} -> {df[c].max()}")


def links_from_listing_html(html: str, page_url: str) -> tuple[list[str], str | None]:
    """SAMA's page is SharePoint: the PDF list sits in a JS object (WPQ1ListData),
    10 files per page, with a NextHref pointing to the following page."""
    import json
    refs = [json.loads(f'"{r}"') for r in re.findall(r'"FileRef"\s*:\s*"([^"]+?\.pdf)"', html, re.I)]
    links = [urljoin(page_url, r.replace(" ", "%20")) for r in refs]
    m = re.search(r'"NextHref"\s*:\s*"([^"]+)"', html)
    nxt = urljoin(page_url.split("?")[0], json.loads(f'"{m.group(1)}"')) if m else None
    return links, nxt


def collect_links(start_url: str, max_pages: int = 100) -> list[str]:
    import requests
    links, url, seen = [], start_url, set()
    for _ in range(max_pages):
        if not url or url in seen:
            break
        seen.add(url)
        html = requests.get(url, headers=HEADERS, timeout=60).text
        page_links, url = links_from_listing_html(html, start_url)
        links += page_links
        print(f"  page {len(seen)}: {len(page_links)} files (total {len(links)})")
        time.sleep(1)
    return links


def cmd_download(args):
    import requests
    PDF_DIR.mkdir(parents=True, exist_ok=True)
    links: set[str] = set()
    pages = [args.listing_url] if args.listing_url else SAMA_LISTING_PAGES[:1]
    for page in pages:
        try:
            links |= set(collect_links(page))
        except Exception as e:                                  # noqa: BLE001
            print(f"! could not open {page}: {e}")
    if args.urls_file:
        links |= {u.strip() for u in Path(args.urls_file).read_text().splitlines() if u.strip()}
    if not links:
        print("No PDF links found. Open the SAMA POS page in a browser, copy the report links "
              "into a text file (one per line) and run:  python sama_pos.py download --urls-file links.txt")
        return
    print(f"{len(links)} PDF links found")
    for url in sorted(links):
        name = url.rsplit("/", 1)[-1].replace("%20", "_")
        dest = PDF_DIR / name
        if dest.exists():
            continue
        try:
            r = requests.get(url, headers=HEADERS, timeout=120)
            r.raise_for_status()
            dest.write_bytes(r.content)
            print(f"  + {name}")
        except Exception as e:                                  # noqa: BLE001
            print(f"  ! {name}: {e}")
        time.sleep(1)                                           # be polite


def cmd_parse(_args):
    import pandas as pd
    RAW_DIR.mkdir(parents=True, exist_ok=True)
    pdfs = sorted(PDF_DIR.glob("*.pdf"))
    if not pdfs:
        sys.exit(f"No PDFs in {PDF_DIR}")
    all_rows, log = [], []
    for p in pdfs:
        try:
            rows = parse_pdf(p)
        except Exception as e:                                  # noqa: BLE001
            rows = []
            print(f"! {p.name}: {e}")
        all_rows += rows
        log.append({"source_file": p.name, "rows": len(rows),
                    "weeks": len({r["week_start"] for r in rows})})
    pd.DataFrame(log).to_csv(RAW_DIR / "sama_pos_parse_log.csv", index=False)
    bad = [l["source_file"] for l in log if l["rows"] == 0]
    if bad:
        print(f"! {len(bad)} PDF(s) gave 0 rows (format not recognised): {bad[:5]}...")
    if not all_rows:
        sys.exit("Nothing parsed.")

    df = pd.DataFrame(all_rows)
    # report date = last week_end in the file; later reports override earlier ones
    df["report_date"] = df.groupby("source_file")["week_end"].transform("max")
    df.to_csv(RAW_DIR / "sama_pos_long_all.csv", index=False, encoding="utf-8-sig")



    # sum-of-parts check against the Total row
    is_total = df.name_en.str.lower().eq("total")
    parts = (df[~is_total].groupby(["source_file", "dimension", "week_start"])
             [["n_transactions_k", "value_k_sar"]].sum())
    tot = (df[is_total].groupby(["source_file", "dimension", "week_start"])
           [["n_transactions_k", "value_k_sar"]].first())
    chk = parts.join(tot, lsuffix="_parts", rsuffix="_total", how="outer")
    chk["value_gap_pct"] = 100 * (chk.value_k_sar_parts / chk.value_k_sar_total - 1)
    chk.reset_index().to_csv(RAW_DIR / "sama_pos_checks.csv", index=False)

    print(f"PDFs parsed: {len(pdfs) - len(bad)}/{len(pdfs)}")
    print(f"rows (all reports, incl. overlapping weeks): {len(df):,}")
    print(f"weeks covered: {df.week_start.min()} -> {df.week_start.max()} "
      f"({df.week_start.nunique()} weeks)")
    print(f"distinct names (case-insensitive) - activities: "
      f"{df[df.dimension=='activity'].name_en.str.lower().nunique()}   "
      f"cities: {df[df.dimension=='city'].name_en.str.lower().nunique()}")
   
    gaps = chk["value_gap_pct"].abs()
    print(f"sum-of-parts vs Total, max |gap|: {gaps.max():.2f}%  (see sama_pos_checks.csv)")


def cmd_load(_args):
    """Load CSVs from data/raw into DuckDB schema `raw`, ready for dbt sources."""
    import duckdb
    files = {
        "kapsarc_pos": RAW_DIR / "kapsarc_pos_raw.csv",
        "sama_pdf_pos_all": RAW_DIR / "sama_pos_long_all.csv",
    }
    con = duckdb.connect(str(DB_PATH), config={"storage_compatibility_version": "v1.0.0"})
    con.execute("create schema if not exists raw")
    for table, f in files.items():
        if not f.exists():
            print(f"  - skip {table}: {f.name} not found")
            continue
        con.execute(f"create or replace table raw.{table} as "
                    f"select * from read_csv_auto(?, header=true, all_varchar=true)", [str(f)])
        n = con.execute(f"select count(*) from raw.{table}").fetchone()[0]
        print(f"  + raw.{table}: {n:,} rows")
    con.close()
    print(f"database: {DB_PATH}")


def main():
    ap = argparse.ArgumentParser(description=__doc__,
                                 formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    sub.add_parser("kapsarc").set_defaults(func=cmd_kapsarc)
    d = sub.add_parser("download")
    d.add_argument("--listing-url", help="SAMA page that lists the POS PDFs")
    d.add_argument("--urls-file", help="text file with one PDF URL per line")
    d.set_defaults(func=cmd_download)
    sub.add_parser("parse").set_defaults(func=cmd_parse)
    sub.add_parser("load").set_defaults(func=cmd_load)
    args = ap.parse_args()
    args.func(args)


if __name__ == "__main__":
    main()
