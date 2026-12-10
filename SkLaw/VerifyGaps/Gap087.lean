import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard121

/-!
# SkLaw.VerifyGaps.Gap087: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2012_251_sorted : act_2012_251_anchorTree.isSorted = true := by decide

theorem act_2012_251_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17f.odsek-10", .between [false, false, false, true, true, false, false, true, true, true, false, true, true]), ("paragraf-59.odsek-11", .between [true, false, false, false, true, true, true, true]), ("paragraf-59.odsek-3", .between [true, false, false, false, true, true, true, true]), ("paragraf-59.odsek-9", .between [true, false, false, false, true, true, true, true]), ("paragraf-6.odsek-4.pismeno-a", .between [true, false, false, true, false, false, false, false, true, true, true, false]), ("paragraf-82.odsek-8", .between [true, false, true, true, true, false, true, false, false, false, true, false]), ("paragraf-91.odsek-6", .between [true, true, false, true, true, false, true, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2012_251_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2012_251_sorted (by decide)

end SkLaw.VerifyGaps
