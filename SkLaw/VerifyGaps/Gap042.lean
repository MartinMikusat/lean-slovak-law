import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard081

/-!
# SkLaw.VerifyGaps.Gap042: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 4 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2002_429_sorted : act_2002_429_anchorTree.isSorted = true := by decide

theorem act_2002_429_gaps_not_mem :
    ∀ p ∈ ([("paragraf-18a", .between [false, false, false, true, true, false, true, false, true, false, true]), ("paragraf-3.odsek-4.pismeno-e", .between [false, true, false, false, false, false, false, true, true, false, true]), ("paragraf-3.odsek-4.pismeno-o", .between [false, true, false, false, false, false, false, true, true, false, true]), ("paragraf-3.odsek-4.pismeno-p", .between [false, true, false, false, false, false, false, true, true, false, true]), ("paragraf-3.odsek-5", .between [false, true, false, false, false, false, false, true, true, false, true]), ("paragraf-3.odsek-6", .between [false, true, false, false, false, false, false, true, true, false, true]), ("paragraf-3.odsek-6.pismeno-g", .between [false, true, false, false, false, false, false, true, true, false, true]), ("paragraf-3.odsek-6.pismeno-h", .between [false, true, false, false, false, false, false, true, true, false, true]), ("paragraf-33", .between [false, true, false, false, false, true, true, true, false, false]), ("paragraf-36.odsek-3", .between [false, true, false, false, true, true]), ("paragraf-37c.odsek-2.pismeno-a", .between [false, true, false, true, false, false, false, true, false, true, false]), ("paragraf-39a", .between [false, true, false, true, true, false, true, false, false, false]), ("paragraf-49.odsek-1.pismeno-e", .between [true, false, false, false, false, true, true, false, true, true, false]), ("paragraf-49.odsek-11", .between [true, false, false, false, false, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2002_429_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_429_sorted (by decide)

theorem act_2002_431_sorted : act_2002_431_anchorTree.isSorted = true := by decide

theorem act_2002_431_gaps_not_mem :
    ∀ p ∈ ([("paragraf-19a", .between [false, false, true, false, false, false, false, false, false, false]), ("paragraf-20.odsek-9.pismeno-b", .between [false, false, true, true, false, true, false, false, false, false, false]), ("paragraf-25.odsek-1.pismeno-h.bod-3", .between [true, false, false, false, true, false, false, true, true, false]), ("paragraf-25.odsek-1.pismeno-h.bod-4", .between [true, false, false, false, true, false, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2002_431_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_431_sorted (by decide)

theorem act_2002_442_not_mem_0 : "paragraf-6.odsek-13" ∉ act_2002_442_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2002_444_sorted : act_2002_444_anchorTree.isSorted = true := by decide

theorem act_2002_444_gaps_not_mem :
    ∀ p ∈ ([("paragraf-75.odsek-2", .between [true, true, true, false, false, false, true, false, true]), ("paragraf-83", .between [true, true, true, false, false, false, true, true, true]), ("paragraf-86", .between [true, true, true, false, false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2002_444_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_444_sorted (by decide)

end SkLaw.VerifyGaps
