import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard006
import SkLaw.Acts.Shard007

/-!
# SkLaw.VerifyGaps.Gap004: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 25 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1947_10_sorted : act_1947_10_anchorTree.isSorted = true := by decide

theorem act_1947_10_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_10_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_10_sorted (by decide)

theorem act_1947_12_sorted : act_1947_12_anchorTree.isSorted = true := by decide

theorem act_1947_12_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [false, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_12_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_12_sorted (by decide)

theorem act_1947_19_sorted : act_1947_19_anchorTree.isSorted = true := by decide

theorem act_1947_19_gaps_not_mem :
    ∀ p ∈ ([("paragraf-145", .between [false, false, true, true, true, true]), ("paragraf-17", .between [false, false, true, true, true, true]), ("paragraf-27", .between [false, true, false]), ("paragraf-8", .between [true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_19_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_19_sorted (by decide)

theorem act_1947_21_sorted : act_1947_21_anchorTree.isSorted = true := by decide

theorem act_1947_21_gaps_not_mem :
    ∀ p ∈ ([("paragraf-49", .between [true, false]), ("paragraf-86", .between [true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_21_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_21_sorted (by decide)

theorem act_1947_22_sorted : act_1947_22_anchorTree.isSorted = true := by decide

theorem act_1947_22_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_22_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_22_sorted (by decide)

theorem act_1947_24_sorted : act_1947_24_anchorTree.isSorted = true := by decide

theorem act_1947_24_gaps_not_mem :
    ∀ p ∈ ([("paragraf-23", .between [true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_24_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_24_sorted (by decide)

theorem act_1947_28_sorted : act_1947_28_anchorTree.isSorted = true := by decide

theorem act_1947_28_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false]), ("paragraf-16", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_28_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_28_sorted (by decide)

theorem act_1947_3_sorted : act_1947_3_anchorTree.isSorted = true := by decide

theorem act_1947_3_gaps_not_mem :
    ∀ p ∈ ([("paragraf-103", .between [false, false, false, false, false, true, false, true, true]), ("paragraf-131", .between [false, false, false, false, true, true, true]), ("paragraf-135", .between [false, false, false, false, true, true, true]), ("paragraf-138", .between [false, false, false, false, true, true, true]), ("paragraf-139", .between [false, false, false, false, true, true, true]), ("paragraf-148", .between [false, false, false, true, false, false, false, true]), ("paragraf-149", .between [false, false, false, true, false, false, false, true]), ("paragraf-182", .between [false, false, true, false, true, true]), ("paragraf-183", .between [false, false, true, false, true, true]), ("paragraf-193", .between [false, false, true, true, false, false, true, false]), ("paragraf-196", .between [false, false, true, true, false, false, true, false]), ("paragraf-71", .between [true, true, false, true, true, true, true, false, true]), ("paragraf-93", .between [true, true, true, false, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_3_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_3_sorted (by decide)

theorem act_1947_34_sorted : act_1947_34_anchorTree.isSorted = true := by decide

theorem act_1947_34_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_34_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_34_sorted (by decide)

theorem act_1947_37_sorted : act_1947_37_anchorTree.isSorted = true := by decide

theorem act_1947_37_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9", .between [true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_37_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_37_sorted (by decide)

theorem act_1947_38_sorted : act_1947_38_anchorTree.isSorted = true := by decide

theorem act_1947_38_gaps_not_mem :
    ∀ p ∈ ([("paragraf-7", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_38_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_38_sorted (by decide)

theorem act_1947_39_sorted : act_1947_39_anchorTree.isSorted = true := by decide

theorem act_1947_39_gaps_not_mem :
    ∀ p ∈ ([("paragraf-100", .between [false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_39_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_39_sorted (by decide)

theorem act_1947_4_sorted : act_1947_4_anchorTree.isSorted = true := by decide

theorem act_1947_4_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false, true, true]), ("paragraf-7", .between [true]), ("paragraf-8", .between [true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_4_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_4_sorted (by decide)

theorem act_1947_43_sorted : act_1947_43_anchorTree.isSorted = true := by decide

theorem act_1947_43_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4", .between [true, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_43_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_43_sorted (by decide)

theorem act_1947_44_sorted : act_1947_44_anchorTree.isSorted = true := by decide

theorem act_1947_44_gaps_not_mem :
    ∀ p ∈ ([("paragraf-111", .between [false, false, false, false, true, true, false, true]), ("paragraf-131", .between [false, false, false, true, false, false, false, false, false]), ("paragraf-177", .between [false, false, false, true, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_44_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_44_sorted (by decide)

theorem act_1947_47_sorted : act_1947_47_anchorTree.isSorted = true := by decide

theorem act_1947_47_gaps_not_mem :
    ∀ p ∈ ([("paragraf-210", .between [true, false, false, false, false, false]), ("paragraf-290", .between [true, false, false, false, false, false]), ("paragraf-291", .between [true, false, false, false, false, false]), ("paragraf-292", .between [true, false, false, false, false, false]), ("paragraf-293", .between [true, false, false, false, false, false]), ("paragraf-41", .between [true, false, true, true, false, true, true, true]), ("paragraf-42", .between [true, false, true, true, false, true, true, true]), ("paragraf-43", .between [true, false, true, true, false, true, true, true]), ("paragraf-44", .between [true, false, true, true, false, true, true, true]), ("paragraf-64", .between [true, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_47_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_47_sorted (by decide)

theorem act_1947_5_sorted : act_1947_5_anchorTree.isSorted = true := by decide

theorem act_1947_5_gaps_not_mem :
    ∀ p ∈ ([("paragraf-137", .between [false, false, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_5_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_5_sorted (by decide)

theorem act_1947_100_sorted : act_1947_100_anchorTree.isSorted = true := by decide

theorem act_1947_100_gaps_not_mem :
    ∀ p ∈ ([("paragraf-182", .between [false, true, true]), ("paragraf-93", .between [true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_100_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_100_sorted (by decide)

theorem act_1947_101_sorted : act_1947_101_anchorTree.isSorted = true := by decide

theorem act_1947_101_gaps_not_mem :
    ∀ p ∈ ([("paragraf-124", .between [false, false, true, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_101_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_101_sorted (by decide)

theorem act_1947_106_sorted : act_1947_106_anchorTree.isSorted = true := by decide

theorem act_1947_106_gaps_not_mem :
    ∀ p ∈ ([("paragraf-59c", .between [true, true, true, false, false, false, true, true, false]), ("paragraf-77", .between [true, true, true, true, false, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_106_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_106_sorted (by decide)

theorem act_1947_113_sorted : act_1947_113_anchorTree.isSorted = true := by decide

theorem act_1947_113_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14", .between [false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_113_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_113_sorted (by decide)

theorem act_1947_114_sorted : act_1947_114_anchorTree.isSorted = true := by decide

theorem act_1947_114_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14", .between [false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_114_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_114_sorted (by decide)

theorem act_1947_116_sorted : act_1947_116_anchorTree.isSorted = true := by decide

theorem act_1947_116_gaps_not_mem :
    ∀ p ∈ ([("paragraf-158", .between [false, true, false, true, false]), ("paragraf-268", .between [true, false, false, false, true]), ("paragraf-292", .between [true, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_116_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_116_sorted (by decide)

theorem act_1947_121_sorted : act_1947_121_anchorTree.isSorted = true := by decide

theorem act_1947_121_gaps_not_mem :
    ∀ p ∈ ([("paragraf-227", .between [false, false, true, false, true, false, true]), ("paragraf-62", .between [false, false, true, true, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_121_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_121_sorted (by decide)

theorem act_1947_122_sorted : act_1947_122_anchorTree.isSorted = true := by decide

theorem act_1947_122_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5", .between [true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_122_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_122_sorted (by decide)

end SkLaw.VerifyGaps
