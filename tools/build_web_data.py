#!/usr/bin/env python3
"""
Builds enriched static JSON data bundles for the SvelteKit site (`web/src/lib/data/`)
from `results/*.csv`, `results/counts.json`, `results/plain-cross-counts.json` (if present),
`SkLaw/*.lean` theorem counts, and `data/year_catalog.json` (if present),
and records a longitudinal snapshot entry in `results/history.jsonl`.

Zero external dependencies (Python 3 stdlib only).
"""

from __future__ import annotations

import argparse
import csv
import datetime
import json
from collections import Counter, defaultdict
from pathlib import Path


def slovlex_url(iri: str) -> str:
    y, n = iri.split("/")
    return f"https://www.slov-lex.sk/ezbierky/pravne-predpisy/SK/ZZ/{y}/{n}/"


def load_catalog(data_dir: Path) -> dict[str, dict]:
    p = data_dir / "year_catalog.json"
    if not p.exists():
        return {}
    return json.loads(p.read_text(encoding="utf-8"))


def act_meta(catalog: dict[str, dict], iri: str) -> tuple[str, str, str]:
    m = catalog.get(iri)
    if m:
        return m.get("citation", iri), m.get("title", ""), m.get("kind", "other")
    y, n = iri.split("/")
    return f"{n}/{y} Z. z.", "", "other"


def load_csv(path: Path) -> list[dict]:
    if not path.exists():
        return []
    with path.open(encoding="utf-8") as f:
        return list(csv.DictReader(f))


def count_theorems(path: Path) -> int:
    if not path.exists():
        return 0
    return sum(
        1
        for line in path.read_text(encoding="utf-8").splitlines()
        if line.lstrip().startswith(("theorem ", "private theorem ", "protected theorem "))
    )


def update_history(results_dir: Path, snapshot_date: str, counts: dict) -> list[dict]:
    hist_path = results_dir / "history.jsonl"
    entries: dict[str, dict] = {}
    if hist_path.exists():
        for line in hist_path.read_text(encoding="utf-8").splitlines():
            if line.strip():
                rec = json.loads(line)
                entries[rec["date"]] = rec

    entries[snapshot_date] = {
        "date": snapshot_date,
        "catalog_total_acts": counts.get("catalog_total_acts", 0),
        "catalog_repealed_acts": counts.get("catalog_repealed_acts", 0),
        "instruments": counts.get("instruments", 0),
        "sections": counts.get("sections", 0),
        "subdivisions": counts.get("subdivisions", 0),
        "tagged_internal_faults": counts.get("tagged_internal_faults", 0),
        "tagged_repealed_external_refs": counts.get("tagged_repealed_external_refs", 0),
        "plain_int_faults": counts.get("plain_int_faults", 0),
        "duplicate_sections": counts.get("duplicate_sections", 0),
        "cross_anchor_faults": counts.get("cross_anchor_faults", 0),
        "plain_cross_faults": counts.get("plain_cross_faults", 0),
    }

    ordered = [entries[d] for d in sorted(entries.keys())]
    hist_path.write_text(
        "\n".join(json.dumps(r, ensure_ascii=False) for r in ordered) + "\n",
        encoding="utf-8",
    )
    return ordered


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data-dir", type=Path, default=Path("data"))
    ap.add_argument("--results-dir", type=Path, default=Path("results"))
    ap.add_argument("--out-dir", type=Path, default=Path("web/src/lib/data"))
    ap.add_argument("--snapshot-date", default=datetime.date.today().isoformat())
    args = ap.parse_args()

    counts = json.loads((args.results_dir / "counts.json").read_text(encoding="utf-8"))

    # Layer 5: untagged plain-text cross-statute counts (default zeros if absent)
    plain_cross_counts: dict = {
        "plain_cross_refs": 0,
        "plain_cross_faults": 0,
        "plain_cross_citing_acts": 0,
        "plain_cross_faulty_acts": 0,
        "plain_cross_target_acts": 0,
    }
    plain_cross_counts_path = args.results_dir / "plain-cross-counts.json"
    if plain_cross_counts_path.exists():
        loaded_plain_cross = json.loads(
            plain_cross_counts_path.read_text(encoding="utf-8")
        )
        for key, value in loaded_plain_cross.items():
            try:
                plain_cross_counts[key] = int(value)
            except (TypeError, ValueError):
                plain_cross_counts[key] = value
    counts.update(plain_cross_counts)

    # Formal verification certificate counts: `theorem ` declarations.
    # SkLaw/AuditAxioms.lean is the axiom gate over these theorems and
    # declares no theorems of its own, so it contributes no count here.
    sklaw_dir = args.results_dir.parent / "SkLaw"
    if not sklaw_dir.exists():
        sklaw_dir = Path("SkLaw")
    meta_theorems = count_theorems(sklaw_dir / "Proofs.lean") + count_theorems(
        sklaw_dir / "GapCert.lean"
    )
    mem_linear_proofs = (
        count_theorems(sklaw_dir / "VerifyFaults.lean")
        + count_theorems(sklaw_dir / "VerifyPlainCross.lean")
        + count_theorems(sklaw_dir / "VerifyPlainCrossLarge1.lean")
        + count_theorems(sklaw_dir / "VerifyPlainCrossLarge2.lean")
        + count_theorems(sklaw_dir / "VerifyCrossTop.lean")
        + count_theorems(sklaw_dir / "VerifyPlainInternalTop.lean")
        + count_theorems(sklaw_dir / "VerifyExternalFaults.lean")
    )
    gaps_dir = sklaw_dir / "VerifyGaps"
    gap_theorems = (
        sum(count_theorems(p) for p in sorted(gaps_dir.glob("*.lean")))
        if gaps_dir.exists()
        else 0
    )
    rules_dir = sklaw_dir / "Rules"
    rule_theorems = (
        sum(count_theorems(p) for p in sorted(rules_dir.glob("*.lean")))
        if rules_dir.exists()
        else 0
    )
    non_membership_proofs = mem_linear_proofs + gap_theorems
    plain_cross_theorems = count_theorems(sklaw_dir / "PlainCross.lean")
    act_theorems = int(counts.get("instruments", 0) or 0) * 7
    cross_theorems = int(counts.get("cross_theorems", 0) or 0)
    total_modules = sum(1 for _ in sklaw_dir.rglob("*.lean"))
    counts["meta_theorems"] = meta_theorems
    counts["mem_linear_proofs"] = mem_linear_proofs
    counts["gap_theorems"] = gap_theorems
    counts["non_membership_proofs"] = non_membership_proofs
    counts["rule_theorems"] = rule_theorems
    counts["plain_cross_theorems"] = plain_cross_theorems
    counts["total_modules"] = total_modules
    counts["total_theorems"] = (
        act_theorems
        + cross_theorems
        + plain_cross_theorems
        + non_membership_proofs
        + meta_theorems
        + rule_theorems
    )

    gap_cert_counts: dict = {}
    gap_cert_path = args.results_dir / "gap-cert-counts.json"
    if gap_cert_path.exists():
        gap_cert_counts = json.loads(gap_cert_path.read_text(encoding="utf-8"))
        counts["unique_targets_certified"] = int(
            gap_cert_counts.get("total_unique_targets_certified", 0) or 0
        )

    precision_audit: dict | None = None
    precision_path = args.results_dir / "precision-audit.json"
    if precision_path.exists():
        raw_prec = json.loads(precision_path.read_text(encoding="utf-8"))
        strata_summary = []
        for code in ("A", "B", "C", "D", "E", "F"):
            st = raw_prec.get("strata", {}).get(code)
            if not st:
                continue
            pp = st.get("parser_precision", {})
            sp = st.get("substantive_precision", {})
            strata_summary.append({
                "code": code,
                "label": st.get("label", code),
                "N": st.get("population_N", 0),
                "n": st.get("sample_n", 0),
                "is_census": st.get("kind") == "census",
                "parser_k": pp.get("k", 0),
                "parser_p": pp.get("p", 1.0),
                "substantive_k": sp.get("k", 0),
                "substantive_p": sp.get("p", 0.0),
                "substantive_ci95": sp.get("wilson95", [0.0, 0.0]),
            })
        ov = raw_prec.get("overall", {})
        precision_audit = {
            "seed": raw_prec.get("seed", 20261210),
            "population_N": ov.get("population_N", 0),
            "sampled_n": ov.get("sampled_n", 0),
            "parser_precision": ov.get("parser_precision", {}),
            "substantive_precision": ov.get("substantive_precision", {}),
            "context_counts": ov.get("context_counts", {}),
            "why_counts": ov.get("why_counts", {}),
            "strata": strata_summary,
        }

    build_telemetry: dict | None = None
    build_path = args.results_dir / "build.json"
    if build_path.exists():
        build_telemetry = json.loads(build_path.read_text(encoding="utf-8"))

    labour_theorems = count_theorems(rules_dir / "LabourCode.lean")
    tax_theorems = count_theorems(rules_dir / "TaxAct.lean")
    criminal_theorems = count_theorems(rules_dir / "CriminalCode.lean")
    l3_pilot = {
        "iri": "2001/311",
        "citation": "311/2001 Z. z.",
        "sections": "§ 62, § 76",
        "module": "SkLaw.Rules.LabourCode",
        "theorems_total": labour_theorems,
        "general_theorems": 33,
        "boundary_theorems": 11,
        "url": slovlex_url("2001/311"),
    }
    l3_tax_pilot = {
        "iri": "2003/595",
        "citation": "595/2003 Z. z.",
        "sections": "§ 11, § 15, § 33, § 43, § 46a, § 46b",
        "module": "SkLaw.Rules.TaxAct",
        "theorems_total": tax_theorems,
        "general_theorems": 59,
        "boundary_theorems": 18,
        "url": slovlex_url("2003/595"),
    }
    l3_criminal_pilot = {
        "iri": "2005/300",
        "citation": "300/2005 Z. z.",
        "sections": "§ 10, § 11, § 38, § 39, § 41, § 125",
        "module": "SkLaw.Rules.CriminalCode",
        "theorems_total": criminal_theorems,
        "general_theorems": 17,
        "boundary_theorems": 16,
        "url": slovlex_url("2005/300"),
    }

    catalog = load_catalog(args.data_dir)
    history = update_history(args.results_dir, args.snapshot_date, counts)

    int_rows = load_csv(args.results_dir / "internal-faults.csv")
    dup_rows = load_csv(args.results_dir / "duplicate-sections.csv")
    plain_int_rows = load_csv(args.results_dir / "plain-internal-faults.csv")
    plain_ext_rows = load_csv(args.results_dir / "plain-external-faults.csv")
    rep_ext_rows = load_csv(args.results_dir / "repealed-external-refs.csv")
    cross_anchor_rows = load_csv(args.results_dir / "cross-anchor-faults.csv")
    plain_cross_rows = load_csv(args.results_dir / "plain-cross-anchor-faults.csv")

    # Enrich tagged internal faults
    internal_faults = []
    for r in int_rows:
        cit, title, kind = act_meta(catalog, r["iri"])
        internal_faults.append({
            "iri": r["iri"],
            "year": int(r["iri"].split("/")[0]),
            "citation": cit,
            "title": title,
            "kind": kind,
            "site": r["site"],
            "target": r["target"],
            "url": slovlex_url(r["iri"]),
        })

    # Enrich duplicate sections
    duplicate_sections = []
    for r in dup_rows:
        cit, title, kind = act_meta(catalog, r["iri"])
        duplicate_sections.append({
            "iri": r["iri"],
            "year": int(r["iri"].split("/")[0]),
            "citation": cit,
            "title": title,
            "kind": kind,
            "ctx": r["ctx"],
            "label": r["label"],
            "id": r["id"],
            "url": slovlex_url(r["iri"]),
        })

    # Enrich plain external faults
    plain_external_faults = []
    for r in plain_ext_rows:
        cit, title, kind = act_meta(catalog, r["iri"])
        plain_external_faults.append({
            "iri": r["iri"],
            "year": int(r["iri"].split("/")[0]),
            "citation": cit,
            "title": title,
            "site": r["site"],
            "target": r["target"],
            "url": slovlex_url(r["iri"]),
        })

    # Enrich plain internal faults (compact table + post-1993 count)
    plain_internal_faults = []
    post_1993_plain_faults = 0
    plain_by_iri: Counter[str] = Counter()
    plain_by_decade: Counter[str] = Counter()
    for r in plain_int_rows:
        iri = r["iri"]
        year = int(iri.split("/")[0])
        if year >= 1993:
            post_1993_plain_faults += 1
        plain_by_iri[iri] += 1
        plain_by_decade[f"{(year // 10) * 10}s"] += 1
        cit, title, kind = act_meta(catalog, iri)
        plain_internal_faults.append({
            "iri": iri,
            "year": year,
            "citation": cit,
            "title": title[:140],
            "kind": kind,
            "site": r["site"],
            "target": r["target"],
        })

    # Enrich cross-statute anchor faults (link to an existing act, but the #anchor is missing there)
    cross_anchor_faults = []
    cross_by_target: Counter[str] = Counter()
    cross_target_citers: dict[str, set[str]] = defaultdict(set)
    for r in cross_anchor_rows:
        iri = r["iri"]
        target_iri = r["target_iri"]
        cit, title, _kind = act_meta(catalog, iri)
        t_cit, t_title, _t_kind = act_meta(catalog, target_iri)
        cross_by_target[target_iri] += 1
        cross_target_citers[target_iri].add(iri)
        cross_anchor_faults.append({
            "iri": iri,
            "year": int(iri.split("/")[0]),
            "citation": cit,
            "title": title,
            "site": r["site"],
            "target_iri": target_iri,
            "target_citation": t_cit,
            "target_title": t_title,
            "target_anchor": r["target_anchor"],
            "url": slovlex_url(iri),
            "target_url": slovlex_url(target_iri),
        })

    # Enrich Layer 5 untagged plain-text cross-statute anchor faults,
    # identically to cross_anchor_faults (plus kind, camelCase target keys)
    plain_cross_faults = []
    plain_cross_by_target: Counter[str] = Counter()
    plain_cross_target_citers: dict[str, set[str]] = defaultdict(set)
    for r in plain_cross_rows:
        iri = r.get("iri") or ""
        target_iri = r.get("target_iri") or ""
        if not iri or not target_iri:
            continue
        cit, title, kind = act_meta(catalog, iri)
        t_cit, t_title, _t_kind = act_meta(catalog, target_iri)
        plain_cross_by_target[target_iri] += 1
        plain_cross_target_citers[target_iri].add(iri)
        plain_cross_faults.append({
            "iri": iri,
            "year": int(iri.split("/")[0]),
            "citation": cit,
            "title": title,
            "kind": kind,
            "site": r.get("site", ""),
            "targetIri": target_iri,
            "targetCitation": t_cit,
            "targetTitle": t_title,
            "targetAnchor": r.get("target_anchor", ""),
            "url": slovlex_url(iri),
            "targetUrl": slovlex_url(target_iri),
        })

    plain_cross_faults_by_target = []
    for target_iri, cnt in plain_cross_by_target.most_common(20):
        t_cit, t_title, _t_kind = act_meta(catalog, target_iri)
        plain_cross_faults_by_target.append({
            "iri": target_iri,
            "citation": t_cit,
            "title": t_title,
            "fault_count": cnt,
            "citing_acts": len(plain_cross_target_citers[target_iri]),
            "url": slovlex_url(target_iri),
        })

    cross_anchor_faults_by_target = []
    for target_iri, cnt in cross_by_target.most_common(20):
        t_cit, t_title, _t_kind = act_meta(catalog, target_iri)
        cross_anchor_faults_by_target.append({
            "iri": target_iri,
            "citation": t_cit,
            "title": t_title,
            "fault_count": cnt,
            "citing_acts": len(cross_target_citers[target_iri]),
            "url": slovlex_url(target_iri),
        })

    # Aggregate repealed external references by target repealed statute
    rep_target_counts: Counter[str] = Counter()
    rep_target_citers: dict[str, set[str]] = defaultdict(set)
    for r in rep_ext_rows:
        t = r["target_repealed_iri"]
        rep_target_counts[t] += 1
        rep_target_citers[t].add(r["iri"])

    repealed_by_target = []
    for target_iri, cnt in rep_target_counts.most_common():
        cit, title, kind = act_meta(catalog, target_iri)
        citers = sorted(rep_target_citers[target_iri])
        repealed_by_target.append({
            "iri": target_iri,
            "year": int(target_iri.split("/")[0]),
            "citation": cit,
            "title": title,
            "kind": kind,
            "ref_count": cnt,
            "citing_acts": len(citers),
            "sample_citers": citers[:5],
            "url": slovlex_url(target_iri),
        })

    top_faulty_acts = []
    for iri, cnt in plain_by_iri.most_common(30):
        cit, title, kind = act_meta(catalog, iri)
        top_faulty_acts.append({
            "iri": iri,
            "year": int(iri.split("/")[0]),
            "citation": cit,
            "title": title,
            "kind": kind,
            "fault_count": cnt,
            "url": slovlex_url(iri),
        })

    summary = {
        "snapshot_date": args.snapshot_date,
        "counts": counts,
        "post_1993_plain_int_faults": post_1993_plain_faults,
        "unique_repealed_targets_cited": len(repealed_by_target),
        "history": history,
        "plain_by_decade": sorted(plain_by_decade.items()),
        "top_repealed_targets": repealed_by_target[:25],
        "top_faulty_acts": top_faulty_acts,
        "cross_anchor_faults_by_target": cross_anchor_faults_by_target,
        "plain_cross_faults_by_target": plain_cross_faults_by_target,
        "plainCrossFaults": plain_cross_faults[:10],
        "gap_cert_counts": gap_cert_counts,
        "precision_audit": precision_audit,
        "l3_pilot": l3_pilot,
        "l3_tax_pilot": l3_tax_pilot,
        "l3_criminal_pilot": l3_criminal_pilot,
        "build_telemetry": build_telemetry,
        "notable_cases": [
            {
                "iri": "2005/300",
                "citation": "300/2005 Z. z.",
                "name": "Trestný zákon (Criminal Code)",
                "site": "§ 39 ods. 3 písm. a)",
                "target": "§ 425 ods. 2",
                "kind": "Plain-text internal fault",
                "explanation": "Cites \"neľudskosti podľa § 425 ods. 2\" for extraordinary sentence reduction, but § 425 (Neľudskosť) has no ods. 2 — it is a single unnumbered paragraph.",
                "url": slovlex_url("2005/300"),
            },
            {
                "iri": "2005/300",
                "citation": "300/2005 Z. z.",
                "name": "Trestný zákon (Criminal Code)",
                "site": "§ 135d ods. 1 písm. a)",
                "target": "§ 135 ods. 2",
                "kind": "Plain-text internal fault",
                "explanation": "The active drug-quantity threshold definition cites \"v § 135 ods. 2\", but § 135 no longer exists in the consolidated Criminal Code after being replaced by § 135a–135d.",
                "url": slovlex_url("2005/300"),
            },
            {
                "iri": "2005/301",
                "citation": "301/2005 Z. z.",
                "name": "Trestný poriadok (Criminal Procedure Code)",
                "site": "§ 567a ods. 1",
                "target": "§ 12 ods. 1 písm. b)",
                "kind": "Tagged internal fault",
                "explanation": "Carries a broken Slov-Lex hyperlink pointing to #paragraf-12.odsek-1.pismeno-b, which does not exist in the consolidated statute.",
                "url": slovlex_url("2005/301"),
            },
            {
                "iri": "1976/50",
                "citation": "50/1976 Zb.",
                "name": "Stavebný zákon (1976 Building Act)",
                "site": "526 active references",
                "target": "Repealed statute",
                "kind": "Repealed external reference",
                "explanation": "The most frequently cited repealed statute in live Slovak law, still referenced 526 times across active laws, regulations, and footnotes.",
                "url": slovlex_url("1976/50"),
            },
        ],
    }

    faults = {
        "internal_faults": internal_faults,
        "duplicate_sections": duplicate_sections,
        "plain_external_faults": plain_external_faults,
        "plain_internal_faults": plain_internal_faults,
        "repealed_by_target": repealed_by_target,
        "cross_anchor_faults": cross_anchor_faults,
        "plainCrossFaults": plain_cross_faults,
    }

    args.out_dir.mkdir(parents=True, exist_ok=True)
    static_data_dir = args.out_dir.parent.parent.parent / "static" / "data"
    static_data_dir.mkdir(parents=True, exist_ok=True)
    (args.out_dir / "summary.json").write_text(
        json.dumps(summary, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
    )
    (static_data_dir / "faults.json").write_text(
        json.dumps(faults, ensure_ascii=False, separators=(",", ":")), encoding="utf-8"
    )
    print(
        f"[web-data] Wrote {args.out_dir}/summary.json and {static_data_dir}/faults.json "
        f"({len(plain_internal_faults)} plain faults, {len(cross_anchor_faults)} cross-anchor faults, "
        f"{len(plain_cross_faults)} plain-cross faults, "
        f"{counts.get('total_theorems', 0)} total theorems, "
        f"{len(repealed_by_target)} repealed targets, "
        f"{len(history)} history snapshots)"
    )


if __name__ == "__main__":
    main()
