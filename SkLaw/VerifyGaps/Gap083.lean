import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard118

/-!
# SkLaw.VerifyGaps.Gap083: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 2 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2011_363_sorted : act_2011_363_anchorTree.isSorted = true := by decide

theorem act_2011_363_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14a", .between [false, false, false, false, true, false, true, true, true, false, true, true]), ("paragraf-21.odsek-15", .between [false, false, false, true, true, true, false, false, true, true, false]), ("paragraf-4", .between [false, true, false, true, false, true, false, true, false, false, true, true]), ("paragraf-78a.odsek-1.pismeno-g", .between [true, false, true, true, false, true, false, false, false, false, false]), ("paragraf-8.odsek-5", .between [true, true, false, false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2011_363_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2011_363_sorted (by decide)

theorem act_2011_385_sorted : act_2011_385_anchorTree.isSorted = true := by decide

theorem act_2011_385_gaps_not_mem :
    ∀ p ∈ ([("paragraf-33.odsek-2", .between [false, false, true, true, true, false, true]), ("paragraf-39.odsek-3", .between [false, false, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2011_385_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2011_385_sorted (by decide)

end SkLaw.VerifyGaps
