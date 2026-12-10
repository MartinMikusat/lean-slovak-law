import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard120

/-!
# SkLaw.VerifyGaps.Gap085: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 4 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2011_530_sorted : act_2011_530_anchorTree.isSorted = true := by decide

theorem act_2011_530_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16.odsek-15.pismeno-a", .between [false, false, false, true, true, true, false, false, true, false, true, true]), ("paragraf-19.odsek-6.pismeno-b", .between [false, false, true, false, true, true, false, true, true, true, true, true]), ("paragraf-47.odsek-1.pismeno-a", .between [false, true, true, false, true, true, false, true, false, true]), ("paragraf-47.odsek-2.pismeno-a", .between [false, true, true, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2011_530_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2011_530_sorted (by decide)

theorem act_2011_537_sorted : act_2011_537_anchorTree.isSorted = true := by decide

theorem act_2011_537_gaps_not_mem :
    ∀ p ∈ ([("paragraf-69.odsek-3.pismeno-f", .between [true, true, false, true, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2011_537_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2011_537_sorted (by decide)

theorem act_2012_20_sorted : act_2012_20_anchorTree.isSorted = true := by decide

theorem act_2012_20_gaps_not_mem :
    ∀ p ∈ ([("paragraf-7.odsek-2", .between [true])] : List (String × GapWitness)),
      p.1 ∉ act_2012_20_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2012_20_sorted (by decide)

theorem act_2012_56_sorted : act_2012_56_anchorTree.isSorted = true := by decide

theorem act_2012_56_gaps_not_mem :
    ∀ p ∈ ([("paragraf-21", .between [false, false, false, false, false, true, false, true, true, true]), ("paragraf-21.odsek-11", .between [false, false, false, false, false, true, false, true, true, true]), ("paragraf-30.odsek-1.pismeno-f", .between [false, false, true, false, false, true, true, false, true, true]), ("paragraf-41.odsek-1.pismeno-v", .between [false, true, true, false, false, true, false, false, true, true, true]), ("paragraf-43", .between [false, true, true, true, false, false, false, false, false]), ("paragraf-8", .between [true, true, false, true, true, true, true, true, true, false]), ("paragraf-9", .between [true, true, false, true, true, true, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2012_56_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2012_56_sorted (by decide)

end SkLaw.VerifyGaps
