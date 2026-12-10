import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard009
import SkLaw.Acts.Shard010

/-!
# SkLaw.VerifyGaps.Gap007: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 25 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1948_3_sorted : act_1948_3_anchorTree.isSorted = true := by decide

theorem act_1948_3_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_3_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_3_sorted (by decide)

theorem act_1948_52_sorted : act_1948_52_anchorTree.isSorted = true := by decide

theorem act_1948_52_gaps_not_mem :
    ∀ p ∈ ([("paragraf-116", .between [false, false, true, true]), ("paragraf-21", .between [false, true, false, true]), ("paragraf-27", .between [false, true, false, true]), ("paragraf-54", .between [true, false, true, false, false]), ("paragraf-9", .between [true, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_52_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_52_sorted (by decide)

theorem act_1948_7_sorted : act_1948_7_anchorTree.isSorted = true := by decide

theorem act_1948_7_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5", .between [false, false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_7_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_7_sorted (by decide)

theorem act_1948_103_sorted : act_1948_103_anchorTree.isSorted = true := by decide

theorem act_1948_103_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_103_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_103_sorted (by decide)

theorem act_1948_104_sorted : act_1948_104_anchorTree.isSorted = true := by decide

theorem act_1948_104_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_104_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_104_sorted (by decide)

theorem act_1948_105_sorted : act_1948_105_anchorTree.isSorted = true := by decide

theorem act_1948_105_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_105_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_105_sorted (by decide)

theorem act_1948_111_sorted : act_1948_111_anchorTree.isSorted = true := by decide

theorem act_1948_111_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_111_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_111_sorted (by decide)

theorem act_1948_114_sorted : act_1948_114_anchorTree.isSorted = true := by decide

theorem act_1948_114_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, true, true, true]), ("paragraf-11", .between [false, false, false, true, true, true]), ("paragraf-12", .between [false, false, false, true, true, true]), ("paragraf-13", .between [false, false, false, true, true, true]), ("paragraf-14", .between [false, false, false, true, true, true]), ("paragraf-145", .between [false, false, false, true, true, true]), ("paragraf-15", .between [false, false, false, true, true, true]), ("paragraf-16", .between [false, false, false, true, true, true]), ("paragraf-17", .between [false, false, false, true, true, true]), ("paragraf-18", .between [false, false, false, true, true, true]), ("paragraf-19", .between [false, false, false, true, true, true]), ("paragraf-20", .between [false, false, true, false, false, false]), ("paragraf-21", .between [false, false, true, false, false, false]), ("paragraf-22", .between [false, false, true, false, false, false]), ("paragraf-223", .between [false, false, true, false, false, false]), ("paragraf-242", .between [false, false, true, false, true, false, true, false, true]), ("paragraf-33", .between [false, true, false, false, false, false, true, false, true]), ("paragraf-34", .between [false, true, false, false, false, false, true, false, true]), ("paragraf-35", .between [false, true, false, false, false, false, true, false, true]), ("paragraf-36", .between [false, true, false, false, false, false, true, false, true]), ("paragraf-37", .between [false, true, false, false, false, false, true, false, true]), ("paragraf-38", .between [false, true, false, false, false, false, true, false, true]), ("paragraf-4", .between [false, true, false, false, false, false, true, false, true]), ("paragraf-40", .between [false, true, false, false, false, false, true, false, true]), ("paragraf-41", .between [false, true, false, false, false, false, true, false, true]), ("paragraf-42", .between [false, true, false, false, false, false, true, false, true]), ("paragraf-43", .between [false, true, false, false, false, false, true, false, true]), ("paragraf-5a", .between [false, true, false, false, false, true]), ("paragraf-9", .between [false, true, false, true, false, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_114_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_114_sorted (by decide)

theorem act_1948_115_sorted : act_1948_115_anchorTree.isSorted = true := by decide

theorem act_1948_115_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, true, false, true, true, false, true]), ("paragraf-11", .between [false, false, true, false, true, true, false, true]), ("paragraf-12", .between [false, false, true, false, true, true, false, true]), ("paragraf-13", .between [false, false, true, false, true, true, false, true]), ("paragraf-14", .between [false, false, true, false, true, true, false, true]), ("paragraf-145", .between [false, false, true, false, true, true, false, true]), ("paragraf-15", .between [false, false, true, false, true, true, false, true]), ("paragraf-16", .between [false, false, true, false, true, true, false, true]), ("paragraf-17", .between [false, false, true, false, true, true, false, true]), ("paragraf-18", .between [false, false, true, false, true, true, false, true]), ("paragraf-19", .between [false, false, true, false, true, true, false, true]), ("paragraf-20", .between [false, false, true, true, false, false, false]), ("paragraf-21", .between [false, false, true, true, false, false, false]), ("paragraf-223", .between [false, false, true, true, false, false, true, true]), ("paragraf-24", .between [false, false, true, true, false, true]), ("paragraf-242", .between [false, false, true, true, false, true]), ("paragraf-25", .between [false, false, true, true, false, true]), ("paragraf-3", .between [false, false, true, true, false, true]), ("paragraf-5a", .between [false, false, true, true, true, false, true, false]), ("paragraf-7", .between [false, false, true, true, true, true, false]), ("paragraf-8", .between [false, false, true, true, true, true, false]), ("paragraf-9", .between [false, false, true, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_115_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_115_sorted (by decide)

theorem act_1948_118_sorted : act_1948_118_anchorTree.isSorted = true := by decide

theorem act_1948_118_gaps_not_mem :
    ∀ p ∈ ([("paragraf-223", .between [false, true, true, false, true, false, true]), ("paragraf-38a", .between [true, false, false, true, false, true]), ("paragraf-54", .between [true, false, true, false, false, false]), ("paragraf-6.odsek-1", .between [true, false, true, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_118_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_118_sorted (by decide)

theorem act_1948_119_sorted : act_1948_119_anchorTree.isSorted = true := by decide

theorem act_1948_119_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, false, false, false]), ("paragraf-145", .between [false, true, true, false, false, true]), ("paragraf-18", .between [false, true, true, true]), ("paragraf-2", .between [false, true, true, true]), ("paragraf-2.odsek-1", .between [false, true, true, true]), ("paragraf-2.odsek-2", .between [false, true, true, true]), ("paragraf-20", .between [false, true, true, true]), ("paragraf-242", .between [true, false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_119_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_119_sorted (by decide)

theorem act_1948_120_sorted : act_1948_120_anchorTree.isSorted = true := by decide

theorem act_1948_120_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false, true, true, false, true]), ("paragraf-223", .between [true, false, true, true, true, true]), ("paragraf-3", .between [true, false, true, true, true, true]), ("paragraf-6.odsek-1", .between [true, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_120_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_120_sorted (by decide)

theorem act_1948_121_sorted : act_1948_121_anchorTree.isSorted = true := by decide

theorem act_1948_121_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1.odsek-2", .between [false, false, false, false, false, true]), ("paragraf-223", .between [false, true, false, false, false, true, false]), ("paragraf-37", .between [false, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_121_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_121_sorted (by decide)

theorem act_1948_122_sorted : act_1948_122_anchorTree.isSorted = true := by decide

theorem act_1948_122_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13", .between [false, true, true, false]), ("paragraf-17", .between []), ("paragraf-7.odsek-1", .between [true, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_122_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_122_sorted (by decide)

theorem act_1948_123_sorted : act_1948_123_anchorTree.isSorted = true := by decide

theorem act_1948_123_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3", .between [false, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_123_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_123_sorted (by decide)

theorem act_1948_124_sorted : act_1948_124_anchorTree.isSorted = true := by decide

theorem act_1948_124_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12.odsek-7", .between [false, false, false, true, false, true]), ("paragraf-15", .between [false, false, false, true, false, true]), ("paragraf-16", .between [false, false, false, true, false, true]), ("paragraf-223", .between [false, true, true, true, true, true]), ("paragraf-6", .between [true, true, false, true, false]), ("paragraf-8", .between [true, true, false, true, true, true]), ("paragraf-9.odsek-1", .between [true, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_124_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_124_sorted (by decide)

theorem act_1948_133_sorted : act_1948_133_anchorTree.isSorted = true := by decide

theorem act_1948_133_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, true, false, true]), ("paragraf-11", .between [false, false, false, true, false, true]), ("paragraf-13", .between [false, false, false, true, false, true]), ("paragraf-17", .between [false, false, false, true, false, true]), ("paragraf-19", .between [false, false, false, true, false, true]), ("paragraf-20", .between [false, true, false, false, true, true, true]), ("paragraf-21", .between [false, true, false, false, true, true, true]), ("paragraf-22", .between [false, true, false, false, true, true, true]), ("paragraf-24", .between [false, true, false, false, true, true, true]), ("paragraf-32", .between [false, true, true, false, true, true]), ("paragraf-37", .between [false, true, true, false, true, true]), ("paragraf-6", .between [true, false, false, true, true, true, true]), ("paragraf-8", .between [true, false, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_133_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_133_sorted (by decide)

theorem act_1948_141_sorted : act_1948_141_anchorTree.isSorted = true := by decide

theorem act_1948_141_gaps_not_mem :
    ∀ p ∈ ([("paragraf-7", .between [true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_141_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_141_sorted (by decide)

theorem act_1948_147_sorted : act_1948_147_anchorTree.isSorted = true := by decide

theorem act_1948_147_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false]), ("paragraf-16", .between [false, false, false, false, false]), ("paragraf-19", .between [false, false, false, false, false]), ("paragraf-2", .between [false, false, false, false, false]), ("paragraf-20", .between [false, false, false, false, false]), ("paragraf-36", .between [false, false, false, false, false]), ("paragraf-4", .between [false, false, false, false, false]), ("paragraf-41", .between [false, false, false, false, false]), ("paragraf-66", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_147_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_147_sorted (by decide)

theorem act_1948_154_sorted : act_1948_154_anchorTree.isSorted = true := by decide

theorem act_1948_154_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_154_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_154_sorted (by decide)

theorem act_1948_157_sorted : act_1948_157_anchorTree.isSorted = true := by decide

theorem act_1948_157_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_157_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_157_sorted (by decide)

theorem act_1948_158_sorted : act_1948_158_anchorTree.isSorted = true := by decide

theorem act_1948_158_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_158_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_158_sorted (by decide)

theorem act_1948_159_sorted : act_1948_159_anchorTree.isSorted = true := by decide

theorem act_1948_159_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_159_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_159_sorted (by decide)

theorem act_1948_59_not_mem_0 : "paragraf-1" ∉ act_1948_59_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_1948_85_sorted : act_1948_85_anchorTree.isSorted = true := by decide

theorem act_1948_85_gaps_not_mem :
    ∀ p ∈ ([("paragraf-139", .between [false, true, true, true]), ("paragraf-25", .between [true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_85_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_85_sorted (by decide)

end SkLaw.VerifyGaps
