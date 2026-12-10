import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard078

/-!
# SkLaw.VerifyGaps.Gap037: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2001_483_sorted : act_2001_483_anchorTree.isSorted = true := by decide

theorem act_2001_483_gaps_not_mem :
    ∀ p ∈ ([("paragraf-104.odsek-1.pismeno-a", .between [false, false, false, false, false, false, false, false, false, true, false, false]), ("paragraf-30.odsek-5.pismeno-d", .between [false, true, false, false, false, true, true, false, false, true, true, false, true]), ("paragraf-31.odsek-2.pismeno-c", .between [false, true, false, false, false, true, true, false, true, false, false, true, true]), ("paragraf-32.odsek-3", .between [false, true, false, false, false, true, true, true]), ("paragraf-33.odsek-6", .between [false, true, false, false, false, true, true, true, true, true, true, true]), ("paragraf-36a", .between [false, true, true, false, true, false, false, true, true, true, true, false]), ("paragraf-36a.odsek-1", .between [false, true, true, false, true, false, false, true, true, true, true, false]), ("paragraf-36a.odsek-2", .between [false, true, true, false, true, false, false, true, true, true, true, false]), ("paragraf-36a.odsek-4", .between [false, true, true, false, true, false, false, true, true, true, true, false]), ("paragraf-37.odsek-22", .between [false, true, true, false, true, false, true, true, false, true, false]), ("paragraf-44.odsek-5.pismeno-m", .between [false, true, true, true, false, true, false, false, true, false, true, false]), ("paragraf-6.odsek-16.pismeno-e", .between [true, false, false, true, true, true, true, false, false, false, true, false]), ("paragraf-67.odsek-10", .between [true, false, true, false, true, false, true, true, true, false, false]), ("paragraf-74.odsek-3.pismeno-b", .between [true, false, true, true, true, false, false, true, true, true]), ("paragraf-75.odsek-1.pismeno-h", .between [true, false, true, true, true, false, true, false, false, true, true]), ("paragraf-75.odsek-11", .between [true, false, true, true, true, false, true, false, false, true, true, true]), ("paragraf-75.odsek-12", .between [true, false, true, true, true, false, true, false, false, true, true, true]), ("paragraf-75.odsek-4.pismeno-a", .between [true, false, true, true, true, false, true, false, true, false, true, false]), ("paragraf-75.odsek-4.pismeno-h", .between [true, false, true, true, true, false, true, false, true, false, true, false]), ("paragraf-84", .between [true, true, false, false, false, true, false, true, false, true, true, false]), ("paragraf-84.odsek-1", .between [true, true, false, false, false, true, false, true, false, true, true, false]), ("paragraf-84.odsek-6", .between [true, true, false, false, false, true, false, true, false, true, true, false]), ("paragraf-85", .between [true, true, false, false, false, true, false, true, false, true, true, false]), ("paragraf-85a", .between [true, true, false, false, false, true, false, true, false, true, true, false]), ("paragraf-85a.odsek-1", .between [true, true, false, false, false, true, false, true, false, true, true, false]), ("paragraf-85a.odsek-2", .between [true, true, false, false, false, true, false, true, false, true, true, false]), ("paragraf-85a.odsek-3.pismeno-a", .between [true, true, false, false, false, true, false, true, false, true, true, false]), ("paragraf-85b.odsek-9", .between [true, true, false, false, false, true, false, true, false, true, true, false]), ("paragraf-87", .between [true, true, false, false, false, true, false, true, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2001_483_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_483_sorted (by decide)

end SkLaw.VerifyGaps
