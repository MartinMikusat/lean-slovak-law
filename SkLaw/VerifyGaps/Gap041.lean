import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard080

/-!
# SkLaw.VerifyGaps.Gap041: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 5 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2002_283_sorted : act_2002_283_anchorTree.isSorted = true := by decide

theorem act_2002_283_gaps_not_mem :
    ∀ p ∈ ([("paragraf-24.odsek-6", .between [false, true, false, false, true, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2002_283_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_283_sorted (by decide)

theorem act_2002_285_sorted : act_2002_285_anchorTree.isSorted = true := by decide

theorem act_2002_285_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2002_285_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_285_sorted (by decide)

theorem act_2002_319_sorted : act_2002_319_anchorTree.isSorted = true := by decide

theorem act_2002_319_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-4.pismeno-a", .between [false, false, false, false, true, false, true]), ("paragraf-15", .between [false, false, true, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2002_319_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_319_sorted (by decide)

theorem act_2002_321_sorted : act_2002_321_anchorTree.isSorted = true := by decide

theorem act_2002_321_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1.odsek-4", .between [false, false, false, false, false, false, false, true, true]), ("paragraf-12.odsek-1.pismeno-a", .between [false, false, false, true, false, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2002_321_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_321_sorted (by decide)

theorem act_2002_328_sorted : act_2002_328_anchorTree.isSorted = true := by decide

theorem act_2002_328_gaps_not_mem :
    ∀ p ∈ ([("paragraf-101", .between [false, false, false, false, false, true, true, false, true, false]), ("paragraf-60.odsek-5.pismeno-e", .between [true, false, false, false, true, true, false, true, false, false, false]), ("paragraf-7.odsek-3", .between [true, false, false, true, false, true, false, true, true]), ("paragraf-78b.odsek-1", .between [true, false, false, true, true, true, false, false, false, false]), ("paragraf-78b.odsek-9", .between [true, false, false, true, true, true, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2002_328_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_328_sorted (by decide)

end SkLaw.VerifyGaps
