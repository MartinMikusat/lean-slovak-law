import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard127

/-!
# SkLaw.VerifyGaps.Gap091: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 6 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2014_180_not_mem_0 : "paragraf-99" ∉ act_2014_180_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2014_255_sorted : act_2014_255_anchorTree.isSorted = true := by decide

theorem act_2014_255_gaps_not_mem :
    ∀ p ∈ ([("paragraf-19aa.odsek-42", .between [false, true, false, false, true, false]), ("paragraf-19ab.odsek-47", .between [false, true, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2014_255_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2014_255_sorted (by decide)

theorem act_2014_292_sorted : act_2014_292_anchorTree.isSorted = true := by decide

theorem act_2014_292_gaps_not_mem :
    ∀ p ∈ ([("paragraf-41a", .between [false, true, false, true, true, false, false, true, false, true, true]), ("paragraf-41a.odsek-1", .between [false, true, false, true, true, false, false, true, false, true, true]), ("paragraf-41a.odsek-2", .between [false, true, false, true, true, false, false, true, false, true, true]), ("paragraf-41a.odsek-3", .between [false, true, false, true, true, false, false, true, false, true, true]), ("paragraf-41a.odsek-4", .between [false, true, false, true, true, false, false, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2014_292_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2014_292_sorted (by decide)

theorem act_2014_295_sorted : act_2014_295_anchorTree.isSorted = true := by decide

theorem act_2014_295_gaps_not_mem :
    ∀ p ∈ ([("paragraf-266", .between [true, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2014_295_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2014_295_sorted (by decide)

theorem act_2014_321_sorted : act_2014_321_anchorTree.isSorted = true := by decide

theorem act_2014_321_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15.odsek-7", .between [false, false, true, false, false, true, false, false]), ("paragraf-4.odsek-1.pismeno-c", .between [true, false, false, false, true, true, false, true, false, false]), ("paragraf-4.odsek-1.pismeno-d", .between [true, false, false, false, true, true, false, true, false, false]), ("paragraf-4.odsek-1.pismeno-e", .between [true, false, false, false, true, true, false, true, false, false]), ("paragraf-5.odsek-3.pismeno-a", .between [true, false, false, true, false, true, false, false, true, true, true]), ("paragraf-5.odsek-3.pismeno-c", .between [true, false, false, true, false, true, false, false, true, true, true]), ("paragraf-6.odsek-5", .between [true, false, false, true, false, true, true, false, false, false, true]), ("paragraf-9.odsek-1.pismeno-a", .between [true, false, true, false, false, true, false, true, false, false]), ("paragraf-9.odsek-1.pismeno-b", .between [true, false, true, false, false, true, false, true, false, false]), ("paragraf-9.odsek-2", .between [true, false, true, false, false, true, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2014_321_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2014_321_sorted (by decide)

theorem act_2014_355_sorted : act_2014_355_anchorTree.isSorted = true := by decide

theorem act_2014_355_gaps_not_mem :
    ∀ p ∈ ([("paragraf-211b.odsek-2", .between [false])] : List (String × GapWitness)),
      p.1 ∉ act_2014_355_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2014_355_sorted (by decide)

end SkLaw.VerifyGaps
