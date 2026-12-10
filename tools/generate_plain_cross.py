#!/usr/bin/env python3
"""
Layer 5: formal Lean 4 verification of untagged plain-text cross-statute
citations of the forms ``§ X [ods. Y] [písm. z)] zákona [č.] N/YYYY Z. z.``
and ``čl. X [ods. Y] [písm. z)] Ústavy Slovenskej republiky / ústavy /
ústavného zákona [č.] N/YYYY (Z. z.|Zb.)`` that Slov-Lex's HTML
auto-linker failed to tag as ``<a>`` links.

For every active formalized act (one with an ``act_<y>_<n>_anchorTree`` in
``SkLaw/Acts/Shard*.lean``) the raw HTML is sliced to the ``#predpis`` body
plus ``#poznamky`` footnotes (``#prilohy`` dropped), already-linked ``<a>``
elements are removed so only genuinely untagged citations remain, and the
plain-text pattern above is matched on the stripped text. Historical
amendment / Constitutional-Court boilerplate around a match (±55 chars) is
skipped. Each surviving ``(site, target_iri, target_anchor)`` is witnessed
by the exact ``IdxTree String`` bit path of the target act — computed with
the very same ``build_tree_and_paths`` from ``tools/generate_lean.py`` over
the anchors from ``parse_slovlex.parse_instrument_html``, so paths agree
with ``act_<y>_<n>_anchorTree`` in the shards by construction.

Outputs (all via ``write_if_changed``):
- ``results/plain-cross-anchor-faults.csv``
- ``results/plain-cross-counts.json``
- ``SkLaw/PlainCross.lean`` (per-act ``by decide`` theorems)
"""

from __future__ import annotations

import csv
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from generate_lean import build_tree_and_paths, iri_to_ident, lean_str, render_cross_ref, render_triple_list
from parse_slovlex import parse_instrument_html

ANCHOR_TREE_RE = re.compile(r"^noncomputable def (act_\d+_\d+)_anchorTree\b")
PAT = re.compile(
    r"§\s*(\d+[a-z]?)(?:\s+ods\.\s*(\d+))?(?:\s+písm\.\s*([a-z])\))?\s+"
    r"(?:zákona(?:\s+(?:SNR|FZ|ČNR))?|vyhlášky(?:\s+[^,.;]{1,60}?)?|nariadenia\s+vlády(?:\s+SR|\s+Slovenskej\s+republiky)?|opatrenia(?:\s+[^,.;]{1,60}?)?)\s+"
    r"(?:č\.\s*)?(\d+)/(\d{4})\s*(?:Z\.\s*z\.|Zb\.)"
)
USTAVA_PAT = re.compile(
    r"čl\.\s*(\d+[a-z]?)(?:\s+ods\.\s*(\d+))?(?:\s+písm\.\s*([a-z])\))?\s+"
    r"(?:Ústavy\s+Slovenskej\s+republiky|ústavy|ústavného\s+zákona\s+(?:č\.\s*)?(\d+)/(\d{4})\s*(?:Z\.\s*z\.|Zb\.))"
)
HIST_RE = re.compile(r"(?:v\s+znení|zrušuj|mení\s+a\s+dopĺňa|súladu|nález|zaveden)", re.I)
A_RE = re.compile(r'<a\b[^>]*>.*?</a>', re.S)
TAG_RE = re.compile(r"<[^>]+>")
ID_ATTR_RE = re.compile(r'\bid="([^"]*)"')


def write_if_changed(path: Path, text: str) -> None:
    """Write `text` only if `path` does not exist or its content differs (preserves Lake .olean cache)."""
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.exists() and path.read_text(encoding="utf-8") == text:
        return
    path.write_text(text, encoding="utf-8")


def iri_sort_key(iri: str) -> tuple[int, int]:
    """Numeric `(year, number)` sort key for an IRI `YYYY/N`."""
    year, number = iri.split("/", 1)
    return (int(year), int(number))


def scan_shard_map(acts_dir: Path) -> dict[str, tuple[str, str]]:
    """Map each active formalized IRI (`YYYY/N`) to `(SkLaw.Acts.ShardXXX, act_YYYY_N_anchorTree)`."""
    shard_map: dict[str, tuple[str, str]] = {}
    for path in sorted(acts_dir.glob("Shard*.lean")):
        module = "SkLaw.Acts." + path.stem
        for line in path.read_text(encoding="utf-8").splitlines():
            match = ANCHOR_TREE_RE.match(line)
            if match is None:
                continue
            ident = match.group(1)
            year, number = ident[len("act_"):].split("_", 1)
            iri = year + "/" + number
            if iri not in shard_map:
                shard_map[iri] = (module, ident + "_anchorTree")
    return shard_map


def slice_segment(html_text: str) -> str:
    """Slice from `#predpis` onward, dropping `#prilohy` but keeping `#poznamky`."""
    idx = html_text.find('id="predpis"')
    if idx == -1:
        segment = html_text
    else:
        start = html_text.rfind("<div", 0, idx)
        segment = html_text[start:] if start != -1 else html_text[idx:]
    i_pril = segment.find('id="prilohy"')
    if i_pril == -1:
        return segment
    i_poz = segment.find('id="poznamky"')
    cut = segment.rfind("<div", 0, i_pril)
    if cut == -1:
        cut = i_pril
    if i_poz != -1 and i_pril < i_poz:
        cut2 = segment.rfind("<div", 0, i_poz)
        if cut2 == -1:
            cut2 = i_poz
        if cut2 > cut:
            return segment[:cut] + segment[cut2:]
        return segment[:cut]
    return segment[:cut]


class _TextBuf:
    """Minimal writable buffer so `csv.writer` output can go through `write_if_changed`."""

    def __init__(self) -> None:
        self.parts: list[str] = []

    def write(self, s: str) -> None:
        self.parts.append(s)

    def text(self) -> str:
        return "".join(self.parts)


def _is_site_id(elem_id: str) -> bool:
    return (
        elem_id.startswith("paragraf-")
        or elem_id.startswith("clanok-")
        or elem_id.startswith("poznamky.poznamka-")
    )


def _clean_entities(piece: str) -> str:
    return (
        piece.replace("&nbsp;", " ")
        .replace("&lt;", "<")
        .replace("&gt;", ">")
        .replace("&quot;", '"')
        .replace("&#39;", "'")
        .replace("&apos;", "'")
        .replace("&amp;", "&")
    )


def _tag_parts(tag_text: str) -> tuple[str, bool, bool, str]:
    """Return `(name, is_close, is_self_closing, id_value)` for one `<...>` tag."""
    inner = tag_text[1:-1].strip()
    is_close = inner.startswith("/")
    if is_close:
        inner = inner[1:].strip()
    is_self = inner.endswith("/")
    if is_self:
        inner = inner[:-1].strip()
    name = inner.split(None, 1)[0].lower() if inner else ""
    match = ID_ATTR_RE.search(tag_text)
    elem_id = match.group(1) if match else ""
    return name, is_close, is_self, elem_id


def _strip_site_suffix(site: str) -> str:
    """Strip trailing `.text` / `.oznacenie` suffixes from a recorded site id."""
    while site.endswith(".text") or site.endswith(".oznacenie"):
        if site.endswith(".text"):
            site = site[: -len(".text")]
        else:
            site = site[: -len(".oznacenie")]
    return site


def _current_site(stack: list[tuple[str, str, bool]]) -> str:
    """Nearest enclosing site anchor, else `poznamky` inside footnotes, else `body`."""
    for _name, anchor, _is_poz in reversed(stack):
        if anchor:
            return _strip_site_suffix(anchor)
    for _name, _anchor, is_poz in stack:
        if is_poz:
            return "poznamky"
    return "body"


def _strip_with_sites(segment: str) -> tuple[str, list[str]]:
    """Strip tags and collapse whitespace, keeping a parallel per-character site list."""
    raw_parts: list[str] = []
    raw_sites: list[str] = []
    stack: list[tuple[str, str, bool]] = []

    def emit(piece: str) -> None:
        if not piece:
            return
        site = _current_site(stack)
        raw_parts.append(piece)
        raw_sites.extend([site] * len(piece))

    pos = 0
    for match in TAG_RE.finditer(segment):
        emit(_clean_entities(segment[pos:match.start()]))
        name, is_close, is_self, elem_id = _tag_parts(match.group(0))
        if name and not name.startswith("!") and not name.startswith("?"):
            if is_close:
                for idx in range(len(stack) - 1, -1, -1):
                    if stack[idx][0] == name:
                        del stack[idx:]
                        break
            else:
                anchor = elem_id if _is_site_id(elem_id) else ""
                is_poz = elem_id == "poznamky" or elem_id.startswith("poznamky~")
                if not is_self:
                    stack.append((name, anchor, is_poz))
        emit(" ")
        pos = match.end()
    emit(_clean_entities(segment[pos:]))
    raw = "".join(raw_parts)
    collapsed_parts: list[str] = []
    collapsed_sites: list[str] = []
    i = 0
    n = len(raw)
    while i < n:
        ch = raw[i]
        collapsed_parts.append(" " if ch.isspace() else ch)
        collapsed_sites.append(raw_sites[i])
        if ch.isspace():
            while i < n and raw[i].isspace():
                i += 1
        else:
            i += 1
    return "".join(collapsed_parts), collapsed_sites


def extract_plain_cross_refs(
    html_text: str,
    iri: str,
    shard_map: dict[str, tuple[str, str]],
    ustava_prefix_map: dict[str, str] | None = None,
) -> list[tuple[str, str, str]]:
    """Deduplicated sorted `(site, target_iri, target_anchor)` plain-text cross refs of one act."""
    segment = slice_segment(html_text)
    segment = A_RE.sub(" ", segment)
    text, sites = _strip_with_sites(segment)
    prefix_map: dict[str, str] = ustava_prefix_map if ustava_prefix_map is not None else {}
    found: set[tuple[str, str, str]] = set()
    for match in PAT.finditer(text):
        sec = match.group(1)
        ods = match.group(2)
        pism = match.group(3)
        target_iri = match.group(5) + "/" + str(int(match.group(4)))
        if target_iri == iri or target_iri not in shard_map:
            continue
        ctx = text[max(0, match.start() - 55):match.end() + 55]
        if HIST_RE.search(ctx):
            continue
        if pism and ods:
            target_anchor = "paragraf-" + sec + ".odsek-" + ods + ".pismeno-" + pism
        elif ods:
            target_anchor = "paragraf-" + sec + ".odsek-" + ods
        else:
            target_anchor = "paragraf-" + sec
        site = _strip_site_suffix(sites[match.start()] if sites else "body")
        found.add((site, target_iri, target_anchor))
    for match in USTAVA_PAT.finditer(text):
        art = match.group(1)
        ods = match.group(2)
        pism = match.group(3)
        num = match.group(4)
        yr = match.group(5)
        if yr is not None and num is not None:
            target_iri = yr + "/" + num
        else:
            target_iri = "1992/460"
        if target_iri == iri or target_iri not in shard_map:
            continue
        ctx = text[max(0, match.start() - 55):match.end() + 55]
        if HIST_RE.search(ctx):
            continue
        prefix = _ustava_article_prefix(target_iri, prefix_map)
        if pism and ods:
            target_anchor = prefix + "-" + art + ".odsek-" + ods + ".pismeno-" + pism
        elif ods:
            target_anchor = prefix + "-" + art + ".odsek-" + ods
        else:
            target_anchor = prefix + "-" + art
        site = _strip_site_suffix(sites[match.start()] if sites else "body")
        found.add((site, target_iri, target_anchor))
    return sorted(found)


def witness_path_map(root: Path, target_iri: str) -> dict[str, list[bool]]:
    """Exact `anchor -> bit path` map, built exactly as `tools/generate_lean.py` builds anchor trees."""
    year, number = target_iri.split("/", 1)
    html_path = root / "data" / "raw" / year / (number + ".html")
    if not html_path.exists():
        return {}
    html_text = html_path.read_text(encoding="utf-8")
    parsed = parse_instrument_html(
        html=html_text, iri=target_iri, citation="", title="", kind="", effective_from=""
    )
    _tree, paths = build_tree_and_paths(parsed.anchors)
    return paths


def _ustava_article_prefix(target_iri: str, prefix_map: dict[str, str]) -> str:
    """Article anchor prefix of the target act, cached in `prefix_map`.

    The target act's anchor set decides: `ustavnyclanok` when it contains
    any `ustavnyclanok-` anchor (the case for `1992/460`), else `clanok`.
    """
    if target_iri in prefix_map:
        return prefix_map[target_iri]
    root = Path(__file__).resolve().parent.parent
    anchors = witness_path_map(root, target_iri)
    if any(anchor.startswith("ustavnyclanok-") for anchor in anchors):
        prefix = "ustavnyclanok"
    elif target_iri == "1992/460":
        prefix = "ustavnyclanok"
    else:
        prefix = "clanok"
    prefix_map[target_iri] = prefix
    return prefix


def render_csv_text(rows: list[tuple[str, str, str, str]]) -> str:
    buf = _TextBuf()
    writer = csv.writer(buf, lineterminator="\n")
    writer.writerow(["iri", "site", "target_iri", "target_anchor"])
    writer.writerows(rows)
    return buf.text()


def render_lean(
    refs_by_act: dict[str, list[tuple[str, str, str]]],
    paths_by_target: dict[str, dict[str, list[bool]]],
    shard_map: dict[str, tuple[str, str]],
    shards_imported: list[str],
) -> str:
    lines: list[str] = ["import SkLaw.Basic"]
    lines.extend("import " + module for module in shards_imported)
    lines.extend(
        [
            "",
            "/-! Generated by tools/generate_plain_cross.py (Layer 5: untagged plain-text cross-statute citations). Do not edit by hand. -/",
            "",
            "set_option maxHeartbeats 1000000",
            "",
            "namespace SkLaw.PlainCross",
            "",
            "def checkPlainCross (lookup : String → String → Option (List Bool) → Bool) (refs : List CrossRefWitness) : List (String × String × String) := refs.filterMap fun r => if lookup r.targetIri r.targetAnchor r.path then none else some (r.site, r.targetIri, r.targetAnchor)",
            "",
            "theorem checkPlainCross_passing_resolve",
            "    {lookup : String → String → Option (List Bool) → Bool} {refs : List CrossRefWitness}",
            "    {r : CrossRefWitness} (hr : r ∈ refs)",
            "    (h : (r.site, r.targetIri, r.targetAnchor) ∉ checkPlainCross lookup refs) :",
            "    lookup r.targetIri r.targetAnchor r.path = true := by",
            "  cases hc : lookup r.targetIri r.targetAnchor r.path with",
            "  | true => rfl",
            "  | false =>",
            "      exfalso",
            "      apply h",
            "      simp only [checkPlainCross, List.mem_filterMap]",
            "      exact ⟨r, hr, by simp [hc]⟩",
            "",
            "theorem checkPlainCross_fault_origin",
            "    {lookup : String → String → Option (List Bool) → Bool} {refs : List CrossRefWitness}",
            "    {site tiri tanc : String}",
            "    (h : (site, tiri, tanc) ∈ checkPlainCross lookup refs) :",
            "    ∃ r ∈ refs, r.site = site ∧ r.targetIri = tiri ∧",
            "      r.targetAnchor = tanc ∧ lookup tiri tanc r.path = false := by",
            "  simp only [checkPlainCross, List.mem_filterMap] at h",
            "  obtain ⟨r, hr, hfr⟩ := h",
            "  cases hc : lookup r.targetIri r.targetAnchor r.path with",
            "  | true => simp [hc] at hfr",
            "  | false =>",
            "      simp [hc] at hfr",
            "      refine ⟨r, hr, hfr.1, hfr.2.1, hfr.2.2, ?_⟩",
            "      rw [← hfr.2.1, ← hfr.2.2]",
            "      exact hc",
            "",
        ]
    )
    for iri in sorted(refs_by_act, key=iri_sort_key):
        refs = refs_by_act[iri]
        ident = iri_to_ident(iri)
        targets = sorted({t_iri for _site, t_iri, _tanc in refs})
        lines.append(
            "private noncomputable def " + ident + "_lookup (tiri tanc : String) (p : Option (List Bool)) : Bool := match tiri with"
        )
        for t_iri in targets:
            tree_ident = shard_map[t_iri][1]
            lines.append("  | " + lean_str(t_iri) + " => " + tree_ident + ".checkMember tanc p")
        lines.append("  | _ => false")
        ref_items = ", ".join(
            render_cross_ref(site, t_iri, tanc, paths_by_target[t_iri].get(tanc))
            for site, t_iri, tanc in refs
        )
        lines.append(
            "noncomputable def " + ident + "_plainCrossRefs : List CrossRefWitness := [" + ref_items + "]"
        )
        faults = [
            (site, t_iri, tanc)
            for site, t_iri, tanc in refs
            if tanc not in paths_by_target[t_iri]
        ]
        lines.append(
            "theorem "
            + ident
            + "_plainCross_check : checkPlainCross "
            + ident
            + "_lookup "
            + ident
            + "_plainCrossRefs = "
            + render_triple_list(faults)
            + " := by decide"
        )
        lines.append("")
    lines.append("end SkLaw.PlainCross")
    lines.append("")
    return "\n".join(lines)


def main() -> int:
    root = Path(__file__).resolve().parent.parent
    shard_map = scan_shard_map(root / "SkLaw" / "Acts")
    refs_by_act: dict[str, list[tuple[str, str, str]]] = {}
    target_iris: set[str] = set()
    ustava_prefix_map: dict[str, str] = {}
    for iri in sorted(shard_map, key=iri_sort_key):
        year, number = iri.split("/", 1)
        html_path = root / "data" / "raw" / year / (number + ".html")
        if not html_path.exists():
            continue
        refs = extract_plain_cross_refs(
            html_path.read_text(encoding="utf-8"), iri, shard_map, ustava_prefix_map
        )
        if refs:
            refs_by_act[iri] = refs
            for _site, t_iri, _tanc in refs:
                target_iris.add(t_iri)
    paths_by_target = {t_iri: witness_path_map(root, t_iri) for t_iri in sorted(target_iris, key=iri_sort_key)}
    fault_rows: list[tuple[str, str, str, str]] = []
    faulty_acts: set[str] = set()
    total_refs = 0
    for iri in sorted(refs_by_act, key=iri_sort_key):
        for site, t_iri, tanc in refs_by_act[iri]:
            total_refs += 1
            if tanc not in paths_by_target[t_iri]:
                fault_rows.append((iri, site, t_iri, tanc))
                faulty_acts.add(iri)
    fault_rows.sort(key=lambda row: (iri_sort_key(row[0]), row[1], row[2], row[3]))
    shards_imported = sorted({shard_map[t_iri][0] for t_iri in target_iris})
    counts = {
        "plain_cross_refs": total_refs,
        "plain_cross_faults": len(fault_rows),
        "plain_cross_citing_acts": len(refs_by_act),
        "plain_cross_faulty_acts": len(faulty_acts),
        "plain_cross_target_acts": len(target_iris),
        "plain_cross_shards_imported": len(shards_imported),
    }
    write_if_changed(root / "results" / "plain-cross-anchor-faults.csv", render_csv_text(fault_rows))
    write_if_changed(
        root / "results" / "plain-cross-counts.json",
        json.dumps(counts, indent=2, sort_keys=True) + "\n",
    )
    write_if_changed(
        root / "SkLaw" / "PlainCross.lean",
        render_lean(refs_by_act, paths_by_target, shard_map, shards_imported),
    )
    print(
        "plain-cross: refs=" + str(counts["plain_cross_refs"])
        + " faults=" + str(counts["plain_cross_faults"])
        + " citing_acts=" + str(counts["plain_cross_citing_acts"])
        + " faulty_acts=" + str(counts["plain_cross_faulty_acts"])
        + " target_acts=" + str(counts["plain_cross_target_acts"])
        + " shards_imported=" + str(counts["plain_cross_shards_imported"])
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
