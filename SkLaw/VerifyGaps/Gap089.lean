import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard124

/-!
# SkLaw.VerifyGaps.Gap089: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 2 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2013_153_sorted : act_2013_153_anchorTree.isSorted = true := by decide

theorem act_2013_153_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-1.pismeno-n", .between [false, false, false, false, false, false, true, true, false, false, true, true]), ("paragraf-10.odsek-5", .between [false, false, false, false, false, false, true, true, true, false]), ("paragraf-12.odsek-3.pismeno-w.bod-1", .between [false, false, false, true, false, true, true, false, false, false, true, true]), ("paragraf-12.odsek-3.pismeno-w.bod-2", .between [false, false, false, true, false, true, true, false, false, false, true, true]), ("paragraf-12.odsek-3.pismeno-w.bod-3", .between [false, false, false, true, false, true, true, false, false, false, true, true]), ("paragraf-12.odsek-3.pismeno-w.bod-4", .between [false, false, false, true, false, true, true, false, false, false, true, true]), ("paragraf-12.odsek-7.pismeno-a", .between [false, false, false, true, true, false, false, false, false, true, false, true]), ("paragraf-12.odsek-7.pismeno-c", .between [false, false, false, true, true, false, false, false, false, true, false, true]), ("paragraf-4.odsek-3", .between [false, true, false, false, false, false, false, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2013_153_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2013_153_sorted (by decide)

theorem act_2013_284_sorted : act_2013_284_anchorTree.isSorted = true := by decide

theorem act_2013_284_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9.odsek-3", .between [true, true, false, true, true, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2013_284_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2013_284_sorted (by decide)

end SkLaw.VerifyGaps
