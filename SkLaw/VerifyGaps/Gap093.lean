import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard128

/-!
# SkLaw.VerifyGaps.Gap093: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 2 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2015_39_not_mem_0 : "paragraf-68a" ∉ act_2015_39_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2015_39_not_mem_1 : "paragraf-68a.odsek-4" ∉ act_2015_39_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2015_40_not_mem_0 : "paragraf-18.odsek-6.pismeno-b" ∉ act_2015_40_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2015_40_not_mem_1 : "paragraf-18.odsek-6.pismeno-c" ∉ act_2015_40_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

end SkLaw.VerifyGaps
