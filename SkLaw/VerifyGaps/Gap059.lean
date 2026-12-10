import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard093

/-!
# SkLaw.VerifyGaps.Gap059: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 3 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2004_582_sorted : act_2004_582_anchorTree.isSorted = true := by decide

theorem act_2004_582_gaps_not_mem :
    ∀ p ∈ ([("paragraf-27.odsek-3", .between [false, true, false]), ("paragraf-49.odsek-3", .between [false, true, true, false, true, true, true, false, false]), ("paragraf-57.odsek-3", .between [false, true, true, true, true, false, false, true, false]), ("paragraf-85", .between [true, true, false, false, false, false, false, true, false, false]), ("paragraf-90", .between [true, true, false, false, false, false, true, true, true]), ("paragraf-91", .between [true, true, false, false, false, false, true, true, true]), ("paragraf-91.odsek-1", .between [true, true, false, false, false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2004_582_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_582_sorted (by decide)

theorem act_2004_583_sorted : act_2004_583_anchorTree.isSorted = true := by decide

theorem act_2004_583_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6.odsek-1.pismeno-k", .between [true, false, true, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2004_583_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_583_sorted (by decide)

theorem act_2004_587_sorted : act_2004_587_anchorTree.isSorted = true := by decide

theorem act_2004_587_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4c.odsek-6.pismeno-a", .between [false, true, true, false, false, false, true, false, true, true]), ("paragraf-4c.odsek-6.pismeno-b", .between [false, true, true, false, false, false, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2004_587_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_587_sorted (by decide)

end SkLaw.VerifyGaps
