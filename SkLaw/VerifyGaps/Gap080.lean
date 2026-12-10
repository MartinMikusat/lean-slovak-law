import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard115

/-!
# SkLaw.VerifyGaps.Gap080: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 9 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2010_296_not_mem_0 : "prilohy.priloha-priloha_c_3_k_nariadeniu_vlady_c_296_2010_z_z.op-sustava_specializacnych_odborov_a_sustava_certifikovanych_pracovnych_cinnosti.op-odrazka_k.op-odsek_1.op-bod_2" ∉ act_2010_296_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2010_335_sorted : act_2010_335_anchorTree.isSorted = true := by decide

theorem act_2010_335_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4.odsek-1", .between [true, false, true]), ("paragraf-4.odsek-2", .between [true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2010_335_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2010_335_sorted (by decide)

theorem act_2010_337_sorted : act_2010_337_anchorTree.isSorted = true := by decide

theorem act_2010_337_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-4", .between [true, true, false, false]), ("paragraf-4.odsek-3", .between [true, true, false]), ("paragraf-5.odsek-3.pismeno-a", .between [true, true, false]), ("paragraf-6.odsek-4", .between [true, true, false]), ("paragraf-6.odsek-5", .between [true, true, false]), ("paragraf-7.odsek-4", .between [true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2010_337_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2010_337_sorted (by decide)

theorem act_2010_418_not_mem_0 : "prilohy.priloha-priloha_c_4_k_vyhlaske_c_418_2010_z_z.op-kriteria_vymedzenia_a_charakterizacie_utvarov_podzemnej_vody.op-odrazka_b.op-bod_1" ∉ act_2010_418_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2010_443_sorted : act_2010_443_anchorTree.isSorted = true := by decide

theorem act_2010_443_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.odsek-1.pismeno-o", .between [false, true, true, false, true, true, true, false, true]), ("paragraf-2.odsek-1.pismeno-o.bod-4", .between [false, true, true, false, true, true, true, false, true]), ("paragraf-2.odsek-1.pismeno-o.bod-5", .between [false, true, true, false, true, true, true, false, true]), ("paragraf-2.odsek-1.pismeno-p", .between [false, true, true, false, true, true, true, false, true]), ("paragraf-23.odsek-2", .between [true, false, false, true, true, false, false, true, false]), ("paragraf-3.pismeno-c", .between [true, false, true, true, false, true, true]), ("paragraf-5.pismeno-c", .between [true, true, false, false, false, false]), ("paragraf-6", .between [true, true, false, false, false, false, true, false, false]), ("paragraf-7.pismeno-f", .between [true, true, false, false, false, true, false, true]), ("paragraf-8.odsek-1.pismeno-c", .between [true, true, false, false, false, true, true, false, true]), ("paragraf-8.odsek-16", .between [true, true, false, false, true, false, true]), ("paragraf-8.odsek-2.pismeno-b", .between [true, true, false, false, true, false, true, true]), ("paragraf-8.odsek-3.pismeno-c", .between [true, true, false, false, true, true, false, false]), ("paragraf-9", .between [true, true, false, true, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2010_443_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2010_443_sorted (by decide)

theorem act_2010_448_sorted : act_2010_448_anchorTree.isSorted = true := by decide

theorem act_2010_448_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6.odsek-8", .between [false, false, true, false, false, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2010_448_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2010_448_sorted (by decide)

theorem act_2010_524_sorted : act_2010_524_anchorTree.isSorted = true := by decide

theorem act_2010_524_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.odsek-1.pismeno-f", .between [false, false, false, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2010_524_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2010_524_sorted (by decide)

theorem act_2011_179_not_mem_0 : "paragraf-40.odsek-4" ∉ act_2011_179_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2011_73_sorted : act_2011_73_anchorTree.isSorted = true := by decide

theorem act_2011_73_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2011_73_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2011_73_sorted (by decide)

end SkLaw.VerifyGaps
