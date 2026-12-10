import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095

/-!
# SkLaw.VerifyGaps.Gap061: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 4 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2004_757_sorted : act_2004_757_anchorTree.isSorted = true := by decide

theorem act_2004_757_gaps_not_mem :
    ∀ p ∈ ([("paragraf-38.odsek-8", .between [false, true, false, false, true, false, true, true, true, false]), ("paragraf-82i.odsek-4", .between [true, false, true, true, true, false, true, true, true, true, true]), ("paragraf-82i.odsek-5", .between [true, false, true, true, true, false, true, true, true, true, true]), ("paragraf-82k", .between [true, false, true, true, true, false, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2004_757_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_757_sorted (by decide)

theorem act_2005_101_sorted : act_2005_101_anchorTree.isSorted = true := by decide

theorem act_2005_101_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13", .between [false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2005_101_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2005_101_sorted (by decide)

theorem act_2005_36_not_mem_0 : "paragraf-49" ∉ act_2005_36_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2005_7_sorted : act_2005_7_anchorTree.isSorted = true := by decide

theorem act_2005_7_gaps_not_mem :
    ∀ p ∈ ([("paragraf-107c", .between [false, false, false, true, false, false, false, true, true, true, false]), ("paragraf-10a.odsek-2", .between [false, false, false, true, false]), ("paragraf-10a.odsek-2.pismeno-a", .between [false, false, false, true, false]), ("paragraf-204a", .between [true, false, false, true, false, true, false, false, false, true, false, true]), ("paragraf-76.odsek-3", .between [true, true, false, false, true, true, true, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2005_7_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2005_7_sorted (by decide)

end SkLaw.VerifyGaps
