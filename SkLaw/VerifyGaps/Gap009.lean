import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard012
import SkLaw.Acts.Shard013

/-!
# SkLaw.VerifyGaps.Gap009: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 25 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1948_316_sorted : act_1948_316_anchorTree.isSorted = true := by decide

theorem act_1948_316_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1.odsek-4", .between [false, false, false, false, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_316_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_316_sorted (by decide)

theorem act_1948_318_sorted : act_1948_318_anchorTree.isSorted = true := by decide

theorem act_1948_318_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_318_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_318_sorted (by decide)

theorem act_1948_326_sorted : act_1948_326_anchorTree.isSorted = true := by decide

theorem act_1948_326_gaps_not_mem :
    ∀ p ∈ ([("paragraf-29", .between [false, true, true, false]), ("paragraf-43", .between [true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_326_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_326_sorted (by decide)

theorem act_1949_104_sorted : act_1949_104_anchorTree.isSorted = true := by decide

theorem act_1949_104_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false]), ("paragraf-79", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_104_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_104_sorted (by decide)

theorem act_1949_106_sorted : act_1949_106_anchorTree.isSorted = true := by decide

theorem act_1949_106_gaps_not_mem :
    ∀ p ∈ ([("paragraf-211", .between [false, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_106_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_106_sorted (by decide)

theorem act_1949_107_sorted : act_1949_107_anchorTree.isSorted = true := by decide

theorem act_1949_107_gaps_not_mem :
    ∀ p ∈ ([("paragraf-42", .between [true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_107_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_107_sorted (by decide)

theorem act_1949_111_sorted : act_1949_111_anchorTree.isSorted = true := by decide

theorem act_1949_111_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_111_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_111_sorted (by decide)

theorem act_1949_115_sorted : act_1949_115_anchorTree.isSorted = true := by decide

theorem act_1949_115_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_115_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_115_sorted (by decide)

theorem act_1949_120_sorted : act_1949_120_anchorTree.isSorted = true := by decide

theorem act_1949_120_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_120_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_120_sorted (by decide)

theorem act_1949_131_sorted : act_1949_131_anchorTree.isSorted = true := by decide

theorem act_1949_131_gaps_not_mem :
    ∀ p ∈ ([("paragraf-18", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_131_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_131_sorted (by decide)

theorem act_1949_132_sorted : act_1949_132_anchorTree.isSorted = true := by decide

theorem act_1949_132_gaps_not_mem :
    ∀ p ∈ ([("paragraf-20", .between [true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_132_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_132_sorted (by decide)

theorem act_1949_19_sorted : act_1949_19_anchorTree.isSorted = true := by decide

theorem act_1949_19_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_19_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_19_sorted (by decide)

theorem act_1949_22_sorted : act_1949_22_anchorTree.isSorted = true := by decide

theorem act_1949_22_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5", .between [false, false, false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_22_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_22_sorted (by decide)

theorem act_1949_46_sorted : act_1949_46_anchorTree.isSorted = true := by decide

theorem act_1949_46_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14a", .between [false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_46_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_46_sorted (by decide)

theorem act_1949_61_sorted : act_1949_61_anchorTree.isSorted = true := by decide

theorem act_1949_61_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false]), ("paragraf-16", .between [false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_61_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_61_sorted (by decide)

theorem act_1949_71_sorted : act_1949_71_anchorTree.isSorted = true := by decide

theorem act_1949_71_gaps_not_mem :
    ∀ p ∈ ([("paragraf-18", .between [false, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_71_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_71_sorted (by decide)

theorem act_1949_9_sorted : act_1949_9_anchorTree.isSorted = true := by decide

theorem act_1949_9_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_9_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_9_sorted (by decide)

theorem act_1949_133_sorted : act_1949_133_anchorTree.isSorted = true := by decide

theorem act_1949_133_gaps_not_mem :
    ∀ p ∈ ([("paragraf-210", .between [true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_133_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_133_sorted (by decide)

theorem act_1949_136_sorted : act_1949_136_anchorTree.isSorted = true := by decide

theorem act_1949_136_gaps_not_mem :
    ∀ p ∈ ([("paragraf-114", .between [true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_136_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_136_sorted (by decide)

theorem act_1949_144_sorted : act_1949_144_anchorTree.isSorted = true := by decide

theorem act_1949_144_gaps_not_mem :
    ∀ p ∈ ([("paragraf-39", .between [true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_144_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_144_sorted (by decide)

theorem act_1949_153_sorted : act_1949_153_anchorTree.isSorted = true := by decide

theorem act_1949_153_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [false, true]), ("paragraf-17", .between [false, true]), ("paragraf-19", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_153_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_153_sorted (by decide)

theorem act_1949_156_sorted : act_1949_156_anchorTree.isSorted = true := by decide

theorem act_1949_156_gaps_not_mem :
    ∀ p ∈ ([("paragraf-128", .between [false, false, true]), ("paragraf-233", .between [true, false, true]), ("paragraf-4", .between [true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_156_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_156_sorted (by decide)

theorem act_1949_162_sorted : act_1949_162_anchorTree.isSorted = true := by decide

theorem act_1949_162_gaps_not_mem :
    ∀ p ∈ ([("paragraf-33", .between [true, true, false, false, false, false]), ("paragraf-34", .between [true, true, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_162_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_162_sorted (by decide)

theorem act_1949_165_sorted : act_1949_165_anchorTree.isSorted = true := by decide

theorem act_1949_165_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_165_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_165_sorted (by decide)

theorem act_1949_170_sorted : act_1949_170_anchorTree.isSorted = true := by decide

theorem act_1949_170_gaps_not_mem :
    ∀ p ∈ ([("paragraf-116", .between [false, false, false, true]), ("paragraf-12", .between [false, false, false, true]), ("paragraf-151", .between [false, false, false, true]), ("paragraf-200", .between [false, true, false, true, false, false]), ("paragraf-278", .between [false, true, false, true, false, false]), ("paragraf-40", .between [true, false, false, true, false]), ("paragraf-46", .between [true, false, false, true, false]), ("paragraf-98", .between [true, true, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_170_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_170_sorted (by decide)

end SkLaw.VerifyGaps
