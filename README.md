# Lean Slovak Law (*Slovenské právo v Lean 4*)

Consolidated acts, regulations, decrees, and constitutional laws of the Slovak Republic (*Zbierka zákonov SR*), formalized in **Lean 4** (core Lean only, no Mathlib) so the Lean 4 proof kernel machine-checks internal cross-references, **cross-statute anchor links**, footnotes, repealed-law citations, and duplicate section designations across the entire in-force legal corpus.

Inspired by [Lexifina's `lean-us-law`](https://github.com/lexifina/lean-us-law) and [`richardsondx/lean-canadian-law`](https://github.com/richardsondx/lean-canadian-law). Built independently from Slovakia's official legal portal, **Slov-Lex** (`static.slov-lex.sk`), pinned to snapshot date `2026-12-10`.

## What Was Formalized

All counts below are generated deterministically from official Slov-Lex consolidated HTML (`results/counts.json`) and verified by `lake build` with **zero `sorry`, zero `axiom`, and zero `native_decide`**:

- **Collection catalog indexed (`1918–2026`):** `25,922` published acts (`17,322` active, `8,545` repealed, `42` future, `13` promulgated-only)
- **Active consolidated normative instruments formalized:** `4,865` (excluding pure amending/repealing acts *novely*, announcements, court findings, and republications *úplné znenia*)
  - Constitutional acts (*ústavné zákony*): `69`
  - Laws (*zákony*): `1,410`
  - Government regulations (*nariadenia vlády*): `738`
  - Ministerial decrees (*vyhlášky*): `2,447`
  - Measures (*opatrenia*): `201`
- **Structure:** `71,354` sections (`§` / `Čl.`), `468,654` subdivisions (`odsek`, `písmeno`, `bod`), `46,547` footnotes (`poznámky pod čiarou`)
- **4-Layer Lean 4 Architecture:** `161` act shards (`SkLaw/Acts/Shard000.lean`–`Shard160.lean`) + `34` cross-statute shards (`SkLaw/Cross/Cross000.lean`–`Cross033.lean`), totaling **`36,790` kernel-checked `by decide` theorems** across **`324,133` legal references**

## Kernel-Proved Findings

| Check (all kernel-proved by `by decide`) | References Checked | Faults / Findings | Machine-Readable Output |
|---|---:|---:|---|
| **Cross-statute anchor links (`Law A → Law B#§`)** | `41,493` | **`1,968`** broken (`736` citing acts → `256` target acts) | `results/cross-anchor-faults.csv` |
| Tagged internal cross-references | `108,150` | **`9`** dangling (100% raw-HTML verified) | `results/internal-faults.csv` |
| Tagged footnote references | `63,757` | **`0`** dangling | `results/footnote-faults.csv` |
| Tagged external Collection references (body + footnotes) | `93,830` | **`0`** absent from catalog | `results/external-faults.csv` |
| Tagged external references to **repealed** statutes | `93,830` | **`16,849`** pointing to `3,091` repealed acts | `results/repealed-external-refs.csv` |
| Untagged plain-text internal citations (`§`/`ods.`/`písm.`/`čl.`) | `11,109` | **`2,912`** dangling (`843` in post-1993 acts) | `results/plain-internal-faults.csv` |
| Untagged plain-text external citations (`č. N/YYYY Z. z.`) | `5,794` | **`59`** absent (all pre-1945 statutes) | `results/plain-external-faults.csv` |
| Duplicate section designations `(ctx, label)` | `71,354` sections | **`19`** duplicates (`14` instruments) | `results/duplicate-sections.csv` |

### Notable Verified Examples in Active Slovak Codes
- **Criminal Code (`300/2005 Z. z.`, *Trestný zákon*):**
  - `§ 39 ods. 3 písm. a)` cites *„neľudskosti podľa § 425 ods. 2“* — **`§ 425` has no `ods. 2`**.
  - `§ 135d ods. 1 písm. a)` cites *„v § 135 ods. 2“* — **`§ 135` no longer exists**.
- **Civil Code (`40/1964 Zb.`) → Commercial Code (`513/1991 Zb.`):**
  - `§ 20a ods. 4` carries a live Slov-Lex cross-statute link to `#predpis.cast-druha.hlava-1.diel-1.skupinaParagrafov-likvidacia_spolocnosti`, which no longer exists in the Commercial Code.
- **Criminal Procedure Code (`301/2005 Z. z.`, *Trestný poriadok*):**
  - `§ 567a ods. 1` carries a broken tagged internal link to `#paragraf-12.odsek-1.pismeno-b`.
- **Trade Licensing Act (`455/1991 Zb.`, *Živnostenský zákon*):**
  - Contains two distinct sections both numbered **`§ 80e`** (`paragraf-80e` and `paragraf-80e~1`).
- **Top target acts with broken incoming cross-statute anchor links:**
  - `488/2002 Z. z.` (`253` broken incoming links), `656/2004 Z. z.` (`74`), `223/2001 Z. z.` (`66`), `355/2007 Z. z.` (`63`), Civil Code `40/1964 Zb.` (`41`), Commercial Code `513/1991 Zb.` (`37`).

## 4-Layer Kernel Architecture

1. **`SkLaw.Basic`:** Balanced `IdxTree` lookup (with core-Lean `lookup_sound` & `memLinear_iff` proofs), 16-bucket last-character `duplicateSectionFaults` (zero `String.lt` in the kernel), and all check predicates.
2. **`SkLaw.Index`:** Global `allActsTree` (`25,922` acts) and `repealedActsTree` (`8,545` acts) emitted as `noncomputable def` subtrees.
3. **`SkLaw.Acts.Shard000..160`:** All `4,865` active instruments as `noncomputable def` (skipping gigabytes of C codegen while keeping `by decide` 100% kernel-checked), with 7 theorems per instrument.
4. **`SkLaw.Cross.Cross000..033`:** Acyclic cross-statute layer importing only the act shards referenced by each cross-shard and verifying all `41,493` cross-statute `#anchor` links directly against each target law's own `anchorTree` — zero duplicated trees, zero circular imports.

## Scope & Limits

- **Separated cleanly (no false positives):** `2,585` amending articles in mixed omnibus acts (`413` refs), `354` omnibus commencement-clause references (`Účinnosť ... v čl. II`), and `217` explicit historical-version citations (*„v znení účinnom do ...“* / *„predpisov účinných do ...“*).
- **Pre-1993 Czechoslovak federal Collection:** Acts enacted by Czech regional bodies (*Česká národní rada*) prior to 1993 remain marked active in Slov-Lex because Slovakia did not formally repeal them; the website's Register defaults to post-1993 Slovak Republic acts with an instant toggle to view all 1918–2026 entries.

## Website & Continuous Sync

- **Interactive SvelteKit site (`web/`, powered by Bun):** Multi-page static site (`/`, `/korpus/`, `/register/`, `/metodologia/`), Slovak by default with English toggle and Light/Dark theme switch.
  - Run locally: `make web-dev` (or `cd web && bun run dev`)
  - Build static bundle: `make web-build` (outputs to `web/build/`)
- **Keeping up with future laws:**
  - Local incremental sync: `make update` (fast) or `make update-full` (full refresh of all active acts).
  - Automated CI: `.github/workflows/update-law.yml` runs every Monday at 05:00 UTC, syncs Slov-Lex, verifies all Lean 4 proofs (`lake build` + `audit.py`), updates `results/history.jsonl`, and commits changes; `.github/workflows/deploy-web.yml` publishes the static site to GitHub Pages.

## Reproducing

Requirements: **Python 3** (stdlib only), **Lean 4** (`leanprover/lean4:v4.23.0`), and **Bun** (for the website).

```bash
# Verify all checked-in Lean 4 proofs & SvelteKit build (no network required)
make verify

# Re-fetch from Slov-Lex and regenerate from scratch
make update-full
```
