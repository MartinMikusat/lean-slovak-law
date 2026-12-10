import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard116

/-!
# SkLaw.VerifyGaps.Gap081: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2011_203_not_mem_0 : "paragraf-4.odsek-2.pismeno-c" ∉ act_2011_203_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2011_203_not_mem_1 : "paragraf-9.odsek-5" ∉ act_2011_203_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

end SkLaw.VerifyGaps
