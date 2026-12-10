import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096

/-!
# SkLaw.VerifyGaps.Gap062: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 3 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2005_82_sorted : act_2005_82_anchorTree.isSorted = true := by decide

theorem act_2005_82_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.odsek-5", .between [false, false, false, false, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2005_82_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2005_82_sorted (by decide)

theorem act_2005_85_sorted : act_2005_85_anchorTree.isSorted = true := by decide

theorem act_2005_85_gaps_not_mem :
    ∀ p ∈ ([("paragraf-23.odsek-8", .between [false, true, false, true, true, false, true]), ("paragraf-31a", .between [true, false, false, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2005_85_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2005_85_sorted (by decide)

theorem act_2005_172_not_mem_0 : "paragraf-26.odsek-5.pismeno-g" ∉ act_2005_172_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

end SkLaw.VerifyGaps
