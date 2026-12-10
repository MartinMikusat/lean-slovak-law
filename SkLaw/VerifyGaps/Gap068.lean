import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104

/-!
# SkLaw.VerifyGaps.Gap068: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 3 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2007_39_sorted : act_2007_39_anchorTree.isSorted = true := by decide

theorem act_2007_39_gaps_not_mem :
    ∀ p ∈ ([("paragraf-21.odsek-2.pismeno-a", .between [false, false, false, true, true, true, true, false, false, true, true, true]), ("paragraf-37b.odsek-7", .between [false, true, false, true, false, false, true, true, true, false, false]), ("paragraf-4.odsek-1.pismeno-d", .between [false, true, false, true, true, true, true, true, true, true, false]), ("paragraf-44.odsek-1.pismeno-a", .between [false, true, true, true, false, false, true, true, false, true, true, true]), ("paragraf-47.odsek-6", .between [false, true, true, true, true, true, false, false, true, false, true]), ("paragraf-53.pismeno-d", .between [true, false, true, false, false, false, false, true, false, true, true, true]), ("paragraf-53.pismeno-e", .between [true, false, true, false, false, false, false, true, false, true, true, true]), ("paragraf-53.pismeno-g", .between [true, false, true, false, false, false, false, true, false, true, true, true]), ("paragraf-7.odsek-2.pismeno-d", .between [true, false, true, true, true]), ("paragraf-7.odsek-2.pismeno-d.bod-2", .between [true, false, true, true, true]), ("paragraf-7.odsek-2.pismeno-m", .between [true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2007_39_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2007_39_sorted (by decide)

theorem act_2007_53_sorted : act_2007_53_anchorTree.isSorted = true := by decide

theorem act_2007_53_gaps_not_mem :
    ∀ p ∈ ([("prilohy.priloha-priloha_c_3_k_nariadeniu_vlady_c_53_2007_z_z.oznacenie", .aboveMax)] : List (String × GapWitness)),
      p.1 ∉ act_2007_53_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2007_53_sorted (by decide)

theorem act_2007_343_sorted : act_2007_343_anchorTree.isSorted = true := by decide

theorem act_2007_343_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, false, false, false, false, false, false]), ("paragraf-11.odsek-6", .between [false, false, false, false, false, false, false]), ("paragraf-17.odsek-5", .between [false, false, false, false, false, false, false]), ("paragraf-2.odsek-1", .between [false, false, false, false, false, false, false]), ("paragraf-2.odsek-14", .between [false, false, false, false, false, false, false]), ("paragraf-2.odsek-17", .between [false, false, false, false, false, false, false]), ("paragraf-2.odsek-3", .between [false, false, false, false, false, false, false]), ("paragraf-3", .between [false, false, false, false, false, true, true]), ("paragraf-34", .between [false, false, false, false, false, true, true]), ("paragraf-36", .between [false, false, false, false, false, true, true]), ("paragraf-37", .between [false, false, false, false, false, true, true]), ("paragraf-38", .between [false, false, false, false, false, true, true]), ("paragraf-39", .between [false, false, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2007_343_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2007_343_sorted (by decide)

end SkLaw.VerifyGaps
