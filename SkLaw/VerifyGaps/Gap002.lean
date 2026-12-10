import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard002
import SkLaw.Acts.Shard003
import SkLaw.Acts.Shard004

/-!
# SkLaw.VerifyGaps.Gap002: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 25 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1946_5_sorted : act_1946_5_anchorTree.isSorted = true := by decide

theorem act_1946_5_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_5_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_5_sorted (by decide)

theorem act_1946_7_sorted : act_1946_7_anchorTree.isSorted = true := by decide

theorem act_1946_7_gaps_not_mem :
    ∀ p ∈ ([("paragraf-167", .between [false, true, false, true, false, true]), ("paragraf-205", .between [])] : List (String × GapWitness)),
      p.1 ∉ act_1946_7_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_7_sorted (by decide)

theorem act_1946_31_sorted : act_1946_31_anchorTree.isSorted = true := by decide

theorem act_1946_31_gaps_not_mem :
    ∀ p ∈ ([("paragraf-62", .between [true, true, true, false, false, false, true, true, false]), ("paragraf-69", .between [true, true, true, false, false, false, true, true, false]), ("paragraf-85", .between [true, true, true, true, false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_31_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_31_sorted (by decide)

theorem act_1946_32_sorted : act_1946_32_anchorTree.isSorted = true := by decide

theorem act_1946_32_gaps_not_mem :
    ∀ p ∈ ([("paragraf-118", .between [false, false, false, false, true, true, true, false]), ("paragraf-77", .between [true, false, false, false, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_32_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_32_sorted (by decide)

theorem act_1946_47_sorted : act_1946_47_anchorTree.isSorted = true := by decide

theorem act_1946_47_gaps_not_mem :
    ∀ p ∈ ([("paragraf-124", .between [false, false, true, true, true, true, true]), ("paragraf-28", .between [true, false, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_47_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_47_sorted (by decide)

theorem act_1946_50_sorted : act_1946_50_anchorTree.isSorted = true := by decide

theorem act_1946_50_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, false, true, true]), ("paragraf-12", .between [false, false, true, true]), ("paragraf-15", .between [false, false, true, true]), ("paragraf-5", .between [true, true, true, false, false]), ("paragraf-9", .between [true, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_50_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_50_sorted (by decide)

theorem act_1946_55_sorted : act_1946_55_anchorTree.isSorted = true := by decide

theorem act_1946_55_gaps_not_mem :
    ∀ p ∈ ([("paragraf-28", .between [false, true, false, true, false]), ("paragraf-58", .between [true, true, false, false, false]), ("paragraf-7", .between [true, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_55_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_55_sorted (by decide)

theorem act_1946_57_sorted : act_1946_57_anchorTree.isSorted = true := by decide

theorem act_1946_57_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false, false]), ("ustavnyclanok-5", .aboveMax)] : List (String × GapWitness)),
      p.1 ∉ act_1946_57_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_57_sorted (by decide)

theorem act_1946_58_sorted : act_1946_58_anchorTree.isSorted = true := by decide

theorem act_1946_58_gaps_not_mem :
    ∀ p ∈ ([("paragraf-100", .between [false, true, false]), ("paragraf-60", .between [true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_58_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_58_sorted (by decide)

theorem act_1946_60_sorted : act_1946_60_anchorTree.isSorted = true := by decide

theorem act_1946_60_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_60_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_60_sorted (by decide)

theorem act_1946_65_sorted : act_1946_65_anchorTree.isSorted = true := by decide

theorem act_1946_65_gaps_not_mem :
    ∀ p ∈ ([("paragraf-20", .between [false, false, false, false, false]), ("paragraf-6", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_65_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_65_sorted (by decide)

theorem act_1946_78_sorted : act_1946_78_anchorTree.isSorted = true := by decide

theorem act_1946_78_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false, false]), ("paragraf-3", .between [false, false, false, false]), ("paragraf-5", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_78_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_78_sorted (by decide)

theorem act_1946_79_sorted : act_1946_79_anchorTree.isSorted = true := by decide

theorem act_1946_79_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false]), ("paragraf-15", .between [false, false, false, false]), ("paragraf-2", .between [false, false, false, false]), ("paragraf-3", .between [false, false, false, false]), ("paragraf-6", .between [false, false, false, false]), ("paragraf-7", .between [false, false, false, false]), ("paragraf-8", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_79_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_79_sorted (by decide)

theorem act_1946_80_sorted : act_1946_80_anchorTree.isSorted = true := by decide

theorem act_1946_80_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_80_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_80_sorted (by decide)

theorem act_1946_82_sorted : act_1946_82_anchorTree.isSorted = true := by decide

theorem act_1946_82_gaps_not_mem :
    ∀ p ∈ ([("paragraf-173", .between [false, false, true, true]), ("paragraf-501", .between [true, true, false, false]), ("paragraf-541", .between [true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_82_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_82_sorted (by decide)

theorem act_1946_83_sorted : act_1946_83_anchorTree.isSorted = true := by decide

theorem act_1946_83_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_83_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_83_sorted (by decide)

theorem act_1946_107_sorted : act_1946_107_anchorTree.isSorted = true := by decide

theorem act_1946_107_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, false, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_107_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_107_sorted (by decide)

theorem act_1946_114_sorted : act_1946_114_anchorTree.isSorted = true := by decide

theorem act_1946_114_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14", .between [false, true, true]), ("paragraf-15", .between [false, true, true]), ("paragraf-16", .between [false, true, true]), ("paragraf-8", .between [true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_114_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_114_sorted (by decide)

theorem act_1946_116_sorted : act_1946_116_anchorTree.isSorted = true := by decide

theorem act_1946_116_gaps_not_mem :
    ∀ p ∈ ([("paragraf-21", .between [false, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_116_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_116_sorted (by decide)

theorem act_1946_119_sorted : act_1946_119_anchorTree.isSorted = true := by decide

theorem act_1946_119_gaps_not_mem :
    ∀ p ∈ ([("paragraf-103", .between [false, false, false, false, true, false, true, true]), ("paragraf-131", .between [false, false, false, true, false, false, false]), ("paragraf-135", .between [false, false, false, true, false, false, false]), ("paragraf-138", .between [false, false, false, true, false, false, false]), ("paragraf-139", .between [false, false, false, true, false, false, false]), ("paragraf-148", .between [false, false, false, true, false, false, false]), ("paragraf-149", .between [false, false, false, true, false, false, false]), ("paragraf-3", .between [false, true, false, false, true, true, false]), ("paragraf-35", .between [false, true, false, true, true, true, false, true]), ("paragraf-45", .between [true, false, false, false, false, false]), ("paragraf-46", .between [true, false, false, false, false, false]), ("paragraf-51", .between [true, false, false, false, false, true, false, true]), ("paragraf-91", .between [true, false, false, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_119_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_119_sorted (by decide)

theorem act_1946_125_sorted : act_1946_125_anchorTree.isSorted = true := by decide

theorem act_1946_125_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_125_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_125_sorted (by decide)

theorem act_1946_129_sorted : act_1946_129_anchorTree.isSorted = true := by decide

theorem act_1946_129_gaps_not_mem :
    ∀ p ∈ ([("paragraf-223", .between [false, true, false, false, true]), ("paragraf-237", .between [false, true, false, false, true]), ("paragraf-382", .between [false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_129_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_129_sorted (by decide)

theorem act_1946_130_sorted : act_1946_130_anchorTree.isSorted = true := by decide

theorem act_1946_130_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false]), ("paragraf-10", .between [false, false, false, false, false]), ("paragraf-15", .between [false, false, false, false, false]), ("paragraf-17", .between [false, false, false, false, false]), ("paragraf-28", .between [false, false, false, false, false]), ("paragraf-3", .between [false, false, false, false, false]), ("paragraf-30", .between [false, false, false, false, false]), ("paragraf-32", .between [false, false, false, false, false]), ("paragraf-4", .between [false, false, false, false, false]), ("paragraf-5", .between [false, false, false, false, false]), ("paragraf-7", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_130_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_130_sorted (by decide)

theorem act_1946_139_sorted : act_1946_139_anchorTree.isSorted = true := by decide

theorem act_1946_139_gaps_not_mem :
    ∀ p ∈ ([("paragraf-102", .between [false, false, false, true, true]), ("paragraf-107", .between [false, true, false]), ("paragraf-109", .between [false, true, false]), ("paragraf-12", .between [false, true, true, true, true, false, false]), ("paragraf-151", .between [true, false, false, true, true, false, false]), ("paragraf-17", .between [true, false, false, true, true, false, false]), ("paragraf-20", .between [true, true, false, false, false, true, false, true]), ("paragraf-4", .between [true, true, true, false, true]), ("paragraf-6", .between [true, true, true, false, true]), ("paragraf-7", .between [true, true, true, false, true]), ("paragraf-98", .between [true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_139_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_139_sorted (by decide)

theorem act_1946_155_sorted : act_1946_155_anchorTree.isSorted = true := by decide

theorem act_1946_155_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_155_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_155_sorted (by decide)

end SkLaw.VerifyGaps
