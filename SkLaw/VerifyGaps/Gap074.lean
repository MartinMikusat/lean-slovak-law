import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110

/-!
# SkLaw.VerifyGaps.Gap074: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 4 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2009_8_not_mem_0 : "paragraf-128.odsek-3" ∉ act_2009_8_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2009_9_not_mem_0 : "paragraf-1" ∉ act_2009_9_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2009_9_not_mem_1 : "paragraf-36.odsek-2" ∉ act_2009_9_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2009_184_sorted : act_2009_184_anchorTree.isSorted = true := by decide

theorem act_2009_184_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12.odsek-4", .between [false, false, false, false, false, false, false]), ("paragraf-12.odsek-6", .between [false, false, false, false, false, false, false]), ("paragraf-13", .between [false, false, false, false, false, false, false]), ("paragraf-5.odsek-3", .between [false, false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2009_184_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2009_184_sorted (by decide)

theorem act_2009_206_sorted : act_2009_206_anchorTree.isSorted = true := by decide

theorem act_2009_206_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3a.odsek-2", .between [true, false, false, false, false, true, true, false, true]), ("paragraf-3b.odsek-2", .between [true, false, false, false]), ("paragraf-8.odsek-2.pismeno-a", .between [true, true, false, false, true, true]), ("paragraf-8.odsek-2.pismeno-g", .between [true, true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2009_206_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2009_206_sorted (by decide)

end SkLaw.VerifyGaps
