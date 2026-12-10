import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082

/-!
# SkLaw.VerifyGaps.Gap043: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 7 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2002_477_sorted : act_2002_477_anchorTree.isSorted = true := by decide

theorem act_2002_477_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false]), ("paragraf-10", .between [false, false, false]), ("paragraf-11", .between [false, false, false]), ("paragraf-11.odsek-1", .between [false, false, false]), ("paragraf-12a", .between [false, false, false]), ("paragraf-13.odsek-1.pismeno-b", .between [false, false, false]), ("paragraf-13.odsek-1.pismeno-c", .between [false, false, false]), ("paragraf-14.odsek-4", .between [false, false, false]), ("paragraf-15", .between [false, false, false]), ("paragraf-2.pismeno-j", .between [false, false, false]), ("paragraf-2.pismeno-k", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2002_477_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_477_sorted (by decide)

theorem act_2002_488_sorted : act_2002_488_anchorTree.isSorted = true := by decide

theorem act_2002_488_gaps_not_mem_p0 :
    ∀ p ∈ ([("paragraf-10.odsek-3", .between [false, false, false, false]), ("paragraf-10.odsek-9", .between [false, false, false, false]), ("paragraf-11", .between [false, false, false, false]), ("paragraf-11.odsek-1.pismeno-b", .between [false, false, false, false]), ("paragraf-11.odsek-1.pismeno-c", .between [false, false, false, false]), ("paragraf-11.odsek-2.pismeno-e", .between [false, false, false, false]), ("paragraf-12", .between [false, false, false, false]), ("paragraf-13", .between [false, false, false, false]), ("paragraf-13.odsek-2", .between [false, false, false, false]), ("paragraf-15.odsek-6", .between [false, false, false, false]), ("paragraf-16", .between [false, false, false, false]), ("paragraf-16.odsek-4", .between [false, false, false, false]), ("paragraf-17", .between [false, false, false, false]), ("paragraf-17.odsek-1", .between [false, false, false, false]), ("paragraf-17.odsek-2", .between [false, false, false, false]), ("paragraf-17.odsek-3", .between [false, false, false, false]), ("paragraf-18", .between [false, false, false, false]), ("paragraf-18.odsek-1", .between [false, false, false, false]), ("paragraf-19", .between [false, false, false, false]), ("paragraf-2", .between [false, false, false, false]), ("paragraf-2.pismeno-a", .between [false, false, false, false]), ("paragraf-2.pismeno-b", .between [false, false, false, false]), ("paragraf-2.pismeno-d", .between [false, false, false, false]), ("paragraf-20.odsek-2", .between [false, false, false, false]), ("paragraf-20.odsek-2.pismeno-a", .between [false, false, false, false]), ("paragraf-20.odsek-2.pismeno-b", .between [false, false, false, false]), ("paragraf-20.odsek-2.pismeno-c", .between [false, false, false, false]), ("paragraf-21.odsek-1", .between [false, false, false, false]), ("paragraf-21.odsek-2.pismeno-b", .between [false, false, false, false]), ("paragraf-23", .between [false, false, false, false]), ("paragraf-24", .between [false, false, false, false]), ("paragraf-24.odsek-2.pismeno-a", .between [false, false, false, false]), ("paragraf-24.odsek-2.pismeno-b", .between [false, false, false, false]), ("paragraf-25", .between [false, false, false, false]), ("paragraf-29.odsek-2", .between [false, false, false, false]), ("paragraf-29.odsek-3", .between [false, false, false, false]), ("paragraf-3", .between [false, false, false, false]), ("paragraf-3.odsek-1", .between [false, false, false, false]), ("paragraf-3.odsek-1.pismeno-a.bod-4", .between [false, false, false, false]), ("paragraf-3.odsek-1.pismeno-a.bod-5", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2002_488_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_488_sorted (by decide)
theorem act_2002_488_gaps_not_mem_p1 :
    ∀ p ∈ ([("paragraf-3.odsek-2", .between [false, false, false, false]), ("paragraf-3.odsek-3", .between [false, false, false, false]), ("paragraf-30.odsek-3.pismeno-a", .between [false, false, false, false]), ("paragraf-30.odsek-4.pismeno-c", .between [false, false, false, false]), ("paragraf-30.odsek-4.pismeno-d", .between [false, false, false, false]), ("paragraf-30.odsek-6", .between [false, false, false, false]), ("paragraf-30.odsek-7", .between [false, false, false, false]), ("paragraf-30.odsek-9", .between [false, false, false, false]), ("paragraf-31", .between [false, false, false, false]), ("paragraf-31.odsek-2", .between [false, false, false, false]), ("paragraf-31.odsek-3.pismeno-a", .between [false, false, false, false]), ("paragraf-31.odsek-6", .between [false, false, false, false]), ("paragraf-32", .between [false, false, false, false]), ("paragraf-32.odsek-1.pismeno-a.bod-1", .between [false, false, false, false]), ("paragraf-32.odsek-1.pismeno-a.bod-2", .between [false, false, false, false]), ("paragraf-32.odsek-3.pismeno-b", .between [false, false, false, false]), ("paragraf-33", .between [false, false, false, false]), ("paragraf-33.odsek-1", .between [false, false, false, false]), ("paragraf-33.odsek-2", .between [false, false, false, false]), ("paragraf-33.odsek-4", .between [false, false, false, false]), ("paragraf-33.odsek-5.pismeno-a", .between [false, false, false, false]), ("paragraf-33.odsek-9", .between [false, false, false, false]), ("paragraf-34", .between [false, false, false, false]), ("paragraf-35.odsek-1.pismeno-b", .between [false, false, false, false]), ("paragraf-35.odsek-2.pismeno-h", .between [false, false, false, false]), ("paragraf-35.odsek-2.pismeno-h.bod-2", .between [false, false, false, false]), ("paragraf-35.odsek-4.pismeno-b", .between [false, false, false, false]), ("paragraf-35.odsek-4.pismeno-c", .between [false, false, false, false]), ("paragraf-37", .between [false, false, false, false]), ("paragraf-37.odsek-10", .between [false, false, false, false]), ("paragraf-38", .between [false, false, false, false]), ("paragraf-39.odsek-1.pismeno-a", .between [false, false, false, false]), ("paragraf-39.odsek-2.pismeno-a", .between [false, false, false, false]), ("paragraf-39.odsek-2.pismeno-b", .between [false, false, false, false]), ("paragraf-4.odsek-1", .between [false, false, false, false]), ("paragraf-4.odsek-1.pismeno-b", .between [false, false, false, false]), ("paragraf-4.odsek-1.pismeno-c", .between [false, false, false, false]), ("paragraf-4.odsek-1.pismeno-d", .between [false, false, false, false]), ("paragraf-4.odsek-2", .between [false, false, false, false]), ("paragraf-4.odsek-3", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2002_488_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_488_sorted (by decide)
theorem act_2002_488_gaps_not_mem_p2 :
    ∀ p ∈ ([("paragraf-41", .between [false, false, false, false]), ("paragraf-42", .between [false, false, false, false]), ("paragraf-43", .between [false, false, false, false]), ("paragraf-44", .between [false, false, false, false]), ("paragraf-45", .between [false, false, false, false]), ("paragraf-46", .between [false, false, false, false]), ("paragraf-48.odsek-8", .between [false, false, false, false]), ("paragraf-5", .between [false, false, false, false]), ("paragraf-6", .between [false, false, false, false]), ("paragraf-6.odsek-1", .between [false, false, false, false]), ("paragraf-6.odsek-2.pismeno-g", .between [false, false, false, false]), ("paragraf-6.odsek-2.pismeno-h", .between [false, false, false, false]), ("paragraf-6.odsek-2.pismeno-h.bod-4", .between [false, false, false, false]), ("paragraf-6.odsek-2.pismeno-j", .between [false, false, false, false]), ("paragraf-6.odsek-2.pismeno-j.bod-5", .between [false, false, false, false]), ("paragraf-6.odsek-2.pismeno-n", .between [false, false, false, false]), ("paragraf-6.odsek-2.pismeno-o", .between [false, false, false, false]), ("paragraf-6.odsek-2.pismeno-r", .between [false, false, false, false]), ("paragraf-6.odsek-3", .between [false, false, false, false]), ("paragraf-7", .between [false, false, false, false]), ("paragraf-7.odsek-2.pismeno-f.bod-2", .between [false, false, false, false]), ("paragraf-7.odsek-2.pismeno-f.bod-3", .between [false, false, false, false]), ("paragraf-8", .between [false, false, false, false]), ("paragraf-8.odsek-3.pismeno-b", .between [false, false, false, false]), ("paragraf-8.odsek-3.pismeno-e", .between [false, false, false, false]), ("paragraf-8.odsek-3.pismeno-f", .between [false, false, false, false]), ("paragraf-8.odsek-3.pismeno-i.bod-2", .between [false, false, false, false]), ("paragraf-8.odsek-3.pismeno-j", .between [false, false, false, false]), ("paragraf-8.odsek-3.pismeno-k.bod-1", .between [false, false, false, false]), ("paragraf-9.odsek-2", .between [false, false, false, false]), ("paragraf-9.odsek-2.pismeno-b", .between [false, false, false, false]), ("prilohy.priloha-2.text", .aboveMax), ("prilohy.priloha-priloha_c_2.text", .aboveMax), ("prilohy.priloha-priloha_c_3.text", .aboveMax)] : List (String × GapWitness)),
      p.1 ∉ act_2002_488_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_488_sorted (by decide)

theorem act_2002_510_sorted : act_2002_510_anchorTree.isSorted = true := by decide

theorem act_2002_510_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, false, false, true, false, false, false]), ("paragraf-16.odsek-1", .between [false, false, false, true, true, true, true, false]), ("paragraf-20", .between [false, false, false, true, true, true, true, false]), ("paragraf-21.odsek-2.pismeno-d", .between [false, false, false, true, true, true, true, false]), ("paragraf-21d", .between [false, false, false, true, true, true, true, false]), ("paragraf-32.odsek-4", .between [false, false, false, true, true, true, true, false]), ("paragraf-35", .between [false, false, false, true, true, true, true, false]), ("paragraf-39", .between [false, false, false, true, true, true, true, false]), ("paragraf-65.odsek-1", .between [false, false, false, true, true, true, true, false]), ("paragraf-7.odsek-1", .between [false, false, false, true, true, true, true, false]), ("paragraf-7.odsek-4", .between [false, false, false, true, true, true, true, false]), ("paragraf-73", .between [false, false, true, false, false, false, false, false]), ("paragraf-74", .between [false, false, true, false, false, false, false, false]), ("paragraf-77.odsek-2", .between [false, false, true, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2002_510_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_510_sorted (by decide)

theorem act_2002_529_sorted : act_2002_529_anchorTree.isSorted = true := by decide

theorem act_2002_529_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4.odsek-2", .between [false, false, false, false, false, false, false]), ("paragraf-7.odsek-1", .between [false, false, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2002_529_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_529_sorted (by decide)

theorem act_2002_543_sorted : act_2002_543_anchorTree.isSorted = true := by decide

theorem act_2002_543_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14.odsek-9", .between [false, false, false, true, true, true, false, true, true, false]), ("paragraf-27.odsek-10", .between [false, false, true, true, true, false, true, false, true, true, true]), ("paragraf-27.odsek-9", .between [false, false, true, true, true, false, true, true, true]), ("paragraf-35.odsek-1.pismeno-f", .between [false, true, false, false, true, false, false, true, true, false, false]), ("paragraf-7.odsek-1.pismeno-c", .between [true, false, true, false, false, false, true, true, false, false, true, true]), ("paragraf-7a", .between [true, false, true, true, true, false, false, true, true, false, true, true]), ("paragraf-7a.odsek-1", .between [true, false, true, true, true, false, false, true, true, false, true, true]), ("paragraf-7a.odsek-3", .between [true, false, true, true, true, false, false, true, true, false, true, true]), ("paragraf-7a.odsek-4", .between [true, false, true, true, true, false, false, true, true, false, true, true]), ("paragraf-7a.odsek-7", .between [true, false, true, true, true, false, false, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2002_543_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_543_sorted (by decide)

theorem act_2002_670_sorted : act_2002_670_anchorTree.isSorted = true := by decide

theorem act_2002_670_gaps_not_mem :
    ∀ p ∈ ([("paragraf-18", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2002_670_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_670_sorted (by decide)

theorem act_2003_188_sorted : act_2003_188_anchorTree.isSorted = true := by decide

theorem act_2003_188_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11.odsek-1.pismeno-d", .between [false, false, false, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2003_188_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2003_188_sorted (by decide)

end SkLaw.VerifyGaps
