import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard133

/-!
# SkLaw.VerifyGaps.Gap098: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2015_343_sorted : act_2015_343_anchorTree.isSorted = true := by decide

theorem act_2015_343_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1.odsek-12.pismeno-v.bod-1", .between [false, false, false, false, false, false, false, false, true, false, true]), ("paragraf-108.odsek-2.pismeno-a", .between [false, false, false, true, false, false, true, true, false, true, true]), ("paragraf-111a", .between [false, false, false, true, true, false, false, true, true]), ("paragraf-111a.odsek-5", .between [false, false, false, true, true, false, false, true, true]), ("paragraf-113", .between [false, false, false, true, true, false, true, false, false, false, true]), ("paragraf-117", .between [false, false, false, true, true, false, true, false, false, false, true]), ("paragraf-117.odsek-1", .between [false, false, false, true, true, false, true, false, false, false, true]), ("paragraf-117.odsek-10", .between [false, false, false, true, true, false, true, false, false, false, true]), ("paragraf-118.odsek-4", .between [false, false, false, true, true, false, true, false, false, false, true]), ("paragraf-170.odsek-1.pismeno-e", .between [false, true, false, false, true, true, false, false, false, true, true, true]), ("paragraf-177.odsek-12", .between [false, true, false, true, true, false, false, false, true, false, false, false]), ("paragraf-179.odsek-3", .between [false, true, false, true, true, false, false, true, false, false, false]), ("paragraf-179a.odsek-5", .between [false, true, false, true, true, false, false, true, false, false, false]), ("paragraf-180", .between [false, true, false, true, true, false, true, true, false, false, true, true, true]), ("paragraf-180.odsek-1", .between [false, true, false, true, true, false, true, true, false, false, true, true, true]), ("paragraf-180.odsek-2", .between [false, true, false, true, true, false, true, true, false, false, true, true, true]), ("paragraf-186.odsek-6", .between [false, true, true, true, false, true, false, false, false, true, false, true]), ("paragraf-32.odsek-1.pismeno-g", .between [true, false, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2015_343_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2015_343_sorted (by decide)

end SkLaw.VerifyGaps
