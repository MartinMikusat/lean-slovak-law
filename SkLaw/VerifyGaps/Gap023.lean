import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063

/-!
# SkLaw.VerifyGaps.Gap023: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 16 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1991_553_sorted : act_1991_553_anchorTree.isSorted = true := by decide

theorem act_1991_553_gaps_not_mem :
    ∀ p ∈ ([("paragraf-30", .between [true, false, true, false, true, true, false, true]), ("paragraf-47", .between [true, false, true, true, true, false, false]), ("paragraf-49", .between [true, false, true, true, true, false, false]), ("paragraf-50", .between [true, true, false, false, false, false, true, false]), ("paragraf-70", .between [true, true, false, false, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_553_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_553_sorted (by decide)

theorem act_1991_564_sorted : act_1991_564_anchorTree.isSorted = true := by decide

theorem act_1991_564_gaps_not_mem :
    ∀ p ∈ ([("paragraf-75", .between [true, true, false, true, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1991_564_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_564_sorted (by decide)

theorem act_1991_568_not_mem_0 : "paragraf-32" ∉ act_1991_568_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_1991_568_not_mem_1 : "paragraf-36" ∉ act_1991_568_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_1991_570_sorted : act_1991_570_anchorTree.isSorted = true := by decide

theorem act_1991_570_gaps_not_mem :
    ∀ p ∈ ([("paragraf-61", .between [true, false, true, false, false]), ("paragraf-62", .between [true, false, true, false, false]), ("paragraf-65", .between [true, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_570_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_570_sorted (by decide)

theorem act_1991_578_sorted : act_1991_578_anchorTree.isSorted = true := by decide

theorem act_1991_578_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-5", .between [true, false]), ("paragraf-4.odsek-3", .between [true, false, true, false, false, false]), ("paragraf-6", .between [true, false, true, false, false, false]), ("paragraf-7", .between [true, false, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_578_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_578_sorted (by decide)

theorem act_1991_579_sorted : act_1991_579_anchorTree.isSorted = true := by decide

theorem act_1991_579_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, false, false, true, false, true]), ("paragraf-13", .between [false, false, false, true, false, true]), ("paragraf-32", .between [false, false, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1991_579_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_579_sorted (by decide)

theorem act_1991_582_sorted : act_1991_582_anchorTree.isSorted = true := by decide

theorem act_1991_582_gaps_not_mem :
    ∀ p ∈ ([("paragraf-102f", .between [false, false, false, false, false, true, true, false, false]), ("paragraf-142", .between [false, false, true, true, false, false, false]), ("paragraf-143", .between [false, false, true, true, false, false, false]), ("paragraf-145b", .between [false, false, true, true, false, false, false]), ("paragraf-148", .between [false, false, true, true, false, false, false]), ("paragraf-150", .between [false, false, true, true, false, false, false, true, true, false]), ("paragraf-153", .between [false, false, true, true, false, false, false, true, true, false]), ("paragraf-154", .between [false, false, true, true, false, false, false, true, true, false]), ("paragraf-28a", .between [false, true, false, false, true]), ("paragraf-56a", .between [true, false, false, false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1991_582_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_582_sorted (by decide)

theorem act_1992_115_sorted : act_1992_115_anchorTree.isSorted = true := by decide

theorem act_1992_115_gaps_not_mem :
    ∀ p ∈ ([("paragraf-114", .between [false, false, false, true, true]), ("paragraf-119", .between [false, false, false, true, true]), ("paragraf-121", .between [false, false, false, true, true]), ("paragraf-13", .between [false, false, false, true, true]), ("paragraf-24", .between [false, true, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_115_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_115_sorted (by decide)

theorem act_1992_124_sorted : act_1992_124_anchorTree.isSorted = true := by decide

theorem act_1992_124_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.text.pismeno-c", .between [false, true, true, true, false, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_124_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_124_sorted (by decide)

theorem act_1992_17_sorted : act_1992_17_anchorTree.isSorted = true := by decide

theorem act_1992_17_gaps_not_mem :
    ∀ p ∈ ([("paragraf-20.odsek-1", .between [false, true, false, false, false, true, false]), ("paragraf-20.odsek-2", .between [false, true, false, false, false, true, false]), ("paragraf-21.odsek-1", .between [false, true, false, false, false, true, false]), ("paragraf-26.odsek-1", .between [false, true, false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_17_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_17_sorted (by decide)

theorem act_1992_19_sorted : act_1992_19_anchorTree.isSorted = true := by decide

theorem act_1992_19_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_19_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_19_sorted (by decide)

theorem act_1992_34_sorted : act_1992_34_anchorTree.isSorted = true := by decide

theorem act_1992_34_gaps_not_mem :
    ∀ p ∈ ([("paragraf-21", .between [false, true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_34_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_34_sorted (by decide)

theorem act_1992_35_sorted : act_1992_35_anchorTree.isSorted = true := by decide

theorem act_1992_35_gaps_not_mem :
    ∀ p ∈ ([("paragraf-45", .between [true, false, true, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_35_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_35_sorted (by decide)

theorem act_1992_37_sorted : act_1992_37_anchorTree.isSorted = true := by decide

theorem act_1992_37_gaps_not_mem :
    ∀ p ∈ ([("paragraf-128", .between [false, false, false, false, false, true, true, true, false]), ("paragraf-138", .between [false, false, false, false, true, true, false, true, true]), ("paragraf-146", .between [false, false, false, true, false, false, false, false]), ("paragraf-266", .between [false, false, true, true, false, true, true, false]), ("paragraf-267", .between [false, false, true, true, false, true, true, false]), ("paragraf-268", .between [false, false, true, true, false, true, true, false]), ("paragraf-321", .between [false, true, false, false, true, false, false, false, true]), ("paragraf-326", .between [false, true, false, false, true, false, false, false, true]), ("paragraf-327", .between [false, true, false, false, true, false, false, false, true]), ("paragraf-328", .between [false, true, false, false, true, false, false, false, true]), ("paragraf-328b", .between [false, true, false, false, true, false, false, false, true]), ("paragraf-329", .between [false, true, false, false, true, false, false, false, true]), ("paragraf-331", .between [false, true, false, false, true, false, true, false, true]), ("paragraf-333", .between [false, true, false, false, true, false, true, false, true]), ("paragraf-336b", .between [false, true, false, false, true, false, true, false, true]), ("paragraf-336f", .between [false, true, false, false, true, false, true, false, true]), ("paragraf-337", .between [false, true, false, false, true, false, true, false, true]), ("paragraf-341", .between [false, true, false, false, true, true, false, false, true]), ("paragraf-343", .between [false, true, false, false, true, true, false, false, true]), ("paragraf-345", .between [false, true, false, false, true, true, false, false, true]), ("paragraf-347", .between [false, true, false, false, true, true, false, false, true]), ("paragraf-374", .between [false, true, false, true, true, false, false, true]), ("paragraf-374a", .between [false, true, false, true, true, false, false, true]), ("paragraf-73a", .between [true, true, true, false, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_37_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_37_sorted (by decide)

theorem act_1992_41_sorted : act_1992_41_anchorTree.isSorted = true := by decide

theorem act_1992_41_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false, false, false, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_41_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_41_sorted (by decide)

theorem act_1992_64_sorted : act_1992_64_anchorTree.isSorted = true := by decide

theorem act_1992_64_gaps_not_mem :
    ∀ p ∈ ([("paragraf-45", .between [false, true, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_64_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_64_sorted (by decide)

end SkLaw.VerifyGaps
