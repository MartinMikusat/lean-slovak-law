# Slovenské právo v Lean 4 (*Lean Slovak Law*)

Consolidated acts, regulations, decrees, and constitutional laws of the Slovak Republic (*Zbierka zákonov SR*), formalized in **Lean 4** (core Lean only, no Mathlib) so the Lean 4 kernel machine-checks structure, internal references, cross-statute anchor links, plain-text cross-statute citations, footnotes, and repealed-law citations across the in-force corpus.

Source: Slovakia's official legal portal, **Slov-Lex** (`static.slov-lex.sk`). Snapshot date: `2026-12-10`. Inspired by [Lexifina's `lean-us-law`](https://github.com/lexifina/lean-us-law) and [`richardsondx/lean-canadian-law`](https://github.com/richardsondx/lean-canadian-law).

## Corpus

All counts are generated deterministically from Slov-Lex consolidated HTML (`results/counts.json`, mirrored in `web/src/lib/data/summary.json`) and checked by the gates below: zero `sorry`, zero custom axioms, zero `native_decide`.

- **Catalog indexed (1918–2026):** `25,922` *Z. z.* / *Zb.* acts, of which `8,545` are repealed.
- **Active consolidated normative instruments formalized:** `4,865` (excluding pure amending/repealing acts *novely*, announcements, court findings, and republications *úplné znenia*):
  - Constitutional acts (*ústavné zákony*): `69`
  - Laws (*zákony*): `1,410`
  - Government regulations (*nariadenia vlády*): `738`
  - Ministerial decrees (*vyhlášky*): `2,447`
  - Measures (*opatrenia*): `201`
- **Structure:** `71,354` sections (`§` / `Čl.`), `468,654` subdivisions (`odsek`, `písmeno`, `bod`), `46,547` footnotes (*poznámky pod čiarou*).

## 5-Layer Architecture

1. **Layer 1 — checker core (`SkLaw.Basic`).** Balanced `IdxTree` index (leaves hold witness paths; lookup via `List Bool` paths), `Section`, `RefWitness`, `CrossRefWitness`, and `Instr` records, plus the checker predicates (`checkRefs`, `externalFaults`, `plainExternalFaults`, `repealedExtCheck`, duplicate-section check). Core-Lean proofs include `IdxTree.lookup_sound` and `IdxTree.memLinear_iff`.
2. **Layer 2 — collection index (`SkLaw.Index`).** `allActsTree` (`25,922` acts, 1918–2026) and `repealedActsTree` (`8,545` repealed acts), emitted as `noncomputable def` subtrees.
3. **Layer 3 — act shards (`SkLaw.Acts.Shard000..160`).** The `4,865` active instruments (`71,354` sections, `468,654` subdivisions, `46,547` footnotes) as `noncomputable def`, skipping C codegen while keeping `by decide` kernel-checked. 7 `by decide` theorems per act: `34,055` theorems.
4. **Layer 4 — tagged cross-statute links (`SkLaw.Cross.Cross000..141`).** `41,493` tagged cross-statute `#anchor` links (`Law A → Law B#§`), each resolved against the target law's own `anchorTree` (no duplicated trees). `1,968` broken links across `736` citing acts, proved by `2,735` theorems in `142` shards.
5. **Layer 5 — plain-text cross-statute citations (`SkLaw.PlainCross`).** `411` untagged plain-text cross-statute `§` and Constitutional article (`čl.`) citations across `Z. z.` & `Zb.` (181 citing acts, 198 target acts). `56` broken across `35` citing acts, proved by `183` theorems (`181` per-act checks plus the soundness and completeness theorems `checkPlainCross_passing_resolve` and `checkPlainCross_fault_origin`). Example: Judicial Council Act `185/2002 Z. z.` § 3a cites nonexistent `čl. 141a ods. 5 písm. a)` of the Slovak Constitution (`460/1992 Zb.`).

**Formal certification & L3 substantive modules:**

Total kernel-checked Lean 4 theorems: **39,202** across **433** Lean modules (zero `sorry`, zero `axiom`, zero `native_decide`):

- **`SkLaw.Acts.Shard000..160`** — `34,055` act theorems (`4,865` active instruments × 7 theorems).
- **`SkLaw.Cross.Cross000..141`** — `2,735` Layer 4 tagged cross-statute theorems (`41,493` links → `1,968` broken).
- **`SkLaw.PlainCross`** — `183` Layer 5 theorems (`181` per-act checks over `411` untagged plain-text `§` and Constitutional `čl.` cross-statute references → `56` broken, plus 2 self-certifying soundness/completeness theorems `checkPlainCross_passing_resolve` & `checkPlainCross_fault_origin`).
- **`SkLaw.Proofs`** (14 theorems) & **`SkLaw.GapCert`** (13 theorems) — core-Lean meta-theorems certifying soundness and completeness of every checker predicate in `SkLaw.Basic` and `O(log N)` sorted-tree gap non-membership (`IdxTree.checkGap_not_mem`, `checkAllGaps_not_mem`).
- **100% corpus-wide non-membership certification (`SkLaw.VerifyGaps.Gap000..112` + `External`, `1,876` theorems, plus `172` exhaustive `memLinear` certificates):**
  - Certifies **all `3,618` unique missing targets (`100%`)** across all 5 broken-reference classes (`9/9` tagged internal, `2,276/2,276` plain-internal, `1,282/1,282` tagged cross-anchor, `53/53` plain-cross, and `49/49` plain-external vs. the `25,922`-act `allActsTree` catalog) — eliminating any remaining trust in Python witness-path omission.
- **`SkLaw.Rules.LabourCode`** (`44` theorems: 33 general + 11 boundary) — L3 executable formalization of Slovak Labour Code (`311/2001 Z. z.`) §§ 62 (notice periods) and 76 (severance pay) against verbatim Slov-Lex text, proving monotonicity, agreement-vs-notice dominance (`agreement = notice + 1` monthly wage for all tenures), 10× occupational-injury floor & fault exclusions, and transfer-of-undertaking exclusion.
- **`SkLaw.Rules.TaxAct`** (`77` theorems: 59 general + 18 boundary) — L3 executable formalization of the Slovak Income Tax Act (`595/2003 Z. z.`) §§ 11(2)–(3), 15(a)(1)–(3), 15(b)(1), 33(1),(6),(7), 43(1), 46a, and 46b, proving allowance continuity & hidden `25.33%` / `33.33%` marginal-rate humps, €100k SZČO and €100k / €5M corporate cliffs, all 5 corporate minimum-tax tiers (`340–11,520 €`, disability halving, pro-rata, carry-forward), individual `17 €` de minimis exemption, and withholding/special rate dominance (`7%–54%`).
- **`SkLaw.Rules.CriminalCode`** (`33` theorems: 17 general + 16 boundary) — L3 executable formalization of the Slovak Criminal Code (`300/2005 Z. z.`) §§ 10, 11, 38(3),(4),(6), 39(3), 41(1)–(2), and 125(1), proving offense classification (*prečin* / *zločin* / *obzvlášť závažný zločin*), recidivism `1/3` and `1/2` floor increases bounded within statutory range, extraordinary reduction floors (`6m–20y`), aggregate sentence `1/3` asperation capped at 25 years, and the 2024 damage-tier cliffs (`700 € / 20k € / 250k € / 650k €`).
- **`SkLaw.AuditAxioms`** — compile-time Lean kernel axiom gate (`Lean.collectAxioms`) auditing the core, shard, cross, gap, and L3 rule theorems with zero `sorryAx`, zero `Lean.ofReduceBool`, and zero custom axioms.

**Raw-HTML falsification & stratified legal-precision audit ([`PRECISION.md`](PRECISION.md), [`tools/precision_audit.py`](tools/precision_audit.py)):**
- Deterministic seeded (`20261210`) stratified audit over `215` sampled and census faults against raw Slov-Lex HTML (`data/raw/`): **`215/215` = 100.0% parser precision** (`0` parser false positives), and **`55.60%` population-weighted substantive drafting-defect precision (95% CI `48.51%–62.69%`)** after separating operative-body missing provisions from footnotes, transitional/final clauses, and DOM container drift.
- Methodology changes and measured build telemetry are tracked in [`CORRECTIONS.md`](CORRECTIONS.md) and [`results/build.json`](results/build.json).

## Verification Gates and Findings

Kernel-proved by `by decide` (Layers 3–5) unless noted. Machine-readable outputs in `results/`.

| Check | References checked | Faults / findings | Output |
|---|---:|---:|---|
| Cross-statute anchor links (`Law A → Law B#§`), Layer 4 | `41,493` | **`1,968`** broken (`736` citing acts) | `results/cross-anchor-faults.csv` |
| Plain-text cross-statute citations (`§` / `čl.`), Layer 5 | `411` | **`56`** broken (`35` citing acts) | `results/plain-cross-anchor-faults.csv` |
| Tagged internal cross-references | `108,150` | **`9`** dangling | `results/internal-faults.csv` |
| Tagged footnote references | `63,757` | **`0`** dangling | `results/footnote-faults.csv` |
| Tagged external Collection references (body + footnotes) | `93,830` | **`0`** absent from catalog | `results/external-faults.csv` |
| Tagged external references to repealed statutes | `93,830` | **`16,849`** to `3,091` repealed acts | `results/repealed-external-refs.csv` |
| Untagged plain-text internal citations (`§`/`ods.`/`písm.`/`čl.`) | `11,109` | **`2,912`** dangling (`843` in post-1993 acts) | `results/plain-internal-faults.csv` |
| Untagged plain-text external citations (`č. N/YYYY Z. z.`) | `5,794` | **`59`** absent (all pre-1945) | `results/plain-external-faults.csv` |
| Duplicate section designations `(ctx, label)` | `71,354` sections | **`19`** duplicates (`14` instruments) | `results/duplicate-sections.csv` |

### Notable verified examples

- **Criminal Code (`300/2005 Z. z.`, *Trestný zákon*):** `§ 39 ods. 3 písm. a)` cites *„neľudskosti podľa § 425 ods. 2“* — `§ 425` has no `ods. 2`. `§ 135d ods. 1 písm. a)` cites *„v § 135 ods. 2“* — `§ 135` no longer exists.
- **Civil Code (`40/1964 Zb.`) → Commercial Code (`513/1991 Zb.`):** `§ 20a ods. 4` links to `#predpis.cast-druha.hlava-1.diel-1.skupinaParagrafov-likvidacia_spolocnosti`, which no longer exists in the Commercial Code.
- **Criminal Procedure Code (`301/2005 Z. z.`):** `§ 567a ods. 1` carries a broken tagged internal link to `#paragraf-12.odsek-1.pismeno-b`.
- **Judicial Council Act (`185/2002 Z. z.`) § 3a → Constitution (`460/1992 Zb.`):** cites `čl. 141a ods. 5 písm. a)`, which does not exist (Layer 5, see above).
- **Trade Licensing Act (`455/1991 Zb.`):** two distinct sections both numbered `§ 80e` (`paragraf-80e` and `paragraf-80e~1`).
- **Top targets with broken incoming cross-statute links:** `488/2002 Z. z.` (`253`), `656/2004 Z. z.` (`74`), `223/2001 Z. z.` (`66`), `355/2007 Z. z.` (`63`), Civil Code `40/1964 Zb.` (`41`), Commercial Code `513/1991 Zb.` (`37`).

## Scope and Limits

- **Separated cleanly (no false positives):** `2,585` amending articles in mixed omnibus acts (`413` refs), `354` omnibus commencement-clause references (*„Účinnosť … v čl. II“*), and `217` explicit historical-version citations (*„v znení účinnom do …“* / *„predpisov účinných do …“*).
- **Pre-1993 Czechoslovak federal Collection:** acts enacted by Czech regional bodies (*Česká národní rada*) before 1993 remain marked active in Slov-Lex because Slovakia did not formally repeal them. The website Register defaults to post-1993 Slovak Republic acts, with a toggle for all 1918–2026 entries.

## Build and Verification

Requirements: **Python 3** (stdlib only), **Lean 4** (`leanprover/lean4:v4.23.0`), **Bun** (website only).

Always build Lean through the memory-bounded wrapper (act shards at `--jobs 2`, cross layer serially at `--cross-jobs 1`) — do not run an unbounded build:

```bash
# Memory-bounded Lean build (Layers 1–5 + certification modules)
python3 tools/build_lean.py --jobs 2 --cross-jobs 1

# Consistency audit: counts, theorem totals, axiom gate inputs, CSV/JSON agreement
python3 tools/audit.py

# Full offline verification: Lean build + audit (--ci) + SvelteKit check & build
make verify
```

Regenerate from Slov-Lex (network required), then rebuild and re-audit:

```bash
make update        # fast incremental sync + regenerate + build + audit + web data/build
make update-full   # full refresh of all active acts, same pipeline
```

`make update` / `make update-full` run: `tools/sync_slovlex.py` → `tools/generate_lean.py --shard-size 40` → `tools/generate_plain_cross.py` → `tools/generate_verify_faults.py` → `tools/build_lean.py --jobs 2 --cross-jobs 1` → `tools/audit.py` → `tools/build_web_data.py` → web check & build. Regenerate Layer 5 only with `make plain-cross`.

## Website and Continuous Sync

- **SvelteKit static site (`web/`, Bun-based):** static pages (`/`, `/korpus/`, `/register/`, `/metodologia/`), **Slovak by default** with an **English toggle**, and a **Light/Dark theme** switch. Data is generated into `web/src/lib/data/summary.json` by `make web-data`.
  - Dev: `make web-dev` (or `cd web && bun run dev`)
  - Build: `make web-build` (outputs to `web/build/`)
- **Automated weekly Slov-Lex sync:** `.github/workflows/update-law.yml` runs every Monday at 05:00 UTC — syncs Slov-Lex, regenerates and verifies all Lean proofs (`build_lean.py` + `audit.py`), appends `results/history.jsonl`, and commits. Production deploys are handled by Vercel (`web/vercel.json`).
