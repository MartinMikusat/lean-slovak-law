import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073

/-!
# SkLaw.VerifyGaps.Gap031: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 12 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1996_386_sorted : act_1996_386_anchorTree.isSorted = true := by decide

theorem act_1996_386_gaps_not_mem :
    ∀ p ∈ ([("paragraf-18.odsek-1", .between [false, false, false, true, true, false]), ("paragraf-6.odsek-3", .between [false, false, true, true, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1996_386_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1996_386_sorted (by decide)

theorem act_1997_147_sorted : act_1997_147_anchorTree.isSorted = true := by decide

theorem act_1997_147_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9.odsek-2", .between [true, true, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1997_147_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1997_147_sorted (by decide)

theorem act_1997_211_sorted : act_1997_211_anchorTree.isSorted = true := by decide

theorem act_1997_211_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6.odsek-3", .between [false, true, false, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1997_211_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1997_211_sorted (by decide)

theorem act_1997_213_sorted : act_1997_213_anchorTree.isSorted = true := by decide

theorem act_1997_213_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.odsek-3", .between [false, true, false, false, true, true, true, false]), ("paragraf-2.odsek-3.pismeno-a", .between [false, true, false, false, true, true, true, false]), ("paragraf-9.odsek-2", .between [true, true, false, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1997_213_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1997_213_sorted (by decide)

theorem act_1997_313_sorted : act_1997_313_anchorTree.isSorted = true := by decide

theorem act_1997_313_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1.odsek-1.pismeno-a", .between [false, false, false, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1997_313_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1997_313_sorted (by decide)

theorem act_1997_360_sorted : act_1997_360_anchorTree.isSorted = true := by decide

theorem act_1997_360_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1.odsek-1.pismeno-a", .between [false, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1997_360_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1997_360_sorted (by decide)

theorem act_1997_64_sorted : act_1997_64_anchorTree.isSorted = true := by decide

theorem act_1997_64_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, false, false, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1997_64_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1997_64_sorted (by decide)

theorem act_1997_80_sorted : act_1997_80_anchorTree.isSorted = true := by decide

theorem act_1997_80_gaps_not_mem :
    ∀ p ∈ ([("paragraf-30.odsek-1.pismeno-b", .between [false, true, true, false, false, false, false, true]), ("paragraf-30.odsek-2.pismeno-b", .between [false, true, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1997_80_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1997_80_sorted (by decide)

theorem act_1998_139_not_mem_0 : "prilohy.priloha-priloha_c_1_k_zakonu_c_139_1998_z_z.op-zoznam_omamnych_a_psychotropnych_latok_zaradenych_do_i_ii_a_iii_skupiny.op-odrazka_1" ∉ act_1998_139_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_1998_143_not_mem_0 : "paragraf-27.odsek-3" ∉ act_1998_143_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_1998_238_sorted : act_1998_238_anchorTree.isSorted = true := by decide

theorem act_1998_238_gaps_not_mem :
    ∀ p ∈ ([("paragraf-49.odsek-1", .between [true, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1998_238_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1998_238_sorted (by decide)

theorem act_1998_253_sorted : act_1998_253_anchorTree.isSorted = true := by decide

theorem act_1998_253_gaps_not_mem :
    ∀ p ∈ ([("paragraf-23b.odsek-1.pismeno-d.bod-16", .between [true, false, true, false, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1998_253_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1998_253_sorted (by decide)

end SkLaw.VerifyGaps
