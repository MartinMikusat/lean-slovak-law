import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103

/-!
# SkLaw.VerifyGaps.Gap067: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 8 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2006_24_sorted : act_2006_24_anchorTree.isSorted = true := by decide

theorem act_2006_24_gaps_not_mem :
    ∀ p ∈ ([("paragraf-24a", .between [false, false, true, false, false, false, false, false, true]), ("paragraf-24b", .between [false, false, true, false, false, false, false, false, true]), ("paragraf-27", .between [false, false, true, false, false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2006_24_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2006_24_sorted (by decide)

theorem act_2006_25_sorted : act_2006_25_anchorTree.isSorted = true := by decide

theorem act_2006_25_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1.odsek-2", .between [false, false, false, false, false, false, false, false]), ("paragraf-1.odsek-3.pismeno-c", .between [false, false, false, false, false, false, false, false]), ("paragraf-103", .between [false, false, false, false, false, false, false, false]), ("paragraf-104", .between [false, false, false, false, false, false, false, false]), ("paragraf-126", .between [false, false, false, false, false, false, false, false]), ("paragraf-14", .between [false, false, false, false, false, false, false, false]), ("paragraf-146.odsek-4", .between [false, false, false, false, false, false, false, false]), ("paragraf-146c", .between [false, false, false, false, false, false, false, false]), ("paragraf-146c.odsek-5", .between [false, false, false, false, false, false, false, false]), ("paragraf-148a", .between [false, false, false, false, false, false, false, false]), ("paragraf-149", .between [false, false, false, false, false, false, false, false]), ("paragraf-19.odsek-3", .between [false, false, false, false, false, false, false, false]), ("paragraf-25.odsek-3", .between [false, false, false, false, false, false, false, false]), ("paragraf-3", .between [false, false, false, false, false, false, false, false]), ("paragraf-36", .between [false, false, false, false, false, false, false, false]), ("paragraf-39.odsek-1", .between [false, false, false, false, false, false, false, false]), ("paragraf-5", .between [false, false, false, false, false, false, false, false]), ("paragraf-58.pismeno-c", .between [false, false, false, false, false, false, false, false]), ("paragraf-6", .between [false, false, false, false, false, false, false, false]), ("paragraf-6.odsek-1", .between [false, false, false, false, false, false, false, false]), ("paragraf-6.odsek-2", .between [false, false, false, false, false, false, false, false]), ("paragraf-66", .between [false, false, false, false, false, false, false, false]), ("paragraf-8.odsek-1.pismeno-a", .between [false, false, false, false, false, false, false, false]), ("paragraf-8.odsek-1.pismeno-b", .between [false, false, false, false, false, false, false, false]), ("paragraf-91.odsek-3", .between [false, false, false, false, false, false, false, false]), ("paragraf-97", .between [false, false, false, false, false, false, false, false]), ("paragraf-99.odsek-2", .between [false, false, false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2006_25_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2006_25_sorted (by decide)

theorem act_2006_238_sorted : act_2006_238_anchorTree.isSorted = true := by decide

theorem act_2006_238_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3a", .between [false, false, false, false, false, false]), ("paragraf-7.odsek-1.pismeno-b", .between [false, false, false, false, false, false]), ("paragraf-7.odsek-1.pismeno-c", .between [false, false, false, false, false, false]), ("paragraf-7.odsek-4", .between [false, false, false, false, false, false]), ("paragraf-8.odsek-1.pismeno-i", .between [false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2006_238_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2006_238_sorted (by decide)

theorem act_2006_453_sorted : act_2006_453_anchorTree.isSorted = true := by decide

theorem act_2006_453_gaps_not_mem :
    ∀ p ∈ ([("paragraf-27.odsek-10", .between [false, false, true, true, true, false, true, true, true]), ("paragraf-27.odsek-5", .between [false, false, true, true, true, true, true, false, false, false]), ("paragraf-27.odsek-8", .between [false, false, true, true, true, true, true, false, false, false]), ("paragraf-27.odsek-9", .between [false, false, true, true, true, true, true, false, false, false]), ("paragraf-35.odsek-4.pismeno-f", .between [false, true, true, true, true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2006_453_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2006_453_sorted (by decide)

theorem act_2006_532_sorted : act_2006_532_anchorTree.isSorted = true := by decide

theorem act_2006_532_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12.odsek-5", .between [false, true, false, true, true, true, true]), ("paragraf-3.pismeno-a.bod-3.bod-3~1", .between [true, false, false, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2006_532_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2006_532_sorted (by decide)

theorem act_2006_597_sorted : act_2006_597_anchorTree.isSorted = true := by decide

theorem act_2006_597_gaps_not_mem :
    ∀ p ∈ ([("paragraf-22", .between [false, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2006_597_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2006_597_sorted (by decide)

theorem act_2007_17_sorted : act_2007_17_anchorTree.isSorted = true := by decide

theorem act_2007_17_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3", .between [false, false, false, false, false]), ("paragraf-6.odsek-1", .between [false, false, false, false, false]), ("paragraf-7.odsek-3", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2007_17_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2007_17_sorted (by decide)

theorem act_2007_21_sorted : act_2007_21_anchorTree.isSorted = true := by decide

theorem act_2007_21_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13.odsek-4.pismeno-c", .between [false, false, false, false, false, false, false]), ("paragraf-20.odsek-3.pismeno-b", .between [false, false, false, false, false, false, false]), ("paragraf-8", .between [false, false, false, false, false, true, false]), ("paragraf-9.odsek-6.pismeno-c", .between [false, false, false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2007_21_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2007_21_sorted (by decide)

end SkLaw.VerifyGaps
