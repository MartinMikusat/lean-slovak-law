import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard107

/-!
# SkLaw.VerifyGaps.Gap071: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2008_245_sorted : act_2008_245_anchorTree.isSorted = true := by decide

theorem act_2008_245_gaps_not_mem :
    ∀ p ∈ ([("paragraf-125.odsek-5.pismeno-d", .between [false, false, false, true, true, false, true, false, true, true, false, false]), ("paragraf-125.odsek-6", .between [false, false, false, true, true, false, true, false, true, true, false, false]), ("paragraf-129", .between [false, false, false, true, true, true, false, false, false, false, true, true, true]), ("paragraf-132.odsek-5.pismeno-d", .between [false, false, true, false, false, false, true, true, true, false, true, true, true]), ("paragraf-134", .between [false, false, true, false, false, true, false, false, false, false, false, false]), ("paragraf-137.pismeno-a", .between [false, false, true, false, false, true, false, false, false, false, true]), ("paragraf-137.pismeno-b", .between [false, false, true, false, false, true, false, false, false, false, true]), ("paragraf-155.odsek-11", .between [false, true, false, false, true, true, false, false, true, false, false]), ("paragraf-17.odsek-3", .between [false, true, true, false, true, true, true, false, false, false, true, true, true]), ("paragraf-19.odsek-9", .between [false, true, true, true, false, false, false, true, true, false, false, false]), ("paragraf-27.odsek-6", .between [false, true, true, true, true, true, true, false]), ("paragraf-43", .between [true, false, false, true, true, false, false, false, false, true, true, true, true]), ("paragraf-43.odsek-12", .between [true, false, false, true, true, false, false, false, false, true, true, true, true]), ("paragraf-43.odsek-5", .between [true, false, false, true, true, false, false, false, false, true, true, true, true]), ("paragraf-43.odsek-8", .between [true, false, false, true, true, false, false, false, false, true, true, true, true]), ("paragraf-47.odsek-3.pismeno-b", .between [true, false, false, true, true, false, true, false, false, true]), ("paragraf-47.odsek-3.pismeno-c", .between [true, false, false, true, true, false, true, false, false, true]), ("paragraf-47.odsek-3.pismeno-d", .between [true, false, false, true, true, false, true, false, false, true]), ("paragraf-80.odsek-6", .between [true, true, false, false, true, false, false, false, true, true, false, false]), ("paragraf-83.odsek-2", .between [true, true, false, false, true, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2008_245_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2008_245_sorted (by decide)

end SkLaw.VerifyGaps
