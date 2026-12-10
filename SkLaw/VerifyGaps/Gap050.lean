import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard089

/-!
# SkLaw.VerifyGaps.Gap050: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 4 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2004_106_sorted : act_2004_106_anchorTree.isSorted = true := by decide

theorem act_2004_106_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15.odsek-10", .between [false, false, false, false, true, false, false, true, true, false, true, true]), ("paragraf-15.odsek-13", .between [false, false, false, false, true, false, false, true, true, false, true, true]), ("paragraf-15.odsek-3", .between [false, false, false, false, true, false, false, true, true, false, true, true]), ("paragraf-20.odsek-14.pismeno-b", .between [false, true, false, true, false, false, true]), ("paragraf-20.odsek-4.pismeno-a", .between [false, true, false, true, false, true, false, false, true, false, false]), ("paragraf-25.odsek-9", .between [false, true, true, false, true, false, false, false, false, false, true]), ("paragraf-41.odsek-2.pismeno-n", .between [true, false, false, true, false, true, true, true, false, true, false]), ("paragraf-9.odsek-32", .between [true, true, true, false, false, true, true, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2004_106_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_106_sorted (by decide)

theorem act_2004_199_sorted : act_2004_199_anchorTree.isSorted = true := by decide

theorem act_2004_199_gaps_not_mem :
    ∀ p ∈ ([("paragraf-31.odsek-1", .between [false, true, false, false, false, false, false, false, false, true, true]), ("paragraf-54.odsek-4", .between [false, true, true, false, false, false, true, false, false, true, true]), ("paragraf-66", .between [true, false, false, false, false, false, true, false, true, false]), ("paragraf-68", .between [true, false, false, false, false, false, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2004_199_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_199_sorted (by decide)

theorem act_2004_205_sorted : act_2004_205_anchorTree.isSorted = true := by decide

theorem act_2004_205_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.odsek-1.pismeno-e", .between [false, false, true, false, false, true, false, false]), ("paragraf-2.odsek-1.pismeno-f", .between [false, false, true, false, false, true, false, false]), ("paragraf-6.odsek-11", .between [false, true, false, true, false, true, false]), ("paragraf-6.odsek-13", .between [false, true, false, true, false, true, false]), ("paragraf-6.odsek-14", .between [false, true, false, true, false, true, false]), ("paragraf-6.odsek-8.pismeno-a", .between [false, true, true, true, true, false, true, true]), ("paragraf-6.odsek-8.pismeno-b", .between [false, true, true, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2004_205_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_205_sorted (by decide)

theorem act_2004_215_not_mem_0 : "paragraf-69a" ∉ act_2004_215_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

end SkLaw.VerifyGaps
