import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard112

/-!
# SkLaw.VerifyGaps.Gap078: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 2 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2009_513_not_mem_0 : "paragraf-103.odsek-3.pismeno-r" ∉ act_2009_513_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2009_513_not_mem_1 : "paragraf-44.odsek-2.pismeno-b" ∉ act_2009_513_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2009_514_sorted : act_2009_514_anchorTree.isSorted = true := by decide

theorem act_2009_514_gaps_not_mem :
    ∀ p ∈ ([("paragraf-21", .between [false, false, true, false, false, false, true, false, false]), ("paragraf-36.odsek-2.pismeno-d", .between [true, false, false, false, false, true, false, true, true, true, true]), ("paragraf-37.odsek-1.pismeno-l", .between [true, false, false, false, false, true, true, false, true]), ("paragraf-9", .between [true, false, true, true, true, false, true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2009_514_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2009_514_sorted (by decide)

end SkLaw.VerifyGaps
