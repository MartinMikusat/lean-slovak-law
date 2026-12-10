import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard093

/-!
# SkLaw.VerifyGaps.Gap057: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2004_580_sorted : act_2004_580_anchorTree.isSorted = true := by decide

theorem act_2004_580_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-11", .between [false, false, false, false, false, false, false, false, true, false]), ("paragraf-12.odsek-1.pismeno-a.bod-2", .between [false, false, false, true, false, false, false, true, true, true, true, true]), ("paragraf-12.odsek-1.pismeno-d.bod-2", .between [false, false, false, true, false, false, true, false, false, true]), ("paragraf-13.odsek-9.pismeno-a", .between [false, false, false, true, true, false, false, false, false, false, false]), ("paragraf-28.odsek-14.pismeno-b", .between [false, true, true, false, false, true, true, true, true, true, true]), ("paragraf-28.odsek-14.pismeno-d", .between [false, true, true, false, false, true, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2004_580_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_580_sorted (by decide)

end SkLaw.VerifyGaps
