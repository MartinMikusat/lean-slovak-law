import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard078

/-!
# SkLaw.VerifyGaps.Gap038: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 2 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2001_491_sorted : act_2001_491_anchorTree.isSorted = true := by decide

theorem act_2001_491_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6.odsek-2", .between [true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2001_491_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_491_sorted (by decide)

theorem act_2001_540_sorted : act_2001_540_anchorTree.isSorted = true := by decide

theorem act_2001_540_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.pismeno-b", .between [false, true, false, true, false, true, false, false]), ("paragraf-2.pismeno-f", .between [false, true, false, true, false, true, false, false]), ("paragraf-2.pismeno-k", .between [false, true, false, true, false, true, false, false]), ("paragraf-2.pismeno-l", .between [false, true, false, true, false, true, false, false]), ("paragraf-20.odsek-3", .between [false, true, false, true, true, false, false, true]), ("paragraf-27", .between [false, true, true, false, false, true, false, true, true, true]), ("paragraf-27.odsek-3", .between [false, true, true, false, false, true, false, true, true, true]), ("paragraf-27.odsek-4", .between [false, true, true, false, false, true, false, true, true, true]), ("paragraf-27.odsek-5.pismeno-c", .between [false, true, true, false, false, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2001_540_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_540_sorted (by decide)

end SkLaw.VerifyGaps
