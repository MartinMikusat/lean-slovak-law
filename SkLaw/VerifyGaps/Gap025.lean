import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard066

/-!
# SkLaw.VerifyGaps.Gap025: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 17 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1992_323_sorted : act_1992_323_anchorTree.isSorted = true := by decide

theorem act_1992_323_gaps_not_mem :
    ∀ p ∈ ([("paragraf-63", .between [true, false, false, false, true, true, true, false, false, false]), ("paragraf-70", .between [true, false, true, false, true, false, false, true, true, true]), ("paragraf-70.odsek-2", .between [true, false, true, false, true, false, false, true, true, true]), ("paragraf-93.odsek-3", .between [true, true, false, true, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_323_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_323_sorted (by decide)

theorem act_1992_326_sorted : act_1992_326_anchorTree.isSorted = true := by decide

theorem act_1992_326_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14", .between [false, false, true, false, false, false, true, true, true]), ("paragraf-16", .between [false, false, true, false, false, false, true, true, true]), ("paragraf-26", .between [false, false, true, false, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_326_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_326_sorted (by decide)

theorem act_1992_327_sorted : act_1992_327_anchorTree.isSorted = true := by decide

theorem act_1992_327_gaps_not_mem :
    ∀ p ∈ ([("paragraf-33", .between [false, true, false, true, true, false, false, false]), ("paragraf-36", .between [false, true, false, true, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_327_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_327_sorted (by decide)

theorem act_1992_334_sorted : act_1992_334_anchorTree.isSorted = true := by decide

theorem act_1992_334_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13a", .between [false, false, true, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_334_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_334_sorted (by decide)

theorem act_1992_340_sorted : act_1992_340_anchorTree.isSorted = true := by decide

theorem act_1992_340_gaps_not_mem_p0 :
    ∀ p ∈ ([("paragraf-100", .between [false, false, true, false, false, true]), ("paragraf-114", .between [false, false, true, false, true, false, true, false]), ("paragraf-119", .between [false, false, true, false, true, false, true, false]), ("paragraf-120", .between [false, false, true, false, true, true, true]), ("paragraf-121", .between [false, false, true, false, true, true, true]), ("paragraf-123", .between [false, false, true, false, true, true, true]), ("paragraf-131", .between [false, false, true, true, false, false, true, true]), ("paragraf-133", .between [false, false, true, true, false, false, true, true]), ("paragraf-141", .between [false, false, true, true]), ("paragraf-148", .between [false, false, true, true]), ("paragraf-154", .between [false, false, true, true, true, true, false, false]), ("paragraf-158", .between [false, false, true, true, true, true, false, false]), ("paragraf-163", .between [false, true, false, false, false]), ("paragraf-178", .between [false, true, false, false, false, true, true]), ("paragraf-188", .between [false, true, false, false, true, false, true, true]), ("paragraf-190", .between [false, true, false, true, false, false]), ("paragraf-192", .between [false, true, false, true, false, false]), ("paragraf-193", .between [false, true, false, true, false, false]), ("paragraf-200", .between [false, true, false, true, true, true, true, false]), ("paragraf-27", .between [false, true, true, true, true, false, true]), ("paragraf-28", .between [false, true, true, true, true, false, true]), ("paragraf-307", .between [true, false, false, false, true, true, false, true]), ("paragraf-31", .between [true, false, false, false, true, true, false, true]), ("paragraf-312", .between [true, false, false, false, true, true, false, true]), ("paragraf-320", .between [true, false, false, false, true, true, false, true]), ("paragraf-33", .between [true, false, false, false, true, true, false, true]), ("paragraf-39", .between [true, false, false, false, true, true, false, true]), ("paragraf-40", .between [true, false, true, false, true, false, false]), ("paragraf-45", .between [true, false, true, false, true, false, false]), ("paragraf-46", .between [true, false, true, false, true, false, false]), ("paragraf-47", .between [true, false, true, false, true, false, false]), ("paragraf-48", .between [true, false, true, false, true, false, false]), ("paragraf-54", .between [true, false, true, true, false, false, false]), ("paragraf-61", .between [true, false, true, true, false]), ("paragraf-64", .between [true, false, true, true, false]), ("paragraf-65", .between [true, false, true, true, false]), ("paragraf-70", .between [true, false, true, true, true, true]), ("paragraf-82", .between [true, true, false, false, false, false, true]), ("paragraf-83", .between [true, true, false, false, false, false, true]), ("paragraf-84", .between [true, true, false, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_340_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_340_sorted (by decide)
theorem act_1992_340_gaps_not_mem_p1 :
    ∀ p ∈ ([("paragraf-86", .between [true, true, false, false, false, false, true]), ("paragraf-90", .between [true, true, false, false, false, true, true, true]), ("paragraf-91", .between [true, true, false, false, false, true, true, true]), ("paragraf-94", .between [true, true, false, false, false, true, true, true]), ("paragraf-97", .between [true, true, false, false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_340_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_340_sorted (by decide)

theorem act_1992_344_sorted : act_1992_344_anchorTree.isSorted = true := by decide

theorem act_1992_344_gaps_not_mem :
    ∀ p ∈ ([("paragraf-37", .between [true, false, true, false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_344_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_344_sorted (by decide)

theorem act_1992_345_sorted : act_1992_345_anchorTree.isSorted = true := by decide

theorem act_1992_345_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_345_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_345_sorted (by decide)

theorem act_1992_346_sorted : act_1992_346_anchorTree.isSorted = true := by decide

theorem act_1992_346_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14", .between [false, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_346_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_346_sorted (by decide)

theorem act_1992_347_sorted : act_1992_347_anchorTree.isSorted = true := by decide

theorem act_1992_347_gaps_not_mem :
    ∀ p ∈ ([("paragraf-76", .between [false, false, false, false]), ("paragraf-77", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_347_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_347_sorted (by decide)

theorem act_1992_348_sorted : act_1992_348_anchorTree.isSorted = true := by decide

theorem act_1992_348_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_348_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_348_sorted (by decide)

theorem act_1992_349_sorted : act_1992_349_anchorTree.isSorted = true := by decide

theorem act_1992_349_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14", .between [false, false, false]), ("paragraf-5", .between [false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_349_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_349_sorted (by decide)

theorem act_1992_350_sorted : act_1992_350_anchorTree.isSorted = true := by decide

theorem act_1992_350_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_350_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_350_sorted (by decide)

theorem act_1992_358_not_mem_0 : "paragraf-175a" ∉ act_1992_358_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_1992_359_sorted : act_1992_359_anchorTree.isSorted = true := by decide

theorem act_1992_359_gaps_not_mem :
    ∀ p ∈ ([("paragraf-37", .between [false, true, true, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_359_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_359_sorted (by decide)

theorem act_1992_363_sorted : act_1992_363_anchorTree.isSorted = true := by decide

theorem act_1992_363_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_363_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_363_sorted (by decide)

theorem act_1992_364_sorted : act_1992_364_anchorTree.isSorted = true := by decide

theorem act_1992_364_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17", .between [false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_364_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_364_sorted (by decide)

theorem act_1992_369_sorted : act_1992_369_anchorTree.isSorted = true := by decide

theorem act_1992_369_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false, false, false]), ("paragraf-3.odsek-1", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_369_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_369_sorted (by decide)

end SkLaw.VerifyGaps
