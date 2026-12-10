import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard031
import SkLaw.Acts.Shard032
import SkLaw.Acts.Shard033
import SkLaw.Acts.Shard034
import SkLaw.Acts.Shard035
import SkLaw.Acts.Shard036
import SkLaw.Acts.Shard038

/-!
# SkLaw.VerifyGaps.Gap014: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 25 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1970_150_sorted : act_1970_150_anchorTree.isSorted = true := by decide

theorem act_1970_150_gaps_not_mem :
    ∀ p ∈ ([("paragraf-7", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1970_150_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1970_150_sorted (by decide)

theorem act_1971_52_sorted : act_1971_52_anchorTree.isSorted = true := by decide

theorem act_1971_52_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9.odsek-2.pismeno-a", .between [true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1971_52_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1971_52_sorted (by decide)

theorem act_1971_6_sorted : act_1971_6_anchorTree.isSorted = true := by decide

theorem act_1971_6_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, false, false]), ("paragraf-11", .between [false, false, false, false, false]), ("paragraf-3", .between [false, false, false, false, false]), ("paragraf-4", .between [false, false, true, false]), ("paragraf-5", .between [false, false, true, false]), ("paragraf-6", .between [false, false, true, true, true, true]), ("paragraf-9", .between [false, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1971_6_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1971_6_sorted (by decide)

theorem act_1971_8_sorted : act_1971_8_anchorTree.isSorted = true := by decide

theorem act_1971_8_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9.odsek-3.pismeno-a", .between [true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1971_8_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1971_8_sorted (by decide)

theorem act_1971_105_sorted : act_1971_105_anchorTree.isSorted = true := by decide

theorem act_1971_105_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3", .between [true, false]), ("paragraf-5", .between [true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1971_105_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1971_105_sorted (by decide)

theorem act_1971_126_sorted : act_1971_126_anchorTree.isSorted = true := by decide

theorem act_1971_126_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, true, true, false]), ("paragraf-12.odsek-1", .between [false, false, true, true, false]), ("paragraf-14", .between [false, false, true, true, false]), ("paragraf-2.odsek-2", .between [false, true, false, false, false]), ("paragraf-23.odsek-1", .between [false, true, false, false]), ("paragraf-24.odsek-1", .between [false, true, false, false]), ("paragraf-8.odsek-2", .between [true, true, true, false, true]), ("paragraf-9", .between [true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1971_126_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1971_126_sorted (by decide)

theorem act_1972_56_sorted : act_1972_56_anchorTree.isSorted = true := by decide

theorem act_1972_56_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false, false]), ("paragraf-2", .between [false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1972_56_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1972_56_sorted (by decide)

theorem act_1973_52_sorted : act_1973_52_anchorTree.isSorted = true := by decide

theorem act_1973_52_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false, true, true, false]), ("paragraf-18.odsek-1", .between [false, false, true, true, false]), ("paragraf-18.odsek-3", .between [false, false, true, true, false]), ("paragraf-18.odsek-4", .between [false, false, true, true, false]), ("paragraf-22.odsek-2", .between [false, true, false, false]), ("paragraf-5.odsek-2.pismeno-a", .between [false, true, true, true]), ("paragraf-5.odsek-5", .between [false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1973_52_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1973_52_sorted (by decide)

theorem act_1974_10_sorted : act_1974_10_anchorTree.isSorted = true := by decide

theorem act_1974_10_gaps_not_mem :
    ∀ p ∈ ([("paragraf-37.odsek-1", .between [false, false, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1974_10_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1974_10_sorted (by decide)

theorem act_1974_74_sorted : act_1974_74_anchorTree.isSorted = true := by decide

theorem act_1974_74_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.odsek-2.pismeno-a", .between [false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1974_74_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1974_74_sorted (by decide)

theorem act_1974_92_sorted : act_1974_92_anchorTree.isSorted = true := by decide

theorem act_1974_92_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-1.pismeno-c", .between [false, true, false, true, true]), ("paragraf-4.odsek-5", .between [true, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1974_92_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1974_92_sorted (by decide)

theorem act_1974_101_sorted : act_1974_101_anchorTree.isSorted = true := by decide

theorem act_1974_101_gaps_not_mem :
    ∀ p ∈ ([("paragraf-23.odsek-1", .between [false, true, false, true, false, false]), ("paragraf-25", .between [false, true, false, true, false, false]), ("paragraf-3.odsek-5", .between [false, true, false, true, true, true]), ("paragraf-31.odsek-1.pismeno-b", .between [false, true, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1974_101_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1974_101_sorted (by decide)

theorem act_1974_102_sorted : act_1974_102_anchorTree.isSorted = true := by decide

theorem act_1974_102_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, true, true]), ("paragraf-31", .between [false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1974_102_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1974_102_sorted (by decide)

theorem act_1974_107_sorted : act_1974_107_anchorTree.isSorted = true := by decide

theorem act_1974_107_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9.odsek-2.pismeno-a", .between [true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1974_107_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1974_107_sorted (by decide)

theorem act_1974_117_sorted : act_1974_117_anchorTree.isSorted = true := by decide

theorem act_1974_117_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-1", .between [false, false, false, true, false, false, true]), ("paragraf-15.odsek-1", .between [false, false, true, false, false, true, true, true]), ("paragraf-31.odsek-1.pismeno-a", .between [false, false, true, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1974_117_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1974_117_sorted (by decide)

theorem act_1974_118_sorted : act_1974_118_anchorTree.isSorted = true := by decide

theorem act_1974_118_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13.odsek-2", .between [false, false, false, true, true]), ("paragraf-23.odsek-1", .between [false, false, true, true, false]), ("paragraf-23.odsek-3", .between [false, false, true, true, false]), ("paragraf-31.odsek-1.pismeno-g", .between [false, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1974_118_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1974_118_sorted (by decide)

theorem act_1974_129_sorted : act_1974_129_anchorTree.isSorted = true := by decide

theorem act_1974_129_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-2", .between [false, false, false, false]), ("paragraf-10.odsek-3", .between [false, false, false, false]), ("paragraf-2.odsek-2", .between [false, false, false, false]), ("paragraf-9.odsek-2", .between [true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1974_129_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1974_129_sorted (by decide)

theorem act_1974_130_sorted : act_1974_130_anchorTree.isSorted = true := by decide

theorem act_1974_130_gaps_not_mem :
    ∀ p ∈ ([("paragraf-30.odsek-3", .between [true, false, false, false, true, true, true, true]), ("paragraf-41.odsek-1.pismeno-c", .between [true, false, true, false, true, true, true, true]), ("paragraf-5.odsek-3", .between [true, false, true]), ("paragraf-8.odsek-1.pismeno-a", .between [true, true, false, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1974_130_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1974_130_sorted (by decide)

theorem act_1975_26_sorted : act_1975_26_anchorTree.isSorted = true := by decide

theorem act_1975_26_gaps_not_mem :
    ∀ p ∈ ([("paragraf-30.odsek-3", .between [false, true, false, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1975_26_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1975_26_sorted (by decide)

theorem act_1975_28_sorted : act_1975_28_anchorTree.isSorted = true := by decide

theorem act_1975_28_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13", .between [false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1975_28_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1975_28_sorted (by decide)

theorem act_1975_49_sorted : act_1975_49_anchorTree.isSorted = true := by decide

theorem act_1975_49_gaps_not_mem :
    ∀ p ∈ ([("paragraf-24.odsek-3", .between [false, false, false, true, true, false]), ("paragraf-26.odsek-2", .between [false, false, false, true, true, false]), ("paragraf-27.odsek-2", .between [false, false, false, true, true, false]), ("paragraf-27.odsek-3", .between [false, false, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1975_49_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1975_49_sorted (by decide)

theorem act_1976_118_sorted : act_1976_118_anchorTree.isSorted = true := by decide

theorem act_1976_118_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-2.pismeno-a", .between [true, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1976_118_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1976_118_sorted (by decide)

theorem act_1976_126_sorted : act_1976_126_anchorTree.isSorted = true := by decide

theorem act_1976_126_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-2", .between [false, false, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1976_126_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1976_126_sorted (by decide)

theorem act_1976_67_sorted : act_1976_67_anchorTree.isSorted = true := by decide

theorem act_1976_67_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-2", .between [true, false, true, true]), ("paragraf-3.odsek-2.pismeno-a", .between [true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1976_67_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1976_67_sorted (by decide)

theorem act_1976_77_sorted : act_1976_77_anchorTree.isSorted = true := by decide

theorem act_1976_77_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13a", .between [false, false, true, false, false, true, true]), ("paragraf-14", .between [false, false, true, false, false, true, true]), ("paragraf-19", .between [false, false, true, false, false, true, true]), ("paragraf-21", .between [false, false, true, true, false, false]), ("paragraf-22", .between [false, false, true, true, false, false]), ("paragraf-23", .between [false, false, true, true, false, false]), ("paragraf-26", .between [false, false, true, true, false, false]), ("paragraf-27", .between [false, false, true, true, false, false]), ("paragraf-7a", .between [true, true, true, false]), ("paragraf-7a.odsek-1", .between [true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1976_77_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1976_77_sorted (by decide)

end SkLaw.VerifyGaps
