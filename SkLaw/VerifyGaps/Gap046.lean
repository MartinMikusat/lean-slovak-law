import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086

/-!
# SkLaw.VerifyGaps.Gap046: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 7 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2003_463_sorted : act_2003_463_anchorTree.isSorted = true := by decide

theorem act_2003_463_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6.pismeno-a", .between [true])] : List (String × GapWitness)),
      p.1 ∉ act_2003_463_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_463_sorted (by decide)

theorem act_2003_516_sorted : act_2003_516_anchorTree.isSorted = true := by decide

theorem act_2003_516_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.odsek-1.pismeno-c", .between [false, false, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2003_516_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_516_sorted (by decide)

theorem act_2003_523_sorted : act_2003_523_anchorTree.isSorted = true := by decide

theorem act_2003_523_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.odsek-5.pismeno-b", .between [false, false, false]), ("paragraf-2.odsek-6", .between [false, false, false]), ("paragraf-22", .between [false, false, false]), ("paragraf-23.odsek-1.pismeno-a", .between [false, false, false]), ("paragraf-25.odsek-3", .between [false, false, false]), ("paragraf-36.odsek-1", .between [false, false, false]), ("paragraf-37", .between [false, false, false]), ("paragraf-4", .between [false, false, false]), ("paragraf-48.odsek-4", .between [false, false, false]), ("paragraf-53", .between [false, false, false]), ("paragraf-6.odsek-1.pismeno-a", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2003_523_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_523_sorted (by decide)

theorem act_2003_549_sorted : act_2003_549_anchorTree.isSorted = true := by decide

theorem act_2003_549_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17", .between [false, false, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2003_549_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_549_sorted (by decide)

theorem act_2003_553_not_mem_0 : "paragraf-23" ∉ act_2003_553_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2003_553_not_mem_1 : "paragraf-23.odsek-3" ∉ act_2003_553_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2003_586_not_mem_0 : "paragraf-85" ∉ act_2003_586_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2003_594_sorted : act_2003_594_anchorTree.isSorted = true := by decide

theorem act_2003_594_gaps_not_mem :
    ∀ p ∈ ([("paragraf-109", .between [false, false, false, false, false, false, false, false, false]), ("paragraf-11", .between [false, false, false, false, false, false, false, false, false]), ("paragraf-110", .between [false, false, false, false, false, false, false, false, false]), ("paragraf-20.odsek-3", .between [false, false, false, false, false, true, true, true]), ("paragraf-3", .between [false, false, false, false, false, true, true, true]), ("paragraf-3.odsek-1", .between [false, false, false, false, false, true, true, true]), ("paragraf-3.odsek-2.pismeno-b", .between [false, false, false, false, false, true, true, true]), ("paragraf-35", .between [false, false, false, false, false, true, true, true]), ("paragraf-36", .between [false, false, false, false, false, true, true, true]), ("paragraf-4", .between [false, false, false, false, false, true, true, true]), ("paragraf-4.odsek-6", .between [false, false, false, false, false, true, true, true]), ("paragraf-4.odsek-7", .between [false, false, false, false, false, true, true, true]), ("paragraf-40", .between [false, false, false, false, false, true, true, true]), ("paragraf-40.odsek-5", .between [false, false, false, false, false, true, true, true]), ("paragraf-41.odsek-8", .between [false, false, false, false, false, true, true, true]), ("paragraf-43", .between [false, false, false, false, false, true, true, true]), ("paragraf-44", .between [false, false, false, false, false, true, true, true]), ("paragraf-5", .between [false, false, false, false, false, true, true, true]), ("paragraf-5.pismeno-j", .between [false, false, false, false, false, true, true, true]), ("paragraf-5.pismeno-n", .between [false, false, false, false, false, true, true, true]), ("paragraf-6.odsek-10", .between [false, false, false, false, false, true, true, true]), ("paragraf-6.odsek-11", .between [false, false, false, false, false, true, true, true]), ("paragraf-75", .between [false, false, false, true, false, false, false, true, false]), ("paragraf-90", .between [false, false, false, true, false, false, false, true, false]), ("paragraf-95.odsek-1.pismeno-a", .between [false, false, false, true, false, false, false, true, false]), ("paragraf-98.odsek-3", .between [false, false, false, true, false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2003_594_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_594_sorted (by decide)

end SkLaw.VerifyGaps
