import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard097

/-!
# SkLaw.VerifyGaps.Gap063: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2005_300_sorted : act_2005_300_anchorTree.isSorted = true := by decide

theorem act_2005_300_gaps_not_mem :
    ∀ p ∈ ([("paragraf-135.odsek-2", .between [false, false, false, true, false, false, false, true, false, true, false]), ("paragraf-34.odsek-8.pismeno-d", .between [true, false, false, true, true, true, true, true, true, true, false]), ("paragraf-378", .between [true, false, true, true, false, true, true, true, true, false, true]), ("paragraf-425.odsek-2", .between [true, true, false, true, false, false, true, false, false, false, false]), ("paragraf-83b", .between [true, true, true, true, false, false, false, false, false, false, true, false, true]), ("paragraf-83b.odsek-1", .between [true, true, true, true, false, false, false, false, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2005_300_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2005_300_sorted (by decide)

end SkLaw.VerifyGaps
