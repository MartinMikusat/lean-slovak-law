import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard001
import SkLaw.Acts.Shard002

/-!
# SkLaw.VerifyGaps.Gap001: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 25 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1945_136_sorted : act_1945_136_anchorTree.isSorted = true := by decide

theorem act_1945_136_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_136_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_136_sorted (by decide)

theorem act_1945_78_sorted : act_1945_78_anchorTree.isSorted = true := by decide

theorem act_1945_78_gaps_not_mem :
    ∀ p ∈ ([("paragraf-120", .between [false, false, true, false, false, true]), ("paragraf-216", .between [false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_78_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_78_sorted (by decide)

theorem act_1945_79_sorted : act_1945_79_anchorTree.isSorted = true := by decide

theorem act_1945_79_gaps_not_mem :
    ∀ p ∈ ([("paragraf-412", .between [true, false, true, true, false, true, true]), ("paragraf-99", .between [true, true, true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1945_79_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_79_sorted (by decide)

theorem act_1945_83_sorted : act_1945_83_anchorTree.isSorted = true := by decide

theorem act_1945_83_gaps_not_mem :
    ∀ p ∈ ([("paragraf-28", .between [false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_83_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_83_sorted (by decide)

theorem act_1945_90_sorted : act_1945_90_anchorTree.isSorted = true := by decide

theorem act_1945_90_gaps_not_mem :
    ∀ p ∈ ([("paragraf-36", .between [true, false, false, true, true, false]), ("paragraf-40", .between [true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1945_90_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_90_sorted (by decide)

theorem act_1945_92_sorted : act_1945_92_anchorTree.isSorted = true := by decide

theorem act_1945_92_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false, false, false, false, false, false]), ("paragraf-7", .between [false, false, false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_92_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_92_sorted (by decide)

theorem act_1945_95_sorted : act_1945_95_anchorTree.isSorted = true := by decide

theorem act_1945_95_gaps_not_mem :
    ∀ p ∈ ([("paragraf-301", .between [true, false, true, true, false]), ("paragraf-44", .between [true, true, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_95_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_95_sorted (by decide)

theorem act_1945_98_sorted : act_1945_98_anchorTree.isSorted = true := by decide

theorem act_1945_98_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, false, false, true, true, true, true, true]), ("paragraf-16", .between [false, false, false, true, true, true, true, true]), ("paragraf-24", .between [true, false, false, true, false, true]), ("paragraf-33", .between [true, false, false, true, true, true, true]), ("paragraf-9", .between [true, true, true, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1945_98_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_98_sorted (by decide)

theorem act_1945_138_sorted : act_1945_138_anchorTree.isSorted = true := by decide

theorem act_1945_138_gaps_not_mem :
    ∀ p ∈ ([("paragraf-18", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1945_138_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_138_sorted (by decide)

theorem act_1945_145_sorted : act_1945_145_anchorTree.isSorted = true := by decide

theorem act_1945_145_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, true]), ("paragraf-8", .between [true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1945_145_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_145_sorted (by decide)

theorem act_1945_149_sorted : act_1945_149_anchorTree.isSorted = true := by decide

theorem act_1945_149_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_149_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_149_sorted (by decide)

theorem act_1945_152_sorted : act_1945_152_anchorTree.isSorted = true := by decide

theorem act_1945_152_gaps_not_mem :
    ∀ p ∈ ([("paragraf-113", .between [])] : List (String × GapWitness)),
      p.1 ∉ act_1945_152_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_152_sorted (by decide)

theorem act_1945_153_sorted : act_1945_153_anchorTree.isSorted = true := by decide

theorem act_1945_153_gaps_not_mem :
    ∀ p ∈ ([("paragraf-301", .between [false, true, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_153_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_153_sorted (by decide)

theorem act_1945_158_sorted : act_1945_158_anchorTree.isSorted = true := by decide

theorem act_1945_158_gaps_not_mem :
    ∀ p ∈ ([("paragraf-107", .between [false, false, false, false, false, true, false, false]), ("paragraf-11", .between [false, false, false, false, false, true, false, false]), ("paragraf-111", .between [false, false, false, false, false, true, false, false]), ("paragraf-115", .between [false, false, false, false, false, true, false, false]), ("paragraf-118", .between [false, false, false, false, false, true, false, false]), ("paragraf-119", .between [false, false, false, false, false, true, false, false]), ("paragraf-12", .between [false, false, false, false, false, true, false, false]), ("paragraf-120", .between [false, false, false, false, false, true, false, false]), ("paragraf-125", .between [false, false, false, false, true, true, false, true, true]), ("paragraf-158", .between [false, false, false, true]), ("paragraf-159", .between [false, false, false, true]), ("paragraf-16a", .between [false, false, false, true]), ("paragraf-17", .between [false, false, false, true]), ("paragraf-173", .between [false, false, false, true]), ("paragraf-177", .between [false, false, false, true]), ("paragraf-17a", .between [false, false, false, true]), ("paragraf-18", .between [false, false, false, true]), ("paragraf-21", .between [false, false, false, true, true, true]), ("paragraf-22", .between [false, false, false, true, true, true]), ("paragraf-23", .between [false, false, false, true, true, true]), ("paragraf-24", .between [false, false, false, true, true, true]), ("paragraf-27", .between [false, false, false, true, true, true]), ("paragraf-32", .between [false, false, true, false, true, false, false]), ("paragraf-36", .between [false, false, true, false, true, false, false]), ("paragraf-62", .between [false, false, true, true]), ("paragraf-64", .between [false, false, true, true, true, true]), ("paragraf-66", .between [false, false, true, true, true, true]), ("paragraf-69", .between [false, true, false, false, false, false, false]), ("paragraf-70", .between [false, true, false, false, false, false, false]), ("paragraf-73", .between [false, true, false, false, false, false, true, true]), ("paragraf-86", .between [false, true, false, false, false, false, true, true]), ("paragraf-9", .between [false, true, false, false, false, false, true, true]), ("paragraf-90", .between [false, true, false, false, false, false, true, true]), ("paragraf-96", .between [false, true, false, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1945_158_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_158_sorted (by decide)

theorem act_1945_162_sorted : act_1945_162_anchorTree.isSorted = true := by decide

theorem act_1945_162_gaps_not_mem :
    ∀ p ∈ ([("paragraf-57", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1945_162_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1945_162_sorted (by decide)

theorem act_1946_15_sorted : act_1946_15_anchorTree.isSorted = true := by decide

theorem act_1946_15_gaps_not_mem :
    ∀ p ∈ ([("paragraf-119", .between [true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_15_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_15_sorted (by decide)

theorem act_1946_16_sorted : act_1946_16_anchorTree.isSorted = true := by decide

theorem act_1946_16_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_16_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_16_sorted (by decide)

theorem act_1946_19_sorted : act_1946_19_anchorTree.isSorted = true := by decide

theorem act_1946_19_gaps_not_mem :
    ∀ p ∈ ([("paragraf-28", .between [true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_19_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_19_sorted (by decide)

theorem act_1946_20_sorted : act_1946_20_anchorTree.isSorted = true := by decide

theorem act_1946_20_gaps_not_mem :
    ∀ p ∈ ([("paragraf-8", .between [true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_20_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_20_sorted (by decide)

theorem act_1946_22_sorted : act_1946_22_anchorTree.isSorted = true := by decide

theorem act_1946_22_gaps_not_mem :
    ∀ p ∈ ([("paragraf-25", .between [false, false, false, false]), ("paragraf-26", .between [false, false, false, false]), ("paragraf-31", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_22_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_22_sorted (by decide)

theorem act_1946_24_sorted : act_1946_24_anchorTree.isSorted = true := by decide

theorem act_1946_24_gaps_not_mem :
    ∀ p ∈ ([("paragraf-281", .between [false, true, true, true, true]), ("paragraf-338", .between [false, true, true, true, true]), ("paragraf-339", .between [false, true, true, true, true]), ("paragraf-39", .between [false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_24_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_24_sorted (by decide)

theorem act_1946_25_sorted : act_1946_25_anchorTree.isSorted = true := by decide

theorem act_1946_25_gaps_not_mem :
    ∀ p ∈ ([("paragraf-119", .between [false, false, true, true]), ("paragraf-121", .between [false]), ("paragraf-122", .between [false]), ("paragraf-128", .between [false]), ("paragraf-258", .between [false, true, false, true, true]), ("paragraf-301", .between [false, true, true, false, false]), ("paragraf-44", .between [true, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_25_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_25_sorted (by decide)

theorem act_1946_26_sorted : act_1946_26_anchorTree.isSorted = true := by decide

theorem act_1946_26_gaps_not_mem :
    ∀ p ∈ ([("paragraf-223", .between [false, true, false, true, true, true]), ("paragraf-301", .between [false, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_26_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_26_sorted (by decide)

theorem act_1946_3_sorted : act_1946_3_anchorTree.isSorted = true := by decide

theorem act_1946_3_gaps_not_mem :
    ∀ p ∈ ([("paragraf-19", .between [false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_3_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_3_sorted (by decide)

theorem act_1946_4_sorted : act_1946_4_anchorTree.isSorted = true := by decide

theorem act_1946_4_gaps_not_mem :
    ∀ p ∈ ([("paragraf-180", .between [false, false, true, true, true]), ("paragraf-181", .between [false, false, true, true, true]), ("paragraf-183", .between [false, false, true, true, true]), ("paragraf-28", .between [false, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_4_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_4_sorted (by decide)

end SkLaw.VerifyGaps
