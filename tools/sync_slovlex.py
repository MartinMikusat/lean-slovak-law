#!/usr/bin/env python3
"""
Incremental Slov-Lex synchronizer to keep Lean Slovak Law up to date with
Zbierka zákonov SR as new acts, amendments (novely), and repeals take effect.

Modes:
  --mode fast : Checks for new years, refreshes current + previous year catalogs,
                checks all new acts + acts whose effective_to has passed + recent acts.
                (Typically finishes in 10–30 seconds.)
  --mode full : Refreshes all active/future/promulgated_only acts' history pages to catch
                any newly enacted amendment or repeal anywhere in 1918–present.
                (Typically finishes in ~2–3 minutes.)

Zero external dependencies (Python 3 stdlib only).
"""

from __future__ import annotations

import argparse
import concurrent.futures
import datetime
import json
import re
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from fetch_slovlex import (
    classify_title,
    fetch_path,
    fetch_year_catalog,
    parse_history_html,
)

ACT_ROW_RE = re.compile(r'<tr[^>]*>\s*<td>([^<]+)</td>\s*<td><a href="(\d+)/">([^<]*)</a></td>', re.S)


def refresh_recent_years(data_dir: Path, years_back: int = 2) -> tuple[dict[str, dict], list[str]]:
    """Fetch /static/SK/ZZ/ for any new years and refresh the latest `years_back` year catalogs."""
    catalog = fetch_year_catalog(data_dir)
    status, html = fetch_path("/static/SK/ZZ/")
    if status != 200:
        raise RuntimeError(f"Failed to fetch /static/SK/ZZ/: HTTP {status}")
    years = sorted(set(re.findall(r"href=['\"]/static/SK/ZZ/(\d{4})/['\"]", html)))
    target_years = years[-years_back:]

    new_iris: list[str] = []
    for y in target_years:
        st, hy = fetch_path(f"/static/SK/ZZ/{y}/")
        if st != 200:
            continue
        for cit, num, title in ACT_ROW_RE.findall(hy):
            iri = f"{y}/{num}"
            cit_clean = re.sub(r"\s+", " ", cit.replace("&nbsp;", " ")).strip()
            title_clean = re.sub(r"\s+", " ", title.replace("&nbsp;", " ")).strip()
            kind, is_am = classify_title(title_clean)
            if iri not in catalog:
                new_iris.append(iri)
            catalog[iri] = {
                "iri": iri,
                "year": int(y),
                "num": int(num),
                "citation": cit_clean,
                "title": title_clean,
                "kind": kind,
                "is_pure_amend_title": is_am,
            }

    (data_dir / "year_catalog.json").write_text(
        json.dumps(catalog, ensure_ascii=False, indent=None), encoding="utf-8"
    )
    return catalog, sorted(new_iris)


def load_histories(data_dir: Path) -> dict[str, dict]:
    hist_path = data_dir / "history_index.jsonl"
    out: dict[str, dict] = {}
    if hist_path.exists():
        for line in hist_path.read_text(encoding="utf-8").splitlines():
            if line.strip():
                rec = json.loads(line)
                out[rec["iri"]] = rec
    return out


def save_histories(data_dir: Path, histories: dict[str, dict]) -> None:
    hist_path = data_dir / "history_index.jsonl"
    ordered = sorted(histories.keys(), key=lambda x: tuple(int(p) for p in x.split("/")))
    hist_path.write_text(
        "\n".join(json.dumps(histories[k], ensure_ascii=False) for k in ordered) + "\n",
        encoding="utf-8",
    )


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data-dir", type=Path, default=Path("data"))
    ap.add_argument("--snapshot-date", default=datetime.date.today().isoformat())
    ap.add_argument("--mode", choices=["fast", "full"], default="fast")
    ap.add_argument("--workers", type=int, default=16)
    args = ap.parse_args()

    t0 = time.time()
    snap = args.snapshot_date
    cur_year = int(snap[:4])

    catalog, new_catalog_iris = refresh_recent_years(args.data_dir, years_back=2)
    histories = load_histories(args.data_dir)

    # Determine which IRIs need a history re-check
    check_iris: set[str] = set(new_catalog_iris)
    for iri, meta in catalog.items():
        h = histories.get(iri)
        if h is None:
            check_iris.add(iri)
            continue
        st = h.get("status", "unknown")
        if args.mode == "full":
            # Re-check all non-repealed acts (repealed acts stay repealed)
            if st != "repealed":
                check_iris.add(iri)
        else:
            # Fast mode: check acts from last 2 years, future acts, or acts whose effective_to <= snapshot_date
            if meta["year"] >= cur_year - 1:
                check_iris.add(iri)
            elif st == "future":
                check_iris.add(iri)
            elif st == "active" and h.get("effective_to") and h["effective_to"] < snap:
                check_iris.add(iri)

    todo_hist = sorted(check_iris, key=lambda x: tuple(int(p) for p in x.split("/")))
    print(f"[sync] Snapshot {snap} ({args.mode}): checking {len(todo_hist)} act histories...", file=sys.stderr)

    newly_amended: list[tuple[str, str]] = []
    newly_repealed: list[str] = []
    newly_active: list[tuple[str, str]] = []

    def check_one(iri: str) -> tuple[str, dict]:
        st, html = fetch_path(f"/static/SK/ZZ/{iri}/")
        if st != 200:
            return iri, {
                "iri": iri,
                "http_status": st,
                "status": "missing" if st == 404 else "error",
                "version_file": None,
                "effective_from": "",
                "effective_to": "",
                "version_count": 0,
            }
        return iri, {"iri": iri, "http_status": 200, **parse_history_html(html, snap)}

    with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as ex:
        for i, (iri, rec) in enumerate(ex.map(check_one, todo_hist), 1):
            old = histories.get(iri)
            histories[iri] = rec
            meta = catalog[iri]
            is_normative = (
                not meta["is_pure_amend_title"]
                and meta["kind"] in ("ustavny_zakon", "zakon", "nariadenie", "vyhlaska", "opatrenie")
            )
            if old and old.get("status") == "active" and rec["status"] == "repealed":
                newly_repealed.append(iri)
            if is_normative and rec["status"] == "active" and rec.get("version_file"):
                y, n = iri.split("/")
                raw_path = args.data_dir / "raw" / y / f"{n}.html"
                if old is None or old.get("status") != "active" or not raw_path.exists():
                    newly_active.append((iri, rec["version_file"]))
                elif old.get("version_file") != rec["version_file"]:
                    newly_amended.append((iri, rec["version_file"]))
            if i % 1000 == 0 or i == len(todo_hist):
                print(f"[sync] Checked {i}/{len(todo_hist)} histories...", file=sys.stderr)

    save_histories(args.data_dir, histories)

    # Download any new or updated consolidated HTML files
    to_download = newly_active + newly_amended
    downloaded = 0
    if to_download:
        print(f"[sync] Downloading {len(to_download)} new/amended HTML files...", file=sys.stderr)

        def dl_one(item: tuple[str, str]) -> bool:
            iri, vfile = item
            y, n = iri.split("/")
            dest = args.data_dir / "raw" / y / f"{n}.html"
            st, html = fetch_path(f"/static/SK/ZZ/{iri}/{vfile}")
            if st == 200 and html:
                dest.parent.mkdir(parents=True, exist_ok=True)
                dest.write_text(html, encoding="utf-8")
                return True
            return False

        with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as ex:
            downloaded = sum(1 for ok in ex.map(dl_one, to_download) if ok)

    summary = {
        "snapshot_date": snap,
        "mode": args.mode,
        "elapsed_seconds": round(time.time() - t0, 1),
        "histories_checked": len(todo_hist),
        "new_catalog_entries": len(new_catalog_iris),
        "newly_active_downloaded": len(newly_active),
        "newly_amended_downloaded": len(newly_amended),
        "newly_repealed": len(newly_repealed),
        "total_downloaded": downloaded,
        "changed": bool(new_catalog_iris or newly_active or newly_amended or newly_repealed),
    }
    print(json.dumps(summary, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
