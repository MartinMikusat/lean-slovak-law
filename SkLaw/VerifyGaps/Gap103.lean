import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard139

/-!
# SkLaw.VerifyGaps.Gap103: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 2 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2018_69_not_mem_0 : "paragraf-20.odsek-3.pismeno-k" ∉ act_2018_69_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2018_103_sorted : act_2018_103_anchorTree.isSorted = true := by decide

theorem act_2018_103_gaps_not_mem :
    ∀ p ∈ ([("paragraf-20.odsek-1.pismeno-e", .between [false, true, false, false, true, false, true, true, false, true]), ("paragraf-20.odsek-3", .between [false, true, false, false, true, false, true, true, true, true]), ("paragraf-29.odsek-3.pismeno-a", .between [false, true, true, false, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2018_103_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2018_103_sorted (by decide)

end SkLaw.VerifyGaps
