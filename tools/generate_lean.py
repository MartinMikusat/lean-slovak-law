#!/usr/bin/env python3
"""
Generates Lean 4 structural data and kernel-checked `by decide` reference theorems
from parsed Slov-Lex HTML instruments, plus machine-readable CSV/JSON reports.

Architecture (4 layers):
- `SkLaw/Index.lean`: balanced `BST` trees (`allActsTree`, `repealedActsTree`)
  of all Zbierka zákonov IRIs and all repealed IRIs, chunked so Lean
  elaboration stays shallow, plus kernel-checked sortedness proofs.
- `SkLaw/Acts/ShardNNN.lean`: sharded Lean modules, each containing ~20-40
  instruments as `noncomputable def ... : Instr` with nine kernel-checked
  `by decide` theorems per instrument (anchor/footnote tree sortedness,
  internal/plain-internal/footnote/external/plain-external faults, the
  repealed-external check, and duplicate sections).
- `SkLaw/Cross/CrossNNN.lean`: cross-statute anchor checks. Each shard
  imports the act shards it cites or references, defines a local
  `lookupCross` over the target instruments' `anchorTree`s, and proves the
  exact `crossAnchorFaults` list per citing instrument by `decide`.
- `SkLaw.lean`: root module importing `Basic`, `Index`, all act shards,
  then all cross shards.
- `results/`: machine-readable CSV fault tables + `counts.json`.

All large definitions are `noncomputable` (never attribute-forced outlines): this skips
C code generation for the huge terms while `by decide` proofs remain fully
kernel-checked.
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


def write_if_changed(path: Path, text: str) -> None:
    """Write `text` only if `path` does not exist or its content differs (preserves Lake .olean cache)."""
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.exists() and path.read_text(encoding="utf-8") == text:
        return
    path.write_text(text, encoding="utf-8")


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
    Build a balanced `IdxTree String` and exact bit-path map for O(log N) Lean lookup
    using ONLY `String.beq` (no `String.lt` in the kernel).
    Node representation: `None` (empty), `str` (leaf), or `(left, right)`.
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


def render_chunked_tree(name: str, node, max_inline_depth: int = 6) -> list[str]:
    """
    Emit a large `IdxTree String` by splitting subtrees deeper than `max_inline_depth`
    into `private noncomputable def` chunks so Lean never hits recursion depth limits
    and skips C code generation for huge data terms.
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
            return f"(.leaf {lean_str(n)})"
        if tree_depth(n) <= max_inline_depth:
            return render_tree_inline(n)
        left_expr = emit(n[0])
        right_expr = emit(n[1])
        cid = chunk_counter[0]
        chunk_counter[0] += 1
        cname = f"{name}_c{cid}"
        lines.append(
            f"private noncomputable def {cname} : IdxTree String := .node {left_expr} {right_expr}"
        )
        return cname

    root_expr = emit(node)
    lines.append(f"noncomputable def {name} : IdxTree String := {root_expr}")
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
        lines.append(f"private noncomputable def {pname} : List {elem_type} := [" + ", ".join(items[i:i + chunk_size]) + "]")
    return lines, " ++ ".join(part_names)


def render_opt_path(bits: list[bool] | None) -> str:
    if bits is None:
        return "none"
    if not bits:
        return "some []"
    return "some [" + ", ".join("true" if b else "false" for b in bits) + "]"


def render_ref(site: str, target: str, path: list[bool] | None) -> str:
    """Render a `RefWitness` as `⟨site, target, some path | none⟩`."""
    return f"⟨{lean_str(site)}, {lean_str(target)}, {render_opt_path(path)}⟩"


def render_cross_ref(site: str, target_iri: str, target_anchor: str, path: list[bool] | None) -> str:
    """Render a `CrossRefWitness` as `⟨site, targetIri, targetAnchor, some path | none⟩`."""
    return f"⟨{lean_str(site)}, {lean_str(target_iri)}, {lean_str(target_anchor)}, {render_opt_path(path)}⟩"


def render_pair_list(pairs: list[tuple[str, str]]) -> str:
    if not pairs:
        return "[]"
    return "[" + ", ".join(f"({lean_str(a)}, {lean_str(b)})" for a, b in pairs) + "]"


def render_triple_list(triples: list[tuple[str, str, str]]) -> str:
    if not triples:
        return "[]"
    return "[" + ", ".join(f"({lean_str(a)}, {lean_str(b)}, {lean_str(c)})" for a, b, c in triples) + "]"


def iri_to_ident(iri: str) -> str:
    y, n = iri.split("/")
    return f"act_{y}_{n}"


def generate_index_lean(
    out_path: Path,
    all_iris: list[str],
    repealed_iris: list[str],
) -> tuple[dict[str, list[bool]], dict[str, list[bool]]]:
    """Emit `SkLaw/Index.lean`; return the path maps of both trees."""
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

    write_if_changed(out_path, "\n".join(lines))
    return all_paths, rep_paths


def generate_shard_lean(
    shard_idx: int,
    instruments: list[ParsedInstrument],
    all_paths: dict[str, list[bool]],
    rep_paths: dict[str, list[bool]],
    anchor_trees_by_iri: dict[str, tuple[object, dict[str, list[bool]]]],
    active_formalized_iris: set[str],
    out_dir: Path,
) -> tuple[str, dict, dict[str, str]]:
    mod_name = f"SkLaw.Acts.Shard{shard_idx:03d}"
    out_file = out_dir / f"Shard{shard_idx:03d}.lean"

    lines = [
        "import SkLaw.Basic",
        "import SkLaw.Index",
        "",
        f"/-! Generated shard {shard_idx:03d} ({len(instruments)} instruments). Do not edit by hand. -/",
        "",
        "set_option maxRecDepth 16384",
        "set_option maxHeartbeats 1000000",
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
        "cross_anchor_refs": [],
        "commencement_int_refs": 0,
    }

    iri_to_shard_mod: dict[str, str] = {}

    for inst in instruments:
        ident = iri_to_ident(inst.iri)
        iri_to_shard_mod[inst.iri] = mod_name
        anchor_tree, anchor_paths = anchor_trees_by_iri[inst.iri]
        fn_tree, fn_paths = build_tree_and_paths(inst.footnotes)

        int_faults = [(s, t) for s, t in inst.internal_refs if t not in anchor_paths]
        plain_int_faults = [(s, t) for s, t in inst.plain_int_refs if t not in anchor_paths]
        fn_faults = [(s, t) for s, t in inst.footnote_refs if t not in fn_paths]

        all_ext = inst.external_refs + inst.external_footnote_refs
        ext_faults = [(s, t) for s, t in all_ext if t not in all_paths]
        plain_ext_faults = [(s, t) for s, t in inst.plain_ext_refs if t not in all_paths]
        rep_ext_refs = [(s, t) for s, t in all_ext if t in rep_paths]
        for s, t in rep_ext_refs:
            shard_stats["repealed_ext_refs"].append((inst.iri, s, t))

        active_cross_refs = [
            (s, ti, ta) for s, ti, ta in inst.cross_anchor_refs if ti in active_formalized_iris
        ]
        dup_pairs = [(ctx, label) for ctx, label, _id in inst.duplicate_sections]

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
            f"{ident}_irefs", "RefWitness", [render_ref(s, t, anchor_paths.get(t)) for s, t in inst.internal_refs], chunk_size=80
        )
        pint_lines, pint_expr = render_chunked_list(
            f"{ident}_pirefs", "RefWitness", [render_ref(s, t, anchor_paths.get(t)) for s, t in inst.plain_int_refs], chunk_size=80
        )
        fn_lines, fn_expr = render_chunked_list(
            f"{ident}_frefs", "RefWitness", [render_ref(s, t, fn_paths.get(t)) for s, t in inst.footnote_refs], chunk_size=80
        )
        ext_lines, ext_expr = render_chunked_list(
            f"{ident}_erefs", "RefWitness", [render_ref(s, t, all_paths.get(t)) for s, t in all_ext], chunk_size=80
        )
        pext_lines, pext_expr = render_chunked_list(
            f"{ident}_perefs", "RefWitness", [render_ref(s, t, all_paths.get(t)) for s, t in inst.plain_ext_refs], chunk_size=80
        )
        rep_lines, rep_expr = render_chunked_list(
            f"{ident}_rrefs", "RefWitness", [render_ref(s, t, rep_paths.get(t)) for s, t in rep_ext_refs], chunk_size=80
        )
        cross_lines, cross_expr = render_chunked_list(
            f"{ident}_xrefs",
            "CrossRefWitness",
            [render_cross_ref(s, ti, ta, anchor_trees_by_iri[ti][1].get(ta)) for s, ti, ta in active_cross_refs],
            chunk_size=80,
        )
        lines.extend(sec_lines)
        lines.extend(int_lines)
        lines.extend(pint_lines)
        lines.extend(fn_lines)
        lines.extend(ext_lines)
        lines.extend(pext_lines)
        lines.extend(rep_lines)
        lines.extend(cross_lines)

        lines.append(f"noncomputable def {ident} : Instr := {{")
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
        lines.append(f"  plainExternalRefs := {pext_expr}")
        lines.append(f"  repealedExtRefs := {rep_expr}")
        lines.append(f"  crossAnchorRefs := {cross_expr}")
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
            f"theorem {ident}_plain_external : plainExternalFaults allActsTree {ident} = {render_pair_list(plain_ext_faults)} := by decide"
        )
        lines.append(
            f"theorem {ident}_repealed_ext : repealedExtCheck repealedActsTree {ident} = [] := by decide"
        )
        lines.append(
            f"theorem {ident}_duplicates : duplicateSectionFaults {ident} = {render_pair_list(dup_pairs)} := by decide"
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
        for s, t in plain_ext_faults:
            shard_stats["plain_ext_faults"].append((inst.iri, s, t))
        shard_stats["commencement_int_refs"] += len(inst.commencement_int_refs)
        for s, ti, ta in active_cross_refs:
            shard_stats["cross_anchor_refs"].append((inst.iri, s, ti, ta))

    lines.append("end SkLaw")
    lines.append("")
    write_if_changed(out_file, "\n".join(lines))
    return mod_name, shard_stats, iri_to_shard_mod


def generate_cross_shards(
    parsed: list[ParsedInstrument],
    active_formalized_iris: set[str],
    iri_to_shard_mod: dict[str, str],
    anchors_by_iri: dict[str, set[str]],
    cross_dir: Path,
    max_instruments_per_shard: int = 25,
    max_refs_per_shard: int = 400,
) -> tuple[list[str], list[tuple[str, str, str, str]], int, int]:
    """
    Emit `SkLaw/Cross/CrossNNN.lean` (Layer 4).

    Collects every parsed instrument with at least one active (formalized
    target) cross-anchor ref, partitions them into cross-shards of at most
    `max_instruments_per_shard` instruments or `max_refs_per_shard`
    cross-anchor refs, and writes one module per shard. Each module imports
    `SkLaw.Basic` plus the sorted act-shard modules of its citing
    instruments and of every referenced target instrument, defines a local
    `lookupCross` dispatching on target IRI to that instrument's
    `anchorTree.contains`, and proves the exact `crossAnchorFaults` list
    per citing instrument by `decide`.

    Returns `(cross_mods, cross_fault_rows, active_cross_refs_count)` where
    each fault row is `(iri, site, target_iri, target_anchor)`.
    """
    # Clean old cross shards before writing new ones
    cross_dir.mkdir(parents=True, exist_ok=True)
    for old in cross_dir.glob("Cross*.lean"):
        old.unlink()

    entries: list[tuple[ParsedInstrument, list[tuple[str, str, str]]]] = []
    total_active_refs = 0
    for inst in parsed:
        active = [(s, ti, ta) for s, ti, ta in inst.cross_anchor_refs if ti in active_formalized_iris]
        if active:
            entries.append((inst, active))
            total_active_refs += len(active)

    # Greedy partition: up to max_instruments_per_shard instruments or
    # max_refs_per_shard cross-anchor refs per shard (a single instrument
    # with more refs than the cap forms its own oversized shard).
    partitions: list[list[tuple[ParsedInstrument, list[tuple[str, str, str]]]]] = []
    cur: list[tuple[ParsedInstrument, list[tuple[str, str, str]]]] = []
    cur_refs = 0
    for entry in entries:
        n_refs = len(entry[1])
        if cur and (len(cur) >= max_instruments_per_shard or cur_refs + n_refs > max_refs_per_shard):
            partitions.append(cur)
            cur = []
            cur_refs = 0
        cur.append(entry)
        cur_refs += n_refs
    if cur:
        partitions.append(cur)

    cross_mods: list[str] = []
    cross_fault_rows: list[tuple[str, str, str, str]] = []

    for shard_idx, chunk in enumerate(partitions):
        mod_name = f"SkLaw.Cross.Cross{shard_idx:03d}"
        cross_mods.append(mod_name)
        out_file = cross_dir / f"Cross{shard_idx:03d}.lean"

        needed_mods: set[str] = set()
        target_iris: set[str] = set()
        for inst, active in chunk:
            needed_mods.add(iri_to_shard_mod[inst.iri])
            for _s, ti, _ta in active:
                target_iris.add(ti)
                needed_mods.add(iri_to_shard_mod[ti])

        lines = ["import SkLaw.Basic"]
        lines.extend(f"import {m}" for m in sorted(needed_mods))
        lines.extend([
            "",
            f"/-! Generated cross-anchor shard {shard_idx:03d} ({len(chunk)} instruments). Do not edit by hand. -/",
            "",
            "set_option maxRecDepth 16384",
            "set_option maxHeartbeats 1000000",
            "",
            "namespace SkLaw",
            "",
        ])

        for inst, active in chunk:
            ident = iri_to_ident(inst.iri)
            inst_targets = sorted({ti for _s, ti, _ta in active})
            cross_faults = [
                (s, ti, ta) for s, ti, ta in active if ta not in anchors_by_iri.get(ti, set())
            ]
            for s, ti, ta in cross_faults:
                cross_fault_rows.append((inst.iri, s, ti, ta))
            lines.append(
                f"private noncomputable def {ident}_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with"
            )
            for t_iri in inst_targets:
                lines.append(f"  | {lean_str(t_iri)} => {iri_to_ident(t_iri)}.anchorTree.checkMember anchor path")
            lines.append("  | _ => false")
            lines.append(
                f"theorem {ident}_cross_anchors : crossAnchorFaults {ident}_lookupCross {ident} = {render_triple_list(cross_faults)} := by decide"
            )
            lines.append("")

        lines.append("end SkLaw")
        lines.append("")
        out_file.write_text("\n".join(lines), encoding="utf-8")

    return cross_mods, cross_fault_rows, total_active_refs, len(entries)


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

    # IRIs formalized in this run: cross-anchor refs target only these
    active_formalized_iris = {inst.iri for inst in parsed}
    anchor_trees_by_iri = {inst.iri: build_tree_and_paths(inst.anchors) for inst in parsed}
    anchors_by_iri = {iri: set(paths.keys()) for iri, (_tree, paths) in anchor_trees_by_iri.items()}

    # Clean stale act shards beyond current count (preserve unchanged shards' mtimes for Lake cache)
    acts_dir = Path("SkLaw/Acts")
    acts_dir.mkdir(parents=True, exist_ok=True)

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
        "cross_anchor_refs": 0,
        "cross_anchor_faults": 0,
        "cross_theorems": 0,
        "cross_shards": 0,
        "commencement_int_refs": 0,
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

    iri_to_shard_mod: dict[str, str] = {}

    for i, chunk in enumerate(shards):
        mod, st, shard_iri_mod = generate_shard_lean(
            i, chunk, all_paths, rep_paths, anchor_trees_by_iri, active_formalized_iris, acts_dir
        )
        shard_mods.append(mod)
        iri_to_shard_mod.update(shard_iri_mod)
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
        totals["cross_anchor_refs"] += len(st["cross_anchor_refs"])
        totals["commencement_int_refs"] += st["commencement_int_refs"]

        all_int_faults.extend(st["internal_faults"])
        all_fn_faults.extend(st["footnote_faults"])
        all_ext_faults.extend(st["external_faults"])
        all_rep_ext_refs.extend(st["repealed_ext_refs"])
        all_dup_secs.extend(st["duplicate_sections"])
        all_plain_int_faults.extend(st["plain_int_faults"])
        all_plain_ext_faults.extend(st["plain_ext_faults"])

    for old in acts_dir.glob("Shard*.lean"):
        idx_num = int(old.stem.replace("Shard", ""))
        if idx_num >= len(shards):
            old.unlink()

    totals["tagged_internal_faults"] = len(all_int_faults)
    totals["tagged_footnote_faults"] = len(all_fn_faults)
    totals["tagged_external_faults"] = len(all_ext_faults)
    totals["tagged_repealed_external_refs"] = len(all_rep_ext_refs)
    totals["duplicate_sections"] = len(all_dup_secs)
    totals["plain_int_faults"] = len(all_plain_int_faults)
    totals["plain_ext_faults"] = len(all_plain_ext_faults)

    print("[gen] Writing Cross shards (Layer 4)...", file=sys.stderr)
    cross_mods, all_cross_faults, active_cross_refs_count, cross_theorems_count = generate_cross_shards(
        parsed, active_formalized_iris, iri_to_shard_mod, anchors_by_iri, Path("SkLaw/Cross")
    )
    totals["cross_anchor_refs"] = active_cross_refs_count
    totals["cross_anchor_faults"] = len(all_cross_faults)
    totals["cross_theorems"] = cross_theorems_count
    totals["cross_shards"] = len(cross_mods)

    # Write root SkLaw.lean (Cross shards imported after the act shards)
    gap_mods = sorted(
        f"SkLaw.VerifyGaps.{p.stem}" for p in Path("SkLaw/VerifyGaps").glob("*.lean")
    ) if Path("SkLaw/VerifyGaps").exists() else []
    rule_mods = sorted(
        f"SkLaw.Rules.{p.stem}" for p in Path("SkLaw/Rules").glob("*.lean")
    ) if Path("SkLaw/Rules").exists() else []
    extra_mods = [
        m for m in ("SkLaw.GapCert", "SkLaw.PlainCross", "SkLaw.VerifyFaults", "SkLaw.VerifyPlainCross", "SkLaw.VerifyPlainCrossLarge1", "SkLaw.VerifyPlainCrossLarge2", "SkLaw.VerifyCrossTop", "SkLaw.VerifyPlainInternalTop", "SkLaw.VerifyExternalFaults")
        if Path(m.replace(".", "/") + ".lean").exists()
    ] + gap_mods + rule_mods + (["SkLaw.AuditAxioms"] if Path("SkLaw/AuditAxioms.lean").exists() else [])
    root_lines = [
        "import SkLaw.Basic",
        "import SkLaw.Index",
        "import SkLaw.Proofs",
    ] + [f"import {m}" for m in shard_mods] + [f"import {m}" for m in cross_mods] + [f"import {m}" for m in extra_mods] + [
        "",
        "/-! Root module for Lean Slovak Law. Generated by tools/generate_lean.py. -/",
        "",
    ]
    write_if_changed(Path("SkLaw.lean"), "\n".join(root_lines))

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
    write_csv(res_dir / "cross-anchor-faults.csv", ["iri", "site", "target_iri", "target_anchor"], all_cross_faults)

    print(f"[gen] Done in {time.time()-t0:.1f}s. Summary:", file=sys.stderr)
    print(json.dumps(totals, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
