import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard007
import SkLaw.Acts.Shard008

/-!
# SkLaw.VerifyGaps.Gap005: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 25 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1947_51_sorted : act_1947_51_anchorTree.isSorted = true := by decide

theorem act_1947_51_gaps_not_mem :
    ∀ p ∈ ([("paragraf-22", .between [false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_51_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_51_sorted (by decide)

theorem act_1947_62_sorted : act_1947_62_anchorTree.isSorted = true := by decide

theorem act_1947_62_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, true, true]), ("paragraf-146", .between [false, true, true]), ("paragraf-210", .between [true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_62_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_62_sorted (by decide)

theorem act_1947_65_sorted : act_1947_65_anchorTree.isSorted = true := by decide

theorem act_1947_65_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false]), ("paragraf-12", .between [false, false, false, false, false]), ("paragraf-13", .between [false, false, false, false, false]), ("paragraf-2", .between [false, false, false, false, false]), ("paragraf-202", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_65_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_65_sorted (by decide)

theorem act_1947_68_sorted : act_1947_68_anchorTree.isSorted = true := by decide

theorem act_1947_68_gaps_not_mem :
    ∀ p ∈ ([("paragraf-19", .between [false, true, true, false, true, true, true]), ("paragraf-27", .between [false, true, true, true, true, false]), ("paragraf-28", .between [false, true, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_68_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_68_sorted (by decide)

theorem act_1947_70_sorted : act_1947_70_anchorTree.isSorted = true := by decide

theorem act_1947_70_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17", .between [false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_70_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_70_sorted (by decide)

theorem act_1947_77_sorted : act_1947_77_anchorTree.isSorted = true := by decide

theorem act_1947_77_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17", .between [true, true, false]), ("paragraf-37", .between [true, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_77_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_77_sorted (by decide)

theorem act_1947_79_sorted : act_1947_79_anchorTree.isSorted = true := by decide

theorem act_1947_79_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_79_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_79_sorted (by decide)

theorem act_1947_80_sorted : act_1947_80_anchorTree.isSorted = true := by decide

theorem act_1947_80_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_80_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_80_sorted (by decide)

theorem act_1947_82_sorted : act_1947_82_anchorTree.isSorted = true := by decide

theorem act_1947_82_gaps_not_mem :
    ∀ p ∈ ([("paragraf-210", .between [true, false, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_82_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_82_sorted (by decide)

theorem act_1947_84_sorted : act_1947_84_anchorTree.isSorted = true := by decide

theorem act_1947_84_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [false, false, true, false]), ("paragraf-24", .between [false, true]), ("paragraf-25", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_84_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_84_sorted (by decide)

theorem act_1947_90_sorted : act_1947_90_anchorTree.isSorted = true := by decide

theorem act_1947_90_gaps_not_mem :
    ∀ p ∈ ([("paragraf-80", .between [true, true, true, false, true, false, false, true]), ("paragraf-87", .between [true, true, true, false, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_90_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_90_sorted (by decide)

theorem act_1947_94_sorted : act_1947_94_anchorTree.isSorted = true := by decide

theorem act_1947_94_gaps_not_mem :
    ∀ p ∈ ([("paragraf-57", .between [true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_94_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_94_sorted (by decide)

theorem act_1947_97_sorted : act_1947_97_anchorTree.isSorted = true := by decide

theorem act_1947_97_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_97_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_97_sorted (by decide)

theorem act_1947_123_sorted : act_1947_123_anchorTree.isSorted = true := by decide

theorem act_1947_123_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5", .between [false, false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_123_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_123_sorted (by decide)

theorem act_1947_126_sorted : act_1947_126_anchorTree.isSorted = true := by decide

theorem act_1947_126_gaps_not_mem :
    ∀ p ∈ ([("paragraf-223", .between [false, true, true, true, false]), ("paragraf-237", .between [false, true, true, true, false]), ("paragraf-382", .between [true, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_126_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_126_sorted (by decide)

theorem act_1947_128_sorted : act_1947_128_anchorTree.isSorted = true := by decide

theorem act_1947_128_gaps_not_mem :
    ∀ p ∈ ([("paragraf-23", .between [false, true, true, false, true, false, true]), ("paragraf-23a", .between [false, true, true, false, true, false, true]), ("paragraf-37", .between [false, true, true, true, false, false]), ("paragraf-38", .between [false, true, true, true, false, false]), ("paragraf-52", .between [true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_128_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_128_sorted (by decide)

theorem act_1947_129_sorted : act_1947_129_anchorTree.isSorted = true := by decide

theorem act_1947_129_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_129_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_129_sorted (by decide)

theorem act_1947_131_sorted : act_1947_131_anchorTree.isSorted = true := by decide

theorem act_1947_131_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [true, true, false]), ("paragraf-6", .between [true, true, true, false, false]), ("paragraf-8", .between [true, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_131_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_131_sorted (by decide)

theorem act_1947_132_sorted : act_1947_132_anchorTree.isSorted = true := by decide

theorem act_1947_132_gaps_not_mem :
    ∀ p ∈ ([("paragraf-62", .between [true, true, false, true, true]), ("paragraf-9", .between [true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_132_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_132_sorted (by decide)

theorem act_1947_135_sorted : act_1947_135_anchorTree.isSorted = true := by decide

theorem act_1947_135_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false]), ("paragraf-2", .between [false, false, false, false, false]), ("paragraf-4", .between [false, false, false, false, false]), ("paragraf-5", .between [false, false, false, false, false]), ("paragraf-9", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_135_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_135_sorted (by decide)

theorem act_1947_140_sorted : act_1947_140_anchorTree.isSorted = true := by decide

theorem act_1947_140_gaps_not_mem :
    ∀ p ∈ ([("paragraf-77", .between [true, true, false, true, true, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_140_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_140_sorted (by decide)

theorem act_1947_142_sorted : act_1947_142_anchorTree.isSorted = true := by decide

theorem act_1947_142_gaps_not_mem :
    ∀ p ∈ ([("paragraf-22", .between [false, true, true, false, true, true, true]), ("paragraf-24", .between [false, true, true, false, true, true, true]), ("paragraf-26", .between [false, true, true, false, true, true, true]), ("paragraf-39", .between [true, false, false, false, false, false, true]), ("paragraf-40", .between [true, false, false, false, true, false, true]), ("paragraf-41", .between [true, false, false, false, true, false, true]), ("paragraf-50a", .between [true, false, false, false, true, true, true, false]), ("paragraf-52", .between [true, false, false, false, true, true, true, false]), ("paragraf-56", .between [true, false, false, false, true, true, true, false]), ("paragraf-59", .between [true, false, false, false, true, true, true, false]), ("paragraf-77", .between [true, false, true, true, false, true, true, true]), ("paragraf-79", .between [true, false, true, true, false, true, true, true]), ("paragraf-82", .between [true, true, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_142_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_142_sorted (by decide)

theorem act_1947_144_sorted : act_1947_144_anchorTree.isSorted = true := by decide

theorem act_1947_144_gaps_not_mem :
    ∀ p ∈ ([("paragraf-105", .between [false, false, false]), ("paragraf-12", .between [false, false, false]), ("paragraf-13", .between [false, false, false]), ("paragraf-148", .between [false, false, false]), ("paragraf-15", .between [false, false, false]), ("paragraf-17", .between [false, false, false]), ("paragraf-193", .between [false, false, false]), ("paragraf-196", .between [false, false, false]), ("paragraf-36", .between [true, false, true, true, false]), ("paragraf-38", .between [true, false, true, true, false]), ("paragraf-40", .between [true, true, false, false, true, false, true]), ("paragraf-41", .between [true, true, false, false, true, false, true]), ("paragraf-44", .between [true, true, false, false, true, false, true]), ("paragraf-46", .between [true, true, false, false, true, false, true]), ("paragraf-53", .between [true, true, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_144_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_144_sorted (by decide)

theorem act_1947_146_sorted : act_1947_146_anchorTree.isSorted = true := by decide

theorem act_1947_146_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [false, true, false, false, true]), ("paragraf-19", .between [false, true, false, false, true]), ("paragraf-223", .between [false, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_146_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_146_sorted (by decide)

theorem act_1947_149_sorted : act_1947_149_anchorTree.isSorted = true := by decide

theorem act_1947_149_gaps_not_mem :
    ∀ p ∈ ([("paragraf-139", .between [false, false, false, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_149_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_149_sorted (by decide)

end SkLaw.VerifyGaps
