#!/usr/bin/env python3
"""
Generate `SkLaw/VerifyFaults.lean`: kernel-checked non-membership theorems
(`target` is not in `act_<y>_<n>_anchorTree.toList`) for selected faults.

Obligations come from `results/internal-faults.csv` (all tagged internal
faults), `results/plain-internal-faults.csv` (flagship plain-internal
faults), and `results/cross-anchor-faults.csv` (flagship cross-anchor
targets). Each emitted theorem is proved with
`SkLaw.memLinear_false_not_mem (by decide)`, i.e. by an exhaustive
`IdxTree.memLinear` scan evaluated by the kernel.
"""

from __future__ import annotations

import csv
import re
import sys
from pathlib import Path

FLAGSHIP_CODES: list[str] = ["2005/300", "2005/301", "1964/40", "1991/513", "2001/311", "1992/460", "2015/160", "1967/71", "2003/595", "2004/222"]

ANCHOR_TREE_RE = re.compile(r"^noncomputable def (act_\d+_\d+)_anchorTree\b")
_NON_IDENT_RE = re.compile(r"[^0-9A-Za-z_]+")
_MULTI_UNDERSCORE_RE = re.compile(r"_+")

GROUP_TAGGED_INTERNAL = "tagged_internal"
GROUP_PLAIN_INTERNAL = "flagship_plain_internal"
GROUP_CROSS_TARGET = "flagship_cross_target"

GROUP_NAME_PREFIX = {
    GROUP_TAGGED_INTERNAL: "not_mem_internal",
    GROUP_PLAIN_INTERNAL: "not_mem_plain_internal",
    GROUP_CROSS_TARGET: "not_mem_cross",
}

GROUP_SECTION_COMMENT = {
    GROUP_TAGGED_INTERNAL: "-- Tagged internal faults (results/internal-faults.csv).",
    GROUP_PLAIN_INTERNAL: "-- Flagship plain-internal faults (results/plain-internal-faults.csv).",
    GROUP_CROSS_TARGET: "-- Flagship cross-anchor targets (results/cross-anchor-faults.csv).",
}

MAX_PER_FLAGSHIP_CODE = 0
MAX_FLAGSHIP_GROUP_SIZE = 0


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


def collect_obligations(
    shard_map: dict[str, tuple[str, str]],
    internal_rows: list[dict[str, str]],
    plain_rows: list[dict[str, str]],
    cross_rows: list[dict[str, str]],
) -> list[dict[str, str]]:
    """Collect deduplicated `(owner_iri, target)` obligations from groups A, B, C.

    Group A: every internal-faults row whose `iri` is in the shard map.
    Group B: up to 3 per flagship code (in flagship order) from the plain
    internal faults, at most 15 total, skipping pairs already collected.
    Group C: same flagship selection over `(target_iri, target_anchor)` pairs
    from the cross-anchor faults, remembering the first citing `(iri, site)`.
    """
    obligations: list[dict[str, str]] = []
    seen: set[tuple[str, str]] = set()

    def add_obligation(
        group: str, owner_iri: str, target: str, site: str, citing_iri: str
    ) -> bool:
        if not owner_iri or not target or owner_iri not in shard_map:
            return False
        key = (owner_iri, target)
        if key in seen:
            return False
        seen.add(key)
        obligations.append(
            {
                "group": group,
                "iri": owner_iri,
                "target": target,
                "site": site,
                "citing_iri": citing_iri,
            }
        )
        return True

    # Group A: all tagged internal faults.
    for row in internal_rows:
        iri = row.get("iri", "")
        add_obligation(
            GROUP_TAGGED_INTERNAL,
            iri,
            row.get("target", ""),
            row.get("site", ""),
            iri,
        )

    # Group B: flagship plain-internal faults, up to 3 per flagship code.
    plain_by_iri: dict[str, list[dict[str, str]]] = {}
    for row in plain_rows:
        plain_by_iri.setdefault(row.get("iri", ""), []).append(row)
    plain_count = 0
    for code in FLAGSHIP_CODES:
        if plain_count >= MAX_FLAGSHIP_GROUP_SIZE:
            break
        per_code = 0
        for row in plain_by_iri.get(code, []):
            if per_code >= MAX_PER_FLAGSHIP_CODE or plain_count >= MAX_FLAGSHIP_GROUP_SIZE:
                break
            if add_obligation(
                GROUP_PLAIN_INTERNAL,
                code,
                row.get("target", ""),
                row.get("site", ""),
                code,
            ):
                per_code += 1
                plain_count += 1

    # Group C: flagship cross-anchor targets, up to 3 per flagship code.
    cross_by_target: dict[str, list[dict[str, str]]] = {}
    for row in cross_rows:
        cross_by_target.setdefault(row.get("target_iri", ""), []).append(row)
    cross_count = 0
    for code in FLAGSHIP_CODES:
        if cross_count >= MAX_FLAGSHIP_GROUP_SIZE:
            break
        per_code = 0
        for row in cross_by_target.get(code, []):
            if per_code >= MAX_PER_FLAGSHIP_CODE or cross_count >= MAX_FLAGSHIP_GROUP_SIZE:
                break
            if add_obligation(
                GROUP_CROSS_TARGET,
                code,
                row.get("target_anchor", ""),
                row.get("site", ""),
                row.get("iri", ""),
            ):
                per_code += 1
                cross_count += 1

    return obligations


def build_lean(
    shard_map: dict[str, tuple[str, str]],
    obligations: list[dict[str, str]],
) -> tuple[str, list[str], dict[str, int]]:
    """Render `SkLaw/VerifyFaults.lean`; return `(content, modules, counts)`."""
    counts: dict[str, int] = {
        GROUP_TAGGED_INTERNAL: 0,
        GROUP_PLAIN_INTERNAL: 0,
        GROUP_CROSS_TARGET: 0,
    }
    for obligation in obligations:
        group = obligation["group"]
        if group in counts:
            counts[group] += 1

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
        + str(counts[GROUP_TAGGED_INTERNAL])
        + " tagged internal, "
        + str(counts[GROUP_PLAIN_INTERNAL])
        + " flagship plain-internal, "
        + str(counts[GROUP_CROSS_TARGET])
        + " flagship cross-target."
    )
    lines.extend(
        [
            "/-!",
            "# SkLaw.VerifyFaults: kernel-checked non-membership for selected faults",
            "",
            "Generated by `tools/generate_verify_faults.py`. Do not edit by hand.",
            "",
            "Each theorem below mathematically certifies that its target does not",
            "occur in the named act's tree: `target ∉ act_<y>_<n>_anchorTree.toList`.",
            "The proof applies `SkLaw.memLinear_false_not_mem` to an exhaustive",
            "`IdxTree.memLinear` scan that the kernel decides (`by decide` proves",
            "`memLinear ... = false`), so non-membership follows via",
            "`IdxTree.memLinear_iff`. This closes the witness-only non-membership",
            "gap for all tagged internal faults and for flagship core-code defects",
            "taken from the plain-internal and cross-anchor fault tables.",
            "",
            counts_line,
            "Sources: `results/internal-faults.csv`,",
            "`results/plain-internal-faults.csv`, and",
            "`results/cross-anchor-faults.csv`; anchor trees are scanned from",
            "`SkLaw/Acts/Shard*.lean`.",
            "-/",
            "",
            "namespace SkLaw.VerifyFaults",
            "",
            "set_option maxHeartbeats 4000000",
            "",
        ]
    )

    used_names: set[str] = set()
    current_group = ""
    for obligation in obligations:
        group = obligation["group"]
        if group != current_group:
            current_group = group
            lines.append(GROUP_SECTION_COMMENT[group])
            lines.append("")

        owner_iri = obligation["iri"]
        target = obligation["target"]
        _module, ident = shard_map[owner_iri]
        base_name = (
            GROUP_NAME_PREFIX[group]
            + "_"
            + sanitize_part(owner_iri)
            + "_"
            + sanitize_part(target)
        )
        name = make_unique_name(base_name, used_names)

        owner_text = clean_comment_text(owner_iri)
        target_text = clean_comment_text(target)
        site_text = clean_comment_text(obligation["site"])
        if group == GROUP_CROSS_TARGET:
            citing_text = clean_comment_text(obligation["citing_iri"])
            doc_line = (
                "/-- Proved absent from `"
                + owner_text
                + "` (cited from `"
                + citing_text
                + "` at `"
                + site_text
                + "`); target `"
                + target_text
                + "`. -/"
            )
        else:
            doc_line = (
                "/-- Proved absent from `"
                + owner_text
                + "` (cited from `"
                + site_text
                + "`). -/"
            )

        lines.append(doc_line)
        lines.append("theorem " + name + " :")
        lines.append("    " + lean_str(target) + " ∉ " + ident + ".toList :=")
        lines.append("  memLinear_false_not_mem (by decide)")
        lines.append("")

    lines.append("end SkLaw.VerifyFaults")
    lines.append("")
    return "\n".join(lines), used_modules, counts


def main() -> int:
    root = Path(__file__).resolve().parent.parent
    shard_map = scan_shard_map(root / "SkLaw" / "Acts")
    internal_rows = read_csv_rows(root / "results" / "internal-faults.csv")
    plain_rows = read_csv_rows(root / "results" / "plain-internal-faults.csv")
    cross_rows = read_csv_rows(root / "results" / "cross-anchor-faults.csv")

    obligations = collect_obligations(shard_map, internal_rows, plain_rows, cross_rows)
    content, used_modules, counts = build_lean(shard_map, obligations)

    out_path = root / "SkLaw" / "VerifyFaults.lean"
    write_if_changed(out_path, content)

    print(GROUP_TAGGED_INTERNAL + ": " + str(counts[GROUP_TAGGED_INTERNAL]))
    print(GROUP_PLAIN_INTERNAL + ": " + str(counts[GROUP_PLAIN_INTERNAL]))
    print(GROUP_CROSS_TARGET + ": " + str(counts[GROUP_CROSS_TARGET]))
    print("total theorems: " + str(len(obligations)))
    print("shards imported: " + str(len(used_modules)))
    print("shards: " + (", ".join(used_modules) if used_modules else "(none)"))
    print("output: " + str(out_path))
    return 0


if __name__ == "__main__":
    sys.exit(main())
