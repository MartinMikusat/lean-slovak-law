import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard128

/-!
# SkLaw.VerifyGaps.Gap094: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2015_70_sorted : act_2015_70_anchorTree.isSorted = true := by decide

theorem act_2015_70_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-2.pismeno-k", .between [false, false, false, true, false, false]), ("paragraf-19.odsek-14", .between [false, false, true, false, false, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2015_70_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2015_70_sorted (by decide)

end SkLaw.VerifyGaps
