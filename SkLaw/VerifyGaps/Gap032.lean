import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075

/-!
# SkLaw.VerifyGaps.Gap032: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 14 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1998_73_not_mem_0 : "paragraf-211.odsek-2" ∉ act_1998_73_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_1998_73_not_mem_1 : "paragraf-33f.odsek-1" ∉ act_1998_73_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_1998_332_sorted : act_1998_332_anchorTree.isSorted = true := by decide

theorem act_1998_332_gaps_not_mem :
    ∀ p ∈ ([("paragraf-27", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1998_332_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1998_332_sorted (by decide)

theorem act_1999_160_sorted : act_1999_160_anchorTree.isSorted = true := by decide

theorem act_1999_160_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1999_160_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1999_160_sorted (by decide)

theorem act_1999_184_sorted : act_1999_184_anchorTree.isSorted = true := by decide

theorem act_1999_184_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1999_184_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1999_184_sorted (by decide)

theorem act_1999_298_sorted : act_1999_298_anchorTree.isSorted = true := by decide

theorem act_1999_298_gaps_not_mem :
    ∀ p ∈ ([("paragraf-44", .between [false, true, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1999_298_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1999_298_sorted (by decide)

theorem act_2000_136_sorted : act_2000_136_anchorTree.isSorted = true := by decide

theorem act_2000_136_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.odsek-2", .between [true, false, true, false, false, false, true]), ("paragraf-2.odsek-3", .between [true, false, true, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2000_136_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2000_136_sorted (by decide)

theorem act_2000_17_sorted : act_2000_17_anchorTree.isSorted = true := by decide

theorem act_2000_17_gaps_not_mem :
    ∀ p ∈ ([("paragraf-65.odsek-13", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2000_17_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2000_17_sorted (by decide)

theorem act_2000_18_sorted : act_2000_18_anchorTree.isSorted = true := by decide

theorem act_2000_18_gaps_not_mem :
    ∀ p ∈ ([("paragraf-65.odsek-13", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2000_18_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2000_18_sorted (by decide)

theorem act_2000_19_sorted : act_2000_19_anchorTree.isSorted = true := by decide

theorem act_2000_19_gaps_not_mem :
    ∀ p ∈ ([("paragraf-65.odsek-13", .between [false, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2000_19_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2000_19_sorted (by decide)

theorem act_2000_2_sorted : act_2000_2_anchorTree.isSorted = true := by decide

theorem act_2000_2_gaps_not_mem :
    ∀ p ∈ ([("paragraf-65.odsek-13", .between [true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2000_2_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2000_2_sorted (by decide)

theorem act_2000_24_sorted : act_2000_24_anchorTree.isSorted = true := by decide

theorem act_2000_24_gaps_not_mem :
    ∀ p ∈ ([("paragraf-65.odsek-13", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2000_24_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2000_24_sorted (by decide)

theorem act_2000_329_sorted : act_2000_329_anchorTree.isSorted = true := by decide

theorem act_2000_329_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13", .between [false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2000_329_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2000_329_sorted (by decide)

theorem act_2000_66_sorted : act_2000_66_anchorTree.isSorted = true := by decide

theorem act_2000_66_gaps_not_mem :
    ∀ p ∈ ([("paragraf-65.odsek-13", .between [false, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2000_66_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2000_66_sorted (by decide)

theorem act_2000_338_not_mem_0 : "paragraf-22.odsek-17" ∉ act_2000_338_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

end SkLaw.VerifyGaps
