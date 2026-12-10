import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard144

/-!
# SkLaw.VerifyGaps.Gap106: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 5 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2019_30_not_mem_0 : "paragraf-5.odsek-15" ∉ act_2019_30_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2019_30_not_mem_1 : "paragraf-5.odsek-3.pismeno-f" ∉ act_2019_30_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2019_138_not_mem_0 : "paragraf-30.odsek-1.pismeno-e" ∉ act_2019_138_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2019_64_not_mem_0 : "prilohy.priloha-priloha_c_1_k_zakonu_c_64_2019_z_z.op-zakladne_poziadavky_na_strelnu_zbran_a_strelivo.op-odrazka_a.op-bod_3" ∉ act_2019_64_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2019_95_sorted : act_2019_95_anchorTree.isSorted = true := by decide

theorem act_2019_95_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15.odsek-2.pismeno-d.bod-1", .between [false, false, true, false, true, false, false, false, true]), ("paragraf-15.odsek-4.pismeno-d", .between [false, false, true, true, false, true, false, false, true, true]), ("paragraf-15.odsek-4.pismeno-d.bod-3", .between [false, false, true, true, false, true, false, false, true, true]), ("paragraf-15.odsek-4.pismeno-d.bod-4", .between [false, false, true, true, false, true, false, false, true, true]), ("paragraf-15.odsek-4.pismeno-e", .between [false, false, true, true, false, true, false, false, true, true]), ("paragraf-15.odsek-4.pismeno-f", .between [false, false, true, true, false, true, false, false, true, true]), ("paragraf-31.odsek-1.pismeno-g.bod-2", .between [true, false, true, false, false, true, false, true, false, true]), ("paragraf-31.odsek-1.pismeno-n", .between [true, false, true, false, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2019_95_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2019_95_sorted (by decide)

theorem act_2019_233_sorted : act_2019_233_anchorTree.isSorted = true := by decide

theorem act_2019_233_gaps_not_mem :
    ∀ p ∈ ([("paragraf-53.odsek-3.pismeno-g", .between [false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2019_233_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2019_233_sorted (by decide)

end SkLaw.VerifyGaps
