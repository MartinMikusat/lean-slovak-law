# Corrections & Methodology Ledger

This ledger records every methodological refinement, scope boundary change, parser fix, and verification upgrade that affects reported counts or proof guarantees in *Lean Slovak Law* (`slovak_law`).

## 2026-12-11 — L3 Income Tax Act Module (`SkLaw.Rules.TaxAct`)

- Added executable core-Lean L3 formalization of the Slovak Income Tax Act (`595/2003 Z. z.`) covering 4 core subsystems (`§ 11(2)–(3)` personal & spousal non-taxable allowances, `§ 15(a)(1)–(3)` 4-tier progressive PIT & €100k SZČO regime, `§ 15(b)(1)` corporate 10%/21%/24% revenue tiers, and `§ 33(1),(6),(7)` child tax bonus) with `50` kernel-checked theorems (`37` general + `13` boundary), bringing the verified total to `39,142` theorems across `432` Lean modules.
- Proved exact statutory cliffs (€100k SZČO, €100k & €5M corporate), exact continuity of `§ 11(2)` and `§ 11(3)` phase-outs, and the non-monotonic `25.33%` (personal) and `33.33%` (spousal) effective marginal-rate humps.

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
