import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard106

/-!
# SkLaw.VerifyGaps.Gap070: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 3 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2007_609_sorted : act_2007_609_anchorTree.isSorted = true := by decide

theorem act_2007_609_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15b", .between [false, false, false, true, true]), ("paragraf-33.odsek-1.pismeno-c", .between [false, true, true, false, true, false, false, false, true, false]), ("paragraf-39a.odsek-3.pismeno-a", .between [true, false, false, false, false, false, true, true, true, true]), ("paragraf-39a.odsek-3.pismeno-c", .between [true, false, false, false, false, false, true, true, true, true]), ("paragraf-39a.odsek-4", .between [true, false, false, false, false, false, true, true, true, true]), ("paragraf-39a.odsek-5.pismeno-b", .between [true, false, false, false, false, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2007_609_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2007_609_sorted (by decide)

theorem act_2008_1_sorted : act_2008_1_anchorTree.isSorted = true := by decide

theorem act_2008_1_gaps_not_mem :
    ∀ p ∈ ([("paragraf-49.odsek-4", .between [true, false, true, false, true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2008_1_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2008_1_sorted (by decide)

theorem act_2008_8_sorted : act_2008_8_anchorTree.isSorted = true := by decide

theorem act_2008_8_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false, false, false, false, false, false]), ("paragraf-2.odsek-1", .between [false, false, false, false, false, false, false, false]), ("paragraf-2.odsek-2", .between [false, false, false, false, false, false, false, false]), ("paragraf-2.odsek-4", .between [false, false, false, false, false, false, false, false]), ("paragraf-29.odsek-4", .between [false, false, false, false, false, false, false, false]), ("paragraf-3", .between [false, false, false, false, false, false, false, false]), ("paragraf-3.pismeno-a", .between [false, false, false, false, false, false, false, false]), ("paragraf-3.pismeno-b", .between [false, false, false, false, false, false, false, false]), ("paragraf-3.pismeno-s", .between [false, false, false, false, false, false, false, false]), ("paragraf-4", .between [false, false, false, false, false, false, false, false]), ("paragraf-4.odsek-9", .between [false, false, false, false, false, false, false, false]), ("paragraf-40.odsek-3", .between [false, false, false, false, false, false, false, false]), ("paragraf-45.odsek-1", .between [false, false, false, false, false, false, false, false]), ("paragraf-49", .between [false, false, false, false, false, false, false, false]), ("paragraf-49.odsek-5.pismeno-c", .between [false, false, false, false, false, false, false, false]), ("paragraf-6", .between [false, false, false, false, false, false, false, false]), ("paragraf-6.odsek-8", .between [false, false, false, false, false, false, false, false]), ("paragraf-67.odsek-10", .between [false, false, false, false, false, false, false, false]), ("paragraf-67.odsek-5", .between [false, false, false, false, false, false, false, false]), ("paragraf-67.odsek-6", .between [false, false, false, false, false, false, false, false]), ("paragraf-86.odsek-1", .between [false, false, false, false, false, false, false, false]), ("prilohy.text", .aboveMax)] : List (String × GapWitness)),
      p.1 ∉ act_2008_8_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2008_8_sorted (by decide)

end SkLaw.VerifyGaps
