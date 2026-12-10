import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard149

/-!
# SkLaw.VerifyGaps.Gap108: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 3 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2021_452_sorted : act_2021_452_anchorTree.isSorted = true := by decide

theorem act_2021_452_gaps_not_mem :
    ∀ p ∈ ([("paragraf-25.odsek-1.pismeno-a", .between [false, true, false, false, true, true, false, false, true, false, true, false]), ("paragraf-25.odsek-3.pismeno-a", .between [false, true, false, false, true, true, false, true, false, false, false, true]), ("paragraf-57a.odsek-1", .between [true, false, false, true, true, true, true, false, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2021_452_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2021_452_sorted (by decide)

theorem act_2022_109_sorted : act_2022_109_anchorTree.isSorted = true := by decide

theorem act_2022_109_gaps_not_mem :
    ∀ p ∈ ([("paragraf-35a.odsek-5", .between [false, true, true, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2022_109_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2022_109_sorted (by decide)

theorem act_2022_200_not_mem_0 : "paragraf-24.odsek-11" ∉ act_2022_200_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2022_200_not_mem_1 : "paragraf-5.odsek-1.pismeno-w" ∉ act_2022_200_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

end SkLaw.VerifyGaps
