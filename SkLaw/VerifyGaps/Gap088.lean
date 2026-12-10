import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard122
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124

/-!
# SkLaw.VerifyGaps.Gap088: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 8 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2012_314_sorted : act_2012_314_anchorTree.isSorted = true := by decide

theorem act_2012_314_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6.odsek-8", .between [true, false, true, false, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2012_314_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2012_314_sorted (by decide)

theorem act_2012_396_not_mem_0 : "paragraf-17.odsek-16" ∉ act_2012_396_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2012_414_sorted : act_2012_414_anchorTree.isSorted = true := by decide

theorem act_2012_414_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14.odsek-3.pismeno-a", .between [false, false, false, true, false, true, true, false, true, true, true]), ("paragraf-18.odsek-6.pismeno-a", .between [false, false, true, false, false, false, false]), ("paragraf-2.pismeno-aa", .between [false, false, true, true, false, false, false, false, false]), ("paragraf-24.odsek-1.pismeno-b", .between [false, true, false, false, true, false, true, false, false]), ("paragraf-24.odsek-15", .between [false, true, false, false, true, false, true, false, false, true]), ("paragraf-26.odsek-2.pismeno-a", .between [false, true, false, true, false, true, true]), ("paragraf-26a.odsek-1.pismeno-g", .between [false, true, false, true, true, false, false, false, true, false]), ("paragraf-26a.odsek-1.pismeno-j", .between [false, true, false, true, true, false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2012_414_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2012_414_sorted (by decide)

theorem act_2012_442_not_mem_0 : "paragraf-22b.odsek-3.pismeno-c" ∉ act_2012_442_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2012_442_not_mem_1 : "paragraf-8.odsek-9" ∉ act_2012_442_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2013_39_not_mem_0 : "paragraf-11.odsek-4.pismeno-d" ∉ act_2013_39_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2013_58_sorted : act_2013_58_anchorTree.isSorted = true := by decide

theorem act_2013_58_gaps_not_mem :
    ∀ p ∈ ([("prilohy.priloha-priloha_c_2_k_nariadeniu_vlady_c_58_2013_z_z", .between [true, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2013_58_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2013_58_sorted (by decide)

theorem act_2013_97_sorted : act_2013_97_anchorTree.isSorted = true := by decide

theorem act_2013_97_gaps_not_mem :
    ∀ p ∈ ([("paragraf-24a.odsek-3", .between [false, true, true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2013_97_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2013_97_sorted (by decide)

theorem act_2013_150_not_mem_0 : "paragraf-8.odsek-13" ∉ act_2013_150_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

end SkLaw.VerifyGaps
