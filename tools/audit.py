#!/usr/bin/env python3
"""
Verification, golden-corpus regression tests, Lean soundness gate, and raw-source fault auditor.

Checks:
1. Lean soundness gate: zero `sorry`, `axiom`, or `native_decide` in any `.lean` file.
2. Golden corpus assertions against raw Slov-Lex HTML (6 core codes + 2 control acts).
3. Fault cluster analysis & raw-HTML verification of reported dangling internal/footnote/external faults.
"""

from __future__ import annotations

import csv
import json
import re
import sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from fetch_slovlex import classify_title
from parse_slovlex import parse_instrument_html


FORBIDDEN_LEAN_RE = re.compile(r"\b(sorry|axiom|native_decide)\b")


def check_lean_soundness() -> list[str]:
    errors = []
    lean_files = list(Path("SkLaw").rglob("*.lean")) + [Path("SkLaw.lean")]
    for f in lean_files:
        if not f.exists():
            continue
        text = f.read_text(encoding="utf-8")
        # Strip line comments and block comments before scanning
        no_block = re.sub(r"/-.*?-/", "", text, flags=re.S)
        no_line = re.sub(r"--[^\n]*", "", no_block)
        for m in FORBIDDEN_LEAN_RE.finditer(no_line):
            errors.append(f"{f}: forbidden token '{m.group(1)}'")
    return errors


def check_golden_corpus(data_dir: Path) -> list[str]:
    errors = []
    catalog = json.loads((data_dir / "year_catalog.json").read_text(encoding="utf-8"))
    histories = {}
    hp = data_dir / "history_index.jsonl"
    if hp.exists():
        for line in hp.read_text(encoding="utf-8").splitlines():
            if line.strip():
                r = json.loads(line)
                histories[r["iri"]] = r

    all_iris = set(catalog.keys())

    # Control 1: 1961/140 must be repealed
    if histories.get("1961/140", {}).get("status") != "repealed":
        errors.append(f"Control 1961/140 expected status=repealed, got {histories.get('1961/140')}")

    # Control 2: 1998/244 must be classified as pure amending act
    k244, am244 = classify_title(catalog["1998/244"]["title"])
    if not am244:
        errors.append(f"Control 1998/244 expected is_pure_amend_title=True, got False (kind={k244})")

    # Core 6 codes
    specs = [
        ("1992/460", "ustavny_zakon", 150, 0, 100),
        ("1964/40", "zakon", 650, 25, 200),
        ("1991/513", "zakon", 900, 0, 500),
        ("2005/300", "zakon", 500, 1, 500),
        ("2001/311", "zakon", 280, 0, 250),
        ("1967/71", "zakon", 80, 0, 15),
    ]

    for iri, exp_kind, min_secs, min_fns, min_int in specs:
        y, n = iri.split("/")
        p = data_dir / "raw" / y / f"{n}.html"
        if not p.exists():
            errors.append(f"Golden {iri}: missing raw HTML at {p}")
            continue
        m = catalog[iri]
        kind, is_am = classify_title(m["title"])
        if kind != exp_kind or is_am:
            errors.append(f"Golden {iri}: expected kind={exp_kind}, amend=False; got kind={kind}, amend={is_am}")
        inst = parse_instrument_html(p.read_text(encoding="utf-8"), iri, m["citation"], m["title"], kind, "")
        if len(inst.sections) < min_secs:
            errors.append(f"Golden {iri}: expected >= {min_secs} sections, got {len(inst.sections)}")
        if len(inst.footnotes) < min_fns:
            errors.append(f"Golden {iri}: expected >= {min_fns} footnotes, got {len(inst.footnotes)}")
        if len(inst.internal_refs) < min_int:
            errors.append(f"Golden {iri}: expected >= {min_int} internal refs, got {len(inst.internal_refs)}")
        aset = set(inst.anchors)
        int_faults = [(s, t) for s, t in inst.internal_refs if t not in aset]
        if int_faults:
            errors.append(f"Golden {iri}: unexpected internal faults: {int_faults[:3]}")
        ext_faults = [(s, t) for s, t in (inst.external_refs + inst.external_footnote_refs) if t not in all_iris]
        if ext_faults:
            errors.append(f"Golden {iri}: unexpected external faults: {ext_faults[:3]}")

    return errors


def audit_fault_clusters(data_dir: Path, results_dir: Path) -> dict:
    report: dict = {}
    for fname in ["internal-faults.csv", "footnote-faults.csv", "external-faults.csv", "duplicate-sections.csv"]:
        p = results_dir / fname
        if not p.exists():
            continue
        with p.open(encoding="utf-8") as f:
            rows = list(csv.DictReader(f))
        by_iri = Counter(r["iri"] for r in rows)
        key_col = "target" if "target" in (rows[0] if rows else {}) else "label"
        by_target = Counter(r.get(key_col, "") for r in rows)
        report[fname] = {
            "total": len(rows),
            "unique_instruments": len(by_iri),
            "top_instruments": by_iri.most_common(10),
            "top_targets": by_target.most_common(10),
        }

    # Spot-verify up to 30 internal faults against raw HTML to check if target id exists ANYWHERE in the raw file
    int_path = results_dir / "internal-faults.csv"
    if int_path.exists():
        with int_path.open(encoding="utf-8") as f:
            rows = list(csv.DictReader(f))
        in_raw_predpis = 0
        truly_missing = 0
        sample = rows[:30]
        for r in sample:
            y, n = r["iri"].split("/")
            hp = data_dir / "raw" / y / f"{n}.html"
            if not hp.exists():
                continue
            html = hp.read_text(encoding="utf-8")
            idx = html.find('id="predpis"')
            body = html[idx:] if idx != -1 else html
            if f'id="{r["target"]}"' in body:
                in_raw_predpis += 1
            else:
                truly_missing += 1
        report["internal_fault_raw_spot_check"] = {
            "checked": len(sample),
            "truly_missing_from_raw_html": truly_missing,
            "present_in_raw_html_parser_bug": in_raw_predpis,
        }

    return report


def main():
    ci_mode = "--ci" in sys.argv
    data_dir = Path("data")
    results_dir = Path("results")

    sound_errs = check_lean_soundness()
    golden_errs = [] if ci_mode else check_golden_corpus(data_dir)
    clusters = audit_fault_clusters(data_dir, results_dir)

    print("=== LEAN SOUNDNESS GATE ===")
    print("PASS (0 sorry/axiom/native_decide)" if not sound_errs else f"FAIL: {sound_errs}")

    if not ci_mode:
        print("\n=== GOLDEN CORPUS REGRESSION TESTS ===")
        print("PASS (all 6 core codes + 2 controls)" if not golden_errs else f"FAIL: {golden_errs}")

    print("\n=== FAULT CLUSTER & RAW-HTML SPOT AUDIT ===")
    print(json.dumps(clusters, indent=2, ensure_ascii=False))

    if sound_errs or golden_errs:
        sys.exit(1)


if __name__ == "__main__":
    main()
