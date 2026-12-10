#!/usr/bin/env python3
"""
Generates Lean 4 structural data and kernel-checked `by decide` reference theorems
from parsed Slov-Lex HTML instruments, plus machine-readable CSV/JSON reports.

Architecture:
- `SkLaw/Index.lean`: balanced `IdxTree String` of all Zbierka zákonov IRIs
  (chunked into <=256-leaf subtrees so Lean elaboration stays shallow & fast)
  and all repealed IRIs.
- `SkLaw/Acts/ShardNNN.lean`: sharded Lean modules, each containing ~20–40 instruments
  with four kernel-checked `by decide` theorems per instrument:
    1. `internal_faults_eq`   : exact list of dangling internal anchor references
    2. `footnote_faults_eq`   : exact list of dangling footnote references
    3. `external_faults_eq`   : exact list of external ZZ references absent from the Collection index
    4. `repealed_ext_verified`: proof that every claimed repealed external reference is in `repealedActsTree`
- `SkLaw.lean`: root module importing `Basic`, `Index`, and all shards.
- `results/`: machine-readable CSV fault tables + `counts.json`.
"""

from __future__ import annotations

import argparse
import csv
import json
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from parse_slovlex import ParsedInstrument, parse_instrument_html


def lean_str(s: str) -> str:
    """Escape a Python string as a Lean 4 string literal."""
    out = (
        s.replace("\\", "\\\\")
        .replace('"', '\\"')
        .replace("\n", "\\n")
        .replace("\r", "")
        .replace("\t", "\\t")
    )
    return f'"{out}"'


def build_tree_and_paths(items: list[str]) -> tuple[object, dict[str, list[bool]]]:
    """
    Build a balanced binary tree structure and exact bit-path map for O(log N) Lean lookup.
    Node representation: None (empty), str (leaf), or (left, right).
    """
    uniq = sorted(set(items))
    paths: dict[str, list[bool]] = {}

    def rec(arr: list[str], prefix: list[bool]):
        n = len(arr)
        if n == 0:
            return None
        if n == 1:
            paths[arr[0]] = list(prefix)
            return arr[0]
        mid = n // 2
        left = rec(arr[:mid], prefix + [False])
        right = rec(arr[mid:], prefix + [True])
        return (left, right)

    tree = rec(uniq, [])
    return tree, paths


def render_tree_inline(node) -> str:
    if node is None:
        return ".empty"
    if isinstance(node, str):
        return f"(.leaf {lean_str(node)})"
    left, right = node
    return f"(.node {render_tree_inline(left)} {render_tree_inline(right)})"


def render_chunked_tree(name: str, node, max_inline_depth: int = 7) -> list[str]:
    """
    Emit a large `IdxTree String` by splitting subtrees at `max_inline_depth` into
    helper `private def` chunks so Lean never hits recursion/expression depth limits.
    """
    lines: list[str] = []
    chunk_counter = [0]

    def tree_depth(n) -> int:
        if n is None or isinstance(n, str):
            return 0
        return 1 + max(tree_depth(n[0]), tree_depth(n[1]))

    def emit(n) -> str:
        if n is None:
            return ".empty"
        if isinstance(n, str):
            return f".leaf {lean_str(n)}"
        if tree_depth(n) <= max_inline_depth:
            return render_tree_inline(n)
        left_expr = emit(n[0])
        right_expr = emit(n[1])
        cid = chunk_counter[0]
        chunk_counter[0] += 1
        cname = f"{name}_c{cid}"
        lines.append(f"@[noinline] private def {cname} : IdxTree String := .node {left_expr} {right_expr}")
        return cname

    root_expr = emit(node)
    lines.append(f"@[noinline] def {name} : IdxTree String := {root_expr}")
    return lines


def render_chunked_list(name: str, elem_type: str, items: list[str], chunk_size: int = 80) -> tuple[list[str], str]:
    """Emit a list safely chunked so Lean never hits maxRecDepth on 500+ element lists."""
    if len(items) <= chunk_size:
        return [], "[" + ", ".join(items) + "]"
    lines: list[str] = []
    part_names: list[str] = []
    for i in range(0, len(items), chunk_size):
        pname = f"{name}_p{i // chunk_size}"
        part_names.append(pname)
        lines.append(f"@[noinline] private def {pname} : List {elem_type} := [" + ", ".join(items[i:i + chunk_size]) + "]")
    return lines, " ++ ".join(part_names)


def render_bool_list(bits: list[bool]) -> str:
    if not bits:
        return "[]"
    return "[" + ", ".join("true" if b else "false" for b in bits) + "]"


def render_ref_witness(site: str, target: str, path: list[bool]) -> str:
    return f"⟨{lean_str(site)}, {lean_str(target)}, {render_bool_list(path)}⟩"


def render_pair_list(pairs: list[tuple[str, str]]) -> str:
    if not pairs:
        return "[]"
    return "[" + ", ".join(f"({lean_str(a)}, {lean_str(b)})" for a, b in pairs) + "]"


def iri_to_ident(iri: str) -> str:
    y, n = iri.split("/")
    return f"act_{y}_{n}"


def generate_index_lean(
    out_path: Path,
    all_iris: list[str],
    repealed_iris: list[str],
) -> tuple[dict[str, list[bool]], dict[str, list[bool]]]:
    all_tree, all_paths = build_tree_and_paths(all_iris)
    rep_tree, rep_paths = build_tree_and_paths(repealed_iris)

    lines = [
        "import SkLaw.Basic",
        "",
        "/-! Generated by tools/generate_lean.py from Slov-Lex Zbierka zákonov catalog. Do not edit by hand. -/",
        "",
        "namespace SkLaw",
        "",
        f"def allActsCount : Nat := {len(all_paths)}",
        f"def repealedActsCount : Nat := {len(rep_paths)}",
        "",
    ]
    lines.extend(render_chunked_tree("allActsTree", all_tree, max_inline_depth=7))
    lines.append("")
    lines.extend(render_chunked_tree("repealedActsTree", rep_tree, max_inline_depth=7))
    lines.append("")
    lines.append("end SkLaw")
    lines.append("")

    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text("\n".join(lines), encoding="utf-8")
    return all_paths, rep_paths


def generate_shard_lean(
    shard_idx: int,
    instruments: list[ParsedInstrument],
    all_paths: dict[str, list[bool]],
    rep_paths: dict[str, list[bool]],
    out_dir: Path,
) -> tuple[str, dict]:
    mod_name = f"SkLaw.Acts.Shard{shard_idx:03d}"
    out_file = out_dir / f"Shard{shard_idx:03d}.lean"

    lines = [
        "import SkLaw.Basic",
        "import SkLaw.Index",
        "",
        f"/-! Generated shard {shard_idx:03d} ({len(instruments)} instruments). Do not edit by hand. -/",
        "",
        "set_option maxRecDepth 16384",
        "",
        "namespace SkLaw",
        "",
    ]

    shard_stats = {
        "instruments": 0,
        "sections": 0,
        "repealed_sections": 0,
        "subdivisions": 0,
        "footnotes": 0,
        "internal_refs": 0,
        "internal_faults": [],
        "footnote_refs": 0,
        "footnote_faults": [],
        "external_refs": 0,
        "external_footnote_refs": 0,
        "external_faults": [],
        "repealed_ext_refs": [],
        "non_zz_refs": 0,
        "amending_article_refs": 0,
        "amending_articles_skipped": 0,
        "duplicate_sections": [],
        "plain_int_refs": 0,
        "plain_int_faults": [],
        "historical_int_refs": 0,
        "plain_ext_refs": 0,
        "plain_ext_faults": [],
    }

    for inst in instruments:
        ident = iri_to_ident(inst.iri)
        anchor_tree, anchor_paths = build_tree_and_paths(inst.anchors)
        fn_tree, fn_paths = build_tree_and_paths(inst.footnotes)

        # Build witnessed lists & expected fault lists
        int_witnesses = []
        int_faults = []
        for site, target in inst.internal_refs:
            p = anchor_paths.get(target)
            if p is not None:
                int_witnesses.append((site, target, p))
            else:
                int_witnesses.append((site, target, []))
                int_faults.append((site, target))

        plain_int_witnesses = []
        plain_int_faults = []
        for site, target in inst.plain_int_refs:
            p = anchor_paths.get(target)
            if p is not None:
                plain_int_witnesses.append((site, target, p))
            else:
                plain_int_witnesses.append((site, target, []))
                plain_int_faults.append((site, target))

        fn_witnesses = []
        fn_faults = []
        for site, target in inst.footnote_refs:
            p = fn_paths.get(target)
            if p is not None:
                fn_witnesses.append((site, target, p))
            else:
                fn_witnesses.append((site, target, []))
                fn_faults.append((site, target))

        all_ext = inst.external_refs + inst.external_footnote_refs
        ext_witnesses = []
        ext_faults = []
        rep_ext_witnesses = []
        for site, target in all_ext:
            p = all_paths.get(target)
            if p is not None:
                ext_witnesses.append((site, target, p))
                rp = rep_paths.get(target)
                if rp is not None:
                    rep_ext_witnesses.append((site, target, rp))
                    shard_stats["repealed_ext_refs"].append((inst.iri, site, target))
            else:
                ext_witnesses.append((site, target, []))
                ext_faults.append((site, target))

        # Emit anchorTree and footnoteTree for this instrument (chunked if large)
        lines.extend(render_chunked_tree(f"{ident}_anchorTree", anchor_tree, max_inline_depth=6))
        lines.extend(render_chunked_tree(f"{ident}_footnoteTree", fn_tree, max_inline_depth=6))

        sec_items = []
        for s in inst.sections:
            subs_str = "[" + ", ".join(lean_str(x) for x in s.subs) + "]"
            rep_str = "true" if s.repealed else "false"
            sec_items.append(
                f"⟨{lean_str(s.id)}, {lean_str(s.ctx)}, {lean_str(s.label)}, {rep_str}, {subs_str}⟩"
            )

        sec_lines, sec_expr = render_chunked_list(f"{ident}_secs", "Section", sec_items, chunk_size=60)
        int_lines, int_expr = render_chunked_list(
            f"{ident}_irefs", "RefWitness", [render_ref_witness(s, t, p) for s, t, p in int_witnesses], chunk_size=80
        )
        pint_lines, pint_expr = render_chunked_list(
            f"{ident}_pirefs", "RefWitness", [render_ref_witness(s, t, p) for s, t, p in plain_int_witnesses], chunk_size=80
        )
        fn_lines, fn_expr = render_chunked_list(
            f"{ident}_frefs", "RefWitness", [render_ref_witness(s, t, p) for s, t, p in fn_witnesses], chunk_size=80
        )
        ext_lines, ext_expr = render_chunked_list(
            f"{ident}_erefs", "RefWitness", [render_ref_witness(s, t, p) for s, t, p in ext_witnesses], chunk_size=80
        )
        rep_lines, rep_expr = render_chunked_list(
            f"{ident}_rrefs", "RefWitness", [render_ref_witness(s, t, p) for s, t, p in rep_ext_witnesses], chunk_size=80
        )
        lines.extend(sec_lines)
        lines.extend(int_lines)
        lines.extend(pint_lines)
        lines.extend(fn_lines)
        lines.extend(ext_lines)
        lines.extend(rep_lines)

        lines.append(f"def {ident} : Instr := {{")
        lines.append(f"  iri := {lean_str(inst.iri)}")
        lines.append(f"  citation := {lean_str(inst.citation)}")
        lines.append(f"  title := {lean_str(inst.title)}")
        lines.append(f"  kind := {lean_str(inst.kind)}")
        lines.append(f"  effectiveFrom := {lean_str(inst.effective_from)}")
        lines.append(f"  sections := {sec_expr}")
        lines.append(f"  anchorTree := {ident}_anchorTree")
        lines.append(f"  footnoteTree := {ident}_footnoteTree")
        lines.append(f"  internalRefs := {int_expr}")
        lines.append(f"  plainInternalRefs := {pint_expr}")
        lines.append(f"  footnoteRefs := {fn_expr}")
        lines.append(f"  externalRefs := {ext_expr}")
        lines.append(f"  repealedExtRefs := {rep_expr}")
        lines.append("}")
        lines.append(
            f"theorem {ident}_internal : internalFaults {ident} = {render_pair_list(int_faults)} := by decide"
        )
        lines.append(
            f"theorem {ident}_plain_internal : plainInternalFaults {ident} = {render_pair_list(plain_int_faults)} := by decide"
        )
        lines.append(
            f"theorem {ident}_footnotes : footnoteFaults {ident} = {render_pair_list(fn_faults)} := by decide"
        )
        lines.append(
            f"theorem {ident}_external : externalFaults allActsTree {ident} = {render_pair_list(ext_faults)} := by decide"
        )
        lines.append(
            f"theorem {ident}_repealed_ext : repealedExtCheck repealedActsTree {ident} = [] := by decide"
        )
        lines.append("")

        # Aggregate stats
        shard_stats["instruments"] += 1
        shard_stats["sections"] += len(inst.sections)
        shard_stats["repealed_sections"] += sum(1 for s in inst.sections if s.repealed)
        shard_stats["subdivisions"] += sum(len(s.subs) for s in inst.sections)
        shard_stats["footnotes"] += len(inst.footnotes)
        shard_stats["internal_refs"] += len(inst.internal_refs)
        for s, t in int_faults:
            shard_stats["internal_faults"].append((inst.iri, s, t))
        shard_stats["footnote_refs"] += len(inst.footnote_refs)
        for s, t in fn_faults:
            shard_stats["footnote_faults"].append((inst.iri, s, t))
        shard_stats["external_refs"] += len(inst.external_refs)
        shard_stats["external_footnote_refs"] += len(inst.external_footnote_refs)
        for s, t in ext_faults:
            shard_stats["external_faults"].append((inst.iri, s, t))
        shard_stats["non_zz_refs"] += len(inst.non_zz_refs)
        shard_stats["amending_article_refs"] += len(inst.amending_article_refs)
        shard_stats["amending_articles_skipped"] += inst.amending_articles_skipped
        for ctx, lbl, sid in inst.duplicate_sections:
            shard_stats["duplicate_sections"].append((inst.iri, ctx, lbl, sid))

        # Plain-text internal refs (now kernel-proved above!) + historical & plain external
        shard_stats["plain_int_refs"] += len(inst.plain_int_refs)
        for s, t in plain_int_faults:
            shard_stats["plain_int_faults"].append((inst.iri, s, t))
        shard_stats["historical_int_refs"] += len(inst.historical_int_refs)
        shard_stats["plain_ext_refs"] += len(inst.plain_ext_refs)
        for s, t in inst.plain_ext_refs:
            if t not in all_paths:
                shard_stats["plain_ext_faults"].append((inst.iri, s, t))

    lines.append("end SkLaw")
    lines.append("")
    out_dir.mkdir(parents=True, exist_ok=True)
    out_file.write_text("\n".join(lines), encoding="utf-8")
    return mod_name, shard_stats


def write_csv(path: Path, header: list[str], rows: list[tuple]):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(header)
        w.writerows(rows)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data-dir", type=Path, default=Path("data"))
    ap.add_argument("--shard-size", type=int, default=25)
    ap.add_argument("--only-iris", nargs="*", default=None, help="Restrict generation to specific IRIs (e.g. Phase 1 core)")
    args = ap.parse_args()

    t0 = time.time()
    catalog = json.loads((args.data_dir / "year_catalog.json").read_text(encoding="utf-8"))

    # Re-apply latest title classification so stale cache never misclassifies
    from fetch_slovlex import classify_title
    for iri, meta in catalog.items():
        k, is_am = classify_title(meta["title"])
        meta["kind"] = k
        meta["is_pure_amend_title"] = is_am

    # Load history statuses
    histories: dict[str, dict] = {}
    hist_path = args.data_dir / "history_index.jsonl"
    if hist_path.exists():
        for line in hist_path.read_text(encoding="utf-8").splitlines():
            if line.strip():
                rec = json.loads(line)
                histories[rec["iri"]] = rec

    all_iris = sorted(catalog.keys(), key=lambda x: tuple(int(p) for p in x.split("/")))
    repealed_iris = sorted(
        [iri for iri, h in histories.items() if h.get("status") == "repealed"],
        key=lambda x: tuple(int(p) for p in x.split("/")),
    )

    print(f"[gen] Building SkLaw/Index.lean ({len(all_iris)} all acts, {len(repealed_iris)} repealed)...", file=sys.stderr)
    all_paths, rep_paths = generate_index_lean(Path("SkLaw/Index.lean"), all_iris, repealed_iris)

    # Select target instruments to parse & formalize
    if args.only_iris:
        target_iris = args.only_iris
    else:
        raw_dir = args.data_dir / "raw"
        target_iris = []
        for iri in all_iris:
            h = histories.get(iri, {})
            m = catalog[iri]
            if (
                h.get("status") == "active"
                and not m["is_pure_amend_title"]
                and m["kind"] in ("ustavny_zakon", "zakon", "nariadenie", "vyhlaska", "opatrenie")
            ):
                y, n = iri.split("/")
                if (raw_dir / y / f"{n}.html").exists():
                    target_iris.append(iri)

    print(f"[gen] Parsing {len(target_iris)} instruments...", file=sys.stderr)
    parsed: list[ParsedInstrument] = []
    skipped_no_body = 0
    for idx, iri in enumerate(target_iris, 1):
        y, n = iri.split("/")
        html = (args.data_dir / "raw" / y / f"{n}.html").read_text(encoding="utf-8")
        m = catalog[iri]
        h = histories.get(iri, {})
        inst = parse_instrument_html(
            html=html,
            iri=iri,
            citation=m["citation"],
            title=m["title"],
            kind=m["kind"],
            effective_from=h.get("effective_from", ""),
        )
        if not inst.has_predpis_div:
            skipped_no_body += 1
            continue
        parsed.append(inst)
        if idx % 500 == 0 or idx == len(target_iris):
            print(f"[gen] Parsed {idx}/{len(target_iris)} ({len(parsed)} with body, {skipped_no_body} skipped)", file=sys.stderr)

    # Clean old shards before writing new ones
    acts_dir = Path("SkLaw/Acts")
    if acts_dir.exists():
        for old in acts_dir.glob("Shard*.lean"):
            old.unlink()

    # Shard instruments (keep very large codes in smaller shards so parallel `lake build` balances nicely)
    shards: list[list[ParsedInstrument]] = []
    cur: list[ParsedInstrument] = []
    cur_weight = 0
    for inst in parsed:
        weight = max(1, len(inst.sections) // 40 + (len(inst.internal_refs) + len(inst.external_refs)) // 80)
        if cur and (len(cur) >= args.shard_size or cur_weight + weight > 40):
            shards.append(cur)
            cur = []
            cur_weight = 0
        cur.append(inst)
        cur_weight += weight
    if cur:
        shards.append(cur)

    print(f"[gen] Writing {len(shards)} Lean shards...", file=sys.stderr)
    shard_mods = []
    totals = {
        "catalog_total_acts": len(all_iris),
        "catalog_repealed_acts": len(repealed_iris),
        "instruments": 0,
        "skipped_no_body": skipped_no_body,
        "by_kind": {},
        "sections": 0,
        "repealed_sections": 0,
        "subdivisions": 0,
        "footnotes": 0,
        "tagged_internal_refs": 0,
        "tagged_internal_faults": 0,
        "tagged_footnote_refs": 0,
        "tagged_footnote_faults": 0,
        "tagged_external_refs": 0,
        "tagged_external_footnote_refs": 0,
        "tagged_external_faults": 0,
        "tagged_repealed_external_refs": 0,
        "non_zz_refs": 0,
        "amending_article_refs": 0,
        "amending_articles_skipped": 0,
        "duplicate_sections": 0,
        "plain_int_refs": 0,
        "plain_int_faults": 0,
        "historical_int_refs": 0,
        "plain_ext_refs": 0,
        "plain_ext_faults": 0,
        "shards": len(shards),
    }

    all_int_faults = []
    all_fn_faults = []
    all_ext_faults = []
    all_rep_ext_refs = []
    all_dup_secs = []
    all_plain_int_faults = []
    all_plain_ext_faults = []

    for inst in parsed:
        totals["by_kind"][inst.kind] = totals["by_kind"].get(inst.kind, 0) + 1

    for i, chunk in enumerate(shards):
        mod, st = generate_shard_lean(i, chunk, all_paths, rep_paths, acts_dir)
        shard_mods.append(mod)
        totals["instruments"] += st["instruments"]
        totals["sections"] += st["sections"]
        totals["repealed_sections"] += st["repealed_sections"]
        totals["subdivisions"] += st["subdivisions"]
        totals["footnotes"] += st["footnotes"]
        totals["tagged_internal_refs"] += st["internal_refs"]
        totals["tagged_footnote_refs"] += st["footnote_refs"]
        totals["tagged_external_refs"] += st["external_refs"]
        totals["tagged_external_footnote_refs"] += st["external_footnote_refs"]
        totals["non_zz_refs"] += st["non_zz_refs"]
        totals["amending_article_refs"] += st["amending_article_refs"]
        totals["amending_articles_skipped"] += st["amending_articles_skipped"]
        totals["plain_int_refs"] += st["plain_int_refs"]
        totals["historical_int_refs"] += st["historical_int_refs"]
        totals["plain_ext_refs"] += st["plain_ext_refs"]

        all_int_faults.extend(st["internal_faults"])
        all_fn_faults.extend(st["footnote_faults"])
        all_ext_faults.extend(st["external_faults"])
        all_rep_ext_refs.extend(st["repealed_ext_refs"])
        all_dup_secs.extend(st["duplicate_sections"])
        all_plain_int_faults.extend(st["plain_int_faults"])
        all_plain_ext_faults.extend(st["plain_ext_faults"])

    totals["tagged_internal_faults"] = len(all_int_faults)
    totals["tagged_footnote_faults"] = len(all_fn_faults)
    totals["tagged_external_faults"] = len(all_ext_faults)
    totals["tagged_repealed_external_refs"] = len(all_rep_ext_refs)
    totals["duplicate_sections"] = len(all_dup_secs)
    totals["plain_int_faults"] = len(all_plain_int_faults)
    totals["plain_ext_faults"] = len(all_plain_ext_faults)

    # Write root SkLaw.lean
    root_lines = [
        "import SkLaw.Basic",
        "import SkLaw.Index",
    ] + [f"import {m}" for m in shard_mods] + [
        "",
        "/-! Root module for Lean Slovak Law. Generated by tools/generate_lean.py. -/",
        "",
    ]
    Path("SkLaw.lean").write_text("\n".join(root_lines), encoding="utf-8")

    # Write machine-readable results
    res_dir = Path("results")
    res_dir.mkdir(parents=True, exist_ok=True)
    (res_dir / "counts.json").write_text(json.dumps(totals, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    write_csv(res_dir / "internal-faults.csv", ["iri", "site", "target"], all_int_faults)
    write_csv(res_dir / "footnote-faults.csv", ["iri", "site", "target"], all_fn_faults)
    write_csv(res_dir / "external-faults.csv", ["iri", "site", "target"], all_ext_faults)
    write_csv(res_dir / "repealed-external-refs.csv", ["iri", "site", "target_repealed_iri"], all_rep_ext_refs)
    write_csv(res_dir / "duplicate-sections.csv", ["iri", "ctx", "label", "id"], all_dup_secs)
    write_csv(res_dir / "plain-internal-faults.csv", ["iri", "site", "target"], all_plain_int_faults)
    write_csv(res_dir / "plain-external-faults.csv", ["iri", "site", "target"], all_plain_ext_faults)

    print(f"[gen] Done in {time.time()-t0:.1f}s. Summary:", file=sys.stderr)
    print(json.dumps(totals, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
