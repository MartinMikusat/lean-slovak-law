import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard087

/-!
# SkLaw.VerifyGaps.Gap047: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2003_595_sorted : act_2003_595_anchorTree.isSorted = true := by decide

theorem act_2003_595_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1.odsek-1.pismeno-c", .between [false, false, false, false, false, false, false, false, false, true, false]), ("paragraf-11.odsek-1.pismeno-c", .between [false, false, false, false, false, false, false, false, true, true, false, false]), ("paragraf-21.odsek-2.pismeno-o", .between [false, true, false, true, false, false, false, true, true, true, false, true]), ("paragraf-3.odsek-1.pismeno-h", .between [false, true, false, true, true, true, true, true, false, false, false, false]), ("paragraf-30a.odsek-2.pismeno-b", .between [false, true, true, false, false, false, false, false, true, false, true]), ("paragraf-47.odsek-2", .between [true, false, false, false, true, false, true, true, false, false]), ("paragraf-51b", .between [true, false, false, true, true, false, true, true, true, false, false, true, true]), ("paragraf-51b.odsek-1", .between [true, false, false, true, true, false, true, true, true, false, false, true, true]), ("paragraf-51b.odsek-13", .between [true, false, false, true, true, false, true, true, true, false, false, true, true]), ("paragraf-51h", .between [true, false, false, true, true, true, true, false, true, false, true]), ("paragraf-52zzo", .between [true, true, false, false, false, true, true, false, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2003_595_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_595_sorted (by decide)

end SkLaw.VerifyGaps
