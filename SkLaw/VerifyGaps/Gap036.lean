import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard077

/-!
# SkLaw.VerifyGaps.Gap036: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 7 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2001_315_sorted : act_2001_315_anchorTree.isSorted = true := by decide

theorem act_2001_315_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13.odsek-4.pismeno-d", .between [false, false, false, true, true, true, true, true, true, true, true, true]), ("paragraf-133.odsek-4", .between [false, false, true, false, false, false, false]), ("paragraf-161.odsek-16", .between [false, true, false, true, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2001_315_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_315_sorted (by decide)

theorem act_2001_388_sorted : act_2001_388_anchorTree.isSorted = true := by decide

theorem act_2001_388_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2001_388_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_388_sorted (by decide)

theorem act_2001_435_not_mem_0 : "paragraf-74" ∉ act_2001_435_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2001_435_not_mem_1 : "paragraf-74.odsek-3" ∉ act_2001_435_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2001_438_sorted : act_2001_438_anchorTree.isSorted = true := by decide

theorem act_2001_438_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4.odsek-1", .between [false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2001_438_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_438_sorted (by decide)

theorem act_2001_456_sorted : act_2001_456_anchorTree.isSorted = true := by decide

theorem act_2001_456_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17h.odsek-2.pismeno-f", .between [false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2001_456_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_456_sorted (by decide)

theorem act_2001_464_sorted : act_2001_464_anchorTree.isSorted = true := by decide

theorem act_2001_464_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17h.odsek-2.pismeno-g", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2001_464_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_464_sorted (by decide)

theorem act_2001_465_sorted : act_2001_465_anchorTree.isSorted = true := by decide

theorem act_2001_465_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17h.odsek-2.pismeno-c", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2001_465_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_465_sorted (by decide)

end SkLaw.VerifyGaps
