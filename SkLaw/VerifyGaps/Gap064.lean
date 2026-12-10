import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard098

/-!
# SkLaw.VerifyGaps.Gap064: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2005_301_sorted : act_2005_301_anchorTree.isSorted = true := by decide

theorem act_2005_301_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-8.pismeno-a", .between [false, false, false, false, false, true, false, false, false, false, false, true]), ("paragraf-10.odsek-8.pismeno-d", .between [false, false, false, false, false, true, false, false, false, false, false, true]), ("paragraf-10.odsek-8.pismeno-e", .between [false, false, false, false, false, true, false, false, false, false, false, true]), ("paragraf-12.odsek-1.pismeno-b", .between [false, false, false, true, false, false, false, false, true, true, true, true]), ("paragraf-283.odsek-5.pismeno-e", .between [false, true, false, true, true, false, false, true, false, false, true]), ("paragraf-283.odsek-5.pismeno-f", .between [false, true, false, true, true, false, false, true, false, false, true]), ("paragraf-446a.odsek-7", .between [true, false, false, true, true, false, true, true, false, false, false, true, true]), ("paragraf-515.odsek-4", .between [true, false, true, true, true, false, false, true, false]), ("paragraf-521a", .between [true, false, true, true, true, true, false, false, false]), ("paragraf-71.odsek-2.pismeno-b", .between [true, true, false, true, true, true, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2005_301_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2005_301_sorted (by decide)

end SkLaw.VerifyGaps
