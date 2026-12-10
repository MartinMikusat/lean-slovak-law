import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard121

/-!
# SkLaw.VerifyGaps.Gap086: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 2 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2012_196_sorted : act_2012_196_anchorTree.isSorted = true := by decide

theorem act_2012_196_gaps_not_mem :
    ∀ p ∈ ([("paragraf-82", .between [true, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2012_196_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2012_196_sorted (by decide)

theorem act_2012_250_sorted : act_2012_250_anchorTree.isSorted = true := by decide

theorem act_2012_250_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12.odsek-7.pismeno-a", .between [false, false, false, true, true, false, true, false, true, false]), ("paragraf-2.odsek-1.pismeno-k.bod-2", .between [false, true, false, false, false, false, true, false]), ("paragraf-2.odsek-1.pismeno-k.bod-3", .between [false, true, false, false, false, false, true, false]), ("paragraf-2.odsek-1.pismeno-k.bod-4", .between [false, true, false, false, false, false, true, false]), ("paragraf-2.odsek-1.pismeno-k.bod-5", .between [false, true, false, false, false, false, true, false]), ("paragraf-2.odsek-1.pismeno-k.bod-6", .between [false, true, false, false, false, false, true, false]), ("paragraf-2.odsek-1.pismeno-k.bod-7", .between [false, true, false, false, false, false, true, false]), ("paragraf-2.odsek-1.pismeno-k.bod-8", .between [false, true, false, false, false, false, true, false]), ("paragraf-2.odsek-1.pismeno-l.bod-3", .between [false, true, false, false, false, false, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2012_250_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2012_250_sorted (by decide)

end SkLaw.VerifyGaps
