import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088

/-!
# SkLaw.VerifyGaps.Gap048: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 5 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2003_600_sorted : act_2003_600_anchorTree.isSorted = true := by decide

theorem act_2003_600_gaps_not_mem :
    ∀ p ∈ ([("paragraf-8.odsek-1.pismeno-b", .between [true, false, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2003_600_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_600_sorted (by decide)

theorem act_2003_601_sorted : act_2003_601_anchorTree.isSorted = true := by decide

theorem act_2003_601_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5.odsek-2.pismeno-a", .between [true, false, false, false, false, true, false]), ("paragraf-5.odsek-2.pismeno-b", .between [true, false, false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2003_601_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_601_sorted (by decide)

theorem act_2003_608_sorted : act_2003_608_anchorTree.isSorted = true := by decide

theorem act_2003_608_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4.odsek-1.pismeno-b", .between [false, true, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2003_608_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_608_sorted (by decide)

theorem act_2004_22_sorted : act_2004_22_anchorTree.isSorted = true := by decide

theorem act_2004_22_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6", .between [false, true, true, true, true, false, false]), ("paragraf-6.odsek-1", .between [false, true, true, true, true, false, false]), ("paragraf-6.odsek-4", .between [false, true, true, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2004_22_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_22_sorted (by decide)

theorem act_2004_43_sorted : act_2004_43_anchorTree.isSorted = true := by decide

theorem act_2004_43_gaps_not_mem :
    ∀ p ∈ ([("paragraf-111", .between [false, false, false, true, false, true, false, true, true, false]), ("paragraf-111.odsek-1", .between [false, false, false, true, false, true, false, true, true, false]), ("paragraf-123g.odsek-2", .between [false, false, true, true, true, false, false, true, true, true, true, false]), ("paragraf-14.odsek-5", .between [false, true, false, false, false, false, true, false, true, true, true, false]), ("paragraf-27.odsek-10.pismeno-c", .between [false, true, false, false, true, true, true, false, false, false, true, true]), ("paragraf-33.odsek-2.pismeno-a", .between [false, true, false, true, false, true, false, false, true, true, false]), ("paragraf-33.odsek-2.pismeno-b", .between [false, true, false, true, false, true, false, false, true, true, false]), ("paragraf-33a.odsek-2.pismeno-a", .between [false, true, false, true, false, true, false, true, true, false, false, true]), ("paragraf-33a.odsek-2.pismeno-b", .between [false, true, false, true, false, true, false, true, true, false, false, true]), ("paragraf-88a", .between [true, true, false, false, true, true, false, false, false, true, true, false]), ("paragraf-94.odsek-12", .between [true, true, false, true, false, false, true, true, true, false, true]), ("paragraf-94.odsek-14", .between [true, true, false, true, false, false, true, true, true, false, true]), ("paragraf-94.odsek-6", .between [true, true, false, true, false, true, false, true, false, false]), ("prilohy.priloha-priloha_c_1_k_zakonu_c_43_2004_z_z.oznacenie", .between [true, true, true, true, true, true, true, false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2004_43_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_43_sorted (by decide)

end SkLaw.VerifyGaps
