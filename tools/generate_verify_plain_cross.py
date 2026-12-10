#!/usr/bin/env python3
"""
Generate `SkLaw/VerifyPlainCross.lean`, `SkLaw/VerifyPlainCrossLarge1.lean`,
and `SkLaw/VerifyPlainCrossLarge2.lean`: kernel-checked non-membership
theorems (`target_anchor` is not in `act_<y>_<n>_anchorTree.toList`) for
Layer 5 broken plain-text cross-statute targets.

Obligations come from `results/plain-cross-anchor-faults.csv`
(`iri,site,target_iri,target_anchor`), deduplicated by
`(target_iri, target_anchor)` with the first citing `(iri, site)` kept
for the doc comment. Targets in acts at or below `--max-raw-ids` go to
`SkLaw/VerifyPlainCross.lean`; the remaining large-target obligations
(above `--max-raw-ids`) are split evenly, in deterministic first-seen
order, across `SkLaw/VerifyPlainCrossLarge1.lean` and
`SkLaw/VerifyPlainCrossLarge2.lean`, so each file compiles sequentially
within comfortable RAM and every obligation is covered. Each emitted
theorem is proved with `SkLaw.memLinear_false_not_mem (by decide)`,
i.e. by an exhaustive `IdxTree.memLinear` scan evaluated by the kernel.
"""

from __future__ import annotations

import argparse
import csv
import re
import sys
from pathlib import Path

ANCHOR_TREE_RE = re.compile(r"^noncomputable def (act_\d+_\d+)_anchorTree\b")
ANCHOR_TREE_CHUNK_RE = re.compile(
    r"^(?:private\s+)?noncomputable def (act_\d+_\d+)_anchorTree(?:_c\d+)?\b"
)
_NON_IDENT_RE = re.compile(r"[^0-9A-Za-z_]+")
_MULTI_UNDERSCORE_RE = re.compile(r"_+")

DEFAULT_MAX_RAW_IDS = 2500
RAW_ID_NEEDLE = 'id="'
NAME_PREFIX = "not_mem_plain_cross"


def write_if_changed(path: Path, content: str) -> None:
    """Write `content` only if different (preserves the Lake `.olean` cache)."""
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.exists() and path.read_text(encoding="utf-8") == content:
        return
    path.write_text(content, encoding="utf-8")


def lean_str(s: str) -> str:
    """Escape a Python string as a Lean 4 string literal."""
    out = s.replace("\\", "\\\\")
    out = out.replace('"', '\\"')
    out = out.replace("\n", "\\n").replace("\r", "")
    return '"' + out + '"'


def clean_comment_text(s: str) -> str:
    """Make a value safe to interpolate inside a Lean `/-- ... -/` comment."""
    out = s.replace("\r", " ").replace("\n", " ")
    out = out.replace("`", "'")
    out = out.replace("-/", "- /")
    return out.strip()


def sanitize_part(s: str) -> str:
    """Sanitize one theorem-name part into `[0-9A-Za-z_]` (e.g. `paragraf-77`)."""
    out = _NON_IDENT_RE.sub("_", s)
    out = _MULTI_UNDERSCORE_RE.sub("_", out)
    return out.strip("_") or "x"


def make_unique_name(base: str, used: set[str]) -> str:
    """Return `base`, or `base_2`, `base_3`, ... on a sanitization collision."""
    name = base
    suffix = 2
    while name in used:
        name = base + "_" + str(suffix)
        suffix += 1
    used.add(name)
    return name


def read_csv_rows(path: Path) -> list[dict[str, str]]:
    """Read a fault CSV into a list of stripped row dicts, in file order."""
    rows: list[dict[str, str]] = []
    with path.open(encoding="utf-8-sig", newline="") as handle:
        reader = csv.DictReader(handle)
        for raw in reader:
            if raw is None:
                continue
            row: dict[str, str] = {}
            for key, value in raw.items():
                if key is None:
                    continue
                row[key.strip()] = (value or "").strip()
            if any(row.values()):
                rows.append(row)
    return rows


def scan_shard_map(acts_dir: Path) -> dict[str, tuple[str, str]]:
    """Map each act IRI (`YYYY/N`) to `(SkLaw.Acts.ShardXXX, act_YYYY_N_anchorTree)`."""
    shard_map: dict[str, tuple[str, str]] = {}
    for path in sorted(acts_dir.glob("Shard*.lean")):
        module = "SkLaw.Acts." + path.stem
        with path.open(encoding="utf-8") as handle:
            for line in handle:
                match = ANCHOR_TREE_RE.match(line)
                if match is None:
                    continue
                ident = match.group(1)
                year, number = ident[len("act_"):].split("_", 1)
                iri = year + "/" + number
                if iri not in shard_map:
                    shard_map[iri] = (module, ident + "_anchorTree")
    return shard_map


def count_raw_ids(path: Path) -> int | None:
    """Count raw `id="..."` attributes in `path`, or `None` if it is missing.

    Reads in chunks (keeping a short tail for needles split across chunk
    boundaries) so huge raw HTML files are never held whole in memory.
    """
    if not path.exists():
        return None
    total = 0
    tail = ""
    with path.open(encoding="utf-8", errors="replace") as handle:
        while True:
            chunk = handle.read(65536)
            if not chunk:
                break
            data = tail + chunk
            total += data.count(RAW_ID_NEEDLE)
            tail = data[-(len(RAW_ID_NEEDLE) - 1):]
    return total


def anchor_tree_leaf_count(
    acts_dir: Path,
    shard_map: dict[str, tuple[str, str]],
    target_iri: str,
) -> int | None:
    """Count `.leaf "..."` leaves in the target act's `anchorTree` chunks.

    The tree is split over the main definition plus private `_c0`, `_c1`,
    ... chunk definitions in the act's shard file; only lines defining one
    of those names for this act are counted. Returns `None` when the act
    or its shard file cannot be found.
    """
    entry = shard_map.get(target_iri)
    if entry is None:
        return None
    module, ident = entry
    shard_path = acts_dir / (module.rsplit(".", 1)[-1] + ".lean")
    if not shard_path.exists():
        return None
    prefix = ident[: -len("_anchorTree")]
    total = 0
    seen = False
    with shard_path.open(encoding="utf-8") as handle:
        for line in handle:
            match = ANCHOR_TREE_CHUNK_RE.match(line)
            if match is None or match.group(1) != prefix:
                continue
            seen = True
            total += line.count('.leaf "')
    return total if seen else None


def target_act_size(
    root: Path,
    shard_map: dict[str, tuple[str, str]],
    target_iri: str,
    cache: dict[str, int],
) -> int:
    """Size of a target act: raw `id="..."` count, else anchorTree leaf count.

    The raw count comes from `data/raw/<ty>/<tn>.html`. When that file is
    missing, the number of `"`-quoted string leaves in the act's
    `anchorTree` definition is used instead, so `--max-raw-ids` still
    bounds the kernel scan size. Results are cached per target IRI.
    """
    if target_iri in cache:
        return cache[target_iri]
    size: int | None = None
    if "/" in target_iri:
        ty, tn = target_iri.split("/", 1)
        size = count_raw_ids(root / "data" / "raw" / ty / (tn + ".html"))
    if size is None:
        leaf_count = anchor_tree_leaf_count(
            root / "SkLaw" / "Acts", shard_map, target_iri
        )
        size = leaf_count if leaf_count is not None else 0
    cache[target_iri] = size
    return size


def parse_args(argv: list[str] | None = None) -> argparse.Namespace:
    """Parse `--max-raw-ids` (default 2500), the huge-target cutoff."""
    parser = argparse.ArgumentParser(
        description=(
            "Generate SkLaw/VerifyPlainCross.lean plus "
            "SkLaw/VerifyPlainCrossLarge1.lean and "
            "SkLaw/VerifyPlainCrossLarge2.lean from "
            "results/plain-cross-anchor-faults.csv."
        )
    )
    parser.add_argument(
        "--max-raw-ids",
        type=int,
        default=DEFAULT_MAX_RAW_IDS,
        help=(
            "put target acts whose raw HTML id=\"...\" count exceeds this "
            "value in the large files (VerifyPlainCrossLarge1/2) instead "
            "of SkLaw/VerifyPlainCross.lean (default: %(default)s)"
        ),
    )
    args = parser.parse_args(argv)
    if args.max_raw_ids < 0:
        parser.error("--max-raw-ids must be >= 0")
    return args


def collect_obligations_split(
    root: Path,
    shard_map: dict[str, tuple[str, str]],
    rows: list[dict[str, str]],
    max_raw_ids: int,
) -> tuple[list[dict[str, str]], list[dict[str, str]], int]:
    """Collect deduplicated plain-cross obligations split by target size.

    Deduplication is by `(target_iri, target_anchor)`, preserving the
    first citing `(iri, site)`, in deterministic first-seen order.
    Targets whose act is not in `shard_map` are counted as unknown.
    Targets whose act size is at or below `max_raw_ids` go to the first
    list (for `SkLaw/VerifyPlainCross.lean`); targets whose act size
    exceeds `max_raw_ids` go to the second list (`large_obligations`,
    for the two large files). Returns
    `(obligations, large_obligations, skipped_unknown)`.
    """
    obligations: list[dict[str, str]] = []
    large_obligations: list[dict[str, str]] = []
    seen: set[tuple[str, str]] = set()
    size_cache: dict[str, int] = {}
    skipped_unknown = 0
    for row in rows:
        target_iri = row.get("target_iri", "")
        target_anchor = row.get("target_anchor", "")
        if not target_iri or not target_anchor:
            continue
        key = (target_iri, target_anchor)
        if key in seen:
            continue
        seen.add(key)
        if target_iri not in shard_map:
            skipped_unknown += 1
            continue
        obligation = {
            "iri": target_iri,
            "target": target_anchor,
            "site": row.get("site", ""),
            "citing_iri": row.get("iri", ""),
        }
        if target_act_size(root, shard_map, target_iri, size_cache) > max_raw_ids:
            large_obligations.append(obligation)
            continue
        obligations.append(obligation)
    return obligations, large_obligations, skipped_unknown


def collect_obligations(
    root: Path,
    shard_map: dict[str, tuple[str, str]],
    rows: list[dict[str, str]],
    max_raw_ids: int,
) -> tuple[list[dict[str, str]], int, int]:
    """Collect deduplicated plain-cross obligations, in first-seen order.

    Deduplication is by `(target_iri, target_anchor)`, preserving the
    first citing `(iri, site)`. Targets whose act is not in `shard_map`
    are counted as unknown; targets whose act size exceeds
    `max_raw_ids` are counted as skipped-large. Returns
    `(obligations, skipped_large, skipped_unknown)`, where
    `skipped_large` is the number of large obligations (now emitted in
    the large files; see `collect_obligations_split`).
    """
    obligations, large_obligations, skipped_unknown = collect_obligations_split(
        root, shard_map, rows, max_raw_ids
    )
    return obligations, len(large_obligations), skipped_unknown


def build_lean(
    shard_map: dict[str, tuple[str, str]],
    obligations: list[dict[str, str]],
    skipped_large: int,
    max_raw_ids: int,
) -> tuple[str, list[str]]:
    """Render `SkLaw/VerifyPlainCross.lean`; return `(content, modules)`."""
    used_modules = sorted(
        {
            shard_map[obligation["iri"]][0]
            for obligation in obligations
            if obligation["iri"] in shard_map
        }
    )

    # Imports must come first (line 1), before any module doc comment.
    lines: list[str] = [
        "import SkLaw.Basic",
        "import SkLaw.Proofs",
    ]
    for module in used_modules:
        lines.append("import " + module)
    lines.append("")

    counts_line = (
        "Counts: "
        + str(len(obligations))
        + " included theorems; "
        + str(skipped_large)
        + " skipped as large targets (raw id count above "
        + str(max_raw_ids)
        + ")."
    )
    lines.extend(
        [
            "/-!",
            "# SkLaw.VerifyPlainCross: kernel-checked non-membership for plain-text cross faults",
            "",
            "Generated by `tools/generate_verify_plain_cross.py`. Do not edit by hand.",
            "",
            "Each theorem below mathematically certifies that its target does not",
            "occur in the named act's tree: `target ∉ act_<y>_<n>_anchorTree.toList`.",
            "The proof applies `SkLaw.memLinear_false_not_mem` to an exhaustive",
            "`IdxTree.memLinear` scan that the kernel decides (`by decide` proves",
            "`memLinear ... = false`), so non-membership follows via",
            "`IdxTree.memLinear_iff`.",
            "",
            "Obligations are deduplicated `(target_iri, target_anchor)` pairs",
            "from `results/plain-cross-anchor-faults.csv`, preserving the first",
            "citing `(iri, site)` in each doc comment. Targets in acts whose",
            "raw HTML (`data/raw/<y>/<n>.html`) holds more than",
            "`--max-raw-ids` (default 2500) `id=\"...\"` attributes are skipped",
            "to keep checking fast and light; a missing raw file falls back to",
            "the act's anchorTree leaf count. Anchor trees are scanned from",
            "`SkLaw/Acts/Shard*.lean`.",
            "",
            counts_line,
            "Source: `results/plain-cross-anchor-faults.csv`.",
            "-/",
            "",
            "namespace SkLaw.VerifyPlainCross",
            "",
            "set_option maxHeartbeats 2000000",
            "",
        ]
    )

    used_names: set[str] = set()
    for obligation in obligations:
        owner_iri = obligation["iri"]
        target = obligation["target"]
        _module, ident = shard_map[owner_iri]
        base_name = (
            NAME_PREFIX
            + "_"
            + sanitize_part(owner_iri)
            + "_"
            + sanitize_part(target)
        )
        name = make_unique_name(base_name, used_names)

        owner_text = clean_comment_text(owner_iri)
        citing_text = clean_comment_text(obligation["citing_iri"])
        site_text = clean_comment_text(obligation["site"])
        doc_line = (
            "/-- Proved absent from `"
            + owner_text
            + "` (cited in plain text from `"
            + citing_text
            + "` at `"
            + site_text
            + "`). -/"
        )

        lines.append(doc_line)
        lines.append("theorem " + name + " :")
        lines.append("    " + lean_str(target) + " ∉ " + ident + ".toList :=")
        lines.append("  memLinear_false_not_mem (by decide)")
        lines.append("")

    lines.append("end SkLaw.VerifyPlainCross")
    lines.append("")
    return "\n".join(lines), used_modules


def build_large_lean(
    shard_map: dict[str, tuple[str, str]],
    obligations: list[dict[str, str]],
    namespace: str,
    total_large: int,
    max_raw_ids: int,
) -> tuple[str, list[str]]:
    """Render one large-target file; return `(content, modules)`.

    Used for `SkLaw/VerifyPlainCrossLarge1.lean` and
    `SkLaw/VerifyPlainCrossLarge2.lean`, which hold the large-target
    obligations (raw id count above `max_raw_ids`) split evenly between
    the two files. Imports come first and cover only this half's
    target shards.
    """
    used_modules = sorted(
        {
            shard_map[obligation["iri"]][0]
            for obligation in obligations
            if obligation["iri"] in shard_map
        }
    )

    # Imports must come first (line 1), before any module doc comment.
    lines: list[str] = [
        "import SkLaw.Basic",
        "import SkLaw.Proofs",
    ]
    for module in used_modules:
        lines.append("import " + module)
    lines.append("")

    counts_line = (
        "Counts: "
        + str(len(obligations))
        + " included theorems in this file; "
        + str(total_large)
        + " large targets in total (raw id count above "
        + str(max_raw_ids)
        + "), split evenly across VerifyPlainCrossLarge1 and "
        + "VerifyPlainCrossLarge2."
    )
    lines.extend(
        [
            "/-!",
            "# "
            + namespace
            + ": kernel-checked non-membership for large plain-text cross faults",
            "",
            "Generated by `tools/generate_verify_plain_cross.py`. Do not edit by hand.",
            "",
            "Each theorem below mathematically certifies that its target does not",
            "occur in the named act's tree: `target ∉ act_<y>_<n>_anchorTree.toList`.",
            "The proof applies `SkLaw.memLinear_false_not_mem` to an exhaustive",
            "`IdxTree.memLinear` scan that the kernel decides (`by decide` proves",
            "`memLinear ... = false`), so non-membership follows via",
            "`IdxTree.memLinear_iff`.",
            "",
            "Obligations are deduplicated `(target_iri, target_anchor)` pairs",
            "from `results/plain-cross-anchor-faults.csv`, preserving the first",
            "citing `(iri, site)` in each doc comment. This file holds one half",
            "of the large targets: targets in acts whose raw HTML",
            "(`data/raw/<y>/<n>.html`) holds more than `--max-raw-ids`",
            "(default 2500) `id=\"...\"` attributes, split evenly (in",
            "deterministic first-seen order) across this file and its sibling",
            "large file so each compiles sequentially within comfortable RAM;",
            "a missing raw file falls back to the act's anchorTree leaf count.",
            "Anchor trees are scanned from `SkLaw/Acts/Shard*.lean`.",
            "",
            counts_line,
            "Source: `results/plain-cross-anchor-faults.csv`.",
            "-/",
            "",
            "namespace " + namespace,
            "",
            "set_option maxHeartbeats 4000000",
            "",
        ]
    )

    used_names: set[str] = set()
    for obligation in obligations:
        owner_iri = obligation["iri"]
        target = obligation["target"]
        _module, ident = shard_map[owner_iri]
        base_name = (
            NAME_PREFIX
            + "_"
            + sanitize_part(owner_iri)
            + "_"
            + sanitize_part(target)
        )
        name = make_unique_name(base_name, used_names)

        owner_text = clean_comment_text(owner_iri)
        citing_text = clean_comment_text(obligation["citing_iri"])
        site_text = clean_comment_text(obligation["site"])
        doc_line = (
            "/-- Proved absent from `"
            + owner_text
            + "` (cited in plain text from `"
            + citing_text
            + "` at `"
            + site_text
            + "`). -/"
        )

        lines.append(doc_line)
        lines.append("theorem " + name + " :")
        lines.append("    " + lean_str(target) + " ∉ " + ident + ".toList :=")
        lines.append("  memLinear_false_not_mem (by decide)")
        lines.append("")

    lines.append("end " + namespace)
    lines.append("")
    return "\n".join(lines), used_modules


def main() -> int:
    args = parse_args()
    root = Path(__file__).resolve().parent.parent
    shard_map = scan_shard_map(root / "SkLaw" / "Acts")
    rows = read_csv_rows(root / "results" / "plain-cross-anchor-faults.csv")

    obligations, large_obligations, skipped_unknown = collect_obligations_split(
        root, shard_map, rows, args.max_raw_ids
    )
    # Pass the large count exactly as before so the `<= --max-raw-ids`
    # file (`VerifyPlainCross.lean`) stays byte-for-byte identical.
    skipped_large = len(large_obligations)
    content, used_modules = build_lean(
        shard_map, obligations, skipped_large, args.max_raw_ids
    )

    mid = (len(large_obligations) + 1) // 2
    large1_obligations = large_obligations[:mid]
    large2_obligations = large_obligations[mid:]
    large1_content, large1_modules = build_large_lean(
        shard_map,
        large1_obligations,
        "SkLaw.VerifyPlainCrossLarge1",
        len(large_obligations),
        args.max_raw_ids,
    )
    large2_content, large2_modules = build_large_lean(
        shard_map,
        large2_obligations,
        "SkLaw.VerifyPlainCrossLarge2",
        len(large_obligations),
        args.max_raw_ids,
    )

    out_path = root / "SkLaw" / "VerifyPlainCross.lean"
    large1_path = root / "SkLaw" / "VerifyPlainCrossLarge1.lean"
    large2_path = root / "SkLaw" / "VerifyPlainCrossLarge2.lean"
    write_if_changed(out_path, content)
    write_if_changed(large1_path, large1_content)
    write_if_changed(large2_path, large2_content)

    covered = len(obligations) + len(large_obligations)
    total_targets = covered + skipped_unknown
    print("VerifyPlainCross theorems: " + str(len(obligations)))
    print("VerifyPlainCrossLarge1 theorems: " + str(len(large1_obligations)))
    print("VerifyPlainCrossLarge2 theorems: " + str(len(large2_obligations)))
    print("total coverage: " + str(covered) + "/" + str(total_targets))
    print("included theorems: " + str(len(obligations)))
    print("large targets: " + str(len(large_obligations)))
    print("skipped unknown targets: " + str(skipped_unknown))
    print("shards imported: " + str(len(used_modules)))
    print("shards: " + (", ".join(used_modules) if used_modules else "(none)"))
    print("large1 shards imported: " + str(len(large1_modules)))
    print(
        "large1 shards: "
        + (", ".join(large1_modules) if large1_modules else "(none)")
    )
    print("large2 shards imported: " + str(len(large2_modules)))
    print(
        "large2 shards: "
        + (", ".join(large2_modules) if large2_modules else "(none)")
    )
    print("output: " + str(out_path))
    print("output: " + str(large1_path))
    print("output: " + str(large2_path))
    return 0


if __name__ == "__main__":
    sys.exit(main())
