import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090

/-!
# SkLaw.VerifyGaps.Gap051: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 3 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2004_217_sorted : act_2004_217_anchorTree.isSorted = true := by decide

theorem act_2004_217_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.pismeno-b.bod-8", .between [false, false, false, false, false, false, false]), ("paragraf-20", .between [false, false, false, false, false, false, false]), ("paragraf-24", .between [false, false, false, false, false, false, false]), ("paragraf-24.odsek-1", .between [false, false, false, false, false, false, false]), ("paragraf-29", .between [false, false, false, false, false, false, false]), ("paragraf-4.odsek-2", .between [false, false, false, false, false, false, false]), ("paragraf-7", .between [false, false, false, false, false, false, false]), ("paragraf-9.odsek-5", .between [false, false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2004_217_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_217_sorted (by decide)

theorem act_2004_98_sorted : act_2004_98_anchorTree.isSorted = true := by decide

theorem act_2004_98_gaps_not_mem :
    ∀ p ∈ ([("paragraf-22.odsek-15.pismeno-b", .between [false, true, false, false, false, false]), ("paragraf-6.odsek-1.pismeno-a", .between [true, true, true, false, true, true, true, true, true, true]), ("paragraf-7.odsek-2", .between [true, true, true, true, false, false, false]), ("paragraf-7.odsek-4.pismeno-a", .between [true, true, true, true, false, false, false]), ("paragraf-8.odsek-2", .between [true, true, true, true, false, false, false, true, false, false, false]), ("paragraf-9", .between [true, true, true, true, false, false, false, true, false, false, false]), ("paragraf-9a.odsek-1", .between [true, true, true, true, false, false, false, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2004_98_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_98_sorted (by decide)

theorem act_2004_220_sorted : act_2004_220_anchorTree.isSorted = true := by decide

theorem act_2004_220_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9.odsek-4.pismeno-a", .between [true, true, false, true, true, false, true, false]), ("prilohy.priloha-priloha_c_2_k_zakonu_c_220_2004_z_z.oznacenie", .aboveMax)] : List (String × GapWitness)),
      p.1 ∉ act_2004_220_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_220_sorted (by decide)

end SkLaw.VerifyGaps
