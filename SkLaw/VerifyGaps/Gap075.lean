import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard110

/-!
# SkLaw.VerifyGaps.Gap075: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 6 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2009_274_not_mem_0 : "prilohy.priloha-1.np-1" ∉ act_2009_274_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2009_274_not_mem_1 : "prilohy.priloha-1.text" ∉ act_2009_274_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2009_292_sorted : act_2009_292_anchorTree.isSorted = true := by decide

theorem act_2009_292_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3", .between [false, false, false, false, false, false]), ("paragraf-7.odsek-2", .between [false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2009_292_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2009_292_sorted (by decide)

theorem act_2009_300_sorted : act_2009_300_anchorTree.isSorted = true := by decide

theorem act_2009_300_gaps_not_mem :
    ∀ p ∈ ([("paragraf-35", .between [true, false, false, true, false, false, true, false, false]), ("prilohy.priloha-priloha_c_1_k_vyhlaske_c_300_2009_z_z.op-vyhotovenie_a_obsah_vysledneho_operatu_podrobnych_geodetickych_bodov.op-bod_2_1", .between [true, true, true, true, true, false, false, false, true, true]), ("prilohy.priloha-priloha_c_1_k_vyhlaske_c_300_2009_z_z.op-vyhotovenie_a_obsah_vysledneho_operatu_podrobnych_geodetickych_bodov.op-bod_2_4.op-pismeno_b", .between [true, true, true, true, true, false, false, false, true, true]), ("prilohy.priloha-priloha_c_1_k_vyhlaske_c_300_2009_z_z.op-vyhotovenie_a_obsah_vysledneho_operatu_podrobnych_geodetickych_bodov.op-bod_2_5", .between [true, true, true, true, true, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2009_300_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2009_300_sorted (by decide)

theorem act_2009_309_sorted : act_2009_309_anchorTree.isSorted = true := by decide

theorem act_2009_309_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14a.odsek-7.pismeno-b", .between [false, false, true, false, true, true, false, true, true, false]), ("paragraf-19b.odsek-1.pismeno-s", .between [false, true, true, true, true, false, true, true, false, false]), ("paragraf-2.odsek-1.pismeno-a.bod-5", .between [false, true, true, true, true, false, true, true, true, false, true]), ("paragraf-2.odsek-7.pismeno-f", .between [true, false, false, true, false, false, false, false, false, true, true]), ("paragraf-3.odsek-4.pismeno-h", .between [true, false, false, true, false, true, true, false]), ("paragraf-3.odsek-4.pismeno-i", .between [true, false, false, true, false, true, true, false]), ("paragraf-5.odsek-14", .between [true, false, true, true, false, true, false, false, true, true, true, true]), ("prilohy.priloha-priloha_c_1_k_zakonu_c_309_2009_z_z_v_zneni_zakona_c_492_2010_z_z.oznacenie", .between [true, true, true, true, true, true, true, false, false, false, false]), ("prilohy.priloha-priloha_c_1a_k_zakonu_c_309_2009_z_z", .between [true, true, true, true, true, true, true, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2009_309_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2009_309_sorted (by decide)

theorem act_2009_313_not_mem_0 : "paragraf-9.odsek-1.pismeno-g" ∉ act_2009_313_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2009_314_sorted : act_2009_314_anchorTree.isSorted = true := by decide

theorem act_2009_314_gaps_not_mem :
    ∀ p ∈ ([("prilohy.priloha-1.np-1", .between [false, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2009_314_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2009_314_sorted (by decide)

end SkLaw.VerifyGaps
