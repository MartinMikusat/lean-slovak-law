import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard126

/-!
# SkLaw.VerifyGaps.Gap090: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 7 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2013_305_sorted : act_2013_305_anchorTree.isSorted = true := by decide

theorem act_2013_305_gaps_not_mem :
    ∀ p ∈ ([("paragraf-22a.odsek-3.pismeno-b", .between [false, false, true, true, true, true, true, true, true]), ("paragraf-22aa", .between [false, false, true, true, true, true, true, true, true]), ("paragraf-22b", .between [false, false, true, true, true, true, true, true, true]), ("paragraf-31.odsek-3", .between [false, true, true, false, true, false, false, true, false, true, true]), ("paragraf-48.odsek-7", .between [true, false, false, false, true, true, true, false, false]), ("paragraf-5.odsek-6.pismeno-b", .between [true, false, false, true, false, true, false, true, true, true]), ("paragraf-5.odsek-7", .between [true, false, false, true, false, true, false, true, true, true, true]), ("paragraf-59.odsek-1.pismeno-j", .between [true, false, true, false, true, true, true, false, false, true, false]), ("paragraf-59.odsek-1.pismeno-k", .between [true, false, true, false, true, true, true, false, false, true, false]), ("paragraf-7.odsek-4", .between [true, true, false, false, false, true, false, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2013_305_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2013_305_sorted (by decide)

theorem act_2013_358_sorted : act_2013_358_anchorTree.isSorted = true := by decide

theorem act_2013_358_gaps_not_mem :
    ∀ p ∈ ([("paragraf-96.odsek-10", .between [true, true, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2013_358_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2013_358_sorted (by decide)

theorem act_2013_402_sorted : act_2013_402_anchorTree.isSorted = true := by decide

theorem act_2013_402_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6.odsek-2", .between [false, true, true, false, true, false, false, false, false]), ("paragraf-6.odsek-3", .between [false, true, true, false, true, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2013_402_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2013_402_sorted (by decide)

theorem act_2013_417_not_mem_0 : "paragraf-16.odsek-1.pismeno-b" ∉ act_2013_417_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2013_417_not_mem_1 : "paragraf-16.odsek-2" ∉ act_2013_417_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2013_474_not_mem_0 : "paragraf-22.odsek-4.pismeno-b" ∉ act_2013_474_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2014_1_not_mem_0 : "paragraf-22.odsek-6.pismeno-j" ∉ act_2014_1_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2014_140_sorted : act_2014_140_anchorTree.isSorted = true := by decide

theorem act_2014_140_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5.odsek-2", .between [false, true, false, false, false, false, false]), ("paragraf-6.odsek-4", .between [false, true, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2014_140_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2014_140_sorted (by decide)

end SkLaw.VerifyGaps
