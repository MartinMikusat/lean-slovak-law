import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard083

/-!
# SkLaw.VerifyGaps.Gap044: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 9 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2003_190_sorted : act_2003_190_anchorTree.isSorted = true := by decide

theorem act_2003_190_gaps_not_mem :
    ∀ p ∈ ([("paragraf-59", .between [true, false, false, true, true, false, true, true, true, true, false]), ("prilohy.priloha-priloha_c_6_k_zakonu_c_190_2003_z_z.op-druhy_zbrane_hlavne_casti_zbrane_sucasti_zbrane_druhy_streliva_komponenty_streliva_druhy_striel.op-odrazka_a.op-pismeno_a", .between [true, true, true, true, true, true, true, true]), ("prilohy.priloha-priloha_c_6_k_zakonu_c_190_2003_z_z.op-druhy_zbrane_hlavne_casti_zbrane_sucasti_zbrane_druhy_streliva_komponenty_streliva_druhy_striel.op-odrazka_a.op-pismeno_d", .between [true, true, true, true, true, true, true, true]), ("prilohy.priloha-priloha_c_6_k_zakonu_c_190_2003_z_z.op-druhy_zbrane_hlavne_casti_zbrane_sucasti_zbrane_druhy_streliva_komponenty_streliva_druhy_striel.op-odrazka_a.op-pismeno_k", .between [true, true, true, true, true, true, true, true]), ("prilohy.priloha-priloha_c_6_k_zakonu_c_190_2003_z_z.op-druhy_zbrane_hlavne_casti_zbrane_sucasti_zbrane_druhy_streliva_komponenty_streliva_druhy_striel.op-odrazka_a.op-pismeno_l", .between [true, true, true, true, true, true, true, true]), ("prilohy.priloha-priloha_c_6_k_zakonu_c_190_2003_z_z.op-druhy_zbrane_hlavne_casti_zbrane_sucasti_zbrane_druhy_streliva_komponenty_streliva_druhy_striel.op-odrazka_a.op-pismeno_q", .between [true, true, true, true, true, true, true, true]), ("prilohy.priloha-priloha_c_6_k_zakonu_c_190_2003_z_z.op-druhy_zbrane_hlavne_casti_zbrane_sucasti_zbrane_druhy_streliva_komponenty_streliva_druhy_striel.op-odrazka_d.op-pismeno_a", .between [true, true, true, true, true, true, true, true]), ("prilohy.priloha-priloha_c_6_k_zakonu_c_190_2003_z_z.op-druhy_zbrane_hlavne_casti_zbrane_sucasti_zbrane_druhy_streliva_komponenty_streliva_druhy_striel.op-odrazka_d.op-pismeno_c", .between [true, true, true, true, true, true, true, true]), ("prilohy.priloha-priloha_c_6_k_zakonu_c_190_2003_z_z.op-druhy_zbrane_hlavne_casti_zbrane_sucasti_zbrane_druhy_streliva_komponenty_streliva_druhy_striel.op-odrazka_d.op-pismeno_d", .between [true, true, true, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2003_190_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_190_sorted (by decide)

theorem act_2003_213_sorted : act_2003_213_anchorTree.isSorted = true := by decide

theorem act_2003_213_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2003_213_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_213_sorted (by decide)

theorem act_2003_245_sorted : act_2003_245_anchorTree.isSorted = true := by decide

theorem act_2003_245_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.odsek-4", .between [false, false, false, false, false, false, false, false]), ("paragraf-20.odsek-3.pismeno-g", .between [false, false, false, false, false, false, false, false]), ("paragraf-23", .between [false, false, false, false, false, false, false, false]), ("paragraf-28", .between [false, false, false, false, false, false, false, false]), ("paragraf-28.odsek-1.pismeno-c", .between [false, false, false, false, false, false, false, false]), ("paragraf-5", .between [false, false, false, false, false, false, false, false]), ("paragraf-6", .between [false, false, false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2003_245_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_245_sorted (by decide)

theorem act_2003_278_sorted : act_2003_278_anchorTree.isSorted = true := by decide

theorem act_2003_278_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false, false, false, false]), ("paragraf-17", .between [false, false, false, false, false, true, true, true]), ("paragraf-4.odsek-4", .between [false, false, false, false, true, false, true]), ("paragraf-5", .between [false, false, false, false, true, true, false]), ("paragraf-7", .between [false, false, false, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2003_278_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_278_sorted (by decide)

theorem act_2003_280_not_mem_0 : "paragraf-14.odsek-8.pismeno-c.bod-1.bod-1_1" ∉ act_2003_280_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2003_301_sorted : act_2003_301_anchorTree.isSorted = true := by decide

theorem act_2003_301_gaps_not_mem :
    ∀ p ∈ ([("paragraf-7", .between [true, true, false, false, false, false, false]), ("paragraf-7.odsek-6", .between [true, true, false, false, false, false, false]), ("paragraf-8", .between [true, true, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2003_301_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_301_sorted (by decide)

theorem act_2003_307_sorted : act_2003_307_anchorTree.isSorted = true := by decide

theorem act_2003_307_gaps_not_mem :
    ∀ p ∈ ([("prilohy.priloha-priloha_c_2_k_nariadeniu_vlady_c_307_2003_z_z.op-vymena_zivocisnych_produktov.op-cast_a", .between [true, true, true, true, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2003_307_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_307_sorted (by decide)

theorem act_2003_309_sorted : act_2003_309_anchorTree.isSorted = true := by decide

theorem act_2003_309_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9.odsek-2", .between [true, false, false, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2003_309_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_309_sorted (by decide)

theorem act_2003_313_not_mem_0 : "paragraf-14.odsek-2" ∉ act_2003_313_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2003_313_not_mem_1 : "paragraf-19" ∉ act_2003_313_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

end SkLaw.VerifyGaps
