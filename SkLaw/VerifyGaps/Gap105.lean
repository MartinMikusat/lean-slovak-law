import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard139
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard142

/-!
# SkLaw.VerifyGaps.Gap105: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 8 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2018_92_sorted : act_2018_92_anchorTree.isSorted = true := by decide

theorem act_2018_92_gaps_not_mem :
    ∀ p ∈ ([("prilohy.priloha-prilohak_vyhlaske_c_92_2018_z_z", .aboveMax)] : List (String × GapWitness)),
      p.1 ∉ act_2018_92_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2018_92_sorted (by decide)

theorem act_2018_112_not_mem_0 : "paragraf-6.odsek-1.pismeno-c.bod-5" ∉ act_2018_112_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2018_133_sorted : act_2018_133_anchorTree.isSorted = true := by decide

theorem act_2018_133_gaps_not_mem :
    ∀ p ∈ ([("paragraf-29", .between [false, false, false, false, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2018_133_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2018_133_sorted (by decide)

theorem act_2018_137_not_mem_0 : "paragraf-29.odsek-3" ∉ act_2018_137_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2018_139_not_mem_0 : "paragraf-157.odsek-3" ∉ act_2018_139_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2018_139_not_mem_1 : "paragraf-34.odsek-11.pismeno-b" ∉ act_2018_139_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2018_170_sorted : act_2018_170_anchorTree.isSorted = true := by decide

theorem act_2018_170_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5.odsek-8", .between [true, false, true, true, true, false, false, true]), ("paragraf-7.odsek-1.pismeno-d", .between [true])] : List (String × GapWitness)),
      p.1 ∉ act_2018_170_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2018_170_sorted (by decide)

theorem act_2018_228_sorted : act_2018_228_anchorTree.isSorted = true := by decide

theorem act_2018_228_gaps_not_mem :
    ∀ p ∈ ([("paragraf-27", .between [true, false, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2018_228_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2018_228_sorted (by decide)

theorem act_2018_403_sorted : act_2018_403_anchorTree.isSorted = true := by decide

theorem act_2018_403_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11.odsek-1.pismeno-a", .between [false, true, false, false]), ("paragraf-11.odsek-7", .between [false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2018_403_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2018_403_sorted (by decide)

end SkLaw.VerifyGaps
