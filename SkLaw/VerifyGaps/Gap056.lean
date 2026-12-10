import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard092

/-!
# SkLaw.VerifyGaps.Gap056: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2004_578_sorted : act_2004_578_anchorTree.isSorted = true := by decide

theorem act_2004_578_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5.odsek-6", .between [false, true, true, false, true, true, false, false, true, false, false, false]), ("paragraf-6e.odsek-31", .between [true, false, false, false, false, true, false, true, true, false, true, true, true]), ("paragraf-7.odsek-3.pismeno-a.bod-3.bod-3a", .between [true, false, false, false, false, true, true, true, false, true, true, false]), ("paragraf-7.odsek-3.pismeno-a.bod-3.bod-3b", .between [true, false, false, false, false, true, true, true, false, true, true, false]), ("paragraf-79.odsek-15.pismeno-g", .between [true, false, true, false, false, false, false, false, false, false, false]), ("paragraf-9a.odsek-5", .between [true, true, false, false, false, true, false, true, false, true, true, true]), ("paragraf-9a.odsek-6", .between [true, true, false, false, false, true, false, true, false, true, true, true]), ("paragraf-9a.odsek-7", .between [true, true, false, false, false, true, false, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2004_578_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_578_sorted (by decide)

end SkLaw.VerifyGaps
