#!/usr/bin/env python3
"""
Verification, golden-corpus regression tests, Lean soundness gate, and raw-source fault auditor.

Checks:
1. Lean soundness gate: zero `sorry`, `axiom`, or `native_decide` in any `.lean` file.
2. Golden corpus assertions against raw Slov-Lex HTML (6 core codes + 2 control acts, plus
   cross-anchor, plain-text internal fault, and duplicate-section regression cases).
3. Fault cluster analysis & raw-HTML verification of reported dangling internal/footnote/external
   and cross-statute anchor faults.
4. Plain-cross consistency: `plain_cross_faults` in `results/plain-cross-counts.json` agrees with
   the row count of `results/plain-cross-anchor-faults.csv`, plus (non-CI, when `data/raw` exists)
   full raw-HTML verification of every plain-cross row.
5. Theorem census: exact `theorem` declaration counts for Proofs, VerifyFaults, PlainCross,
   Acts shards, and Cross shards, plus the total.
"""

from __future__ import annotations

import csv
import json
import random
import re
import sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from fetch_slovlex import classify_title
from parse_slovlex import parse_instrument_html


FORBIDDEN_LEAN_RE = re.compile(r"\b(sorry|axiom|native_decide)\b")
THEOREM_RE = re.compile(r"(?m)^[ \t]*(?:private[ \t]+|protected[ \t]+)?theorem[ \t]")
LEAN_TOKEN_RE = re.compile(r"/-|-/|--|\"|\n")

REQUIRED_LEAN_FILES = [
    Path("SkLaw/Proofs.lean"),
    Path("SkLaw/GapCert.lean"),
    Path("SkLaw/Rules/LabourCode.lean"),
    Path("SkLaw/Rules/TaxAct.lean"),
    Path("SkLaw/Rules/CriminalCode.lean"),
    Path("SkLaw/VerifyFaults.lean"),
    Path("SkLaw/VerifyPlainCross.lean"),
    Path("SkLaw/VerifyPlainCrossLarge1.lean"),
    Path("SkLaw/VerifyPlainCrossLarge2.lean"),
    Path("SkLaw/VerifyCrossTop.lean"),
    Path("SkLaw/VerifyPlainInternalTop.lean"),
    Path("SkLaw/VerifyExternalFaults.lean"),
    Path("SkLaw/VerifyGaps/External.lean"),
    Path("SkLaw/PlainCross.lean"),
    Path("SkLaw/AuditAxioms.lean"),
]


def _escaped(text: str, pos: int) -> bool:
    backslashes = 0
    i = pos - 1
    while i >= 0 and text[i] == "\\":
        backslashes += 1
        i -= 1
    return backslashes % 2 == 1


def _strip_lean_comments_and_strings(text: str) -> str:
    """Return `text` with Lean comments and string literals blanked out.

    Line comments, (nested) block comments, and double-quoted string
    literals are removed so the soundness scan only sees declaration and
    tactic syntax. Newlines inside removed spans are preserved.
    """
    parts: list[str] = []
    segment_start = 0
    state = None
    depth = 0
    for m in LEAN_TOKEN_RE.finditer(text):
        tok = m.group(0)
        if state is None:
            if tok == "--":
                parts.append(text[segment_start:m.start()])
                state = "line"
            elif tok == "/-":
                parts.append(text[segment_start:m.start()])
                state = "block"
                depth = 1
            elif tok == '"':
                parts.append(text[segment_start:m.start()])
                parts.append(" ")
                state = "string"
        elif state == "line":
            if tok == "\n":
                parts.append("\n")
                state = None
                segment_start = m.end()
        elif state == "block":
            if tok == "\n":
                parts.append("\n")
            elif tok == "/-":
                depth += 1
            elif tok == "-/":
                depth -= 1
                if depth == 0:
                    state = None
                    segment_start = m.end()
        elif state == "string":
            if tok == "\n":
                parts.append("\n")
            elif tok == '"' and not _escaped(text, m.start()):
                state = None
                segment_start = m.end()
    if state is None:
        parts.append(text[segment_start:])
    return "".join(parts)


def check_lean_soundness() -> list[str]:
    errors = []
    for f in REQUIRED_LEAN_FILES:
        if not f.exists():
            errors.append(f"{f}: missing required Lean verification layer")
    lean_files = list(Path("SkLaw").rglob("*.lean")) + [Path("SkLaw.lean")]
    for f in lean_files:
        if not f.exists():
            continue
        text = f.read_text(encoding="utf-8")
        scanned = _strip_lean_comments_and_strings(text)
        for m in FORBIDDEN_LEAN_RE.finditer(scanned):
            errors.append(f"{f}: forbidden token '{m.group(1)}'")
    return errors


def count_theorems(path: Path) -> int:
    if not path.exists():
        return 0
    scanned = _strip_lean_comments_and_strings(path.read_text(encoding="utf-8"))
    return len(THEOREM_RE.findall(scanned))


def theorem_counts() -> dict:
    counts = {
        "SkLaw/Proofs.lean": count_theorems(Path("SkLaw/Proofs.lean")),
        "SkLaw/GapCert.lean": count_theorems(Path("SkLaw/GapCert.lean")),
        "SkLaw/Rules/LabourCode.lean": count_theorems(Path("SkLaw/Rules/LabourCode.lean")),
        "SkLaw/Rules/TaxAct.lean": count_theorems(Path("SkLaw/Rules/TaxAct.lean")),
        "SkLaw/Rules/CriminalCode.lean": count_theorems(Path("SkLaw/Rules/CriminalCode.lean")),
        "SkLaw/VerifyFaults.lean": count_theorems(Path("SkLaw/VerifyFaults.lean")),
        "SkLaw/VerifyPlainCross.lean": count_theorems(Path("SkLaw/VerifyPlainCross.lean")),
        "SkLaw/VerifyPlainCrossLarge1.lean": count_theorems(Path("SkLaw/VerifyPlainCrossLarge1.lean")),
        "SkLaw/VerifyPlainCrossLarge2.lean": count_theorems(Path("SkLaw/VerifyPlainCrossLarge2.lean")),
        "SkLaw/VerifyCrossTop.lean": count_theorems(Path("SkLaw/VerifyCrossTop.lean")),
        "SkLaw/VerifyPlainInternalTop.lean": count_theorems(Path("SkLaw/VerifyPlainInternalTop.lean")),
        "SkLaw/VerifyExternalFaults.lean": count_theorems(Path("SkLaw/VerifyExternalFaults.lean")),
        "SkLaw/PlainCross.lean": count_theorems(Path("SkLaw/PlainCross.lean")),
    }
    acts_dir = Path("SkLaw/Acts")
    counts["SkLaw/Acts/Shard*.lean"] = sum(
        count_theorems(p) for p in sorted(acts_dir.glob("Shard*.lean"))
    )
    cross_dir = Path("SkLaw/Cross")
    counts["SkLaw/Cross/Cross*.lean"] = sum(
        count_theorems(p) for p in sorted(cross_dir.glob("Cross*.lean"))
    )
    gaps_dir = Path("SkLaw/VerifyGaps")
    counts["SkLaw/VerifyGaps/*.lean"] = sum(
        count_theorems(p) for p in sorted(gaps_dir.glob("*.lean"))
    ) if gaps_dir.exists() else 0
    counts["total"] = sum(counts.values())
    return counts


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

    # Cross-anchor extraction: 1964/40 (Civil Code) must carry many cross-statute anchor links
    p = data_dir / "raw" / "1964" / "40.html"
    if p.exists() and "1964/40" in catalog:
        m = catalog["1964/40"]
        kind, _ = classify_title(m["title"])
        inst = parse_instrument_html(p.read_text(encoding="utf-8"), "1964/40", m["citation"], m["title"], kind, "")
        if len(inst.cross_anchor_refs) < 20:
            errors.append(f"Golden 1964/40: expected >= 20 cross_anchor_refs, got {len(inst.cross_anchor_refs)}")

    # Plain-text internal faults: 2005/300 must report both known Criminal Code defects
    p = data_dir / "raw" / "2005" / "300.html"
    if p.exists() and "2005/300" in catalog:
        m = catalog["2005/300"]
        kind, _ = classify_title(m["title"])
        inst = parse_instrument_html(p.read_text(encoding="utf-8"), "2005/300", m["citation"], m["title"], kind, "")
        aset = set(inst.anchors)
        plain_faults = {(s, t) for s, t in inst.plain_int_refs if t not in aset}
        for expected in (
            ("paragraf-39.odsek-3.pismeno-a", "paragraf-425.odsek-2"),
            ("paragraf-135d.odsek-1.pismeno-a", "paragraf-135.odsek-2"),
        ):
            if expected not in plain_faults:
                errors.append(f"Golden 2005/300: missing expected plain-text internal fault {expected}")

    # Duplicate sections: 1991/455 (Trade Licensing Act) must report duplicate § 80e
    p = data_dir / "raw" / "1991" / "455.html"
    if p.exists() and "1991/455" in catalog:
        m = catalog["1991/455"]
        kind, _ = classify_title(m["title"])
        inst = parse_instrument_html(p.read_text(encoding="utf-8"), "1991/455", m["citation"], m["title"], kind, "")
        if not any(label == "§ 80e" for _ctx, label, _id in inst.duplicate_sections):
            errors.append(
                f"Golden 1991/455: expected duplicate section '§ 80e', got {inst.duplicate_sections[:5]}"
            )

    return errors


def _evenly_spaced(rows: list[dict], limit: int) -> list[dict]:
    if len(rows) <= limit:
        return rows
    step = len(rows) / limit
    return [rows[int(i * step)] for i in range(limit)]


def audit_cross_anchor_faults(data_dir: Path, results_dir: Path) -> dict:
    path = results_dir / "cross-anchor-faults.csv"
    if not path.exists():
        return {}
    with path.open(encoding="utf-8") as f:
        rows = list(csv.DictReader(f))

    by_citing = Counter(r["iri"] for r in rows)
    by_target = Counter(r["target_iri"] for r in rows)
    summary = {
        "total": len(rows),
        "unique_instruments": len(by_citing),
        "unique_target_acts": len(by_target),
        "top_instruments": by_citing.most_common(10),
        "top_targets": Counter(f'{r["target_iri"]}#{r["target_anchor"]}' for r in rows).most_common(10),
        "top_target_acts": by_target.most_common(10),
        "top_citing_acts": by_citing.most_common(10),
    }

    # Spot-check against the TARGET act's raw HTML (#predpis .. footer)
    truly_missing = 0
    parser_bug = 0
    checked = 0
    for r in _evenly_spaced(rows, 50):
        y, n = r["target_iri"].split("/")
        hp = data_dir / "raw" / y / f"{n}.html"
        if not hp.exists():
            continue
        html = hp.read_text(encoding="utf-8")
        idx = html.find('id="predpis"')
        body = html[idx:] if idx != -1 else html
        idx_footer = body.find('<div id="footer"')
        if idx_footer != -1:
            body = body[:idx_footer]
        checked += 1
        if f'id="{r["target_anchor"]}"' in body:
            parser_bug += 1
        else:
            truly_missing += 1
    spot = {
        "checked": checked,
        "truly_missing_from_target_html": truly_missing,
        "present_in_target_html_parser_bug": parser_bug,
    }
    return {"summary": summary, "spot_check": spot}


def check_plain_cross_results(results_dir: Path) -> list[str]:
    errors = []
    counts_path = results_dir / "plain-cross-counts.json"
    csv_path = results_dir / "plain-cross-anchor-faults.csv"
    if not counts_path.exists():
        errors.append(f"Missing {counts_path}: plain-cross counts file not found")
    if not csv_path.exists():
        errors.append(f"Missing {csv_path}: plain-cross anchor faults file not found")
    if errors:
        return errors
    try:
        counts = json.loads(counts_path.read_text(encoding="utf-8"))
    except (OSError, ValueError) as exc:
        return [f"{counts_path}: unreadable plain-cross counts: {exc}"]
    expected = counts.get("plain_cross_faults") if isinstance(counts, dict) else None
    if not isinstance(expected, int) or isinstance(expected, bool):
        errors.append(f"{counts_path}: plain_cross_faults must be an integer, got {expected!r}")
        return errors
    with csv_path.open(encoding="utf-8") as f:
        row_count = sum(1 for _ in csv.DictReader(f))
    if expected != row_count:
        errors.append(
            f"Plain-cross mismatch: plain_cross_faults={expected} in {counts_path} "
            f"!= {row_count} rows in {csv_path}"
        )
    return errors


def audit_plain_cross_raw_html(data_dir: Path, results_dir: Path) -> dict:
    """Verify every plain-cross row against the target act's raw HTML.

    A row is a false positive when `id="<target_anchor>"` is present in
    `data/raw/<target_year>/<target_number>.html`. Rows whose raw file is
    missing are counted separately and are not false positives.
    """
    path = results_dir / "plain-cross-anchor-faults.csv"
    if not path.exists():
        return {}
    with path.open(encoding="utf-8") as f:
        rows = list(csv.DictReader(f))
    cache = {}
    checked = 0
    false_positives = 0
    missing = 0
    examples = []
    for r in rows:
        target_iri = r.get("target_iri", "")
        target_anchor = r.get("target_anchor", "")
        if "/" not in target_iri or not target_anchor:
            missing += 1
            continue
        if target_iri not in cache:
            ty, tn = target_iri.split("/", 1)
            hp = data_dir / "raw" / ty / f"{tn}.html"
            cache[target_iri] = hp.read_text(encoding="utf-8") if hp.exists() else None
        html = cache[target_iri]
        if html is None:
            missing += 1
            continue
        checked += 1
        needle = 'id="' + target_anchor + '"'
        if needle in html:
            false_positives += 1
            if len(examples) < 10:
                examples.append(f"{target_iri}#{target_anchor} (cited from {r.get('iri', '')})")
    return {
        "total_rows": len(rows),
        "checked": checked,
        "missing_raw_files": missing,
        "absent_from_raw_html": checked - false_positives,
        "false_positives": false_positives,
        "false_positive_examples": examples,
    }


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

    # Deterministic plain-internal spot-verify: 50 rows (seed 42) against raw HTML.
    plain_path = results_dir / "plain-internal-faults.csv"
    if plain_path.exists():
        with plain_path.open(encoding="utf-8") as f:
            plain_rows = list(csv.DictReader(f))
        sample = random.Random(42).sample(plain_rows, min(50, len(plain_rows)))
        checked = 0
        truly_missing = 0
        parser_bug = 0
        for r in sample:
            iri = r.get("iri", "")
            target = r.get("target", "")
            if "/" not in iri or not target:
                continue
            y, n = iri.split("/", 1)
            hp = data_dir / "raw" / y / f"{n}.html"
            if not hp.exists():
                continue
            html = hp.read_text(encoding="utf-8")
            idx = html.find('id="predpis"')
            body = html[idx:] if idx != -1 else html
            checked += 1
            if f'id="{target}"' in body:
                parser_bug += 1
            else:
                truly_missing += 1
        report["plain_internal_raw_spot_check"] = {
            "checked": checked,
            "truly_missing_from_raw_html": truly_missing,
            "present_in_raw_html_parser_bug": parser_bug,
        }

    cross = audit_cross_anchor_faults(data_dir, results_dir)
    if cross:
        report["cross-anchor-faults.csv"] = cross["summary"]
        report["cross_anchor_raw_spot_check"] = cross["spot_check"]

    return report


def main():
    ci_mode = "--ci" in sys.argv
    data_dir = Path("data")
    results_dir = Path("results")

    sound_errs = check_lean_soundness()
    golden_errs = [] if ci_mode else check_golden_corpus(data_dir)
    plain_cross_errs = check_plain_cross_results(results_dir)
    counts = theorem_counts()
    plain_cross_raw = {}
    if not ci_mode and (data_dir / "raw").exists():
        plain_cross_raw = audit_plain_cross_raw_html(data_dir, results_dir)
        if plain_cross_raw.get("false_positives"):
            plain_cross_errs.append(
                "Plain-cross raw-HTML verification failed: "
                f"{plain_cross_raw['false_positives']} false positive(s) present in raw HTML: "
                f"{plain_cross_raw.get('false_positive_examples', [])[:3]}"
            )
    clusters = audit_fault_clusters(data_dir, results_dir)
    spot_errs = []
    if not ci_mode and (data_dir / "raw").exists():
        plain_internal_spot = clusters.get("plain_internal_raw_spot_check") or {}
        if plain_internal_spot.get("present_in_raw_html_parser_bug", 0) > 0:
            spot_errs.append(
                "Plain-internal raw-HTML spot check failed: "
                f"{plain_internal_spot['present_in_raw_html_parser_bug']} present_in_raw_html_parser_bug "
                f"(target id present in raw HTML) in plain_internal_raw_spot_check: {plain_internal_spot}"
            )
        cross_spot = clusters.get("cross_anchor_raw_spot_check") or {}
        if cross_spot.get("present_in_target_html_parser_bug", 0) > 0:
            spot_errs.append(
                "Cross-anchor raw-HTML spot check failed: "
                f"{cross_spot['present_in_target_html_parser_bug']} present_in_target_html_parser_bug "
                f"(target id present in raw HTML) in cross_anchor_raw_spot_check: {cross_spot}"
            )

    print("=== LEAN SOUNDNESS GATE ===")
    print("PASS (0 sorry/axiom/native_decide)" if not sound_errs else f"FAIL: {sound_errs}")
    for f in REQUIRED_LEAN_FILES:
        print(f"required Lean layer {f}: {'present' if f.exists() else 'MISSING'}")

    print("\n=== LEAN THEOREM COUNTS ===")
    for label in (
        "SkLaw/Proofs.lean",
        "SkLaw/VerifyFaults.lean",
        "SkLaw/VerifyPlainCross.lean",
        "SkLaw/VerifyCrossTop.lean",
        "SkLaw/VerifyPlainInternalTop.lean",
        "SkLaw/PlainCross.lean",
        "SkLaw/Acts/Shard*.lean",
        "SkLaw/Cross/Cross*.lean",
    ):
        print(f"{label}: {counts.get(label, 0)} theorem declarations")
    print(f"total kernel-checked theorems: {counts.get('total', 0)}")

    print("\n=== PLAIN-CROSS RESULTS ===")
    if plain_cross_errs:
        print(f"FAIL: {plain_cross_errs}")
    else:
        pc_counts_path = results_dir / "plain-cross-counts.json"
        pc_csv_path = results_dir / "plain-cross-anchor-faults.csv"
        pc_expected = json.loads(pc_counts_path.read_text(encoding="utf-8")).get("plain_cross_faults")
        with pc_csv_path.open(encoding="utf-8") as f:
            pc_rows = sum(1 for _ in csv.DictReader(f))
        print(
            f"PASS (plain_cross_faults={pc_expected} agrees with {pc_rows} rows "
            f"in plain-cross-anchor-faults.csv)"
        )
    if plain_cross_raw:
        print(
            f"plain-cross raw-HTML check over ALL rows: {plain_cross_raw['checked']} checked, "
            f"{plain_cross_raw['false_positives']} false positives, "
            f"{plain_cross_raw['missing_raw_files']} missing raw files"
        )
        if plain_cross_raw["false_positives"] == 0:
            print("PASS (100% of checked plain-cross faults absent from raw HTML; 0 false positives)")
        print(json.dumps(plain_cross_raw, indent=2, ensure_ascii=False))

    if not ci_mode:
        print("\n=== GOLDEN CORPUS REGRESSION TESTS ===")
        print("PASS (6 core codes + 2 controls + cross-anchor/plain-fault/duplicate cases)" if not golden_errs else f"FAIL: {golden_errs}")

    print("\n=== FAULT CLUSTER & RAW-HTML SPOT AUDIT ===")
    print(json.dumps(clusters, indent=2, ensure_ascii=False))
    if spot_errs:
        print(f"FAIL: {spot_errs}")

    if sound_errs or golden_errs or plain_cross_errs or spot_errs:
        sys.exit(1)


if __name__ == "__main__":
    main()
