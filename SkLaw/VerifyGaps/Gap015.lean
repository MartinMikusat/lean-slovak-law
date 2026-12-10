import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard038
import SkLaw.Acts.Shard039
import SkLaw.Acts.Shard040
import SkLaw.Acts.Shard041
import SkLaw.Acts.Shard042

/-!
# SkLaw.VerifyGaps.Gap015: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 25 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1977_6_sorted : act_1977_6_anchorTree.isSorted = true := by decide

theorem act_1977_6_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16.odsek-2", .between [false, true, false, true, false, true]), ("paragraf-25.odsek-4", .between [true, false, false, true, true, false, true, true]), ("paragraf-42.odsek-2", .between [true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1977_6_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1977_6_sorted (by decide)

theorem act_1977_65_sorted : act_1977_65_anchorTree.isSorted = true := by decide

theorem act_1977_65_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false, false, false, true, false, true, true, true]), ("paragraf-12.odsek-2", .between [false, false, false, false, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1977_65_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1977_65_sorted (by decide)

theorem act_1977_71_sorted : act_1977_71_anchorTree.isSorted = true := by decide

theorem act_1977_71_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-2", .between [true, true, true, true, false, true]), ("paragraf-3.odsek-2.pismeno-a", .between [true, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1977_71_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1977_71_sorted (by decide)

theorem act_1977_89_sorted : act_1977_89_anchorTree.isSorted = true := by decide

theorem act_1977_89_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.odsek-4", .between [false, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1977_89_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1977_89_sorted (by decide)

theorem act_1977_96_sorted : act_1977_96_anchorTree.isSorted = true := by decide

theorem act_1977_96_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17.odsek-2", .between [false, false, true, false, false, false, false, false]), ("paragraf-21.odsek-1.pismeno-a", .between [false])] : List (String × GapWitness)),
      p.1 ∉ act_1977_96_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1977_96_sorted (by decide)

theorem act_1977_97_sorted : act_1977_97_anchorTree.isSorted = true := by decide

theorem act_1977_97_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1977_97_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1977_97_sorted (by decide)

theorem act_1977_98_sorted : act_1977_98_anchorTree.isSorted = true := by decide

theorem act_1977_98_gaps_not_mem :
    ∀ p ∈ ([("paragraf-24", .between [false, true, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1977_98_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1977_98_sorted (by decide)

theorem act_1978_28_sorted : act_1978_28_anchorTree.isSorted = true := by decide

theorem act_1978_28_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-2", .between [true, true, true, true, false]), ("paragraf-3.odsek-2.pismeno-a", .between [true, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1978_28_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1978_28_sorted (by decide)

theorem act_1978_116_sorted : act_1978_116_anchorTree.isSorted = true := by decide

theorem act_1978_116_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-2", .between [true, true, true, false]), ("paragraf-3.odsek-2.pismeno-a", .between [true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1978_116_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1978_116_sorted (by decide)

theorem act_1978_144_sorted : act_1978_144_anchorTree.isSorted = true := by decide

theorem act_1978_144_gaps_not_mem :
    ∀ p ∈ ([("paragraf-8.odsek-1.pismeno-c", .between [true, true, false, true, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1978_144_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1978_144_sorted (by decide)

theorem act_1978_55_sorted : act_1978_55_anchorTree.isSorted = true := by decide

theorem act_1978_55_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1978_55_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1978_55_sorted (by decide)

theorem act_1978_56_sorted : act_1978_56_anchorTree.isSorted = true := by decide

theorem act_1978_56_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1978_56_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1978_56_sorted (by decide)

theorem act_1978_75_sorted : act_1978_75_anchorTree.isSorted = true := by decide

theorem act_1978_75_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-2", .between [false, false, false, false, false, true, true, true]), ("paragraf-38", .between [true, false, true, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1978_75_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1978_75_sorted (by decide)

theorem act_1979_18_sorted : act_1979_18_anchorTree.isSorted = true := by decide

theorem act_1979_18_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-2.pismeno-b", .between [true, false, false, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1979_18_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1979_18_sorted (by decide)

theorem act_1979_102_sorted : act_1979_102_anchorTree.isSorted = true := by decide

theorem act_1979_102_gaps_not_mem :
    ∀ p ∈ ([("paragraf-21.odsek-4", .between [false, false, true, false, false]), ("paragraf-5.odsek-4", .between [false, true, true, true]), ("paragraf-9.odsek-4", .between [true, false, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1979_102_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1979_102_sorted (by decide)

theorem act_1979_105_sorted : act_1979_105_anchorTree.isSorted = true := by decide

theorem act_1979_105_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-2.pismeno-a", .between [true, true, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1979_105_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1979_105_sorted (by decide)

theorem act_1979_109_sorted : act_1979_109_anchorTree.isSorted = true := by decide

theorem act_1979_109_gaps_not_mem :
    ∀ p ∈ ([("paragraf-50", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1979_109_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1979_109_sorted (by decide)

theorem act_1979_19_sorted : act_1979_19_anchorTree.isSorted = true := by decide

theorem act_1979_19_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-2.pismeno-b", .between [true, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1979_19_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1979_19_sorted (by decide)

theorem act_1979_20_sorted : act_1979_20_anchorTree.isSorted = true := by decide

theorem act_1979_20_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1979_20_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1979_20_sorted (by decide)

theorem act_1979_21_sorted : act_1979_21_anchorTree.isSorted = true := by decide

theorem act_1979_21_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-2.pismeno-b", .between [false, true, false, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1979_21_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1979_21_sorted (by decide)

theorem act_1979_60_sorted : act_1979_60_anchorTree.isSorted = true := by decide

theorem act_1979_60_gaps_not_mem :
    ∀ p ∈ ([("paragraf-20", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1979_60_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1979_60_sorted (by decide)

theorem act_1979_87_sorted : act_1979_87_anchorTree.isSorted = true := by decide

theorem act_1979_87_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14.odsek-2.pismeno-a", .between [false, false, true, false, true, true, false]), ("paragraf-14.odsek-3", .between [false, false, true, false, true, true, false]), ("paragraf-2.odsek-4", .between [false, true, true, false, false, false, true]), ("paragraf-4.odsek-3", .between [true, false, false, false, true, false, false]), ("paragraf-45.odsek-2", .between [true, false, false, false, true, false]), ("paragraf-6.odsek-2", .between [true, false, false, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1979_87_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1979_87_sorted (by decide)

theorem act_1979_91_sorted : act_1979_91_anchorTree.isSorted = true := by decide

theorem act_1979_91_gaps_not_mem :
    ∀ p ∈ ([("paragraf-45.odsek-2", .between [true, false, true, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1979_91_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1979_91_sorted (by decide)

theorem act_1979_93_sorted : act_1979_93_anchorTree.isSorted = true := by decide

theorem act_1979_93_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5.odsek-2", .between [false, true, false, false, false, true, true, false]), ("paragraf-7.odsek-3", .between [false, true, false, true, false, true, true, true]), ("paragraf-7.odsek-7", .between [false, true, false, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1979_93_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1979_93_sorted (by decide)

theorem act_1979_124_sorted : act_1979_124_anchorTree.isSorted = true := by decide

theorem act_1979_124_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-2", .between [false, false, true, true, true]), ("paragraf-11", .between [false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1979_124_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1979_124_sorted (by decide)

end SkLaw.VerifyGaps
