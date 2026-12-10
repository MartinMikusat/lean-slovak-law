import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard092

/-!
# SkLaw.VerifyGaps.Gap055: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 2 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2004_576_sorted : act_2004_576_anchorTree.isSorted = true := by decide

theorem act_2004_576_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11.odsek-8.pismeno-g", .between [false, false, false]), ("paragraf-3.odsek-10", .between [false, true, true, false, false, false, true, true, true, true, false]), ("paragraf-35", .between [false, true, true, false, true, true, true, false, false, false]), ("paragraf-37.odsek-2", .between [false, true, true, false, true, true, true, false, false, false]), ("paragraf-45.odsek-3.pismeno-g", .between [true, false, false, false, true, false, false, false, false, false, true]), ("paragraf-45.odsek-9", .between [true, false, false, false, true, false, false, true, true, true, false]), ("prilohy.priloha-priloha_c_2_k_zakonu_c_576_2004_z_z_v_zneni_zakona_c_662_2007_z_z.op-narodne_registre_a_zistovania_s_uvedenim_zoznamu_osobnych_udajov_ucelu_ich_spracovavania_a_okruhu_dotknutych_osob.op-bod_5a", .between [true, true, true, true, true, true, false]), ("prilohy.priloha-priloha_c_2_k_zakonu_c_576_2004_z_z_v_zneni_zakona_c_662_2007_z_z.oznacenie", .between [true, true, true, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2004_576_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_576_sorted (by decide)

theorem act_2004_577_sorted : act_2004_577_anchorTree.isSorted = true := by decide

theorem act_2004_577_gaps_not_mem :
    ∀ p ∈ ([("paragraf-38.odsek-11", .between [false, true, false, false, true]), ("paragraf-38.odsek-3.pismeno-e", .between [false, true, false, true, false, false]), ("paragraf-4.odsek-2", .between [true, false, false, false, true, true, false, false, false]), ("paragraf-4.odsek-3", .between [true, false, false, false, true, true, false, false, false]), ("paragraf-5.odsek-2", .between [true, false, true, false, true, true, true]), ("paragraf-5.odsek-3", .between [true, false, true, false, true, true, true]), ("paragraf-6.odsek-3", .between [true, false, true, false, true, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2004_577_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_577_sorted (by decide)

end SkLaw.VerifyGaps
