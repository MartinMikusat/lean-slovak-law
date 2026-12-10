import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard052
import SkLaw.Acts.Shard053
import SkLaw.Acts.Shard054
import SkLaw.Acts.Shard055

/-!
# SkLaw.VerifyGaps.Gap018: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 25 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1988_89_sorted : act_1988_89_anchorTree.isSorted = true := by decide

theorem act_1988_89_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5", .between [false, false, true, false, true, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1988_89_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1988_89_sorted (by decide)

theorem act_1988_194_sorted : act_1988_194_anchorTree.isSorted = true := by decide

theorem act_1988_194_gaps_not_mem :
    ∀ p ∈ ([("paragraf-45.odsek-1.pismeno-c", .between [false, true, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1988_194_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1988_194_sorted (by decide)

theorem act_1988_220_sorted : act_1988_220_anchorTree.isSorted = true := by decide

theorem act_1988_220_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-2", .between [false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1988_220_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1988_220_sorted (by decide)

theorem act_1988_225_sorted : act_1988_225_anchorTree.isSorted = true := by decide

theorem act_1988_225_gaps_not_mem :
    ∀ p ∈ ([("paragraf-31", .between [false, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1988_225_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1988_225_sorted (by decide)

theorem act_1988_244_sorted : act_1988_244_anchorTree.isSorted = true := by decide

theorem act_1988_244_gaps_not_mem :
    ∀ p ∈ ([("paragraf-187", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1988_244_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1988_244_sorted (by decide)

theorem act_1989_14_sorted : act_1989_14_anchorTree.isSorted = true := by decide

theorem act_1989_14_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-2", .between [false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1989_14_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1989_14_sorted (by decide)

theorem act_1989_21_not_mem_0 : "paragraf-1214" ∉ act_1989_21_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_1989_8_sorted : act_1989_8_anchorTree.isSorted = true := by decide

theorem act_1989_8_gaps_not_mem :
    ∀ p ∈ ([("paragraf-78", .between [true])] : List (String × GapWitness)),
      p.1 ∉ act_1989_8_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1989_8_sorted (by decide)

theorem act_1989_54_sorted : act_1989_54_anchorTree.isSorted = true := by decide

theorem act_1989_54_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5", .between [false, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1989_54_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1989_54_sorted (by decide)

theorem act_1989_55_sorted : act_1989_55_anchorTree.isSorted = true := by decide

theorem act_1989_55_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4", .between [true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1989_55_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1989_55_sorted (by decide)

theorem act_1989_59_sorted : act_1989_59_anchorTree.isSorted = true := by decide

theorem act_1989_59_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14", .between [false, false, false, true, true, true, true]), ("paragraf-23", .between [false, false, true, true, false, true, true]), ("paragraf-30", .between [false, true, false, false, true]), ("paragraf-45", .between [false, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1989_59_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1989_59_sorted (by decide)

theorem act_1989_102_sorted : act_1989_102_anchorTree.isSorted = true := by decide

theorem act_1989_102_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14", .between [false, false, false, true, true, true]), ("paragraf-45", .between [false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1989_102_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1989_102_sorted (by decide)

theorem act_1989_111_sorted : act_1989_111_anchorTree.isSorted = true := by decide

theorem act_1989_111_gaps_not_mem :
    ∀ p ∈ ([("paragraf-123", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1989_111_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1989_111_sorted (by decide)

theorem act_1989_173_sorted : act_1989_173_anchorTree.isSorted = true := by decide

theorem act_1989_173_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false]), ("paragraf-12", .between [false, false, false, false, false]), ("paragraf-16", .between [false, false, false, false, false]), ("paragraf-18", .between [false, false, false, false, false]), ("paragraf-6", .between [false, true, false, false, false]), ("paragraf-8", .between [false, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1989_173_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1989_173_sorted (by decide)

theorem act_1989_198_sorted : act_1989_198_anchorTree.isSorted = true := by decide

theorem act_1989_198_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [false, false, false, false, false]), ("paragraf-29", .between [false, false, false, false, false]), ("paragraf-3", .between [false, false, false, false, false]), ("paragraf-30", .between [false, false, false, false, false]), ("paragraf-38", .between [false, false, false, false, false]), ("paragraf-5", .between [false, false, false, false, false]), ("paragraf-8", .between [false, false, false, false, false]), ("paragraf-9", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1989_198_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1989_198_sorted (by decide)

theorem act_1989_203_sorted : act_1989_203_anchorTree.isSorted = true := by decide

theorem act_1989_203_gaps_not_mem :
    ∀ p ∈ ([("paragraf-113", .between [false, false, false, true, true, false]), ("paragraf-123", .between [false, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1989_203_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1989_203_sorted (by decide)

theorem act_1990_9_sorted : act_1990_9_anchorTree.isSorted = true := by decide

theorem act_1990_9_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_9_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_9_sorted (by decide)

theorem act_1990_105_sorted : act_1990_105_anchorTree.isSorted = true := by decide

theorem act_1990_105_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11.odsek-4", .between [false, false, false, false, false, false]), ("paragraf-11.odsek-6", .between [false, false, false, false, false, false]), ("paragraf-12", .between [false, false, false, false, false, false]), ("paragraf-13", .between [false, true, false, true, false]), ("paragraf-2", .between [false, true, false, true, false]), ("paragraf-22.odsek-1", .between [false, true, false, true, false]), ("paragraf-29", .between [false, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_105_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_105_sorted (by decide)

theorem act_1990_111_sorted : act_1990_111_anchorTree.isSorted = true := by decide

theorem act_1990_111_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15.odsek-1.pismeno-a", .between [false, false, false, true, true, true, false, false, true]), ("paragraf-15.odsek-1.pismeno-b", .between [false, false, false, true, true, true, false, false, true]), ("paragraf-32", .between [true, false, false, true, false, false, true, true]), ("paragraf-32.odsek-3", .between [true, false, false, true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1990_111_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_111_sorted (by decide)

theorem act_1990_119_sorted : act_1990_119_anchorTree.isSorted = true := by decide

theorem act_1990_119_gaps_not_mem :
    ∀ p ∈ ([("paragraf-100.odsek-1", .between [false, false, false, false, true, false, true, true]), ("paragraf-101", .between [false, false, false, false, true, false, true, true]), ("paragraf-107", .between [false, false, false, false, true, false, true, true]), ("paragraf-108", .between [false, false, false, false, true, false, true, true]), ("paragraf-110", .between [false, false, false, false, true, true]), ("paragraf-111", .between [false, false, false, false, true, true]), ("paragraf-112", .between [false, false, false, false, true, true]), ("paragraf-116.odsek-1", .between [false, false, false, false, true, true]), ("paragraf-119", .between [false, false, false, false, true, true]), ("paragraf-122", .between [false, false, false, true, false, false, true, false]), ("paragraf-123", .between [false, false, false, true, false, false, true, false]), ("paragraf-124", .between [false, false, false, true, false, false, true, false]), ("paragraf-125", .between [false, false, false, true, false, false, true, false]), ("paragraf-14a", .between [false, false, true, false, false, true]), ("paragraf-156a", .between [false, false, true, false, true]), ("paragraf-178", .between [false, false, true, true, false, true, true, true]), ("paragraf-265", .between [true, false, false, true, true, false, true, false]), ("paragraf-270", .between [true, false, false, true, true, true, false]), ("paragraf-273.odsek-3", .between [true, false, false, true, true, true, false]), ("paragraf-275.odsek-2.pismeno-b", .between [true, false, false, true, true, true, false]), ("paragraf-283.odsek-1", .between [true, false, false, true, true, true, true, true]), ("paragraf-39", .between [true, true, false, false, true, false]), ("paragraf-78.odsek-1", .between [true, true, true, false, false, true, true, true]), ("paragraf-79", .between [true, true, true, false, false, true, true, true]), ("paragraf-79a", .between [true, true, true, false, false, true, true, true]), ("paragraf-80.odsek-1", .between [true, true, true, false, true, false]), ("paragraf-80a.odsek-4", .between [true, true, true, false, true, false]), ("paragraf-81.odsek-1", .between [true, true, true, false, true, false]), ("paragraf-82", .between [true, true, true, false, true, false]), ("paragraf-85", .between [true, true, true, false, true, false]), ("paragraf-86", .between [true, true, true, false, true, false]), ("paragraf-88", .between [true, true, true, false, true, false]), ("paragraf-93", .between [true, true, true, false, true, true, false, false]), ("paragraf-95", .between [true, true, true, false, true, true, false, false]), ("paragraf-96", .between [true, true, true, false, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_119_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_119_sorted (by decide)

theorem act_1990_126_sorted : act_1990_126_anchorTree.isSorted = true := by decide

theorem act_1990_126_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_126_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_126_sorted (by decide)

theorem act_1990_169_sorted : act_1990_169_anchorTree.isSorted = true := by decide

theorem act_1990_169_gaps_not_mem :
    ∀ p ∈ ([("paragraf-109", .between [false, false, false, false, false, false]), ("paragraf-110", .between [false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_169_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_169_sorted (by decide)

theorem act_1990_185_sorted : act_1990_185_anchorTree.isSorted = true := by decide

theorem act_1990_185_gaps_not_mem :
    ∀ p ∈ ([("paragraf-34", .between [false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1990_185_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_185_sorted (by decide)

theorem act_1990_203_sorted : act_1990_203_anchorTree.isSorted = true := by decide

theorem act_1990_203_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_203_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_203_sorted (by decide)

theorem act_1990_205_sorted : act_1990_205_anchorTree.isSorted = true := by decide

theorem act_1990_205_gaps_not_mem :
    ∀ p ∈ ([("paragraf-20", .between [true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_205_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_205_sorted (by decide)

end SkLaw.VerifyGaps
