#!/usr/bin/env python3
"""
Generate `SkLaw/VerifyGaps/Gap000..NNN.lean` and `SkLaw/VerifyGaps/External.lean`:
100% kernel-checked `O(log N)` sorted-tree gap non-membership certificates
(`k ∉ tree.toList`) covering EVERY missing target across ALL 5 broken-reference
classes in `results/`:

- `results/internal-faults.csv` (tagged internal)
- `results/plain-internal-faults.csv` (plain-text internal)
- `results/cross-anchor-faults.csv` (tagged cross-statute anchors)
- `results/plain-cross-anchor-faults.csv` (plain-text cross-statute anchors)
- `results/plain-external-faults.csv` (plain-text external IRIs vs `allActsTree`)

Each target tree's sortedness (`t.isSorted = true`) and batch gap check
(`t.checkAllGaps gaps = true`) are proved by `decide`, then composed with
`SkLaw.IdxTree.checkAllGaps_not_mem` to certify `k ∉ t.toList` in core Lean.
"""

from __future__ import annotations

import csv
import json
import re
import sys
from collections import defaultdict
from pathlib import Path

LEAF_RE = re.compile(r'\.leaf "((?:[^"\\]|\\.)*)"')
ANCHOR_DEF_RE = re.compile(r"^noncomputable def (act_\d+_\d+)_anchorTree\b")
CHUNK_DEF_RE = re.compile(r"^private noncomputable def (act_\d+_\d+_anchorTree_c\d+)\b")
INDEX_CHUNK_RE = re.compile(r"^private noncomputable def (allActsTree_c\d+)\b")
INDEX_ROOT_RE = re.compile(r"^noncomputable def allActsTree\b")


def write_if_changed(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.exists() and path.read_text(encoding="utf-8") == text:
        return
    path.write_text(text, encoding="utf-8")


def unescape_lean_str(s: str) -> str:
    return (
        s.replace('\\"', '"')
        .replace("\\n", "\n")
        .replace("\\t", "\t")
        .replace("\\\\", "\\")
    )


def lean_str(s: str) -> str:
    out = (
        s.replace("\\", "\\\\")
        .replace('"', '\\"')
        .replace("\n", "\\n")
        .replace("\r", "")
        .replace("\t", "\\t")
    )
    return f'"{out}"'


def compute_gap_witness(sorted_keys: list[str], target: str) -> str:
    """
    Compute the exact `SkLaw.GapWitness` for `target` against the balanced
    `IdxTree` built by `generate_lean.build_tree_and_paths(sorted_keys)`.
    """
    n = len(sorted_keys)
    if n == 0:
        return ".empty"
    if target < sorted_keys[0]:
        return ".belowMin"
    if target > sorted_keys[-1]:
        return ".aboveMax"

    lo, hi = 0, n
    prefix: list[bool] = []
    while hi - lo > 1:
        mid = lo + (hi - lo) // 2
        left_max = sorted_keys[mid - 1]
        right_min = sorted_keys[mid]
        if left_max < target < right_min:
            if not prefix:
                return ".between []"
            bits = ", ".join("true" if b else "false" for b in prefix)
            return f".between [{bits}]"
        if target < left_max:
            prefix.append(False)
            hi = mid
        elif target > right_min:
            prefix.append(True)
            lo = mid
        else:
            raise ValueError(f"Target {target!r} is actually PRESENT in sorted_keys!")
    raise ValueError(f"Target {target!r} is actually PRESENT in sorted_keys!")


def read_csv_pairs(path: Path, iri_col: str, target_col: str) -> set[tuple[str, str]]:
    pairs: set[tuple[str, str]] = set()
    if not path.exists():
        return pairs
    with path.open(encoding="utf-8-sig", newline="") as f:
        for row in csv.DictReader(f):
            iri = (row.get(iri_col) or "").strip()
            tgt = (row.get(target_col) or "").strip()
            if iri and tgt:
                pairs.add((iri, tgt))
    return pairs


def extract_act_trees(acts_dir: Path, needed_iris: set[str]) -> dict[str, tuple[str, str, list[str]]]:
    """
    Extract `(module_name, tree_ident, sorted_leaves)` for every IRI in `needed_iris`
    directly from `SkLaw/Acts/Shard*.lean`.
    """
    result: dict[str, tuple[str, str, list[str]]] = {}
    needed_idents = {f"act_{iri.replace('/', '_')}" for iri in needed_iris}

    for shard in sorted(acts_dir.glob("Shard*.lean")):
        mod = f"SkLaw.Acts.{shard.stem}"
        leaves_by_ident: dict[str, list[str]] = defaultdict(list)
        present_idents: set[str] = set()
        with shard.open(encoding="utf-8") as f:
            for line in f:
                m_chunk = CHUNK_DEF_RE.match(line)
                if m_chunk:
                    ident = m_chunk.group(1).split("_anchorTree_c")[0]
                    if ident in needed_idents:
                        for lm in LEAF_RE.finditer(line):
                            leaves_by_ident[ident].append(unescape_lean_str(lm.group(1)))
                    continue
                m_root = ANCHOR_DEF_RE.match(line)
                if m_root:
                    ident = m_root.group(1)
                    if ident in needed_idents:
                        present_idents.add(ident)
                        for lm in LEAF_RE.finditer(line):
                            leaves_by_ident[ident].append(unescape_lean_str(lm.group(1)))
        for ident in present_idents:
            year, num = ident[len("act_"):].split("_", 1)
            iri = f"{year}/{num}"
            sorted_leaves = sorted(set(leaves_by_ident.get(ident, [])))
            result[iri] = (mod, f"{ident}_anchorTree", sorted_leaves)
    return result


def extract_all_acts_tree(index_path: Path) -> list[str]:
    leaves: list[str] = []
    with index_path.open(encoding="utf-8") as f:
        for line in f:
            if INDEX_CHUNK_RE.match(line) or INDEX_ROOT_RE.match(line):
                for lm in LEAF_RE.finditer(line):
                    leaves.append(unescape_lean_str(lm.group(1)))
    return sorted(set(leaves))


def main() -> None:
    res_dir = Path("results")
    acts_dir = Path("SkLaw/Acts")
    out_dir = Path("SkLaw/VerifyGaps")
    out_dir.mkdir(parents=True, exist_ok=True)

    # Collect all anchor-tree missing targets across all 4 anchor-based fault classes
    anchor_obligations: dict[str, set[str]] = defaultdict(set)
    class_counts: dict[str, int] = {}
    for fname, ic, tc, label in [
        ("internal-faults.csv", "iri", "target", "tagged_internal"),
        ("plain-internal-faults.csv", "iri", "target", "plain_internal"),
        ("cross-anchor-faults.csv", "target_iri", "target_anchor", "cross_anchor"),
        ("plain-cross-anchor-faults.csv", "target_iri", "target_anchor", "plain_cross"),
    ]:
        pairs = read_csv_pairs(res_dir / fname, ic, tc)
        class_counts[label] = len(pairs)
        for iri, tgt in pairs:
            anchor_obligations[iri].add(tgt)

    # Plain-external missing IRIs against allActsTree
    ext_pairs = read_csv_pairs(res_dir / "plain-external-faults.csv", "iri", "target")
    ext_targets = sorted({tgt for _, tgt in ext_pairs})
    class_counts["plain_external"] = len(ext_targets)

    tree_map = extract_act_trees(acts_dir, set(anchor_obligations.keys()))
    missing_acts = sorted(set(anchor_obligations.keys()) - set(tree_map.keys()))
    if missing_acts:
        print(f"WARNING: {len(missing_acts)} target acts not in SkLaw/Acts: {missing_acts[:5]}", file=sys.stderr)

    # Order acts by their source Shard module so each GapNNN shard imports minimal act shards
    ordered_acts = sorted(
        [(tree_map[iri][0], iri) for iri in anchor_obligations if iri in tree_map]
    )

    acts_per_shard = 25
    max_cost_per_shard = 10000
    batches: list[list[tuple[str, str]]] = []
    cur_batch: list[tuple[str, str]] = []
    cur_cost = 0
    for item in ordered_acts:
        _, iri = item
        n_leaves = len(tree_map[iri][2])
        n_tgts = len(anchor_obligations[iri])
        use_linear = n_leaves >= 1500 and n_tgts <= 2
        cost = int(n_leaves * 0.42 * n_tgts) if use_linear else n_leaves
        if cur_batch and (len(cur_batch) >= acts_per_shard or cur_cost + cost > max_cost_per_shard):
            batches.append(cur_batch)
            cur_batch = []
            cur_cost = 0
        cur_batch.append(item)
        cur_cost += cost
    if cur_batch:
        batches.append(cur_batch)

    shard_modules: list[str] = []
    total_anchor_certs = 0
    total_theorems = 0

    for shard_idx, batch in enumerate(batches):
        mod_name = f"SkLaw.VerifyGaps.Gap{shard_idx:03d}"
        shard_modules.append(mod_name)

        imports = sorted({mod for mod, _ in batch})
        lines = [
            "import SkLaw.Basic",
            "import SkLaw.Proofs",
            "import SkLaw.GapCert",
        ] + [f"import {m}" for m in imports] + [
            "",
            "/-!",
            f"# {mod_name}: O(log N) sorted-tree gap non-membership certificates",
            f"Certifies 100% of missing anchor targets for {len(batch)} instruments in this batch.",
            "-/",
            "",
            "namespace SkLaw.VerifyGaps",
            "",
            "set_option maxHeartbeats 2000000",
            "set_option maxRecDepth 4096",
            "",
        ]

        for _, iri in batch:
            _, tree_ident, sorted_leaves = tree_map[iri]
            targets = sorted(anchor_obligations[iri])
            ident = f"act_{iri.replace('/', '_')}"
            use_linear = len(sorted_leaves) >= 1500 and len(targets) <= 2

            if use_linear:
                for ti, t in enumerate(targets):
                    lines.append(
                        f"theorem {ident}_not_mem_{ti} : {lean_str(t)} ∉ {tree_ident}.toList :=\n"
                        f"  memLinear_false_not_mem (by decide)"
                    )
                    total_anchor_certs += 1
                    total_theorems += 1
                lines.append("")
                continue

            gap_entries: list[str] = []
            for t in targets:
                w = compute_gap_witness(sorted_leaves, t)
                gap_entries.append(f"({lean_str(t)}, {w})")
            total_anchor_certs += len(gap_entries)

            lines.append(f"theorem {ident}_sorted : {tree_ident}.isSorted = true := by decide")
            lines.append("")
            if len(gap_entries) <= 40:
                gaps_expr = "[" + ", ".join(gap_entries) + "]"
                lines.append(
                    f"theorem {ident}_gaps_not_mem :\n"
                    f"    ∀ p ∈ ({gaps_expr} : List (String × GapWitness)),\n"
                    f"      p.1 ∉ {tree_ident}.toList :=\n"
                    f"  IdxTree.checkAllGaps_not_mem {ident}_sorted (by decide)"
                )
                total_theorems += 2
            else:
                # Split large gap lists into chunks of 40 so kernel reduction stays snappy
                total_theorems += 1
                for ci in range(0, len(gap_entries), 40):
                    sub = gap_entries[ci : ci + 40]
                    gaps_expr = "[" + ", ".join(sub) + "]"
                    lines.append(
                        f"theorem {ident}_gaps_not_mem_p{ci // 40} :\n"
                        f"    ∀ p ∈ ({gaps_expr} : List (String × GapWitness)),\n"
                        f"      p.1 ∉ {tree_ident}.toList :=\n"
                        f"  IdxTree.checkAllGaps_not_mem {ident}_sorted (by decide)"
                    )
                    total_theorems += 1
            lines.append("")

        lines.append("end SkLaw.VerifyGaps")
        lines.append("")
        write_if_changed(out_dir / f"Gap{shard_idx:03d}.lean", "\n".join(lines))

    # Remove stale gap shards if any
    expected_files = {f"Gap{i:03d}.lean" for i in range(len(shard_modules))} | {"External.lean"}
    for existing in out_dir.glob("*.lean"):
        if existing.name not in expected_files:
            existing.unlink()

    # Generate External.lean for plain-external-faults.csv vs allActsTree
    all_acts_leaves = extract_all_acts_tree(Path("SkLaw/Index.lean"))
    ext_entries = [f"({lean_str(t)}, {compute_gap_witness(all_acts_leaves, t)})" for t in ext_targets]
    ext_lines = [
        "import SkLaw.Basic",
        "import SkLaw.GapCert",
        "import SkLaw.Index",
        "",
        "/-!",
        "# SkLaw.VerifyGaps.External: 100% plain-external non-membership certificates",
        f"Certifies all {len(ext_entries)} nonexistent plain-text external IRIs absent from `allActsTree`.",
        "-/",
        "",
        "namespace SkLaw.VerifyGaps",
        "",
        "set_option maxHeartbeats 4000000",
        "",
        "theorem allActsTree_sorted : allActsTree.isSorted = true := by decide",
        "",
        "theorem plain_external_gaps_not_mem :",
        f"    ∀ p ∈ ([{', '.join(ext_entries)}] : List (String × GapWitness)),",
        "      p.1 ∉ allActsTree.toList :=",
        "  IdxTree.checkAllGaps_not_mem allActsTree_sorted (by decide)",
        "",
        "end SkLaw.VerifyGaps",
        "",
    ]
    write_if_changed(out_dir / "External.lean", "\n".join(ext_lines))
    total_theorems += 2

    # Summary JSON
    summary = {
        "gap_shards": len(shard_modules),
        "acts_certified": len(ordered_acts),
        "unique_anchor_targets_certified": total_anchor_certs,
        "unique_external_targets_certified": len(ext_entries),
        "total_unique_targets_certified": total_anchor_certs + len(ext_entries),
        "total_gap_theorems": total_theorems,
        "by_class_unique_targets": class_counts,
    }
    write_if_changed(res_dir / "gap-cert-counts.json", json.dumps(summary, indent=2) + "\n")
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
