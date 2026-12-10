import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111

/-!
# SkLaw.VerifyGaps.Gap076: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 5 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2009_317_sorted : act_2009_317_anchorTree.isSorted = true := by decide

theorem act_2009_317_gaps_not_mem :
    ∀ p ∈ ([("paragraf-46.odsek-5", .between [false, true, true, false, true, true, true, true, true, true, true]), ("paragraf-47.odsek-2.pismeno-a.bod-1", .between [false, true, true, true, false, false, false, true, true]), ("paragraf-47.odsek-2.pismeno-a.bod-2", .between [false, true, true, true, false, false, false, true, true]), ("paragraf-8.odsek-1.pismeno-c", .between [true, false, true, true, true, true, true, false, true, false]), ("paragraf-8.odsek-4.pismeno-a", .between [true, true, false, false, false, false, false, false, false, true, true]), ("paragraf-8.odsek-4.pismeno-b", .between [true, true, false, false, false, false, false, false, false, true, true]), ("paragraf-8.odsek-4.pismeno-c", .between [true, true, false, false, false, false, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2009_317_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2009_317_sorted (by decide)

theorem act_2009_344_not_mem_0 : "paragraf-51.odsek-4.pismeno-c" ∉ act_2009_344_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2009_344_not_mem_1 : "paragraf-71.odsek-1.pismeno-a.bod-6.pismeno-b" ∉ act_2009_344_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2009_445_sorted : act_2009_445_anchorTree.isSorted = true := by decide

theorem act_2009_445_gaps_not_mem :
    ∀ p ∈ ([("paragraf-41.odsek-3", .between [true, false, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2009_445_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2009_445_sorted (by decide)

theorem act_2009_461_not_mem_0 : "prilohy.priloha-1.nadpis" ∉ act_2009_461_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2009_466_sorted : act_2009_466_anchorTree.isSorted = true := by decide

theorem act_2009_466_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-a.odsek-9", .between [false, true, false, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2009_466_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2009_466_sorted (by decide)

end SkLaw.VerifyGaps
