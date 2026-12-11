# Corrections & Methodology Ledger

This ledger records every methodological refinement, scope boundary change, parser fix, and verification upgrade that affects reported counts or proof guarantees in *Lean Slovak Law* (`slovak_law`).

## 2026-12-11 — Full L3 Income Tax Act (`SkLaw.Rules.TaxAct`) & Criminal Code (`SkLaw.Rules.CriminalCode`)

- Extended `SkLaw.Rules.TaxAct` (`595/2003 Z. z.`) from `50` to `77` kernel-checked theorems (`59` general + `18` boundary), adding `§ 46b` corporate minimum tax (5 tiers `340–11,520 €`, disability halving, short-period pro-rata, first-year exemption, carry-forward conservation), `§ 46a` individual `17 €` / `50%` de minimis exemption, and `§ 43(1)`/`§ 15` withholding & special rates (`7% / 13% / 19% / 21% / 35% / 54%`).
- Added `SkLaw.Rules.CriminalCode` (`300/2005 Z. z.`) with `33` kernel-checked theorems (`17` general + `16` boundary) covering `§ 10`/`§ 11` offense classification, `§ 38(3),(4),(6)` recidivism floor increases, `§ 39(3)` extraordinary reduction floors, `§ 41(1)–(2)` aggregate sentence & `1/3` asperation capped at 25 years, and `§ 125(1)` 2024 damage thresholds (`700 / 20,000 / 250,000 / 650,000 €`).
- Verified total is now `39,202` kernel-checked Lean 4 theorems across `433` Lean modules (`154` L3 theorems across 3 core Slovak codes).

## 2026-12-10 — Peer-Benchmark Verification Upgrades

1. **100% `O(log N)` sorted-tree gap non-membership certificates (`SkLaw.GapCert`, `SkLaw.VerifyGaps.*`):**
   - *Previous state:* Exhaustive `IdxTree.memLinear` non-membership proofs covered 100% of tagged internal faults (9/9) and 100% of Layer 5 plain-cross targets (53/53), plus sampled top-50 targets for Layer 4 cross-anchor (389/1,968) and Layer 3 plain-internal (264/2,912), and top-10 for plain-external (10/55). The remaining missing-target faults relied on witness-path failure (`path = none`), which could in principle be affected by an omitted witness in Python.
   - *Upgrade:* Added core-Lean sorted-tree gap verification (`SkLaw.GapCert.IdxTree.checkGap_not_mem`, `checkAllGaps_not_mem`). Every target `IdxTree String` with faults is kernel-proved strictly sorted (`isSorted = true`), and **100% of unique missing targets across all 5 fault classes** (tagged internal, plain-text internal, tagged cross-anchor, plain-text cross-anchor, and plain-text external vs. `allActsTree`) are now kernel-certified absent (`k ∉ tree.toList`) in `O(log N)`.
   - *Count impact:* Underlying fault counts are unchanged (`0` false faults discovered by the gap check, confirming 100% agreement between Python's witness generator and the sorted trees).

2. **Seeded stratified legal-precision audit (`tools/precision_audit.py`, `PRECISION.md`):**
   - *Previous state:* `tools/audit.py` checked 165 faults against raw Slov-Lex HTML (165/165 absent = 0% parser false positives), but did not separate genuine substantive drafting defects from Slov-Lex DOM structural-container anchor drift, footnote/transitional citations, or pre-1993 Czechoslovak federal carryover.
   - *Upgrade:* Added deterministic seeded (`20261210`) stratified precision audit with exact Wilson 95% confidence intervals across post-1993 Slovak Republic and pre-1993 Czechoslovak federal strata.

3. **Targeted L3 substantive formalization pilot (`SkLaw.Rules.LabourCode`):**
   - *Previous state:* Strictly L1–L2 (structural hierarchy and cross-reference integrity).
   - *Upgrade:* Added executable core-Lean formalization of Slovak Labour Code (`311/2001 Z. z.`) §§ 62 (notice periods) and 76 (severance pay) with verbatim Slov-Lex citations and general kernel-proved theorems (monotonicity, agreement-vs-notice dominance, occupational-injury multiplier and fault exclusions, transfer-of-undertaking exclusion).

4. **Measured build telemetry (`results/build.json`):**
   - *Upgrade:* `tools/build_lean.py` now records per-phase wall-clock times, peak child RSS, Lean toolchain version, and module counts to `results/build.json`.

## 2026-12-10 — Initial Release Baseline (`21615a3`)

- Snapshot date: `2026-12-10` from Slov-Lex (`static.slov-lex.sk`).
- Catalog: `25,922` *Z. z.* / *Zb.* acts (`8,545` repealed); `4,865` active consolidated normative instruments formalized (`71,354` sections, `468,654` subdivisions, `46,547` footnotes).
- Clean exclusions separated from fault counts from the start: `2,585` amending articles in mixed omnibus acts (`413` refs), `354` omnibus commencement-clause references, and `217` explicit historical-version citations.
- Zero `sorry`, zero `axiom`, zero `native_decide`, enforced by both `tools/audit.py` and the compile-time `Lean.collectAxioms` gate (`SkLaw.AuditAxioms` + `tools/audit_all_axioms.py`).
