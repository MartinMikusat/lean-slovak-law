import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard150

/-!
# SkLaw.VerifyGaps.Gap109: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 2 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2022_264_sorted : act_2022_264_anchorTree.isSorted = true := by decide

theorem act_2022_264_gaps_not_mem :
    ∀ p ∈ ([("paragraf-58.odsek-1", .between [true, false, true, true, false, true, true, false, false, true, true, true]), ("paragraf-58.odsek-5", .between [true, false, true, true, false, true, true, false, false, true, true, true]), ("paragraf-59", .between [true, false, true, true, false, true, true, false, false, true, true, true]), ("paragraf-59.odsek-2", .between [true, false, true, true, false, true, true, false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2022_264_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2022_264_sorted (by decide)

theorem act_2022_278_sorted : act_2022_278_anchorTree.isSorted = true := by decide

theorem act_2022_278_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-4", .between [false, false, true, true, false, true]), ("paragraf-3.odsek-5", .between [false, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2022_278_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2022_278_sorted (by decide)

end SkLaw.VerifyGaps
