import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061

/-!
# SkLaw.VerifyGaps.Gap021: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 9 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1991_330_sorted : act_1991_330_anchorTree.isSorted = true := by decide

theorem act_1991_330_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14.odsek-12", .between [false, false, false, true, true, false, true, false, true, false, true]), ("paragraf-15.odsek-1", .between [false, false, false, true, true, true, false, true, true, true]), ("paragraf-15.odsek-2", .between [false, false, false, true, true, true, false, true, true, true]), ("paragraf-16", .between [false, false, false, true, true, true, false, true, true, true]), ("paragraf-16.odsek-3", .between [false, false, false, true, true, true, false, true, true, true]), ("paragraf-29", .between [false, false, true, true, true, true, true, false, true, false]), ("paragraf-29.odsek-1", .between [false, false, true, true, true, true, true, false, true, false]), ("paragraf-34.odsek-3.pismeno-a", .between [false, true, false, false, true, false]), ("paragraf-34.odsek-3.pismeno-d", .between [false, true, false, false, true, false]), ("paragraf-43.odsek-1.pismeno-e", .between [false, true, true, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1991_330_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_330_sorted (by decide)

theorem act_1991_343_sorted : act_1991_343_anchorTree.isSorted = true := by decide

theorem act_1991_343_gaps_not_mem :
    ∀ p ∈ ([("paragraf-102", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1991_343_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_343_sorted (by decide)

theorem act_1991_367_sorted : act_1991_367_anchorTree.isSorted = true := by decide

theorem act_1991_367_gaps_not_mem :
    ∀ p ∈ ([("paragraf-39", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_367_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_367_sorted (by decide)

theorem act_1991_390_sorted : act_1991_390_anchorTree.isSorted = true := by decide

theorem act_1991_390_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false, false, false]), ("paragraf-10", .between [false, false, false, false, false, false, false]), ("paragraf-11", .between [false, false, false, false, false, false, false]), ("paragraf-12", .between [false, false, false, false, false, false, false]), ("paragraf-13", .between [false, false, false, false, false, false, false]), ("paragraf-14", .between [false, false, false, false, false, false, false]), ("paragraf-16", .between [false, false, false, false, false, true]), ("paragraf-18", .between [false, false, false, false, true, false, true, false]), ("paragraf-20", .between [false, false, false, true, false, false, true, true]), ("paragraf-21", .between [false, false, false, true, false, false, true, true]), ("paragraf-22", .between [false, false, false, true, false, false, true, true]), ("paragraf-25", .between [false, false, false, true, false, true, true, true]), ("paragraf-27", .between [false, false, false, true, false, true, true, true]), ("paragraf-28", .between [false, false, false, true, true, true]), ("paragraf-29", .between [false, false, false, true, true, true]), ("paragraf-31", .between [false, false, true, false, true, false, false, true]), ("paragraf-31b", .between [false, false, true, false, true, true, true, true]), ("paragraf-32", .between [false, false, true, false, true, true, true, true]), ("paragraf-33", .between [false, false, true, false, true, true, true, true]), ("paragraf-35a", .between [false, false, true, true, false, true, true, true]), ("paragraf-36", .between [false, false, true, true, false, true, true, true]), ("paragraf-37", .between [false, false, true, true, false, true, true, true]), ("paragraf-38", .between [false, false, true, true, false, true, true, true]), ("paragraf-4", .between [false, false, true, true, true, true]), ("paragraf-40", .between [false, false, true, true, true, true]), ("paragraf-41", .between [false, false, true, true, true, true]), ("paragraf-42", .between [false, false, true, true, true, true]), ("paragraf-43", .between [false, false, true, true, true, true]), ("paragraf-44", .between [false, false, true, true, true, true]), ("paragraf-45", .between [false, false, true, true, true, true]), ("paragraf-46", .between [false, false, true, true, true, true]), ("paragraf-9", .between [false, true, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_390_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_390_sorted (by decide)

theorem act_1991_399_sorted : act_1991_399_anchorTree.isSorted = true := by decide

theorem act_1991_399_gaps_not_mem :
    ∀ p ∈ ([("paragraf-29", .between [true, false, false, true, false, true, false]), ("paragraf-31", .between [true, false, true, false, true, true, false, true]), ("paragraf-45", .between [true, false, true, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1991_399_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_399_sorted (by decide)

theorem act_1991_426_sorted : act_1991_426_anchorTree.isSorted = true := by decide

theorem act_1991_426_gaps_not_mem :
    ∀ p ∈ ([("paragraf-246", .between [false, true, true, false, true, false, true]), ("paragraf-279", .between [false, true, true, false, true, false, true]), ("paragraf-293", .between [false, true, true, false, true, false, true]), ("paragraf-32", .between [false, true, true, true, false, true]), ("paragraf-57", .between [true, false, true]), ("paragraf-65", .between [true, false, true, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_426_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_426_sorted (by decide)

theorem act_1991_436_sorted : act_1991_436_anchorTree.isSorted = true := by decide

theorem act_1991_436_gaps_not_mem :
    ∀ p ∈ ([("paragraf-201", .between [false, false, true, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_436_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_436_sorted (by decide)

theorem act_1991_451_sorted : act_1991_451_anchorTree.isSorted = true := by decide

theorem act_1991_451_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, false, true, true, false, false]), ("paragraf-13", .between [false, false, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_451_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_451_sorted (by decide)

theorem act_1991_455_sorted : act_1991_455_anchorTree.isSorted = true := by decide

theorem act_1991_455_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1.odsek-2", .between [false, false, false, false, false, false, false, false]), ("paragraf-22.odsek-3", .between [false, false, false, true, false, true, true, true, true, true]), ("paragraf-22.odsek-4", .between [false, false, false, true, false, true, true, true, true, true]), ("paragraf-26", .between [false, false, false, true, true, false, true, false, false]), ("paragraf-27.odsek-2", .between [false, false, false, true, true, false, true, false, false]), ("paragraf-27.odsek-3", .between [false, false, false, true, true, false, true, false, false]), ("paragraf-41", .between [false, false, true, true, true, false, true, false, false, false]), ("paragraf-52.odsek-3", .between [false, true, false, true, true, false, false, true, false, true]), ("paragraf-53.nadpis", .between [false, true, false, true, true, false, false, true, false, true]), ("paragraf-56.odsek-1", .between [false, true, false, true, true, false, false, true, false, true]), ("paragraf-56.odsek-2", .between [false, true, false, true, true, false, false, true, false, true]), ("paragraf-57.odsek-6", .between [false, true, false, true, true, true, false, false, true, false]), ("paragraf-66b.odsek-4", .between [false, true, true, true, true, true, false, true, false, false, true]), ("prilohy.priloha-priloha_c_2_zakona_c_455_1991_zb.oznacenie", .between [true, true, true, true, true, false, true, false]), ("prilohy.priloha-priloha_c_3_k_zakonu_c_455_1991_zb_v_zneni_neskorsich_predpisov.oznacenie", .between [true, true, true, true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_455_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_455_sorted (by decide)

end SkLaw.VerifyGaps
