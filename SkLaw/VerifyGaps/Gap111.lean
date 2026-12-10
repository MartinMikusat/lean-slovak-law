import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard154

/-!
# SkLaw.VerifyGaps.Gap111: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 5 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2023_249_not_mem_0 : "paragraf-34.odsek-3.pismeno-g" ∉ act_2023_249_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2023_299_sorted : act_2023_299_anchorTree.isSorted = true := by decide

theorem act_2023_299_gaps_not_mem :
    ∀ p ∈ ([("paragraf-41", .between [false, true, true, true, false, false, true, true, false]), ("paragraf-58.odsek-16.pismeno-h", .between [false, true, true, true, true, false, true]), ("paragraf-58.odsek-4.pismeno-l", .between [false, true, true, true, true, false, true]), ("paragraf-59.odsek-2.pismeno-b", .between [false, true, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2023_299_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2023_299_sorted (by decide)

theorem act_2023_328_sorted : act_2023_328_anchorTree.isSorted = true := by decide

theorem act_2023_328_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12b.odsek-2", .between [false, true, true, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2023_328_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2023_328_sorted (by decide)

theorem act_2023_427_sorted : act_2023_427_anchorTree.isSorted = true := by decide

theorem act_2023_427_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-4", .between [false, true, false, true, false, true]), ("paragraf-3.odsek-5", .between [false, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2023_427_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2023_427_sorted (by decide)

theorem act_2023_428_sorted : act_2023_428_anchorTree.isSorted = true := by decide

theorem act_2023_428_gaps_not_mem :
    ∀ p ∈ ([("paragraf-48.odsek-2.pismeno-h", .between [true, false, true, false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2023_428_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2023_428_sorted (by decide)

end SkLaw.VerifyGaps
