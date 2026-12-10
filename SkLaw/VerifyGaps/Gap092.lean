import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard128

/-!
# SkLaw.VerifyGaps.Gap092: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 3 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2014_371_sorted : act_2014_371_anchorTree.isSorted = true := by decide

theorem act_2014_371_gaps_not_mem :
    ∀ p ∈ ([("paragraf-31a.odsek-17", .between [false, false, true, true, false, true, false, true, false, false, true, true]), ("paragraf-72", .between [true, false, true, false, true, false, false, true, true, false, true]), ("paragraf-85.odsek-7", .between [true, false, true, true, false, true, false, true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2014_371_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2014_371_sorted (by decide)

theorem act_2014_380_sorted : act_2014_380_anchorTree.isSorted = true := by decide

theorem act_2014_380_gaps_not_mem :
    ∀ p ∈ ([("paragraf-8.odsek-3.pismeno-b", .between [true, true, false, true, false, true]), ("paragraf-8.odsek-3.pismeno-c", .between [true, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2014_380_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2014_380_sorted (by decide)

theorem act_2014_396_sorted : act_2014_396_anchorTree.isSorted = true := by decide

theorem act_2014_396_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11.odsek-1.pismeno-a", .between [false]), ("paragraf-11.odsek-7", .between [false])] : List (String × GapWitness)),
      p.1 ∉ act_2014_396_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2014_396_sorted (by decide)

end SkLaw.VerifyGaps
