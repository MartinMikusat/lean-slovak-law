import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138

/-!
# SkLaw.VerifyGaps.Gap102: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 4 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2017_55_sorted : act_2017_55_anchorTree.isSorted = true := by decide

theorem act_2017_55_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12.odsek-3", .between [false, false, true, false, false, false, false, false, true, true, true]), ("paragraf-14.odsek-1.pismeno-a", .between [false, false, true, true, false, false, true, true, false, true]), ("paragraf-142.odsek-5", .between [false, false, true, true, false, true, true, false, false, false]), ("paragraf-143.odsek-3", .between [false, false, true, true, false, true, true, false, false, false, true]), ("paragraf-21.odsek-1.pismeno-h", .between [false, true, true, true, true, false, true, false, true, false, false]), ("paragraf-25", .between [false, true, true, true, true, true, false, true, false, true, false]), ("paragraf-26", .between [false, true, true, true, true, true, false, true, false, true, false]), ("paragraf-28", .between [false, true, true, true, true, true, false, true, false, true, false]), ("paragraf-38.odsek-11.pismeno-b", .between [true, false, false, false, true, false, false, true, false, false, false]), ("paragraf-44.odsek-3", .between [true, false, false, true, true, true, true, false, false, false, true, true]), ("paragraf-7.odsek-12", .between [true, false, true, true, true, false, true, false, false, true, false]), ("paragraf-9a", .between [true, true, false, true, false, true, true, true, false]), ("predpis.clanok-1.clanok-1", .between [true, true, true, false, true, false, false, false, false, true, true]), ("predpis.clanok-1.clanok-5", .between [true, true, true, false, true, false, false, false, false, true, true]), ("predpis.clanok-1.clanok-9", .between [true, true, true, false, true, false, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2017_55_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2017_55_sorted (by decide)

theorem act_2018_30_sorted : act_2018_30_anchorTree.isSorted = true := by decide

theorem act_2018_30_gaps_not_mem :
    ∀ p ∈ ([("paragraf-18a.odsek-10", .between [false, false, false, true, false]), ("paragraf-18a.odsek-5.pismeno-a", .between [false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2018_30_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2018_30_sorted (by decide)

theorem act_2018_56_not_mem_0 : "paragraf-4.odsek-5" ∉ act_2018_56_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2018_57_sorted : act_2018_57_anchorTree.isSorted = true := by decide

theorem act_2018_57_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false, false, false, true, false, false, true, false, true]), ("paragraf-2.odsek-2.pismeno-d", .between [false, false, true, false, true, false, true, false, true, false]), ("paragraf-4.odsek-2.pismeno-a", .between [true, false, true, false, false, false, true, true, true]), ("paragraf-4.odsek-2.pismeno-b", .between [true, false, true, false, false, false, true, true, true]), ("paragraf-4.odsek-4.pismeno-a", .between [true, false, true, false, true, false]), ("paragraf-4.odsek-4.pismeno-b", .between [true, false, true, false, true, false]), ("paragraf-4.odsek-5", .between [true, false, true, false, true, false, true, false, false]), ("paragraf-4.odsek-6.pismeno-a", .between [true, false, true, false, true, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2018_57_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2018_57_sorted (by decide)

end SkLaw.VerifyGaps
