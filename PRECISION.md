# Precision audit of Slovak law fault lists

Deterministic stratified audit with fixed seed `20261210`. Every sampled fault was re-checked against the raw Slov-Lex HTML in `data/raw/{year}/{num}.html`. Sampled rows: 215 (150 sampled + 65 census) from 4,945 flagged rows.

**Headline:** 215/215 sampled targets verified absent from raw HTML (parser precision 100.00% weighted). Weighted substantive drafting-defect precision is 55.60% (stratified 95% CI 48.51%–62.69%).

## Method

- Strata A–D: `random.Random(20261210).sample(...)` on file-order populations in stratum order A, B, C, D. Stratum year is the citing act year. Strata E–F: full census in file order.
- Target check: exact `id="<target_anchor>"` presence in raw target HTML. Presence flags `parser_false_positive`; absence is `target_absent_verified`.
- Why missing (precedence): structural container > parent section absent (`section_deleted_or_nonexistent`) > parent exists only as repealed placeholder (`zrušený`/`vypustený` placeholder text, `REPEALED_TEXT_RE` mirrored from `tools/parse_slovlex.py`) > `subdivision_missing_in_existing_section`.
- Citing context: footnote iff `poznamk` in site; else transitional/final iff the governing `nadpis` heading matches prechodné/záverečné/účinnosť (diacritic-folded); else operative body. Synthetic sites (`frontmatter`, `body`) without an HTML element count as operative body.
- Parser precision = verified absent / sampled. Substantive drafting-defect precision = operative body citing a deleted section or missing subdivision, over sampled (excludes structural DOM drift, footnotes, transitional/final, repealed placeholders, and false positives).
- Intervals: exact Wilson score 95% CI per stratum (z = 1.959964). Overall estimates are population-weighted; their 95% CI uses FPC-corrected stratified variance (normal approximation; census strata contribute no sampling variance).

## Sampling frame

| Stratum | Source | Population N | Sampled n |
|---|---|---:|---:|
| A | `results/cross-anchor-faults.csv` | 1,667 | 50 |
| B | `results/cross-anchor-faults.csv` | 301 | 25 |
| C | `results/plain-internal-faults.csv` | 843 | 50 |
| D | `results/plain-internal-faults.csv` | 2,069 | 25 |
| E | `results/internal-faults.csv` | 9 | 9 |
| F | `results/plain-cross-anchor-faults.csv` | 56 | 56 |
| Total |  | 4,945 | 215 |

Strata: A post-1993 cross-anchor, B pre-1993 cross-anchor, C post-1993 plain-internal, D pre-1993 plain-internal, E internal faults (census), F plain cross-anchor faults (census).

## Parser precision (target genuinely absent from raw HTML)

| Stratum | k / n | Precision (Wilson 95% CI) |
|---|---:|---|
| A | 50 / 50 | 100.00% (Wilson 95% CI 92.87%–100.00%) |
| B | 25 / 25 | 100.00% (Wilson 95% CI 86.68%–100.00%) |
| C | 50 / 50 | 100.00% (Wilson 95% CI 92.87%–100.00%) |
| D | 25 / 25 | 100.00% (Wilson 95% CI 86.68%–100.00%) |
| E | 9 / 9 | 100.00% (Wilson 95% CI 70.09%–100.00%) |
| F | 56 / 56 | 100.00% (Wilson 95% CI 93.58%–100.00%) |
| **Overall (weighted)** | — | 100.00% (stratified 95% CI 100.00%–100.00%) |

Unweighted pooled (215 sampled rows, for reference): 100.00% (Wilson 95% CI 98.24%–100.00%).

Every stratum sits at the 100% boundary (no false positives in 215 rows), so the stratified variance is zero and the weighted CI degenerates to a point; the pooled Wilson interval above is the informative uncertainty statement for parser precision.

## Substantive drafting-defect precision

Operative body citing a deleted section or missing subdivision. Excludes structural-container DOM drift, footnotes, transitional/final provisions, repealed placeholders, and parser false positives.

| Stratum | k / n | Precision (Wilson 95% CI) |
|---|---:|---|
| A | 11 / 50 | 22.00% (Wilson 95% CI 12.75%–35.24%) |
| B | 17 / 25 | 68.00% (Wilson 95% CI 48.41%–82.79%) |
| C | 19 / 50 | 38.00% (Wilson 95% CI 25.86%–51.85%) |
| D | 22 / 25 | 88.00% (Wilson 95% CI 70.04%–95.83%) |
| E | 2 / 9 | 22.22% (Wilson 95% CI 6.32%–54.74%) |
| F | 35 / 56 | 62.50% (Wilson 95% CI 49.41%–73.99%) |
| **Overall (weighted)** | — | 55.60% (stratified 95% CI 48.51%–62.69%) |

Unweighted pooled (215 sampled rows, for reference): 49.30% (Wilson 95% CI 42.69%–55.94%).

Census strata E–F have no sampling uncertainty; their Wilson intervals are shown only for comparability and do not enter the overall stratified variance.

## Category breakdown (all 215 rows)

Why the target is missing:

| Category | Rows |
|---|---:|
| `section_deleted_or_nonexistent` | 151 |
| `structural_container_anchor` | 1 |
| `subdivision_missing_in_existing_section` | 63 |

Citing context:

| Context | Rows |
|---|---:|
| `citing_in_footnote` | 57 |
| `citing_in_operative_body` | 106 |
| `citing_in_transitional_or_final` | 52 |

Per-stratum counts (deleted / subdivision / structural / repealed / footnote / transitional / operative):

| Stratum | Deleted | Subdivision | Structural | Repealed | Footnote | Transitional | Operative |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 25 | 25 | 0 | 0 | 39 | 0 | 11 |
| B | 23 | 2 | 0 | 0 | 8 | 0 | 17 |
| C | 33 | 17 | 0 | 0 | 0 | 31 | 19 |
| D | 22 | 3 | 0 | 0 | 0 | 3 | 22 |
| E | 8 | 0 | 1 | 0 | 5 | 2 | 2 |
| F | 40 | 16 | 0 | 0 | 5 | 16 | 35 |

No `target_repealed_placeholder` rows occurred in this sample: in consolidated Slov-Lex HTML repealed sections are usually dropped entirely, so they classify as `section_deleted_or_nonexistent`. The placeholder detector itself was validated during development on known placeholder sections (e.g. `1948/185` § 15).

## Verified examples

Each example can be checked by searching the cited raw file for `id="..."`.

- **Stratum B** — citing `1968/202` site `frontmatter` → target `1948/119` anchor `paragraf-2.odsek-1`: why=`section_deleted_or_nonexistent`, context=`citing_in_operative_body`.
  Parent `paragraf-2` exists=False; existing children in target HTML: (none sampled).
  Target file: `data/raw/1948/119.html`; citing file: `data/raw/1968/202.html`.
- **Stratum B** — citing `1968/105` site `frontmatter` → target `1960/100` anchor `ustavnyclanok-60.odsek-2`: why=`section_deleted_or_nonexistent`, context=`citing_in_operative_body`.
  Parent `ustavnyclanok-60` exists=False; existing children in target HTML: (none sampled).
  Target file: `data/raw/1960/100.html`; citing file: `data/raw/1968/105.html`.
- **Stratum A** — citing `2015/157` site `paragraf-1.odsek-1.pismeno-b` → target `2004/43` anchor `paragraf-33a.odsek-2.pismeno-a`: why=`subdivision_missing_in_existing_section`, context=`citing_in_operative_body`.
  Parent `paragraf-33a` exists=True; existing children in target HTML: paragraf-33a.odsek-1, paragraf-33a.odsek-2, paragraf-33a.odsek-3, paragraf-33a.odsek-4.
  Target file: `data/raw/2004/43.html`; citing file: `data/raw/2015/157.html`.
  Citing headings checked: ktorým sa ustanovuje vzor ponukového listu.
- **Stratum A** — citing `2024/147` site `paragraf-2.odsek-1.pismeno-i` → target `2012/250` anchor `paragraf-2.odsek-1.pismeno-k.bod-4`: why=`subdivision_missing_in_existing_section`, context=`citing_in_operative_body`.
  Parent `paragraf-2` exists=True; existing children in target HTML: paragraf-2.odsek-1, paragraf-2.odsek-1.pismeno-a, paragraf-2.odsek-1.pismeno-a.bod-1, paragraf-2.odsek-1.pismeno-a.bod-2.
  Target file: `data/raw/2012/250.html`; citing file: `data/raw/2024/147.html`.
  Citing headings checked: Rozsah cenovej regulácie.
- **Stratum E** — citing `1991/92` site `predpis.clanok-3_zavedeny_predpisom_c_60_1994_z_z` → target `1991/92` anchor `predpis.cast-stvrta`: why=`structural_container_anchor`, context=`citing_in_transitional_or_final`.
  Target file: `data/raw/1991/92.html`; citing file: `data/raw/1991/92.html`.
  Citing headings checked: Zrušovacie ustanovenia účinné od 1. januára 2016; OSOBITNÉ, PRECHODNÉ A ZÁVEREČNÉ USTANOVENIA.
- **Stratum A** — citing `2010/136` site `poznamky.poznamka-25` → target `2008/476` anchor `paragraf-13`: why=`section_deleted_or_nonexistent`, context=`citing_in_footnote`.
  Parent `paragraf-13` exists=False; existing children in target HTML: (none sampled).
  Target file: `data/raw/2008/476.html`; citing file: `data/raw/2010/136.html`.
- **Stratum C** — citing `2000/385` site `paragraf-151v.odsek-2` → target `2000/385` anchor `paragraf-119a.odsek-1.pismeno-b`: why=`section_deleted_or_nonexistent`, context=`citing_in_transitional_or_final`.
  Parent `paragraf-119a` exists=False; existing children in target HTML: (none sampled).
  Target file: `data/raw/2000/385.html`; citing file: `data/raw/2000/385.html`.
  Citing headings checked: Prechodné ustanovenie účinné od 1. januára 2011; SPOLOČNÉ, PRECHODNÉ A ZÁVEREČNÉ USTANOVENIA.

## Limitations and conventions

- Exact `id=` matching only. Duplicate-DOM variants (`~1`, `~2`) are not treated as presence; they are recorded only via the citing-site lookup fallback.
- Repealed-placeholder detection requires the parent section's joined `.text` content to be placeholder-only. Consolidated Slov-Lex HTML usually drops repealed sections entirely, so most repeals classify as `section_deleted_or_nonexistent`.
- `predpis.*` and `prilohy.*` targets (including `predpis.clanok-*`) count as structural containers, i.e. presumptive Slov-Lex DOM drift, never as substantive drafting defects.
- Transitional/final attribution uses the nearest governing `nadpis` in raw HTML order. Synthetic sites (`frontmatter`, `body`) have no element and count as operative body by convention.
- Overall CIs use a normal approximation on the stratified variance; with boundary proportions (0% or 100% in a stratum) the per-stratum Wilson intervals above are the more reliable uncertainty statement.

## Reproduction

```sh
python3 tools/precision_audit.py
```

Re-running produces byte-identical `results/precision-audit.json` and `PRECISION.md` (fixed seed, no timestamps).
