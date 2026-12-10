import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard132

/-!
# SkLaw.VerifyGaps.Gap097: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 4 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2015_281_not_mem_0 : "paragraf-157.odsek-8" ∉ act_2015_281_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2015_283_sorted : act_2015_283_anchorTree.isSorted = true := by decide

theorem act_2015_283_gaps_not_mem :
    ∀ p ∈ ([("paragraf-266", .between [true, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2015_283_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2015_283_sorted (by decide)

theorem act_2015_323_sorted : act_2015_323_anchorTree.isSorted = true := by decide

theorem act_2015_323_gaps_not_mem :
    ∀ p ∈ ([("paragraf-41a", .between [true, false, false, true, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2015_323_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2015_323_sorted (by decide)

theorem act_2015_324_sorted : act_2015_324_anchorTree.isSorted = true := by decide

theorem act_2015_324_gaps_not_mem :
    ∀ p ∈ ([("paragraf-83.odsek-1", .between [true, true, false, true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2015_324_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2015_324_sorted (by decide)

end SkLaw.VerifyGaps
