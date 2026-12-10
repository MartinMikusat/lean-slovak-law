import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131

/-!
# SkLaw.VerifyGaps.Gap096: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 6 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2015_99_sorted : act_2015_99_anchorTree.isSorted = true := by decide

theorem act_2015_99_gaps_not_mem :
    ∀ p ∈ ([("paragraf-19.odsek-5", .between [false, false, false, true, false, true, false]), ("paragraf-19.odsek-6", .between [false, false, false, true, false, true, false]), ("paragraf-25", .between [false, false, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2015_99_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2015_99_sorted (by decide)

theorem act_2015_160_not_mem_0 : "paragraf-20.pismeno-e" ∉ act_2015_160_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2015_161_not_mem_0 : "paragraf-279" ∉ act_2015_161_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2015_161_not_mem_1 : "paragraf-286" ∉ act_2015_161_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2015_170_sorted : act_2015_170_anchorTree.isSorted = true := by decide

theorem act_2015_170_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4", .between [true, true, false, false, true, true]), ("paragraf-5.odsek-5.pismeno-b", .between [true, true, false, false, true, true]), ("paragraf-6", .between [true, true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2015_170_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2015_170_sorted (by decide)

theorem act_2015_198_sorted : act_2015_198_anchorTree.isSorted = true := by decide

theorem act_2015_198_gaps_not_mem :
    ∀ p ∈ ([("paragraf-18.odsek-1.pismeno-d", .between [false, false, true, true]), ("paragraf-19.odsek-2.pismeno-e", .between [false, true, false, true, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2015_198_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2015_198_sorted (by decide)

theorem act_2015_272_not_mem_0 : "paragraf-3a" ∉ act_2015_272_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

end SkLaw.VerifyGaps
