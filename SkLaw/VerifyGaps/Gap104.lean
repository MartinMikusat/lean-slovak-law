import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard139

/-!
# SkLaw.VerifyGaps.Gap104: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2018_87_sorted : act_2018_87_anchorTree.isSorted = true := by decide

theorem act_2018_87_gaps_not_mem :
    ∀ p ∈ ([("paragraf-155.odsek-4.pismeno-e", .between [false, false, true, true, false, true, true, true, true, false, true, false, true]), ("paragraf-79.odsek-3.pismeno-e", .between [true, false, true, true, true, false, false, false, true, false, true, true, true]), ("paragraf-96.odsek-1.pismeno-e", .between [true, true, false, false, true, true, false, true, true, true, true, false, true]), ("prilohy.priloha-priloha_c_6_k_zakonu_c_87_2018_z_z.op-skupinaElementov_dokumentacia_k_ziadosti.op-cast_5.op-odrazka~4", .between [true, true, true, true, true, true, true, false, true, true, false, true]), ("prilohy.priloha-priloha_c_6_k_zakonu_c_87_2018_z_z.oznacenie", .between [true, true, true, true, true, true, true, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2018_87_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2018_87_sorted (by decide)

end SkLaw.VerifyGaps
