import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard112

/-!
# SkLaw.VerifyGaps.Gap077: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 2 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2009_492_not_mem_0 : "paragraf-34.text.pismeno-d" ∉ act_2009_492_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2009_492_not_mem_1 : "paragraf-52.odsek-3.pismeno-a" ∉ act_2009_492_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2009_506_not_mem_0 : "paragraf-9" ∉ act_2009_506_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

end SkLaw.VerifyGaps
