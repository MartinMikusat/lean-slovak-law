import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard151
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard153

/-!
# SkLaw.VerifyGaps.Gap110: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 8 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2022_323_sorted : act_2022_323_anchorTree.isSorted = true := by decide

theorem act_2022_323_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-4.pismeno-b", .between [false, false, true, false, true, true, false, false, true, true]), ("paragraf-11.odsek-3.pismeno-b", .between [false, true, false, false, false, false, false, true, false, true]), ("paragraf-8.odsek-4.pismeno-b", .between [true, true, false, false, false, true, true, true, true, true]), ("paragraf-9.odsek-1.pismeno-b", .between [true, true, false, false, true, true, false, false, true, true]), ("paragraf-9.odsek-3.pismeno-b", .between [true, true, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2022_323_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2022_323_sorted (by decide)

theorem act_2022_376_sorted : act_2022_376_anchorTree.isSorted = true := by decide

theorem act_2022_376_gaps_not_mem :
    ∀ p ∈ ([("paragraf-23.odsek-3.pismeno-b", .between [false, true, false, false, false, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2022_376_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2022_376_sorted (by decide)

theorem act_2022_445_sorted : act_2022_445_anchorTree.isSorted = true := by decide

theorem act_2022_445_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4.odsek-1.pismeno-h", .between [false, true, false, false, false, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2022_445_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2022_445_sorted (by decide)

theorem act_2022_503_sorted : act_2022_503_anchorTree.isSorted = true := by decide

theorem act_2022_503_gaps_not_mem :
    ∀ p ∈ ([("paragraf-7.odsek-5", .between [true, false, false, true, false, false, false, false, true, true]), ("paragraf-8.odsek-4", .between [true, false, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2022_503_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2022_503_sorted (by decide)

theorem act_2023_3_not_mem_0 : "paragraf-34.odsek-1.pismeno-m" ∉ act_2023_3_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2023_51_sorted : act_2023_51_anchorTree.isSorted = true := by decide

theorem act_2023_51_gaps_not_mem :
    ∀ p ∈ ([("paragraf-28.odsek-4", .between [false, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2023_51_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2023_51_sorted (by decide)

theorem act_2023_208_not_mem_0 : "paragraf-36.odsek-10" ∉ act_2023_208_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2023_248_sorted : act_2023_248_anchorTree.isSorted = true := by decide

theorem act_2023_248_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.odsek-1.pismeno-u", .between [false, false, true, true, true, false, false, false, false]), ("paragraf-44.odsek-2.pismeno-c", .between [true, false, false, true, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2023_248_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2023_248_sorted (by decide)

end SkLaw.VerifyGaps
