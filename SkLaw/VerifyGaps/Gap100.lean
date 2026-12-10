import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135

/-!
# SkLaw.VerifyGaps.Gap100: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 6 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2015_440_not_mem_0 : "paragraf-100.odsek-1.pismeno-f" ∉ act_2015_440_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2015_440_not_mem_1 : "paragraf-34.odsek-6" ∉ act_2015_440_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2015_441_sorted : act_2015_441_anchorTree.isSorted = true := by decide

theorem act_2015_441_gaps_not_mem :
    ∀ p ∈ ([("paragraf-48.odsek-2.pismeno-g", .between [true, false, false, false, false, false, true]), ("paragraf-48.odsek-22", .between [true, false, false, false, false, false, true]), ("paragraf-60.odsek-2", .between [true, true, false, true, false, true]), ("paragraf-60.odsek-2.pismeno-a", .between [true, true, false, true, false, true]), ("paragraf-81.odsek-1.pismeno-d", .between [true, true, true, false, false, true, false]), ("paragraf-81.odsek-1.pismeno-e", .between [true, true, true, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2015_441_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2015_441_sorted (by decide)

theorem act_2016_11_sorted : act_2016_11_anchorTree.isSorted = true := by decide

theorem act_2016_11_gaps_not_mem :
    ∀ p ∈ ([("paragraf-34.odsek-10", .between [false, true, true, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2016_11_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2016_11_sorted (by decide)

theorem act_2016_44_sorted : act_2016_44_anchorTree.isSorted = true := by decide

theorem act_2016_44_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11d", .between [false, true, false, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2016_44_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2016_44_sorted (by decide)

theorem act_2016_119_sorted : act_2016_119_anchorTree.isSorted = true := by decide

theorem act_2016_119_gaps_not_mem :
    ∀ p ∈ ([("paragraf-56a", .between [true, false, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2016_119_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2016_119_sorted (by decide)

theorem act_2016_125_not_mem_0 : "paragraf-250l" ∉ act_2016_125_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

end SkLaw.VerifyGaps
