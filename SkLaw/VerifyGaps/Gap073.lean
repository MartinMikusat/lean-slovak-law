import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard108

/-!
# SkLaw.VerifyGaps.Gap073: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 2 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2008_448_sorted : act_2008_448_anchorTree.isSorted = true := by decide

theorem act_2008_448_gaps_not_mem :
    ∀ p ∈ ([("paragraf-105a.odsek-2.pismeno-d.bod-4", .between [false, false, false, false, true, false, false, false, true]), ("paragraf-22.odsek-4.pismeno-a", .between [false, true, false, false, false, false, false, false, true, false, true, false]), ("paragraf-22.odsek-4.pismeno-b", .between [false, true, false, false, false, false, false, false, true, false, true, false]), ("paragraf-49.odsek-1", .between [false, true, true, false, true, false, true, false, false, true, false, true]), ("paragraf-49.odsek-11", .between [false, true, true, false, true, false, true, false, false, true, false, true]), ("paragraf-49.odsek-3", .between [false, true, true, false, true, false, true, false, false, true, false, true]), ("paragraf-49.odsek-5", .between [false, true, true, false, true, false, true, false, false, true, false, true]), ("paragraf-50", .between [false, true, true, false, true, false, true, false, true, false, false]), ("paragraf-51.pismeno-b", .between [false, true, true, false, true, false, true, false, true, false, false]), ("paragraf-71.odsek-4", .between [true, false, false, false, false, true, false, false, true, true, true, true]), ("paragraf-71.odsek-6", .between [true, false, false, false, false, true, false, false, true, true, true, true]), ("paragraf-71.odsek-7", .between [true, false, false, false, false, true, false, false, true, true, true, true]), ("paragraf-72.odsek-14", .between [true, false, false, false, false, true, false, true, true, false, true, true]), ("paragraf-72a", .between [true, false, false, false, true, false, true, false, false, false, false]), ("paragraf-72a.odsek-8", .between [true, false, false, false, true, false, true, false, false, false, false]), ("paragraf-74.odsek-7.pismeno-g", .between [true, false, false, true, true, false, true, false, false, true, false]), ("paragraf-74.odsek-7.pismeno-h", .between [true, false, false, true, true, false, true, false, false, true, false]), ("paragraf-78a.odsek-10", .between [true, false, true, false, false, false, true, false, false, true, true, true]), ("paragraf-78b.odsek-2.pismeno-c", .between [true, false, true, false, false, true, false, true, false, true]), ("paragraf-8.odsek-10", .between [true, false, true, true, false, false, false, false, true, false, false]), ("paragraf-8.odsek-8", .between [true, false, true, true, false, false, false, false, true, false, false]), ("paragraf-80.pismeno-c.bod-4", .between [true, false, true, true, false, false, false, true, false, false]), ("paragraf-92.odsek-11", .between [true, true, false, true, false, false, false, false, false, true, false, true]), ("paragraf-94d.odsek-2.pismeno-f", .between [true, true, false, true, true, true, true, false, true, true]), ("paragraf-99.odsek-5", .between [true, true, true, false, false, true, false, true, false, false, true, true]), ("prilohy.priloha-priloha_c_4_k_zakonu_c_448_2008_z_z.op-ukony_sebaobsluhy_ukony_starostlivosti_o_domacnost_a_zakladne_socialne_aktivity.op-cast_1", .between [true, true, true, true, true, false, true, true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2008_448_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2008_448_sorted (by decide)

theorem act_2008_476_sorted : act_2008_476_anchorTree.isSorted = true := by decide

theorem act_2008_476_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11.odsek-4.pismeno-a", .between [false, false, false, false, false]), ("paragraf-13", .between [false, false, false, false, false]), ("paragraf-2.odsek-1.pismeno-h", .between [false, false, false, false, false]), ("paragraf-8", .between [false, false, false, false, false]), ("paragraf-9.odsek-1", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2008_476_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2008_476_sorted (by decide)

end SkLaw.VerifyGaps
