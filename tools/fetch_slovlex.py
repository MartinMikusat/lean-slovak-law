#!/usr/bin/env python3
"""
Polite, resumable, keep-alive fetcher for Slovakia's official static Slov-Lex mirror
(https://static.slov-lex.sk/static/SK/ZZ/).

Zero external dependencies (Python 3 stdlib only).
"""

from __future__ import annotations

import argparse
import concurrent.futures
import http.client
import json
import os
import re
import ssl
import sys
import threading
import time
from pathlib import Path

HOST = "static.slov-lex.sk"
USER_AGENT = "lean-slovak-law/0.1 (+https://github.com/lean-slovak-law)"
DEFAULT_SNAPSHOT_DATE = "2026-12-10"

CORE_IRIS = [
    "1992/460",  # Ústava SR (Constitution)
    "1964/40",   # Občiansky zákonník (Civil Code)
    "1991/513",  # Obchodný zákonník (Commercial Code)
    "2005/300",  # Trestný zákon (Criminal Code)
    "2001/311",  # Zákonník práce (Labour Code)
    "1967/71",   # Správny poriadok (Administrative Procedure Code)
    # Controls:
    "1961/140",  # Old Criminal Code (repealed 2005-12-31)
    "1998/244",  # Amending act (novela)
]

_tls = threading.local()
_ssl_ctx = ssl.create_default_context()


def _get_conn() -> http.client.HTTPSConnection:
    conn = getattr(_tls, "conn", None)
    if conn is None:
        conn = http.client.HTTPSConnection(HOST, timeout=25, context=_ssl_ctx)
        _tls.conn = conn
    return conn


def _reset_conn() -> None:
    conn = getattr(_tls, "conn", None)
    if conn is not None:
        try:
            conn.close()
        except Exception:
            pass
        _tls.conn = None


def fetch_path(path: str, retries: int = 4) -> tuple[int, str]:
    """Fetch a path from static.slov-lex.sk using thread-local keep-alive."""
    for attempt in range(retries):
        try:
            conn = _get_conn()
            conn.request("GET", path, headers={"User-Agent": USER_AGENT, "Connection": "keep-alive"})
            resp = conn.getresponse()
            body = resp.read()
            status = resp.status
            if status == 200:
                return 200, body.decode("utf-8", errors="replace")
            if status in (404, 410):
                return status, ""
            if status in (429, 500, 502, 503, 504):
                _reset_conn()
                time.sleep(0.5 * (2 ** attempt))
                continue
            return status, body.decode("utf-8", errors="replace")
        except Exception:
            _reset_conn()
            if attempt + 1 == retries:
                return 0, ""
            time.sleep(0.4 * (2 ** attempt))
    return 0, ""


def classify_title(title: str) -> tuple[str, bool]:
    """
    Classify a Slovak Zbierka zákonov title into (kind, is_pure_amending_title).
    """
    t = re.sub(r"\s+", " ", title).strip()
    tl = t.lower()

    # Determine instrument kind (handles both Slovak and historical Czech titles + named codes)
    if "úplné znenie" in tl or "úplné znění" in tl:
        kind = "uplne_znenie"
    elif (
        tl.startswith("ústavný zákon")
        or tl.startswith("ústavní zákon")
        or tl.startswith("ústava ")
        or tl.startswith("ústavný dekrét")
        or tl.startswith("ústavní dekret")
    ):
        kind = "ustavny_zakon"
    elif (
        tl.startswith("zákon ")
        or tl.startswith("zákon,")
        or tl.startswith("zákonné opatrenie")
        or tl.startswith("zákonné opatření")
        or tl.startswith("dekrét ")
        or tl.startswith("dekret ")
        or "zákonník" in tl[:50]
        or "zákoník" in tl[:50]
        or re.match(r"^(trestný|trestní|stavebný|stavební|školský|školní|obchodný|občiansky|občanský|exekučný|daňový|správny|civilný|colny|colný|lesný|vodný|banský|energetický|autorský|devízový|živnostenský|cestný|katastrálny|volebný)\s+(zákon|poriadok|řád|sporový|mimosporový|súdny)", tl)
        or re.match(r"^[^\s,]+\s+(zákon|poriadok|řád)\b", tl)
    ):
        kind = "zakon"
    elif (
        tl.startswith("nariadenie vlády")
        or tl.startswith("vládne nariadenie")
        or tl.startswith("vládní nařízení")
        or tl.startswith("nařízení vlády")
        or tl.startswith("nariadenie ")
        or tl.startswith("nařízení ")
    ):
        kind = "nariadenie"
    elif tl.startswith("vyhláška"):
        kind = "vyhlaska"
    elif tl.startswith("opatrenie") or tl.startswith("opatření"):
        kind = "opatrenie"
    elif tl.startswith("nález ústavného súdu") or tl.startswith("uznesenie ústavného súdu") or tl.startswith("nález ústavního soudu"):
        kind = "nalez_us"
    elif tl.startswith("oznámenie") or tl.startswith("oznámení") or tl.startswith("redakčné oznámenie") or tl.startswith("redakční oznámení"):
        kind = "oznamenie"
    elif tl.startswith("rozhodnutie") or tl.startswith("rozhodnutí") or tl.startswith("uznesenie") or tl.startswith("usnesení"):
        kind = "rozhodnutie"
    elif tl.startswith("úplné znenie") or tl.startswith("úplné znění"):
        kind = "uplne_znenie"
    else:
        kind = "other"

    # Pure amending act heuristic (Slovak & historical Czech):
    # Matches "<Kind> ... (,) ktorým/kterým/ktorou/kterou/jímž/jíž sa/se mení/mění/dopĺňa/doplňuje/zrušuje"
    # Note: standalone/mixed acts say "o <topic> a o zmene a doplnení..." and do NOT match this.
    is_pure_amend = bool(
        re.match(
            r"^(ústavný zákon|ústavní zákon|zákon|nariadenie|nařízení|vládne nariadenie|vládní nařízení|vyhláška|opatrenie|opatření|dekret|dekrét)\b",
            tl,
        )
        and re.search(
            r"(?:,\s*|\s+)(?:ktor(?:ým|ou|é|í)|kter(?:ým|ou|é|í)|jímž|jíž|jimiž)\s+(?:sa|se)\s+"
            r"(?:mení|mění|dopĺňa|doplňuje|zrušuje|zrušujú|zrušují|menia|mění|dopĺňajú|doplňují|novelizuje)",
            tl[:360],
        )
    )
    return kind, is_pure_amend


def fetch_year_catalog(data_dir: Path, workers: int = 10, force: bool = False) -> dict[str, dict]:
    """Fetch all 84 year indices and build data/year_catalog.json mapping IRI -> metadata."""
    catalog_path = data_dir / "year_catalog.json"
    if catalog_path.exists() and not force:
        cat = json.loads(catalog_path.read_text(encoding="utf-8"))
        for meta in cat.values():
            k, is_am = classify_title(meta["title"])
            meta["kind"] = k
            meta["is_pure_amend_title"] = is_am
        return cat

    status, html = fetch_path("/static/SK/ZZ/")
    if status != 200:
        raise RuntimeError(f"Failed to fetch /static/SK/ZZ/: HTTP {status}")
    years = sorted(set(re.findall(r"href=['\"]/static/SK/ZZ/(\d{4})/['\"]", html)))
    print(f"[catalog] Found {len(years)} years ({years[0]}..{years[-1]})", file=sys.stderr)

    act_re = re.compile(r'<tr[^>]*>\s*<td>([^<]+)</td>\s*<td><a href="(\d+)/">([^<]*)</a></td>', re.S)

    def fetch_one_year(y: str):
        st, hy = fetch_path(f"/static/SK/ZZ/{y}/")
        if st != 200:
            return y, []
        rows = []
        for cit, num, title in act_re.findall(hy):
            cit_clean = re.sub(r"\s+", " ", cit.replace("&nbsp;", " ")).strip()
            title_clean = re.sub(r"\s+", " ", title.replace("&nbsp;", " ")).strip()
            iri = f"{y}/{num}"
            kind, is_amend = classify_title(title_clean)
            rows.append((iri, {
                "iri": iri,
                "year": int(y),
                "num": int(num),
                "citation": cit_clean,
                "title": title_clean,
                "kind": kind,
                "is_pure_amend_title": is_amend,
            }))
        return y, rows

    catalog: dict[str, dict] = {}
    with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as ex:
        for y, rows in ex.map(fetch_one_year, years):
            for iri, meta in rows:
                catalog[iri] = meta

    data_dir.mkdir(parents=True, exist_ok=True)
    catalog_path.write_text(json.dumps(catalog, ensure_ascii=False, indent=None), encoding="utf-8")
    print(f"[catalog] Saved {len(catalog)} entries to {catalog_path}", file=sys.stderr)
    return catalog


HISTORY_ROW_RE = re.compile(
    r'<tr class="effectivenessHistoryItem"[^>]*'
    r'data-iri="([^"]*)"[^>]*'
    r'data-vyhlasene="([^"]*)"[^>]*'
    r'data-ucinnostod="([^"]*)"[^>]*'
    r'data-ucinnostdo="([^"]*)"[^>]*>.*?'
    r'<a href="([^"]+\.html)"',
    re.S,
)


def parse_history_html(html: str, snapshot_date: str) -> dict:
    """
    Determine effectiveness status as of `snapshot_date` (YYYY-MM-DD) from an act's history page.
    Returns dict with keys: status ('active'|'repealed'|'future'|'promulgated_only'|'unknown'),
    version_file, effective_from, effective_to, version_count.
    """
    rows = []
    for iri, vyhl, u_from, u_to, href in HISTORY_ROW_RE.findall(html):
        rows.append({
            "iri": iri,
            "vyhlasene": vyhl == "1",
            "from": u_from.strip(),
            "to": u_to.strip(),
            "href": href.strip(),
        })

    if not rows:
        return {
            "status": "unknown",
            "version_file": None,
            "effective_from": "",
            "effective_to": "",
            "version_count": 0,
        }

    temporal = [r for r in rows if not r["vyhlasene"] and r["from"]]
    if not temporal:
        # Only vyhlasene_znenie exists
        r0 = rows[0]
        return {
            "status": "promulgated_only",
            "version_file": r0["href"],
            "effective_from": "",
            "effective_to": "",
            "version_count": len(rows),
        }

    # Find temporal version covering snapshot_date
    for r in reversed(temporal):
        if r["from"] <= snapshot_date and (r["to"] == "" or r["to"] >= snapshot_date):
            return {
                "status": "active",
                "version_file": r["href"],
                "effective_from": r["from"],
                "effective_to": r["to"],
                "version_count": len(temporal),
            }

    # Check if all temporal versions ended before snapshot_date -> repealed
    latest = temporal[-1]
    if latest["to"] and latest["to"] < snapshot_date:
        return {
            "status": "repealed",
            "version_file": latest["href"],
            "effective_from": latest["from"],
            "effective_to": latest["to"],
            "version_count": len(temporal),
        }

    # Otherwise earliest starts after snapshot_date -> future
    earliest = temporal[0]
    if earliest["from"] > snapshot_date:
        return {
            "status": "future",
            "version_file": earliest["href"],
            "effective_from": earliest["from"],
            "effective_to": earliest["to"],
            "version_count": len(temporal),
        }

    # Gap between versions; fall back to latest <= snapshot_date
    past = [r for r in temporal if r["from"] <= snapshot_date]
    if past:
        p = past[-1]
        return {
            "status": "repealed" if (p["to"] and p["to"] < snapshot_date) else "active",
            "version_file": p["href"],
            "effective_from": p["from"],
            "effective_to": p["to"],
            "version_count": len(temporal),
        }

    return {
        "status": "unknown",
        "version_file": temporal[-1]["href"],
        "effective_from": temporal[-1]["from"],
        "effective_to": temporal[-1]["to"],
        "version_count": len(temporal),
    }


def fetch_histories(
    iris: list[str],
    data_dir: Path,
    snapshot_date: str,
    workers: int = 12,
) -> dict[str, dict]:
    """Fetch and cache history status for a list of IRIs (resumable via history_index.jsonl)."""
    hist_path = data_dir / "history_index.jsonl"
    existing: dict[str, dict] = {}
    if hist_path.exists():
        for line in hist_path.read_text(encoding="utf-8").splitlines():
            if not line.strip():
                continue
            rec = json.loads(line)
            existing[rec["iri"]] = rec

    todo = [iri for iri in iris if iri not in existing]
    if not todo:
        return existing

    print(f"[history] Fetching {len(todo)} act history pages ({len(existing)} cached)...", file=sys.stderr)
    t0 = time.time()
    lock = threading.Lock()
    done_count = 0

    def fetch_one(iri: str) -> dict:
        st, html = fetch_path(f"/static/SK/ZZ/{iri}/")
        if st != 200:
            info = {
                "iri": iri,
                "http_status": st,
                "status": "missing" if st == 404 else "error",
                "version_file": None,
                "effective_from": "",
                "effective_to": "",
                "version_count": 0,
            }
        else:
            parsed = parse_history_html(html, snapshot_date)
            info = {"iri": iri, "http_status": 200, **parsed}
        return info

    with hist_path.open("a", encoding="utf-8") as out:
        with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as ex:
            for rec in ex.map(fetch_one, todo):
                existing[rec["iri"]] = rec
                with lock:
                    out.write(json.dumps(rec, ensure_ascii=False) + "\n")
                    done_count += 1
                    if done_count % 1000 == 0 or done_count == len(todo):
                        out.flush()
                        rate = done_count / max(0.1, time.time() - t0)
                        print(f"[history] {done_count}/{len(todo)} ({rate:.0f}/s)", file=sys.stderr)

    return existing


def download_act_htmls(
    targets: list[tuple[str, str]],
    data_dir: Path,
    workers: int = 12,
) -> int:
    """Download consolidated HTML files for (iri, version_file) pairs into data/raw/<year>/<num>.html."""
    raw_dir = data_dir / "raw"
    todo = []
    for iri, vfile in targets:
        if not vfile:
            continue
        year, num = iri.split("/")
        dest = raw_dir / year / f"{num}.html"
        if not dest.exists() or dest.stat().st_size == 0:
            todo.append((iri, vfile, dest))

    if not todo:
        print(f"[download] All {len(targets)} HTML files already cached.", file=sys.stderr)
        return 0

    print(f"[download] Downloading {len(todo)} consolidated HTML files...", file=sys.stderr)
    t0 = time.time()
    ok = 0
    failed = 0

    def dl_one(item):
        iri, vfile, dest = item
        st, html = fetch_path(f"/static/SK/ZZ/{iri}/{vfile}")
        if st == 200 and html:
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_text(html, encoding="utf-8")
            return True
        return False

    with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as ex:
        for i, res in enumerate(ex.map(dl_one, todo), 1):
            if res:
                ok += 1
            else:
                failed += 1
            if i % 500 == 0 or i == len(todo):
                rate = i / max(0.1, time.time() - t0)
                print(f"[download] {i}/{len(todo)} ok={ok} fail={failed} ({rate:.0f}/s)", file=sys.stderr)
    return ok


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data-dir", type=Path, default=Path("data"))
    ap.add_argument("--snapshot-date", default=DEFAULT_SNAPSHOT_DATE)
    ap.add_argument("--mode", choices=["core", "full"], default="core")
    ap.add_argument("--workers", type=int, default=12)
    args = ap.parse_args()

    catalog = fetch_year_catalog(args.data_dir, workers=min(args.workers, 10))

    if args.mode == "core":
        iris = [iri for iri in CORE_IRIS if iri in catalog]
        histories = fetch_histories(iris, args.data_dir, args.snapshot_date, workers=min(args.workers, 8))
        targets = [(iri, histories[iri]["version_file"]) for iri in iris if histories[iri].get("version_file")]
        download_act_htmls(targets, args.data_dir, workers=min(args.workers, 8))
        for iri in iris:
            h = histories[iri]
            m = catalog[iri]
            print(f"  {iri:10s} | {h['status']:10s} | {m['kind']:14s} | amend={str(m['is_pure_amend_title']):5s} | ver={h['version_file']} | {m['title'][:60]}")
    else:
        all_iris = sorted(catalog.keys(), key=lambda x: tuple(int(p) for p in x.split("/")))
        histories = fetch_histories(all_iris, args.data_dir, args.snapshot_date, workers=args.workers)

        # Summarize statuses
        by_status: dict[str, int] = {}
        active_consolidated = []
        for iri in all_iris:
            h = histories.get(iri, {})
            st = h.get("status", "unknown")
            by_status[st] = by_status.get(st, 0) + 1
            m = catalog[iri]
            # Download all active normative instruments (excluding pure amending acts,
            # announcements, constitutional court findings, and non-normative decisions)
            if (
                st == "active"
                and not m["is_pure_amend_title"]
                and m["kind"] in ("ustavny_zakon", "zakon", "nariadenie", "vyhlaska", "opatrenie")
                and h.get("version_file")
            ):
                active_consolidated.append((iri, h["version_file"]))

        print(f"[summary] Status breakdown across {len(all_iris)} acts: {by_status}", file=sys.stderr)
        print(f"[summary] Active consolidated normative acts to download: {len(active_consolidated)}", file=sys.stderr)
        download_act_htmls(active_consolidated, args.data_dir, workers=args.workers)


if __name__ == "__main__":
    main()
