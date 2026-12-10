import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard146
import SkLaw.Acts.Shard147
import SkLaw.Acts.Shard148

/-!
# SkLaw.VerifyGaps.Gap107: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 7 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2019_361_sorted : act_2019_361_anchorTree.isSorted = true := by decide

theorem act_2019_361_gaps_not_mem :
    ∀ p ∈ ([("paragraf-55", .between [false, false, true, true, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2019_361_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2019_361_sorted (by decide)

theorem act_2020_103_sorted : act_2020_103_anchorTree.isSorted = true := by decide

theorem act_2020_103_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4.odsek-12", .between [true, false, true, true, true, true, false, true, true]), ("paragraf-4.odsek-7", .between [true, true, false, false, true, true, true, true, true]), ("paragraf-4.odsek-8.pismeno-a", .between [true, true, false, false, true, true, true, true, true]), ("paragraf-4.odsek-8.pismeno-b", .between [true, true, false, false, true, true, true, true, true]), ("paragraf-4.odsek-9", .between [true, true, false, false, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2020_103_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2020_103_sorted (by decide)

theorem act_2020_30_sorted : act_2020_30_anchorTree.isSorted = true := by decide

theorem act_2020_30_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6a", .between [true, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2020_30_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2020_30_sorted (by decide)

theorem act_2020_78_sorted : act_2020_78_anchorTree.isSorted = true := by decide

theorem act_2020_78_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17.odsek-2", .between [false, false, false, true, true, false, false, false, false, true]), ("paragraf-35a", .between [false, true, true, false, true, false, true, false, false, true, true]), ("prilohy.priloha-priloha_c_4_k_vyhlaske_c_78_2020_z_z", .between [true, true, true, false, false, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2020_78_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2020_78_sorted (by decide)

theorem act_2020_421_sorted : act_2020_421_anchorTree.isSorted = true := by decide

theorem act_2020_421_gaps_not_mem :
    ∀ p ∈ ([("predpis.clanok-1", .between [false, true, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2020_421_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2020_421_sorted (by decide)

theorem act_2021_170_sorted : act_2021_170_anchorTree.isSorted = true := by decide

theorem act_2021_170_gaps_not_mem :
    ∀ p ∈ ([("paragraf-28a.odsek-1", .between [false, true, false, false, true, true, false, true, false, false]), ("paragraf-28a.odsek-9", .between [false, true, false, false, true, true, false, true, false, false]), ("paragraf-51.odsek-10", .between [false, true, true, true, true, false, true, false]), ("paragraf-68", .between [false, true, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2021_170_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2021_170_sorted (by decide)

theorem act_2021_432_not_mem_0 : "paragraf-8.odsek-4" ∉ act_2021_432_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2021_432_not_mem_1 : "paragraf-8.odsek-5" ∉ act_2021_432_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

end SkLaw.VerifyGaps
