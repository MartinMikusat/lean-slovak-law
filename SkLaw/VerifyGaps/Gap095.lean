import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard129

/-!
# SkLaw.VerifyGaps.Gap095: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2015_79_sorted : act_2015_79_anchorTree.isSorted = true := by decide

theorem act_2015_79_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-1", .between [false, false, false, false, false, false, true, false, false, false, true, true]), ("paragraf-125.odsek-1", .between [false, false, true, false, true, true, true, false, false]), ("paragraf-125.odsek-5", .between [false, false, true, false, true, true, true, false, false]), ("paragraf-24.odsek-18", .between [false, true, false, false, true, true, false, false, false, true, false, false]), ("paragraf-28.odsek-9.pismeno-a", .between [false, true, false, true, true, false, false, true, true, false, true, true, true]), ("paragraf-28.odsek-9.pismeno-e", .between [false, true, false, true, true, false, false, true, true, false, true, true, true]), ("paragraf-29.odsek-2.pismeno-g", .between [false, true, false, true, true, false, true, true, true, false, false, true, true]), ("paragraf-58.odsek-2", .between [true, false, false, false, false, true, true, true, false, true, false, false]), ("paragraf-58.odsek-4", .between [true, false, false, false, false, true, true, true, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2015_79_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2015_79_sorted (by decide)

end SkLaw.VerifyGaps
