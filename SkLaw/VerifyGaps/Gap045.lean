import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard085

/-!
# SkLaw.VerifyGaps.Gap045: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2003_461_sorted : act_2003_461_anchorTree.isSorted = true := by decide

theorem act_2003_461_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11.odsek-4", .between [false, false, false, false, false, true, false, true, true, false, false, true]), ("paragraf-134", .between [false, false, false, true, false, true, true, false, false, false, true, false, true]), ("paragraf-138.odsek-12.pismeno-b", .between [false, false, false, true, false, true, true, true]), ("paragraf-138.odsek-7.pismeno-b", .between [false, false, false, true, true, false, false, false, false, true, true, false, true]), ("paragraf-138.odsek-9.pismeno-b", .between [false, false, false, true, true, false, false, false, true, false, true, false]), ("paragraf-142.odsek-6.pismeno-c", .between [false, false, false, true, true, true, false, false, true, false, false, true]), ("paragraf-149.odsek-12", .between [false, false, false, true, true, true, true, true, false, false, false, true]), ("paragraf-149.odsek-13", .between [false, false, false, true, true, true, true, true, false, false, false, true]), ("paragraf-195.odsek-5", .between [false, false, true, true, true, true, true, false, true, true, true, false]), ("paragraf-32.odsek-1.pismeno-c", .between [true, false, true, true, true, false]), ("paragraf-35.odsek-3", .between [true, false, true, true, true, false, true, true, false, true, false, false]), ("paragraf-4.odsek-1.pismeno-h", .between [true, false, true, true, true, true, false, true, false, false, true, true]), ("paragraf-4.odsek-5", .between [true, false, true, true, true, true, false, true, true, false, true, true, false]), ("paragraf-59.odsek-2", .between [true, true, false, false, false, true, false, true, false, false, true, true]), ("paragraf-59.odsek-3.pismeno-a", .between [true, true, false, false, false, true, false, true, false, false, true, true]), ("paragraf-64.odsek-7", .between [true, true, false, false, true, false, false, false, true, true, false]), ("paragraf-65a.odsek-3", .between [true, true, false, false, true, false, false, true, true, true, false]), ("paragraf-66b", .between [true, true, false, false, true, false, true, true, true, true, false, true, true]), ("paragraf-66b.odsek-1.pismeno-a", .between [true, true, false, false, true, false, true, true, true, true, false, true, true]), ("paragraf-69b", .between [true, true, false, false, true, true, true, false, false, true, false, false, true]), ("paragraf-82.odsek-12.pismeno-a", .between [true, true, false, true, false, true, true, false, true, false, true, false]), ("paragraf-82.odsek-2.pismeno-e", .between [true, true, false, true, false, true, true, false, true, false, true]), ("paragraf-89.odsek-9.pismeno-a", .between [true, true, false, true, true, false, true, true, false, false, true, true, false]), ("paragraf-89.odsek-9.pismeno-b", .between [true, true, false, true, true, false, true, true, false, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2003_461_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_461_sorted (by decide)

end SkLaw.VerifyGaps
