import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard070

/-!
# SkLaw.VerifyGaps.Gap029: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 4 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1995_152_sorted : act_1995_152_anchorTree.isSorted = true := by decide

theorem act_1995_152_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13", .between [false, false, false, true, false, false, false, true, true]), ("paragraf-19.odsek-3.pismeno-d", .between [false, false, false, true, false, true, true]), ("paragraf-19.odsek-8.pismeno-a", .between [false, false, false, true, false, true, true, true, true, true]), ("paragraf-2.odsek-1", .between [false, false, false, true, true, false, false, false, false, true]), ("paragraf-2.odsek-31", .between [false, false, false, true, true, false, false, false, false, true]), ("paragraf-21.odsek-1.pismeno-e", .between [false, false, true, false, true, false, true, true, false, false]), ("paragraf-4.odsek-2.pismeno-g", .between [true, false, false, true, false, true, false, false, false, true]), ("paragraf-5.odsek-3.pismeno-f", .between [true, false, false, true, false, true, true, true, true]), ("paragraf-8.odsek-3", .between [true]), ("paragraf-9.odsek-6", .between [true, true, false, false, false, false, true, false, false, true]), ("paragraf-9.odsek-6.pismeno-c", .between [true, true, false, false, false, false, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1995_152_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1995_152_sorted (by decide)

theorem act_1995_162_sorted : act_1995_162_anchorTree.isSorted = true := by decide

theorem act_1995_162_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [false, false, false, true, false, false, false, true, true]), ("paragraf-16.odsek-4", .between [false, false, false, true, false, false, false, true, true]), ("paragraf-18.odsek-2.pismeno-e", .between [false, false, false, true, false, true, true, true, false, false]), ("paragraf-18.odsek-2.pismeno-j", .between [false, false, false, true, false, true, true, true, false, false]), ("paragraf-30.odsek-5.pismeno-a", .between [false, false, true, true, true, false, false, true, true, true]), ("paragraf-39.odsek-4", .between [false, true, false, true, true, false, false, false, true, true]), ("paragraf-52", .between [false, true, true, false, true, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1995_162_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1995_162_sorted (by decide)

theorem act_1995_180_sorted : act_1995_180_anchorTree.isSorted = true := by decide

theorem act_1995_180_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14.odsek-3", .between [false, false, true, false, true, false, false]), ("paragraf-17.odsek-2", .between [false, false, true, true, false, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1995_180_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1995_180_sorted (by decide)

theorem act_1995_215_sorted : act_1995_215_anchorTree.isSorted = true := by decide

theorem act_1995_215_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-1.pismeno-a", .between [true, false, false, true, true, false, true, false]), ("paragraf-3.odsek-1.pismeno-b", .between [true, false, false, true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1995_215_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1995_215_sorted (by decide)

end SkLaw.VerifyGaps
