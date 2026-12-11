import Lean
import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Rules.LabourCode
import SkLaw.Rules.TaxAct
import SkLaw.Rules.CriminalCode
import SkLaw.VerifyFaults
import SkLaw.VerifyPlainCross
import SkLaw.VerifyPlainCrossLarge1
import SkLaw.VerifyPlainCrossLarge2
import SkLaw.VerifyCrossTop
import SkLaw.VerifyPlainInternalTop
import SkLaw.VerifyExternalFaults
import SkLaw.VerifyGaps.Gap000
import SkLaw.VerifyGaps.External
import SkLaw.PlainCross
import SkLaw.Acts.Shard000
import SkLaw.Cross.Cross000

/-!
# SkLaw.AuditAxioms: compile-time kernel axiom gate

Sweeps every `theorem` declaration in the `SkLaw` namespace present in the
imported environment via `Lean.collectAxioms` and fails compilation if any
theorem depends on `sorryAx`, `Lean.ofReduceBool` (`native_decide`),
`Lean.trustCompiler`, or any non-standard axiom.
-/

open Lean Elab Command in
#eval show CommandElabM Unit from do
  let allowed : List Name := [`propext, `Classical.choice, `Quot.sound]
  let env ← getEnv
  let mut checked := 0
  for (nm, info) in env.constants.fold (init := #[]) (fun acc n i =>
      if n.getRoot == `SkLaw then acc.push (n, i) else acc) do
    match info with
    | .thmInfo _ =>
        let axioms ← collectAxioms nm
        for ax in axioms do
          if !allowed.contains ax then
            throwError "Disallowed axiom `{ax}` used in `{nm}`"
        checked := checked + 1
    | _ => pure ()
  if checked < 20 then
    throwError "Expected at least 20 SkLaw theorems in audit sweep, found {checked}"
  logInfo m!"SkLaw.AuditAxioms: kernel-audited {checked} theorems — zero sorry/native_decide/custom axioms."
