import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard090

/-!
# SkLaw.VerifyGaps.Gap052: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2004_222_not_mem_0 : "paragraf-52.odsek-2.pismeno-b" ∉ act_2004_222_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2004_222_not_mem_1 : "prilohy.priloha-priloha_c_7_k_zakonu_c_222_2004_z_z_v_zneni_zakona_c_656_2006_z_z" ∉ act_2004_222_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

end SkLaw.VerifyGaps
