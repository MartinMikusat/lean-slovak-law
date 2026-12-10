import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard119

/-!
# SkLaw.VerifyGaps.Gap084: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 3 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2011_404_sorted : act_2011_404_anchorTree.isSorted = true := by decide

theorem act_2011_404_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17.odsek-8.pismeno-c", .between [false, true, false, false, false, true, false, false, true, true, true]), ("paragraf-24.odsek-1.pismeno-d", .between [false, true, false, true, false, false, true, false, false, true, true, true]), ("paragraf-38.odsek-10", .between [false, true, true, true, true, true, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2011_404_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2011_404_sorted (by decide)

theorem act_2011_405_not_mem_0 : "paragraf-11ods" ∉ act_2011_405_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2011_405_not_mem_1 : "paragraf-16.odsek-3.pismeno-a" ∉ act_2011_405_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2011_493_sorted : act_2011_493_anchorTree.isSorted = true := by decide

theorem act_2011_493_gaps_not_mem :
    ∀ p ∈ ([("ustavnyclanok-8.odsek-3", .between [true, true, true, true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2011_493_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2011_493_sorted (by decide)

end SkLaw.VerifyGaps
