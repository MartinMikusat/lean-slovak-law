import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard000
import SkLaw.Acts.Shard001

/-!
# SkLaw.VerifyGaps.Gap000: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 25 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1945_10_sorted : act_1945_10_anchorTree.isSorted = true := by decide

theorem act_1945_10_gaps_not_mem :
    ∀ p ∈ ([("paragraf-138", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1945_10_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_10_sorted (by decide)

theorem act_1945_21_sorted : act_1945_21_anchorTree.isSorted = true := by decide

theorem act_1945_21_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_21_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_21_sorted (by decide)

theorem act_1945_23_sorted : act_1945_23_anchorTree.isSorted = true := by decide

theorem act_1945_23_gaps_not_mem :
    ∀ p ∈ ([("paragraf-138", .between [false, true, true, true, false, false]), ("paragraf-210", .between [false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1945_23_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_23_sorted (by decide)

theorem act_1945_32_sorted : act_1945_32_anchorTree.isSorted = true := by decide

theorem act_1945_32_gaps_not_mem :
    ∀ p ∈ ([("paragraf-138", .between [false, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_32_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_32_sorted (by decide)

theorem act_1945_43_sorted : act_1945_43_anchorTree.isSorted = true := by decide

theorem act_1945_43_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_43_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_43_sorted (by decide)

theorem act_1945_47_sorted : act_1945_47_anchorTree.isSorted = true := by decide

theorem act_1945_47_gaps_not_mem :
    ∀ p ∈ ([("paragraf-58", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_47_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_47_sorted (by decide)

theorem act_1945_49_sorted : act_1945_49_anchorTree.isSorted = true := by decide

theorem act_1945_49_gaps_not_mem :
    ∀ p ∈ ([("paragraf-45", .between [true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_49_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_49_sorted (by decide)

theorem act_1945_5_sorted : act_1945_5_anchorTree.isSorted = true := by decide

theorem act_1945_5_gaps_not_mem :
    ∀ p ∈ ([("paragraf-461", .between [true, false, true, false, true, true, true]), ("paragraf-68", .between [true, false, true, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1945_5_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_5_sorted (by decide)

theorem act_1945_50_sorted : act_1945_50_anchorTree.isSorted = true := by decide

theorem act_1945_50_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false]), ("paragraf-1.odsek-1", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_50_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_50_sorted (by decide)

theorem act_1945_51_sorted : act_1945_51_anchorTree.isSorted = true := by decide

theorem act_1945_51_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3", .between [false, false]), ("paragraf-4", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_51_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_51_sorted (by decide)

theorem act_1945_64_sorted : act_1945_64_anchorTree.isSorted = true := by decide

theorem act_1945_64_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6", .between [true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_64_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_64_sorted (by decide)

theorem act_1945_68_sorted : act_1945_68_anchorTree.isSorted = true := by decide

theorem act_1945_68_gaps_not_mem :
    ∀ p ∈ ([("paragraf-139", .between [false, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_68_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_68_sorted (by decide)

theorem act_1945_75_sorted : act_1945_75_anchorTree.isSorted = true := by decide

theorem act_1945_75_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6", .between [true, false, false, true, false, true]), ("paragraf-66", .between [true, false, false, true, false, true]), ("paragraf-67", .between [true, false, false, true, false, true]), ("paragraf-70", .between [true, false, false, true, false, true]), ("paragraf-74", .between [true, false, false, true, false, true]), ("paragraf-83", .between [true, false, false, true, false, true]), ("paragraf-86", .between [true, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1945_75_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_75_sorted (by decide)

theorem act_1945_100_sorted : act_1945_100_anchorTree.isSorted = true := by decide

theorem act_1945_100_gaps_not_mem :
    ∀ p ∈ ([("paragraf-145", .between [false, false, true, true, true, true, true, true]), ("paragraf-2", .between [false, true, false, true, false]), ("paragraf-223", .between [false, true, true, false, true]), ("paragraf-242", .between [false, true, true, true, false, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1945_100_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_100_sorted (by decide)

theorem act_1945_101_sorted : act_1945_101_anchorTree.isSorted = true := by decide

theorem act_1945_101_gaps_not_mem :
    ∀ p ∈ ([("paragraf-223", .between [false, false, true, true]), ("paragraf-37", .between [false, true, false, false, false, true, true]), ("paragraf-43", .between [false, true, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1945_101_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_101_sorted (by decide)

theorem act_1945_102_sorted : act_1945_102_anchorTree.isSorted = true := by decide

theorem act_1945_102_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false, false, true, true, false]), ("paragraf-202", .between [false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1945_102_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_102_sorted (by decide)

theorem act_1945_103_sorted : act_1945_103_anchorTree.isSorted = true := by decide

theorem act_1945_103_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, false]), ("paragraf-12", .between [false, false, false, false]), ("paragraf-23", .between [true, false, false, true, false, true]), ("paragraf-3", .between [true, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1945_103_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_103_sorted (by decide)

theorem act_1945_105_sorted : act_1945_105_anchorTree.isSorted = true := by decide

theorem act_1945_105_gaps_not_mem :
    ∀ p ∈ ([("paragraf-111", .between [false, false, false, true, true, true, false]), ("paragraf-119", .between [false, false, false, true, true, true, false]), ("paragraf-143", .between [false, false, true, false, true, true, true, false]), ("paragraf-197", .between [false, true, false, true, true, true, true]), ("paragraf-98", .between [true, true, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1945_105_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_105_sorted (by decide)

theorem act_1945_106_sorted : act_1945_106_anchorTree.isSorted = true := by decide

theorem act_1945_106_gaps_not_mem :
    ∀ p ∈ ([("paragraf-22", .between [false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1945_106_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_106_sorted (by decide)

theorem act_1945_108_sorted : act_1945_108_anchorTree.isSorted = true := by decide

theorem act_1945_108_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1.odsek-4", .between [false, false, false, true, false, false, false]), ("paragraf-3.odsek-3", .between [true, false, false, false, false, true]), ("paragraf-33", .between [true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_108_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_108_sorted (by decide)

theorem act_1945_113_sorted : act_1945_113_anchorTree.isSorted = true := by decide

theorem act_1945_113_gaps_not_mem :
    ∀ p ∈ ([("paragraf-461", .between [true, false, false, true, true]), ("paragraf-68", .between [true, true, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_113_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_113_sorted (by decide)

theorem act_1945_119_sorted : act_1945_119_anchorTree.isSorted = true := by decide

theorem act_1945_119_gaps_not_mem :
    ∀ p ∈ ([("paragraf-20", .between [false, true, false, false, true, true]), ("paragraf-21", .between [false, true, false, false, true, true]), ("paragraf-332", .between [false, true, true, true, false]), ("paragraf-340", .between [false, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_119_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_119_sorted (by decide)

theorem act_1945_120_sorted : act_1945_120_anchorTree.isSorted = true := by decide

theorem act_1945_120_gaps_not_mem :
    ∀ p ∈ ([("paragraf-456", .between [false, true, true, true]), ("paragraf-457", .between [false, true, true, true]), ("paragraf-458", .between [false, true, true, true]), ("paragraf-459", .between [false, true, true, true]), ("paragraf-460", .between [false, true, true, true]), ("paragraf-461", .between [false, true, true, true]), ("paragraf-471", .between [false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1945_120_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_120_sorted (by decide)

theorem act_1945_125_sorted : act_1945_125_anchorTree.isSorted = true := by decide

theorem act_1945_125_gaps_not_mem :
    ∀ p ∈ ([("paragraf-206", .between [false, true, false, false]), ("paragraf-28", .between [false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_125_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_125_sorted (by decide)

theorem act_1945_134_sorted : act_1945_134_anchorTree.isSorted = true := by decide

theorem act_1945_134_gaps_not_mem :
    ∀ p ∈ ([("paragraf-19", .between [false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_134_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_134_sorted (by decide)

end SkLaw.VerifyGaps
