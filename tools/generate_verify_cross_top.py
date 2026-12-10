#!/usr/bin/env python3
"""
Generate `SkLaw/VerifyCrossTop.lean`: kernel-checked non-membership theorems
(`target_anchor` is not in `act_<y>_<n>_anchorTree.toList`) for the top
most-cited broken Layer 4 cross-statute targets.

Obligations come from `results/cross-anchor-faults.csv`
(`iri,site,target_iri,target_anchor`), grouped by
`(target_iri, target_anchor)` with the total number of citing links
counted and the first citing `(iri, site)` kept for the doc comment.
Groups are sorted by `(-count, target_iri, target_anchor)` and the
top `--top-n` eligible pairs are emitted. Huge target acts are skipped
(see `--max-raw-ids`) so the kernel check stays fast and light. Each
emitted theorem is proved with `SkLaw.memLinear_false_not_mem (by decide)`,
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
DEFAULT_TOP_N = 50
RAW_ID_NEEDLE = 'id="'
NAME_PREFIX = "not_mem_cross_top"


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
    """Parse `--top-n` (default 50) and `--max-raw-ids` (default 2500)."""
    parser = argparse.ArgumentParser(
        description=(
            "Generate SkLaw/VerifyCrossTop.lean from "
            "results/cross-anchor-faults.csv."
        )
    )
    parser.add_argument(
        "--top-n",
        type=int,
        default=DEFAULT_TOP_N,
        help=(
            "include at most this many most-cited target pairs "
            "(default: %(default)s)"
        ),
    )
    parser.add_argument(
        "--max-raw-ids",
        type=int,
        default=DEFAULT_MAX_RAW_IDS,
        help=(
            "skip target acts whose raw HTML id=\"...\" count exceeds this "
            "value (default: %(default)s)"
        ),
    )
    args = parser.parse_args(argv)
    if args.top_n < 0:
        parser.error("--top-n must be >= 0")
    if args.max_raw_ids < 0:
        parser.error("--max-raw-ids must be >= 0")
    return args


def collect_obligations(
    root: Path,
    shard_map: dict[str, tuple[str, str]],
    rows: list[dict[str, str]],
    max_raw_ids: int,
    top_n: int,
) -> tuple[list[dict[str, str]], int, int]:
    """Collect the top most-cited cross obligations, in citation order.

    Rows are grouped by `(target_iri, target_anchor)`, counting all
    citing links and keeping the first citing `(iri, site)`. Groups are
    sorted by `(-count, target_iri, target_anchor)`. Walking that order,
    targets whose act is not in `shard_map` are counted as unknown and
    targets whose act size exceeds `max_raw_ids` are counted as
    skipped-large, until `top_n` eligible obligations are collected.
    Returns `(obligations, skipped_large, skipped_unknown)`.
    """
    groups: dict[tuple[str, str], dict[str, str]] = {}
    for row in rows:
        target_iri = row.get("target_iri", "")
        target_anchor = row.get("target_anchor", "")
        if not target_iri or not target_anchor:
            continue
        key = (target_iri, target_anchor)
        entry = groups.get(key)
        if entry is None:
            groups[key] = {
                "iri": target_iri,
                "target": target_anchor,
                "site": row.get("site", ""),
                "citing_iri": row.get("iri", ""),
                "count": "1",
            }
        else:
            entry["count"] = str(int(entry["count"]) + 1)
    ordered = sorted(
        groups.values(),
        key=lambda obligation: (
            -int(obligation["count"]),
            obligation["iri"],
            obligation["target"],
        ),
    )
    obligations: list[dict[str, str]] = []
    size_cache: dict[str, int] = {}
    skipped_large = 0
    skipped_unknown = 0
    for obligation in ordered:
        if len(obligations) >= top_n:
            break
        target_iri = obligation["iri"]
        if target_iri not in shard_map:
            skipped_unknown += 1
            continue
        if target_act_size(root, shard_map, target_iri, size_cache) > max_raw_ids:
            skipped_large += 1
            continue
        obligations.append(obligation)
    return obligations, skipped_large, skipped_unknown


def build_lean(
    shard_map: dict[str, tuple[str, str]],
    obligations: list[dict[str, str]],
    skipped_large: int,
    max_raw_ids: int,
    top_n: int,
) -> tuple[str, list[str]]:
    """Render `SkLaw/VerifyCrossTop.lean`; return `(content, modules)`."""
    used_modules = sorted(
        {
            shard_map[obligation["iri"]][0]
            for obligation in obligations
            if obligation["iri"] in shard_map
        }
    )
    covered = sum(int(obligation["count"]) for obligation in obligations)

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
        + " included theorems covering "
        + str(covered)
        + " broken cross-statute links (top "
        + str(top_n)
        + "); "
        + str(skipped_large)
        + " skipped as large targets (raw id count above "
        + str(max_raw_ids)
        + ")."
    )
    lines.extend(
        [
            "/-!",
            "# SkLaw.VerifyCrossTop: kernel-checked non-membership for top cross faults",
            "",
            "Generated by `tools/generate_verify_cross_top.py`. Do not edit by hand.",
            "",
            "Each theorem below mathematically certifies that its target does not",
            "occur in the named act's tree: `target ∉ act_<y>_<n>_anchorTree.toList`.",
            "The proof applies `SkLaw.memLinear_false_not_mem` to an exhaustive",
            "`IdxTree.memLinear` scan that the kernel decides (`by decide` proves",
            "`memLinear ... = false`), so non-membership follows via",
            "`IdxTree.memLinear_iff`.",
            "",
            "Obligations are the top most-cited `(target_iri, target_anchor)`",
            "pairs from `results/cross-anchor-faults.csv`, grouped and counted",
            "by citing links, sorted by descending count, and preserving the",
            "first citing `(iri, site)` in each doc comment. Targets in acts",
            "whose raw HTML (`data/raw/<y>/<n>.html`) holds more than",
            "`--max-raw-ids` (default 2500) `id=\"...\"` attributes are skipped",
            "to keep checking fast and light; a missing raw file falls back to",
            "the act's anchorTree leaf count. Anchor trees are scanned from",
            "`SkLaw/Acts/Shard*.lean`.",
            "",
            counts_line,
            "Source: `results/cross-anchor-faults.csv`.",
            "-/",
            "",
            "namespace SkLaw.VerifyCrossTop",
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

        count = int(obligation["count"])
        link_word = "link" if count == 1 else "links"
        owner_text = clean_comment_text(owner_iri)
        citing_text = clean_comment_text(obligation["citing_iri"])
        site_text = clean_comment_text(obligation["site"])
        doc_line = (
            "/-- Proved absent from `"
            + owner_text
            + "` (cited by "
            + str(count)
            + " broken cross-statute "
            + link_word
            + ", e.g. from `"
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

    lines.append("end SkLaw.VerifyCrossTop")
    lines.append("")
    return "\n".join(lines), used_modules


def main() -> int:
    args = parse_args()
    root = Path(__file__).resolve().parent.parent
    shard_map = scan_shard_map(root / "SkLaw" / "Acts")
    rows = read_csv_rows(root / "results" / "cross-anchor-faults.csv")

    obligations, skipped_large, skipped_unknown = collect_obligations(
        root, shard_map, rows, args.max_raw_ids, args.top_n
    )
    content, used_modules = build_lean(
        shard_map, obligations, skipped_large, args.max_raw_ids, args.top_n
    )

    out_path = root / "SkLaw" / "VerifyCrossTop.lean"
    write_if_changed(out_path, content)

    covered = sum(int(obligation["count"]) for obligation in obligations)
    print("included theorems: " + str(len(obligations)))
    print("broken cross-statute links covered: " + str(covered))
    print("skipped large targets: " + str(skipped_large))
    print("skipped unknown targets: " + str(skipped_unknown))
    print("shards imported: " + str(len(used_modules)))
    print("shards: " + (", ".join(used_modules) if used_modules else "(none)"))
    print("output: " + str(out_path))
    return 0


if __name__ == "__main__":
    sys.exit(main())
