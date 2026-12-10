# Lean Slovak Law (*Slovenské právo v Lean 4*)

Consolidated acts, regulations, decrees, and constitutional laws of the Slovak Republic (*Zbierka zákonov SR*), formalized in **Lean 4** (core Lean only, no Mathlib) so the Lean 4 proof kernel machine-checks cross-references, footnotes, and structural integrity across the entire in-force legal corpus.

Inspired by [Lexifina's `lean-us-law`](https://github.com/lexifina/lean-us-law) and [`richardsondx/lean-canadian-law`](https://github.com/richardsondx/lean-canadian-law). Built independently from Slovakia's official legal portal, **Slov-Lex** (`static.slov-lex.sk`), pinned to snapshot date `2026-12-10`.

## What Was Formalized

All counts below are generated directly from official Slov-Lex consolidated HTML (`results/counts.json`) and verified by `lake build` with **zero `sorry`, zero `axiom`, and zero `native_decide`**:

- **Collection catalog indexed (`1918–2026`):** `25,922` published acts (`17,322` active, `8,545` repealed, `42` future, `13` promulgated-only)
- **Active consolidated normative instruments formalized:** `4,885` (excluding pure amending acts *novely*, announcements, court findings, and republications *úplné znenia*)
  - Constitutional acts (*ústavné zákony*): `69`
  - Laws (*zákony*): `1,412`
  - Government regulations (*nariadenia vlády*): `745`
  - Ministerial decrees (*vyhlášky*): `2,458`
  - Measures (*opatrenia*): `201`
- **Structure:** `71,399` sections (`§` / `Čl.`), `469,101` subdivisions (`odsek`, `písmeno`, `bod`), `46,551` footnotes (`poznámky pod čiarou`)
- **Lean 4 shards:** `162` generated modules (`SkLaw/Acts/Shard000.lean`–`Shard161.lean`), `24,425` kernel-checked `by decide` theorems

## Kernel-Proved Findings

| Check | References Checked | Faults / Findings | Machine-Readable Output |
|---|---:|---:|---|
| Tagged internal cross-references | `108,155` | **`9`** dangling (100% raw-HTML verified) | `results/internal-faults.csv` |
| Tagged footnote references | `63,761` | **`0`** dangling | `results/footnote-faults.csv` |
| Tagged external Collection references (body + footnotes) | `94,135` | **`0`** absent from catalog | `results/external-faults.csv` |
| Tagged external references to **repealed** statutes | `94,135` | **`17,137`** pointing to repealed acts | `results/repealed-external-refs.csv` |
| Untagged plain-text internal citations (`§ X ods. Y`) | `11,551` | **`2,949`** dangling (`894` in post-1993 acts) | `results/plain-internal-faults.csv` |
| Duplicate section designations `(ctx, label)` | `71,399` sections | **`19`** duplicates (14 instruments) | `results/duplicate-sections.csv` |
| Untagged plain-text external citations (`č. N/YYYY Z. z.`) | `5,936` | **`60`** absent (mostly pre-1945 statutes) | `results/plain-external-faults.csv` |

### Notable Verified Examples in Active Slovak Codes
- **Criminal Code (`300/2005 Z. z.`, *Trestný zákon*):**
  - `§ 39 ods. 3 písm. a)` cites *„neľudskosti podľa § 425 ods. 2“* — **`§ 425` has no `ods. 2`** (it is a single unnumbered paragraph).
  - `§ 135d ods. 1 písm. a)` cites *„v § 135 ods. 2“* — **`§ 135` no longer exists** in the consolidated Criminal Code.
- **Criminal Procedure Code (`301/2005 Z. z.`, *Trestný poriadok*):**
  - `§ 567a ods. 1` carries a broken tagged internal link to `#paragraf-12.odsek-1.pismeno-b`.
- **Top repealed statutes still cited by active laws:**
  - `50/1976 Zb.` (1976 Building Act): `526` active citations
  - `131/2002 Z. z.` (Higher Education Act): `307` active citations
  - `330/2007 Z. z.` (Criminal Register Act): `292` active citations
  - `20/1966 Zb.` (1966 Public Health Care Act): `233` active citations
  - `428/2002 Z. z.` (2002 Personal Data Protection Act): `216` active citations
  - `65/1965 Zb.` (1965 Labour Code): `150` active citations

## How Kernel Verification Scales

A naive `List.get?` lookup over `25,922` statutes inside `by decide` traverses thousands of cons cells per reference and exhausts memory on large codes. `SkLaw.Basic` instead represents every lookup index (`allActsTree`, `repealedActsTree`, and per-instrument `anchorTree`/`footnoteTree`) as a balanced binary tree (`IdxTree String`) split into `@[noinline]` subtrees. Each reference carries its precomputed bit-path witness, so the Lean 4 kernel checks every resolution in **O(log N) (~15 steps)** without `native_decide`.

## Scope & Limits

- **Amending articles separated:** `2,585` amending articles inside mixed omnibus acts (`413` references) are excluded from the host act's own normative checks so quoted amendment fragments are never misattributed.
- **Historical-version citations separated:** `148` plain-text citations explicitly qualified with *„v znení účinnom do ...“* are separated from live plain-text faults.
- **Pre-1993 Czechoslovak federal Collection:** Acts enacted by Czech regional bodies (*Česká národní rada*) prior to 1993 remain marked active in Slov-Lex because Slovakia did not formally repeal them; `results/plain-internal-faults.csv` includes both historical and post-1993 Slovak acts (filterable by year prefix in `iri`).

## Website & Continuous Sync

- **Interactive SvelteKit site (`web/`):** Static dashboard displaying headline kernel-verified metrics, notable defects, corpus charts, longitudinal snapshot history, and a searchable Fault Explorer linking directly to official Slov-Lex acts.
  - Run locally: `make web-dev` (or `cd web && npm run dev`)
  - Build static bundle: `make web-build` (outputs to `web/build/`)
- **Keeping up with future laws:**
  - Local incremental sync: `make update` (fast check of recent years & expiring versions) or `make update-full` (full refresh of all active acts for amendments/repeals), which re-runs `generate_lean.py`, `lake build`, `audit.py`, updates `results/history.jsonl`, and rebuilds the site.
  - Automated CI: `.github/workflows/update-law.yml` runs every Monday at 05:00 UTC (plus manual dispatch), verifies all Lean 4 proofs, and commits any legislative changes; `.github/workflows/deploy-web.yml` automatically deploys the updated static site to GitHub Pages.

## Reproducing

Requirements: **Python 3** (stdlib only, zero third-party packages) and **Lean 4** (`lean-toolchain` = `leanprover/lean4:v4.23.0`).

```bash
# 1. Verify all checked-in Lean 4 proofs (no network required)
lake build
python3 tools/audit.py --ci

# 2. (Optional) Re-fetch from Slov-Lex and regenerate from scratch
python3 tools/fetch_slovlex.py --mode full --workers 16
python3 tools/generate_lean.py --shard-size 40
lake build
python3 tools/audit.py
```
