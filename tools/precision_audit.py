#!/usr/bin/env python3
"""Deterministic, seeded, stratified legal-precision audit of fault lists.

Samples fault rows (seed 20261210), re-checks every sampled row against the
raw Slov-Lex HTML in data/raw/{year}/{num}.html, and classifies each row
from that raw evidence only:

- parser precision: target anchor genuinely absent from target HTML
  (exact id="..." absence); presence flags parser_false_positive.
- why missing: section_deleted_or_nonexistent /
  subdivision_missing_in_existing_section / structural_container_anchor /
  target_repealed_placeholder.
- citing context: citing_in_footnote (poznamk in site) /
  citing_in_transitional_or_final (nearest governing nadpis heading) /
  citing_in_operative_body.
- substantive drafting-defect precision: operative body citing a deleted
  section or a missing subdivision (excludes structural DOM drift,
  footnotes, transitional/final provisions, false positives).

Reports exact Wilson score 95% intervals per stratum and a stratified
(FPC-corrected) weighted overall estimate. Stdlib only. Re-running with
the same seed produces byte-identical outputs (no timestamps).
"""

from __future__ import annotations

import bisect
import csv
import json
import math
import random
import re
import unicodedata
from collections import Counter
from pathlib import Path

SEED = 20261210
Z95 = 1.959963984540054  # standard normal 0.975 quantile
ROOT = Path(__file__).resolve().parent.parent
RAW_DIR = ROOT / "data" / "raw"
RESULTS_DIR = ROOT / "results"
JSON_OUT = RESULTS_DIR / "precision-audit.json"
MD_OUT = ROOT / "PRECISION.md"

ID_RE = re.compile(r'\bid="([^"]+)"')
NADPIS_RE = re.compile(r'id="([^"]*nadpis[^"]*)"[^>]*>(.*?)</div>', re.S)
TEXT_DIV_RE_TMPL = r'id="{0}"[^>]*>(.*?)</div>'
TAG_RE = re.compile(r"<[^>]+>")
# Mirrors tools/parse_slovlex.py REPEALED_TEXT_RE (placeholder-only text).
REPEALED_TEXT_RE = re.compile(
    r"^(?:§\s*\d+[a-z]*\s*)?(?:čl\.\s*\d+[a-z]*\s*)?"
    r"(?:\(\d+\)\s*)?"
    r"(?:zrušen[ýáé]\b|vypusten[ýáé]\b|zrušuje\s+sa\b|\.{3,}|–|-)\s*"
    r"(?:od\s+\d{1,2}\.\s*\d{1,2}\.\s*\d{4}\.?|zákonom.*)?$",
    re.I,
)
TRANSITIONAL_FOLDED_RE = re.compile(r"(prechodn|zaverec|ucinnos)")

WHY_SECTION_DELETED = "section_deleted_or_nonexistent"
WHY_SUBDIVISION_MISSING = "subdivision_missing_in_existing_section"
WHY_STRUCTURAL = "structural_container_anchor"
WHY_REPEALED = "target_repealed_placeholder"
WHY_TARGET_PRESENT = "target_present"
WHY_TARGET_FILE_MISSING = "target_file_missing"

CTX_OPERATIVE = "citing_in_operative_body"
CTX_FOOTNOTE = "citing_in_footnote"
CTX_TRANSITIONAL = "citing_in_transitional_or_final"

STRUCTURAL_MARKERS = (
    ".cast-", ".hlava-", ".diel-", ".oddiel-", ".skupinaParagrafov-",
    "skupinaParagrafov-", ".clanok-",
)

# (key, label, source csv, target column, kind, n or None for census, env)
STRATA_DEFS = [
    ("A", "Post-1993 cross-anchor (citing year >= 1993)",
     "results/cross-anchor-faults.csv", "target_anchor", "sampled_post", 50),
    ("B", "Pre-1993 cross-anchor (citing year < 1993)",
     "results/cross-anchor-faults.csv", "target_anchor", "sampled_pre", 25),
    ("C", "Post-1993 plain-internal (citing year >= 1993)",
     "results/plain-internal-faults.csv", "target", "sampled_post", 50),
    ("D", "Pre-1993 plain-internal (citing year < 1993)",
     "results/plain-internal-faults.csv", "target", "sampled_pre", 25),
    ("E", "Internal faults (census)",
     "results/internal-faults.csv", "target", "census", None),
    ("F", "Plain cross-anchor faults (census)",
     "results/plain-cross-anchor-faults.csv", "target_anchor", "census", None),
]


def fold(s: str) -> str:
    """Lowercase and strip diacritics for keyword matching."""
    return "".join(
        c for c in unicodedata.normalize("NFD", s.lower())
        if unicodedata.category(c) != "Mn"
    )


def wilson(k: int, n: int) -> tuple[float, float]:
    """Wilson score interval (95%) for k successes in n trials."""
    if n <= 0:
        return (0.0, 1.0)
    p = k / n
    z2 = Z95 * Z95
    denom = 1.0 + z2 / n
    center = (p + z2 / (2 * n)) / denom
    half = Z95 * math.sqrt(p * (1 - p) / n + z2 / (4 * n * n)) / denom
    return (max(0.0, center - half), min(1.0, center + half))


def r6(x: float) -> float:
    return round(float(x), 6)


class ActHtml:
    """Cached raw HTML plus extracted id index for one act file."""

    __slots__ = ("path", "exists", "text", "ids", "offsets",
                 "nadpis_offsets", "nadpis_texts", "nadpis_ids")

    def __init__(self, path: Path):
        self.path = path
        self.exists = path.is_file()
        self.text = ""
        self.ids: set[str] = set()
        self.offsets: dict[str, int] = {}
        self.nadpis_offsets: list[int] = []
        self.nadpis_texts: list[str] = []
        self.nadpis_ids: list[str] = []
        if not self.exists:
            return
        self.text = path.read_text(encoding="utf-8", errors="replace")
        for m in ID_RE.finditer(self.text):
            aid = m.group(1)
            self.ids.add(aid)
            if aid not in self.offsets:
                self.offsets[aid] = m.start()
        for m in NADPIS_RE.finditer(self.text):
            plain = re.sub(r"\s+", " ", TAG_RE.sub(" ", m.group(2))).strip()
            self.nadpis_offsets.append(m.start())
            self.nadpis_texts.append(plain)
            self.nadpis_ids.append(m.group(1))

    def text_of_id(self, aid: str) -> str | None:
        if aid not in self.ids:
            return None
        m = re.search(TEXT_DIV_RE_TMPL.format(re.escape(aid)), self.text, re.S)
        if not m:
            return None
        return re.sub(r"\s+", " ", TAG_RE.sub(" ", m.group(1))).strip()

    def nearest_nadpis(self, offset: int, cast_only: bool = False) -> str | None:
        idx = bisect.bisect_left(self.nadpis_offsets, offset) - 1
        while idx >= 0:
            if not cast_only or ".cast-" in self.nadpis_ids[idx]:
                return self.nadpis_texts[idx]
            idx -= 1
        return None


_cache: dict[str, ActHtml] = {}


def get_act(rel_path: str) -> ActHtml:
    if rel_path not in _cache:
        _cache[rel_path] = ActHtml(ROOT / rel_path)
    return _cache[rel_path]


def act_rel_path(iri: str) -> str:
    year, num = iri.split("/", 1)
    return f"data/raw/{year}/{num}.html"


def is_structural(target: str) -> bool:
    first = target.split(".", 1)[0]
    if first == "predpis" or first.startswith("priloh"):
        return True
    if first.startswith(("hlava-", "diel-", "cast-", "skupinaParagrafov-")):
        return True
    return any(marker in target for marker in STRUCTURAL_MARKERS)


def parent_section_of(target: str) -> str | None:
    first = target.split(".", 1)[0]
    if first.startswith("paragraf-") or first.startswith("ustavnyclanok-"):
        return first.split("~", 1)[0]
    return None


def is_repealed_placeholder(act: ActHtml, parent: str) -> bool:
    texts = []
    for aid in act.ids:
        if aid == parent + ".text" or (
            aid.startswith(parent + ".") and aid.endswith(".text")
        ):
            t = act.text_of_id(aid)
            if t:
                texts.append(t)
    if not texts:
        return False
    joined = re.sub(r"\s+", " ", " ".join(texts)).strip()
    return len(joined) <= 200 and bool(REPEALED_TEXT_RE.match(joined))


def classify_target(target_act: ActHtml, target: str):
    """Return (absent_verified, false_positive, why, parent, parent_exists, children)."""
    if not target_act.exists:
        return (False, False, WHY_TARGET_FILE_MISSING, parent_section_of(target), None, [])
    if target in target_act.ids:
        return (False, True, WHY_TARGET_PRESENT, parent_section_of(target), None, [])
    parent = parent_section_of(target)
    if is_structural(target):
        return (True, False, WHY_STRUCTURAL, parent, False, [])
    if parent is None:
        # Non-section, non-structural-prefixed anchor: a container anchor.
        return (True, False, WHY_STRUCTURAL, None, False, [])
    parent_exists = parent in target_act.ids
    if not parent_exists:
        return (True, False, WHY_SECTION_DELETED, parent, False, [])
    if target == parent or target.split("~", 1)[0] == parent:
        # Bare section target absent handled above (parent absent); here
        # parent exists but exact target (e.g. ~dup form) is absent.
        return (True, False, WHY_SECTION_DELETED, parent, True, [])
    children = sorted(
        aid for aid in target_act.ids
        if aid.startswith(parent + ".")
        and not aid.endswith((".oznacenie", ".text", ".nadpis"))
    )
    if is_repealed_placeholder(target_act, parent):
        return (True, False, WHY_REPEALED, parent, True, children[:8])
    return (True, False, WHY_SUBDIVISION_MISSING, parent, True, children[:8])


def classify_context(citing_act: ActHtml, site: str):
    """Return (context, found_in_html, headings_checked)."""
    if "poznamk" in site:
        found = site in citing_act.ids if citing_act.exists else False
        return (CTX_FOOTNOTE, found, [])
    if not citing_act.exists:
        return (CTX_OPERATIVE, False, [])
    lookup_id = site
    if lookup_id not in citing_act.offsets and "~" in site:
        lookup_id = site.split("~", 1)[0]
    if lookup_id not in citing_act.offsets:
        return (CTX_OPERATIVE, False, [])
    offset = citing_act.offsets[lookup_id]
    headings: list[str] = []
    section_part = lookup_id.split(".", 1)[0].split("~", 1)[0]
    if section_part.startswith(("paragraf-", "ustavnyclanok-")):
        own = citing_act.text_of_id(section_part + ".nadpis")
        if own:
            headings.append(own)
    if "." in lookup_id:
        prev = citing_act.nearest_nadpis(offset)
        if prev:
            headings.append(prev)
    cast = citing_act.nearest_nadpis(offset, cast_only=True)
    if cast:
        headings.append(cast)
    # De-duplicate, keep order, truncate for evidence.
    seen: list[str] = []
    for h in headings:
        h = h[:120]
        if h not in seen:
            seen.append(h)
    if any(TRANSITIONAL_FOLDED_RE.search(fold(h)) for h in seen):
        return (CTX_TRANSITIONAL, True, seen)
    return (CTX_OPERATIVE, True, seen)


def load_rows(source_rel: str) -> list[dict]:
    with open(ROOT / source_rel, encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))


def citing_year(iri: str) -> int:
    return int(iri.split("/", 1)[0])


def precision_block(k: int, n: int) -> dict:
    lo, hi = wilson(k, n)
    return {"k": k, "n": n, "p": r6(k / n) if n else 0.0,
            "wilson95": [r6(lo), r6(hi)]}


def stratified_overall(strata: list[dict], field: str) -> dict:
    """Weighted estimate with FPC-corrected stratified variance (normal 95% CI)."""
    total_n_pop = sum(s["population_N"] for s in strata)
    weighted = sum(
        s["population_N"] * s[field]["p"] for s in strata
    ) / total_n_pop
    var = 0.0
    pooled_k = 0
    pooled_n = 0
    for s in strata:
        p = s[field]["p"]
        n = s[field]["n"]
        big_n = s["population_N"]
        pooled_k += s[field]["k"]
        pooled_n += n
        if n > 1 and big_n > 0:
            fpc = 1.0 - n / big_n
            if fpc > 0:
                var += ((big_n / total_n_pop) ** 2) * fpc * p * (1 - p) / (n - 1)
    se = math.sqrt(var)
    lo = max(0.0, weighted - Z95 * se)
    hi = min(1.0, weighted + Z95 * se)
    plo, phi = wilson(pooled_k, pooled_n)
    return {
        "weighted_p": r6(weighted),
        "stratified_ci95": [r6(lo), r6(hi)],
        "stratified_se": r6(se),
        "pooled_unweighted": {
            "k": pooled_k, "n": pooled_n,
            "p": r6(pooled_k / pooled_n) if pooled_n else 0.0,
            "wilson95": [r6(plo), r6(phi)],
        },
    }


def select_examples(strata_rows: dict[str, list[dict]]) -> list[dict]:
    """Deterministic picks (strata A-F order): up to two operative hits per
    substantive why-category, first structural/repealed hit in any context,
    first false positive, first verified footnote and transitional hits."""
    picks: list[dict] = []
    picked_ids: set[int] = set()

    def take(row: dict) -> None:
        picked_ids.add(id(row))
        picks.append({
            "stratum": row["stratum"], "iri": row["iri"], "site": row["site"],
            "target_iri": row["target_iri"], "target_anchor": row["target_anchor"],
            "why_missing": row["why_missing"],
            "citing_context": row["citing_context"],
            "parent_section": row["parent_section"],
            "parent_exists": row["parent_exists"],
            "existing_children_sample": row["existing_children_sample"],
            "citing_headings_checked": row["citing_headings_checked"],
            "citing_path": row["citing_path"], "target_path": row["target_path"],
        })

    ordered = [r for key in "ABCDEF" for r in strata_rows.get(key, [])]
    for why in (WHY_SECTION_DELETED, WHY_SUBDIVISION_MISSING):
        taken = 0
        for row in ordered:
            if taken >= 2:
                break
            if (row["why_missing"] == why
                    and row["citing_context"] == CTX_OPERATIVE
                    and id(row) not in picked_ids):
                take(row)
                taken += 1
    for pred in (
        lambda r: r["why_missing"] == WHY_STRUCTURAL,
        lambda r: r["why_missing"] == WHY_REPEALED,
        lambda r: r["parser_false_positive"],
        lambda r: r["citing_context"] == CTX_FOOTNOTE and r["target_absent_verified"],
        lambda r: r["citing_context"] == CTX_TRANSITIONAL and r["target_absent_verified"],
    ):
        for row in ordered:
            if pred(row) and id(row) not in picked_ids:
                take(row)
                break
    return picks


def pct(p: float) -> str:
    return f"{100 * p:.2f}%"


def ci_str(block: dict) -> str:
    lo, hi = block["wilson95"]
    return f"{pct(block['p'])} (Wilson 95% CI {pct(lo)}–{pct(hi)})"


def build_report() -> dict:
    rng = random.Random(SEED)
    strata_out: dict[str, dict] = {}
    strata_rows: dict[str, list[dict]] = {}
    for key, label, source, target_col, kind, sample_n in STRATA_DEFS:
        all_rows = load_rows(source)
        if kind == "census":
            population = all_rows
            sampled = list(all_rows)
        elif kind == "sampled_post":
            population = [r for r in all_rows if citing_year(r["iri"]) >= 1993]
            sampled = rng.sample(population, sample_n)
        else:
            population = [r for r in all_rows if citing_year(r["iri"]) < 1993]
            sampled = rng.sample(population, sample_n)
        rows: list[dict] = []
        for raw in sampled:
            iri = raw["iri"]
            site = raw["site"]
            target_anchor = raw[target_col]
            target_iri = raw.get("target_iri") or iri
            citing_path = act_rel_path(iri)
            target_path = act_rel_path(target_iri)
            citing_act = get_act(citing_path)
            target_act = get_act(target_path)
            absent, fp, why, parent, parent_exists, children = \
                classify_target(target_act, target_anchor)
            context, found, headings = classify_context(citing_act, site)
            substantive = (
                context == CTX_OPERATIVE
                and why in (WHY_SECTION_DELETED, WHY_SUBDIVISION_MISSING)
            )
            rows.append({
                "stratum": key,
                "source_file": source,
                "iri": iri,
                "site": site,
                "target_iri": target_iri,
                "target_anchor": target_anchor,
                "citing_path": citing_path,
                "target_path": target_path,
                "citing_file_exists": citing_act.exists,
                "target_file_exists": target_act.exists,
                "target_present_in_html": (not absent and fp) if target_act.exists else None,
                "target_absent_verified": absent,
                "parser_false_positive": fp,
                "parser_precise": absent,
                "why_missing": why,
                "parent_section": parent,
                "parent_exists": parent_exists,
                "existing_children_sample": children,
                "citing_context": context,
                "citing_found_in_html": found,
                "citing_headings_checked": headings,
                "substantive_defect": substantive,
            })
        strata_rows[key] = rows
        n = len(rows)
        k_parser = sum(1 for r in rows if r["parser_precise"])
        k_subst = sum(1 for r in rows if r["substantive_defect"])
        strata_out[key] = {
            "label": label,
            "source_file": source,
            "kind": kind,
            "population_N": len(population),
            "sample_n": n,
            "parser_precision": precision_block(k_parser, n),
            "substantive_precision": precision_block(k_subst, n),
            "why_counts": dict(sorted(Counter(r["why_missing"] for r in rows).items())),
            "context_counts": dict(sorted(Counter(r["citing_context"] for r in rows).items())),
            "rows": rows,
        }
    ordered_strata = [strata_out[k] for k in "ABCDEF"]
    overall_why: Counter = Counter()
    overall_ctx: Counter = Counter()
    for s in ordered_strata:
        overall_why.update(s["why_counts"])
        overall_ctx.update(s["context_counts"])
    examples = select_examples(strata_rows)
    report = {
        "seed": SEED,
        "method": {
            "sampling": (
                "Python random.Random(20261210).sample(population_in_file_order, n) "
                "applied to strata A, B, C, D in that order; E and F are full censuses "
                "in file order. Stratum year is the citing act year (iri prefix)."
            ),
            "target_check": (
                "Exact id=\"<target_anchor>\" presence in the raw target HTML "
                "data/raw/{year}/{num}.html; absence = verified absent."
            ),
            "why_precedence": (
                "target_file_missing > target_present (parser_false_positive) > "
                "structural_container_anchor (predpis./prilohy.* or cast/hlava/diel/"
                "oddiel/skupinaParagrafov/clanok marker, or any non-section first "
                "component) > section_deleted_or_nonexistent (parent paragraf-*/"
                "ustavnyclanok-* absent) > target_repealed_placeholder (parent exists "
                "but its joined .text content is placeholder-only per "
                "REPEALED_TEXT_RE mirrored from tools/parse_slovlex.py) > "
                "subdivision_missing_in_existing_section."
            ),
            "citing_context": (
                "citing_in_footnote iff 'poznamk' in site; else "
                "citing_in_transitional_or_final iff the governing nadpis heading "
                "(own-section nadpis, nearest preceding nadpis for subdivision "
                "sites, nearest preceding predpis.cast-*.nadpis; diacritic-folded "
                "match on prechodn|zaverec|ucinnos) matches; else "
                "citing_in_operative_body. Synthetic sites (frontmatter, body) "
                "with no HTML element fall back to operative body."
            ),
            "parser_precision": "target_absent_verified / sampled rows per stratum.",
            "substantive_precision": (
                "operative body AND why in {section_deleted_or_nonexistent, "
                "subdivision_missing_in_existing_section}, over sampled rows."
            ),
            "wilson95": "Wilson score interval, z = 1.959963984540054.",
            "overall_weighted": (
                "Population-weighted mean of stratum proportions (census strata "
                "entering at exact values); 95% CI from FPC-corrected stratified "
                "variance with normal approximation. Unweighted pooled Wilson "
                "also reported for reference."
            ),
        },
        "strata": strata_out,
        "overall": {
            "population_N": sum(s["population_N"] for s in ordered_strata),
            "sampled_n": sum(s["sample_n"] for s in ordered_strata),
            "parser_precision": stratified_overall(ordered_strata, "parser_precision"),
            "substantive_precision": stratified_overall(ordered_strata, "substantive_precision"),
            "why_counts": dict(sorted(overall_why.items())),
            "context_counts": dict(sorted(overall_ctx.items())),
        },
        "examples": examples,
    }
    return report


def write_markdown(report: dict) -> None:
    s = report["strata"]
    o = report["overall"]
    lines: list[str] = []
    a = lines.append
    a("# Precision audit of Slovak law fault lists")
    a("")
    a(f"Deterministic stratified audit with fixed seed `{SEED}`. Every sampled fault "
      f"was re-checked against the raw Slov-Lex HTML in `data/raw/{{year}}/{{num}}.html`. "
      f"Sampled rows: {o['sampled_n']} (150 sampled + 65 census) from "
      f"{o['population_N']:,} flagged rows.")
    a("")
    _op = o["parser_precision"]
    _os = o["substantive_precision"]
    a(f"**Headline:** {_op['pooled_unweighted']['k']}/{_op['pooled_unweighted']['n']} "
      f"sampled targets verified absent from raw HTML "
      f"(parser precision {pct(_op['weighted_p'])} weighted). "
      f"Weighted substantive drafting-defect precision is {pct(_os['weighted_p'])} "
      f"(stratified 95% CI {pct(_os['stratified_ci95'][0])}–{pct(_os['stratified_ci95'][1])}).")
    a("")
    a("## Method")
    a("")
    a("- Strata A–D: `random.Random(20261210).sample(...)` on file-order populations "
      "in stratum order A, B, C, D. Stratum year is the citing act year. "
      "Strata E–F: full census in file order.")
    a("- Target check: exact `id=\"<target_anchor>\"` presence in raw target HTML. "
      "Presence flags `parser_false_positive`; absence is `target_absent_verified`.")
    a("- Why missing (precedence): structural container > parent section absent "
      "(`section_deleted_or_nonexistent`) > parent exists only as repealed placeholder "
      "(`zrušený`/`vypustený` placeholder text, `REPEALED_TEXT_RE` mirrored from "
      "`tools/parse_slovlex.py`) > `subdivision_missing_in_existing_section`.")
    a("- Citing context: footnote iff `poznamk` in site; else transitional/final iff "
      "the governing `nadpis` heading matches prechodné/záverečné/účinnosť "
      "(diacritic-folded); else operative body. Synthetic sites (`frontmatter`, `body`) "
      "without an HTML element count as operative body.")
    a("- Parser precision = verified absent / sampled. Substantive drafting-defect "
      "precision = operative body citing a deleted section or missing subdivision, "
      "over sampled (excludes structural DOM drift, footnotes, transitional/final, "
      "repealed placeholders, and false positives).")
    a("- Intervals: exact Wilson score 95% CI per stratum (z = 1.959964). Overall "
      "estimates are population-weighted; their 95% CI uses FPC-corrected stratified "
      "variance (normal approximation; census strata contribute no sampling variance).")
    a("")
    a("## Sampling frame")
    a("")
    a("| Stratum | Source | Population N | Sampled n |")
    a("|---|---|---:|---:|")
    for key in "ABCDEF":
        st = s[key]
        a(f"| {key} | `{st['source_file']}` | {st['population_N']:,} | {st['sample_n']} |")
    a(f"| Total |  | {o['population_N']:,} | {o['sampled_n']} |")
    a("")
    a("Strata: A post-1993 cross-anchor, B pre-1993 cross-anchor, C post-1993 "
      "plain-internal, D pre-1993 plain-internal, E internal faults (census), "
      "F plain cross-anchor faults (census).")
    a("")
    a("## Parser precision (target genuinely absent from raw HTML)")
    a("")
    a("| Stratum | k / n | Precision (Wilson 95% CI) |")
    a("|---|---:|---|")
    for key in "ABCDEF":
        b = s[key]["parser_precision"]
        a(f"| {key} | {b['k']} / {b['n']} | {ci_str(b)} |")
    op = o["parser_precision"]
    a(f"| **Overall (weighted)** | — | {pct(op['weighted_p'])} "
      f"(stratified 95% CI {pct(op['stratified_ci95'][0])}–{pct(op['stratified_ci95'][1])}) |")
    a("")
    a(f"Unweighted pooled (215 sampled rows, for reference): "
      f"{ci_str(op['pooled_unweighted'])}.")
    a("")
    if all(s[k]["parser_precision"]["p"] == 1.0 for k in "ABCDEF"):
        a(f"Every stratum sits at the 100% boundary (no false positives in "
          f"{o['sampled_n']} rows), so the stratified variance is zero and the "
          f"weighted CI degenerates to a point; the pooled Wilson interval above "
          f"is the informative uncertainty statement for parser precision.")
        a("")
    a("## Substantive drafting-defect precision")
    a("")
    a("Operative body citing a deleted section or missing subdivision. Excludes "
      "structural-container DOM drift, footnotes, transitional/final provisions, "
      "repealed placeholders, and parser false positives.")
    a("")
    a("| Stratum | k / n | Precision (Wilson 95% CI) |")
    a("|---|---:|---|")
    for key in "ABCDEF":
        b = s[key]["substantive_precision"]
        a(f"| {key} | {b['k']} / {b['n']} | {ci_str(b)} |")
    os_ = o["substantive_precision"]
    a(f"| **Overall (weighted)** | — | {pct(os_['weighted_p'])} "
      f"(stratified 95% CI {pct(os_['stratified_ci95'][0])}–{pct(os_['stratified_ci95'][1])}) |")
    a("")
    a(f"Unweighted pooled (215 sampled rows, for reference): "
      f"{ci_str(os_['pooled_unweighted'])}.")
    a("")
    a("Census strata E–F have no sampling uncertainty; their Wilson intervals are "
      "shown only for comparability and do not enter the overall stratified variance.")
    a("")
    a("## Category breakdown (all 215 rows)")
    a("")
    a("Why the target is missing:")
    a("")
    a("| Category | Rows |")
    a("|---|---:|")
    for k_, v_ in o["why_counts"].items():
        a(f"| `{k_}` | {v_} |")
    a("")
    a("Citing context:")
    a("")
    a("| Context | Rows |")
    a("|---|---:|")
    for k_, v_ in o["context_counts"].items():
        a(f"| `{k_}` | {v_} |")
    a("")
    a("Per-stratum counts (deleted / subdivision / structural / repealed / "
      "footnote / transitional / operative):")
    a("")
    a("| Stratum | Deleted | Subdivision | Structural | Repealed | Footnote | Transitional | Operative |")
    a("|---|---:|---:|---:|---:|---:|---:|---:|")
    for key in "ABCDEF":
        w_ = s[key]["why_counts"]
        c_ = s[key]["context_counts"]
        a(f"| {key} | {w_.get(WHY_SECTION_DELETED, 0)} | "
          f"{w_.get(WHY_SUBDIVISION_MISSING, 0)} | {w_.get(WHY_STRUCTURAL, 0)} | "
          f"{w_.get(WHY_REPEALED, 0)} | {c_.get(CTX_FOOTNOTE, 0)} | "
          f"{c_.get(CTX_TRANSITIONAL, 0)} | {c_.get(CTX_OPERATIVE, 0)} |")
    a("")
    if o["why_counts"].get(WHY_REPEALED, 0) == 0:
        a("No `target_repealed_placeholder` rows occurred in this sample: in "
          "consolidated Slov-Lex HTML repealed sections are usually dropped "
          "entirely, so they classify as `section_deleted_or_nonexistent`. The "
          "placeholder detector itself was validated during development on "
          "known placeholder sections (e.g. `1948/185` § 15).")
        a("")
    a("## Verified examples")
    a("")
    a("Each example can be checked by searching the cited raw file for `id=\"...\"`.")
    a("")
    for ex in report["examples"]:
        a(f"- **Stratum {ex['stratum']}** — citing `{ex['iri']}` site "
          f"`{ex['site']}` → target `{ex['target_iri']}` anchor "
          f"`{ex['target_anchor']}`: why=`{ex['why_missing']}`, "
          f"context=`{ex['citing_context']}`.")
        if ex["parent_section"]:
            kids = ", ".join(ex["existing_children_sample"][:4])
            a(f"  Parent `{ex['parent_section']}` exists={ex['parent_exists']}; "
              f"existing children in target HTML: {kids if kids else '(none sampled)'}.")
        a(f"  Target file: `{ex['target_path']}`; citing file: `{ex['citing_path']}`.")
        if ex["citing_headings_checked"]:
            a(f"  Citing headings checked: "
              f"{'; '.join(ex['citing_headings_checked'])}.")
    a("")
    a("## Limitations and conventions")
    a("")
    a("- Exact `id=` matching only. Duplicate-DOM variants (`~1`, `~2`) are not "
      "treated as presence; they are recorded only via the citing-site lookup fallback.")
    a("- Repealed-placeholder detection requires the parent section's joined `.text` "
      "content to be placeholder-only. Consolidated Slov-Lex HTML usually drops "
      "repealed sections entirely, so most repeals classify as "
      "`section_deleted_or_nonexistent`.")
    a("- `predpis.*` and `prilohy.*` targets (including `predpis.clanok-*`) count as "
      "structural containers, i.e. presumptive Slov-Lex DOM drift, never as "
      "substantive drafting defects.")
    a("- Transitional/final attribution uses the nearest governing `nadpis` in raw "
      "HTML order. Synthetic sites (`frontmatter`, `body`) have no element and "
      "count as operative body by convention.")
    a("- Overall CIs use a normal approximation on the stratified variance; with "
      "boundary proportions (0% or 100% in a stratum) the per-stratum Wilson "
      "intervals above are the more reliable uncertainty statement.")
    a("")
    a("## Reproduction")
    a("")
    a("```sh")
    a("python3 tools/precision_audit.py")
    a("```")
    a("")
    a("Re-running produces byte-identical `results/precision-audit.json` and "
      "`PRECISION.md` (fixed seed, no timestamps).")
    a("")
    MD_OUT.write_text("\n".join(lines), encoding="utf-8")


def main() -> None:
    report = build_report()
    RESULTS_DIR.mkdir(parents=True, exist_ok=True)
    JSON_OUT.write_text(
        json.dumps(report, ensure_ascii=False, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )
    write_markdown(report)
    o = report["overall"]
    print(f"seed={SEED} sampled={o['sampled_n']} population={o['population_N']}")
    print(f"parser weighted={o['parser_precision']['weighted_p']:.4f} "
          f"substantive weighted={o['substantive_precision']['weighted_p']:.4f}")
    print(f"wrote {JSON_OUT.relative_to(ROOT)} and {MD_OUT.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
