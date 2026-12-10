import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157
import SkLaw.Acts.Shard159
import SkLaw.Acts.Shard160

/-!
# SkLaw.VerifyGaps.Gap112: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 8 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2024_154_not_mem_0 : "paragraf-17a.odsek-1.pismeno-c" ∉ act_2024_154_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2024_154_not_mem_1 : "paragraf-17b" ∉ act_2024_154_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2024_405_sorted : act_2024_405_anchorTree.isSorted = true := by decide

theorem act_2024_405_gaps_not_mem :
    ∀ p ∈ ([("paragraf-27.odsek-2.pismeno-c", .between [false, true, true, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2024_405_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2024_405_sorted (by decide)

theorem act_2025_227_sorted : act_2025_227_anchorTree.isSorted = true := by decide

theorem act_2025_227_gaps_not_mem :
    ∀ p ∈ ([("paragraf-19.odsek-2", .between [false, false, false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2025_227_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2025_227_sorted (by decide)

theorem act_2026_17_sorted : act_2026_17_anchorTree.isSorted = true := by decide

theorem act_2026_17_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6a", .between [true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2026_17_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2026_17_sorted (by decide)

theorem act_2026_31_sorted : act_2026_31_anchorTree.isSorted = true := by decide

theorem act_2026_31_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14h.odsek-1", .between [false, true, false, true, true, false, true, false]), ("paragraf-14h.odsek-8", .between [false, true, false, true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2026_31_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2026_31_sorted (by decide)

theorem act_2026_167_sorted : act_2026_167_anchorTree.isSorted = true := by decide

theorem act_2026_167_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1.odsek-1", .between [false, false, false, false, false, false]), ("paragraf-109", .between [false, false, false, false, true, false, true]), ("paragraf-114", .between [false, false, false, true, false, true]), ("paragraf-12", .between [false, false, false, true, false, true]), ("paragraf-165", .between [false, true, false, true, true, false, false]), ("paragraf-19", .between [false, true, true, false, false, false, false]), ("paragraf-2", .between [false, true, true, false, false, false, false]), ("paragraf-4", .between [false, true, true, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2026_167_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2026_167_sorted (by decide)

theorem act_2026_188_sorted : act_2026_188_anchorTree.isSorted = true := by decide

theorem act_2026_188_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-4", .between [false, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2026_188_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2026_188_sorted (by decide)

theorem act_2026_191_sorted : act_2026_191_anchorTree.isSorted = true := by decide

theorem act_2026_191_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-4", .between [false, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2026_191_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2026_191_sorted (by decide)

end SkLaw.VerifyGaps
