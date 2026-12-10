import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134

/-!
# SkLaw.VerifyGaps.Gap099: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 7 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2015_357_not_mem_0 : "paragraf-4.odsek-4.pismeno-b" ∉ act_2015_357_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2015_357_not_mem_1 : "paragraf-4.odsek-4.pismeno-c" ∉ act_2015_357_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2015_359_not_mem_0 : "paragraf-15.odsek-9" ∉ act_2015_359_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2015_366_sorted : act_2015_366_anchorTree.isSorted = true := by decide

theorem act_2015_366_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6.odsek-2", .between [true, false, true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2015_366_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2015_366_sorted (by decide)

theorem act_2015_371_not_mem_0 : "paragraf-2.odsek-2" ∉ act_2015_371_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2015_371_not_mem_1 : "paragraf-3.odsek-2" ∉ act_2015_371_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2015_413_sorted : act_2015_413_anchorTree.isSorted = true := by decide

theorem act_2015_413_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11.odsek-7", .between [false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2015_413_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2015_413_sorted (by decide)

theorem act_2015_422_not_mem_0 : "paragraf-49.odsek-1.pismeno-d.bod-4" ∉ act_2015_422_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2015_423_not_mem_0 : "paragraf-2.odsek-16.pismeno-n" ∉ act_2015_423_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

end SkLaw.VerifyGaps
