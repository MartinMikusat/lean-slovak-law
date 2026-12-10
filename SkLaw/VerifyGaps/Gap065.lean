import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100

/-!
# SkLaw.VerifyGaps.Gap065: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 4 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2005_305_sorted : act_2005_305_anchorTree.isSorted = true := by decide

theorem act_2005_305_gaps_not_mem :
    ∀ p ∈ ([("paragraf-47a.odsek-4", .between [false, true, false, true, true, true, false, false, false, false]), ("paragraf-53.odsek-4.pismeno-c", .between [false, true, true, false, true, true, false, false, true, false, true]), ("paragraf-53.odsek-4.pismeno-e", .between [false, true, true, false, true, true, false, false, true, false, true]), ("paragraf-53a.odsek-1", .between [false, true, true, false, true, true, false, true, false, true, false]), ("paragraf-54.odsek-7", .between [false, true, true, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2005_305_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2005_305_sorted (by decide)

theorem act_2005_340_sorted : act_2005_340_anchorTree.isSorted = true := by decide

theorem act_2005_340_gaps_not_mem :
    ∀ p ∈ ([("predpis.clanok-1", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2005_340_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2005_340_sorted (by decide)

theorem act_2005_473_sorted : act_2005_473_anchorTree.isSorted = true := by decide

theorem act_2005_473_gaps_not_mem :
    ∀ p ∈ ([("paragraf-19.odsek-12", .between [false, false, false, true, true, false, false, false, true]), ("paragraf-20.odsek-5", .between [false, false, true, false, false, false, false, true, false]), ("paragraf-20.odsek-6", .between [false, false, true, false, false, false, false, true, false]), ("paragraf-40.odsek-5", .between [false, true, false, true, true, false, true, false, false, true]), ("paragraf-93.odsek-6", .between [true, true, false, true, true, false, false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2005_473_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2005_473_sorted (by decide)

theorem act_2005_538_not_mem_0 : "paragraf-15.odsek-5" ∉ act_2005_538_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

end SkLaw.VerifyGaps
