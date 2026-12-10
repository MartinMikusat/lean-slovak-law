import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard091

/-!
# SkLaw.VerifyGaps.Gap053: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 4 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2004_364_sorted : act_2004_364_anchorTree.isSorted = true := by decide

theorem act_2004_364_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11.odsek-4.pismeno-j", .between [false, false, false, false, false, true, false, false, true, false, true, true]), ("paragraf-31.odsek-4.pismeno-a.bod-6", .between [false, true, false, false, false, false, false, false, true, false]), ("paragraf-4.odsek-14.pismeno-e", .between [false, true, false, true, false, false, true, false, true, true, false]), ("paragraf-63.odsek-4.pismeno-b", .between [true, false, false, true, true, true, false, true]), ("paragraf-81.odsek-1.pismeno-k", .between [true, true, false, false, false, true, true, true, false]), ("paragraf-81.odsek-4", .between [true, true, false, false, true, false, false, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2004_364_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_364_sorted (by decide)

theorem act_2004_371_sorted : act_2004_371_anchorTree.isSorted = true := by decide

theorem act_2004_371_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14a", .between [false, false, false, false, false, false, true, false, true]), ("paragraf-7", .between [true, true, true, false]), ("paragraf-9", .between [true, true, true, false]), ("paragraf-9.odsek-2", .between [true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2004_371_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_371_sorted (by decide)

theorem act_2004_377_sorted : act_2004_377_anchorTree.isSorted = true := by decide

theorem act_2004_377_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3", .between [true, false, false, false, false, false, true]), ("paragraf-4", .between [true, false, false, false, false, false, true]), ("paragraf-4.odsek-5", .between [true, false, false, false, false, false, true]), ("paragraf-5", .between [true, false, false, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2004_377_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_377_sorted (by decide)

theorem act_2004_382_sorted : act_2004_382_anchorTree.isSorted = true := by decide

theorem act_2004_382_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17.odsek-3.pismeno-c", .between [false, false, true, false, false, false, false, true, false]), ("paragraf-17.odsek-3.pismeno-d", .between [false, false, true, false, false, false, false, true, false]), ("paragraf-2.odsek-7.pismeno-b", .between [false, false, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2004_382_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_382_sorted (by decide)

end SkLaw.VerifyGaps
