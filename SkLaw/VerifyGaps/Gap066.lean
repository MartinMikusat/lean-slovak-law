import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101

/-!
# SkLaw.VerifyGaps.Gap066: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 5 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2005_543_not_mem_0 : "paragraf-179.odsek-3" ∉ act_2005_543_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2005_555_sorted : act_2005_555_anchorTree.isSorted = true := by decide

theorem act_2005_555_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9.odsek-1.pismeno-e.bod-1", .between [true, false, false, true, false, true]), ("paragraf-9.odsek-1.pismeno-e.bod-2", .between [true, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2005_555_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2005_555_sorted (by decide)

theorem act_2005_627_sorted : act_2005_627_anchorTree.isSorted = true := by decide

theorem act_2005_627_gaps_not_mem :
    ∀ p ∈ ([("paragraf-18.odsek-2", .between [false, false, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2005_627_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2005_627_sorted (by decide)

theorem act_2006_124_sorted : act_2006_124_anchorTree.isSorted = true := by decide

theorem act_2006_124_gaps_not_mem :
    ∀ p ∈ ([("paragraf-24", .between [false, true, true, false, false, false, true, false, true, true]), ("paragraf-24.odsek-10", .between [false, true, true, false, false, false, true, false, true, true]), ("paragraf-24.odsek-3", .between [false, true, true, false, false, false, true, false, true, true]), ("paragraf-24.odsek-9", .between [false, true, true, false, false, false, true, false, true, true]), ("paragraf-26", .between [false, true, true, false, false, false, true, true, true]), ("paragraf-26.odsek-1.pismeno-a", .between [false, true, true, false, false, false, true, true, true]), ("paragraf-26.odsek-3", .between [false, true, true, false, false, false, true, true, true]), ("paragraf-30.odsek-3.pismeno-c", .between [true, false, false, false, false, true, true, false, true, true]), ("paragraf-6.odsek-1.pismeno-h.bod-3", .between [true, false, true, false, true, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2006_124_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2006_124_sorted (by decide)

theorem act_2006_126_sorted : act_2006_126_anchorTree.isSorted = true := by decide

theorem act_2006_126_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-4.pismeno-a", .between [false, false, false, false, false, false]), ("paragraf-19.odsek-3", .between [false, false, false, false, false, false]), ("paragraf-3", .between [false, false, false, false, false, false]), ("paragraf-3.odsek-1", .between [false, false, false, false, false, false]), ("paragraf-3.odsek-1.pismeno-b", .between [false, false, false, false, false, false]), ("paragraf-3.odsek-1.pismeno-c", .between [false, false, false, false, false, false]), ("paragraf-30", .between [false, false, false, false, false, false]), ("paragraf-30.odsek-3.pismeno-h", .between [false, false, false, false, false, false]), ("paragraf-30.odsek-5.pismeno-c", .between [false, false, false, false, false, false]), ("paragraf-30.odsek-5.pismeno-d", .between [false, false, false, false, false, false]), ("paragraf-37", .between [false, false, false, false, false, false]), ("paragraf-4", .between [false, false, false, false, false, false]), ("paragraf-9", .between [false, false, false, false, false, true, true]), ("paragraf-9.odsek-6", .between [false, false, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2006_126_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2006_126_sorted (by decide)

end SkLaw.VerifyGaps
