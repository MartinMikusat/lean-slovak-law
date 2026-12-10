import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard071

/-!
# SkLaw.VerifyGaps.Gap030: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 11 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1995_233_sorted : act_1995_233_anchorTree.isSorted = true := by decide

theorem act_1995_233_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16b", .between [false, false, true, true, true, false, false, false, true, true, true]), ("paragraf-200.odsek-2", .between [false, true, false, true, false, true, false, false, false, false, true, true]), ("paragraf-203.odsek-2", .between [false, true, false, true, false, true, true, false, false, true, false]), ("paragraf-222c.odsek-2.pismeno-a", .between [false, true, true, true, false, false, false, true, false, false, false]), ("paragraf-228d.odsek-8", .between [false, true, true, true, false, false, false, true, false, false, true]), ("paragraf-34.odsek-13", .between [true, false, false, false, true, true, true, true, true, true, true, true]), ("paragraf-36.odsek-8", .between [true, false, false, true, false, false, false, true, true, true, false, true]), ("paragraf-37.odsek-4", .between [true, false, false, true, false, false, true, false, false, true, true]), ("paragraf-41.odsek-2.pismeno-i", .between [true, false, false, true, false, true, true, false, true, false, false]), ("paragraf-46.odsek-3", .between [true, false, true, false, false, true, false, false, true, true, true]), ("paragraf-46.odsek-4", .between [true, false, true, false, false, true, false, false, true, true, true]), ("paragraf-47.odsek-3", .between [true, false, true, false, false, true, false, true, false, true]), ("paragraf-57.odsek-1.pismeno-d", .between [true, false, true, true, false, false, true, false, false, false, true, true]), ("paragraf-57.odsek-1.pismeno-m", .between [true, false, true, true, false, false, true, false, false, false, true, true]), ("predpis.clanok-1.cast-tretia.hlava-druha.skupinaParagrafov-exekucny_titul", .between [true, true, true, true, true, false, true, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1995_233_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1995_233_sorted (by decide)

theorem act_1995_270_sorted : act_1995_270_anchorTree.isSorted = true := by decide

theorem act_1995_270_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-3.pismeno-c", .between [false, true, false, false, false, true, false]), ("paragraf-3.odsek-3.pismeno-d", .between [false, true, false, false, false, true, false]), ("paragraf-3.odsek-3.pismeno-e", .between [false, true, false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1995_270_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1995_270_sorted (by decide)

theorem act_1995_301_sorted : act_1995_301_anchorTree.isSorted = true := by decide

theorem act_1995_301_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1995_301_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1995_301_sorted (by decide)

theorem act_1995_304_sorted : act_1995_304_anchorTree.isSorted = true := by decide

theorem act_1995_304_gaps_not_mem :
    ∀ p ∈ ([("paragraf-35.odsek-7", .between [false, false, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1995_304_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1995_304_sorted (by decide)

theorem act_1996_118_sorted : act_1996_118_anchorTree.isSorted = true := by decide

theorem act_1996_118_gaps_not_mem :
    ∀ p ∈ ([("paragraf-28", .between [false, true, true, false, true, true, true, true]), ("paragraf-3.odsek-3.pismeno-b", .between [true, false, false, false, false, true, true]), ("paragraf-3.odsek-3.pismeno-c", .between [true, false, false, false, false, true, true]), ("paragraf-9.odsek-2.pismeno-a", .between [true, false, true, true, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1996_118_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1996_118_sorted (by decide)

theorem act_1996_129_sorted : act_1996_129_anchorTree.isSorted = true := by decide

theorem act_1996_129_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6", .between [false, false, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1996_129_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1996_129_sorted (by decide)

theorem act_1996_221_sorted : act_1996_221_anchorTree.isSorted = true := by decide

theorem act_1996_221_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-1", .between [false, false, false, true, false, true, true]), ("paragraf-4.odsek-2", .between [false, false, false, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1996_221_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1996_221_sorted (by decide)

theorem act_1996_222_sorted : act_1996_222_anchorTree.isSorted = true := by decide

theorem act_1996_222_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false, false, false]), ("paragraf-13.odsek-6", .between [false, false, false, true, true, true]), ("paragraf-27.odsek-1.pismeno-b", .between [false, true, false, false, false, false]), ("paragraf-3.odsek-1.pismeno-d", .between [false, true, false, false, false, false]), ("paragraf-30.odsek-4", .between [false, true, false, false, false, false]), ("paragraf-5", .between [false, true, false, false, false, true, false, true]), ("paragraf-5.odsek-2.pismeno-d", .between [false, true, false, false, false, true, false, true]), ("paragraf-5.odsek-3", .between [false, true, false, false, false, true, false, true]), ("paragraf-6", .between [false, true, false, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1996_222_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1996_222_sorted (by decide)

theorem act_1996_227_sorted : act_1996_227_anchorTree.isSorted = true := by decide

theorem act_1996_227_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-3", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1996_227_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1996_227_sorted (by decide)

theorem act_1996_234_sorted : act_1996_234_anchorTree.isSorted = true := by decide

theorem act_1996_234_gaps_not_mem :
    ∀ p ∈ ([("paragraf-7.odsek-2", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1996_234_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1996_234_sorted (by decide)

theorem act_1996_87_sorted : act_1996_87_anchorTree.isSorted = true := by decide

theorem act_1996_87_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1b.odsek-4", .between [false, false, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1996_87_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1996_87_sorted (by decide)

end SkLaw.VerifyGaps
