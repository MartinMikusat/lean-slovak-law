import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard066
import SkLaw.Acts.Shard067

/-!
# SkLaw.VerifyGaps.Gap026: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 18 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1992_395_sorted : act_1992_395_anchorTree.isSorted = true := by decide

theorem act_1992_395_gaps_not_mem :
    ∀ p ∈ ([("paragraf-38", .between [false, false, true, false, false, true, true, true, true, false]), ("paragraf-40", .between [false, false, true, false, true, false, false, false, false, true, true]), ("paragraf-42", .between [false, false, true, false, true, false, false, false, false, true, true]), ("paragraf-47", .between [false, false, true, false, true, false, false, false, false, true, true]), ("paragraf-48", .between [false, false, true, false, true, false, false, false, false, true, true]), ("paragraf-49", .between [false, false, true, false, true, false, false, false, false, true, true]), ("paragraf-50", .between [false, false, true, false, true, false, false, true, false]), ("paragraf-52", .between [false, false, true, false, true, false, false, true, false]), ("paragraf-56", .between [false, false, true, false, true, false, false, true, false]), ("paragraf-60", .between [false, false, true, false, true, false, false, true, true, true]), ("paragraf-67", .between [false, false, true, false, true, false, false, true, true, true]), ("paragraf-69", .between [false, false, true, false, true, false, false, true, true, true]), ("paragraf-70", .between [false, false, true, false, true, false, true, false, true, false]), ("paragraf-81", .between [false, false, true, false, true, true, false]), ("paragraf-82", .between [false, false, true, false, true, true, false]), ("paragraf-90", .between [false, false, true, false, true, true, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_395_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_395_sorted (by decide)

theorem act_1992_397_sorted : act_1992_397_anchorTree.isSorted = true := by decide

theorem act_1992_397_gaps_not_mem :
    ∀ p ∈ ([("paragraf-45", .between [false, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_397_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_397_sorted (by decide)

theorem act_1992_399_sorted : act_1992_399_anchorTree.isSorted = true := by decide

theorem act_1992_399_gaps_not_mem :
    ∀ p ∈ ([("paragraf-130", .between [false, false, false, true, false]), ("paragraf-20", .between [false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_399_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_399_sorted (by decide)

theorem act_1992_404_sorted : act_1992_404_anchorTree.isSorted = true := by decide

theorem act_1992_404_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4", .between [false, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_404_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_404_sorted (by decide)

theorem act_1992_412_sorted : act_1992_412_anchorTree.isSorted = true := by decide

theorem act_1992_412_gaps_not_mem :
    ∀ p ∈ ([("paragraf-26", .between [false, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_412_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_412_sorted (by decide)

theorem act_1992_432_sorted : act_1992_432_anchorTree.isSorted = true := by decide

theorem act_1992_432_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13", .between [false, false, false, true, false, true]), ("paragraf-45", .between [false, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_432_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_432_sorted (by decide)

theorem act_1992_444_sorted : act_1992_444_anchorTree.isSorted = true := by decide

theorem act_1992_444_gaps_not_mem :
    ∀ p ∈ ([("paragraf-8", .between [true, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_444_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_444_sorted (by decide)

theorem act_1992_460_sorted : act_1992_460_anchorTree.isSorted = true := by decide

theorem act_1992_460_gaps_not_mem :
    ∀ p ∈ ([("ustavnyclanok-141a.odsek-5.pismeno-a", .between [false, true, false, true, true, false, false, true, false]), ("ustavnyclanok-141a.odsek-5.pismeno-b", .between [false, true, false, true, true, false, false, true, false]), ("ustavnyclanok-154d.odsek-1", .between [false, true, true, true, false, true, true, true, true]), ("ustavnyclanok-154d.odsek-2", .between [false, true, true, true, false, true, true, true, true]), ("ustavnyclanok-64.odsek-2", .between [true, true, false, false, true, true, false, false, false]), ("ustavnyclanok-64.odsek-3", .between [true, true, false, false, true, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_460_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_460_sorted (by decide)

theorem act_1992_474_sorted : act_1992_474_anchorTree.isSorted = true := by decide

theorem act_1992_474_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false, false, false]), ("paragraf-12", .between [false, false, false, false, true, false]), ("paragraf-17", .between [false, false, true, false, true, false, true, true]), ("paragraf-19", .between [false, false, true, false, true, false, true, true]), ("paragraf-2", .between [false, false, true, false, true, false, true, true]), ("paragraf-28", .between [false, false, true, false, true, false, true, true]), ("paragraf-4", .between [false, false, true, true, true, true, true, true]), ("paragraf-6", .between [false, false, true, true, true, true, true, true]), ("paragraf-7", .between [false, false, true, true, true, true, true, true]), ("paragraf-9", .between [false, false, true, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_474_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_474_sorted (by decide)

theorem act_1992_475_sorted : act_1992_475_anchorTree.isSorted = true := by decide

theorem act_1992_475_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6", .between [true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_475_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_475_sorted (by decide)

theorem act_1992_476_sorted : act_1992_476_anchorTree.isSorted = true := by decide

theorem act_1992_476_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6", .between [false, false, false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_476_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_476_sorted (by decide)

theorem act_1992_477_sorted : act_1992_477_anchorTree.isSorted = true := by decide

theorem act_1992_477_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_477_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_477_sorted (by decide)

theorem act_1992_484_sorted : act_1992_484_anchorTree.isSorted = true := by decide

theorem act_1992_484_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6", .between [true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_484_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_484_sorted (by decide)

theorem act_1992_526_sorted : act_1992_526_anchorTree.isSorted = true := by decide

theorem act_1992_526_gaps_not_mem :
    ∀ p ∈ ([("paragraf-45", .between [false, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_526_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_526_sorted (by decide)

theorem act_1992_548_sorted : act_1992_548_anchorTree.isSorted = true := by decide

theorem act_1992_548_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false]), ("paragraf-11", .between [false, false, false, false, false]), ("paragraf-3", .between [false, false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_548_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_548_sorted (by decide)

theorem act_1992_557_sorted : act_1992_557_anchorTree.isSorted = true := by decide

theorem act_1992_557_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-6", .between [false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_557_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_557_sorted (by decide)

theorem act_1992_566_sorted : act_1992_566_anchorTree.isSorted = true := by decide

theorem act_1992_566_gaps_not_mem :
    ∀ p ∈ ([("paragraf-28.odsek-1.pismeno-a", .between [false, true, false, false, false, false, true, true]), ("paragraf-31.odsek-2", .between [false, true, false, false, true]), ("paragraf-31.odsek-5", .between [false, true, false, false, true]), ("paragraf-31.odsek-6", .between [false, true, false, false, true]), ("paragraf-36.odsek-4.pismeno-b", .between [false, true, true, false, false, true, true, true, false]), ("paragraf-37.odsek-4", .between [false, true, true, false]), ("paragraf-40.odsek-2", .between [false, true, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_566_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_566_sorted (by decide)

theorem act_1992_581_sorted : act_1992_581_anchorTree.isSorted = true := by decide

theorem act_1992_581_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, false, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_581_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_581_sorted (by decide)

end SkLaw.VerifyGaps
