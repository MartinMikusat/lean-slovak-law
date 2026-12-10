import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092

/-!
# SkLaw.VerifyGaps.Gap054: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 4 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2004_523_sorted : act_2004_523_anchorTree.isSorted = true := by decide

theorem act_2004_523_gaps_not_mem :
    ∀ p ∈ ([("paragraf-23", .between [false, true, false, false, false, false, true, false, false]), ("paragraf-30aa.odsek-18", .between [false, true, false, true, true, false, true, true, false, false]), ("paragraf-30aa.odsek-21", .between [false, true, false, true, true, false, true, true, false, true, true]), ("paragraf-30aa.odsek-22", .between [false, true, false, true, true, false, true, true, false, true, true]), ("paragraf-30aa.odsek-6", .between [false, true, false, true, true, false, true, true, true]), ("paragraf-9.odsek-7", .between [true, false, true, false, true, true, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2004_523_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_523_sorted (by decide)

theorem act_2004_534_sorted : act_2004_534_anchorTree.isSorted = true := by decide

theorem act_2004_534_gaps_not_mem :
    ∀ p ∈ ([("paragraf-21", .between [false, true, true, true, true, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2004_534_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_534_sorted (by decide)

theorem act_2004_541_sorted : act_2004_541_anchorTree.isSorted = true := by decide

theorem act_2004_541_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17a.odsek-4", .between [false, false, true, false, true, false, false, false, true, true]), ("paragraf-18.odsek-5", .between [false, false, true, false, true, false, false, true, true, true, false]), ("paragraf-27.odsek-7", .between [false, true, true, false, false, false, true, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2004_541_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_541_sorted (by decide)

theorem act_2004_572_sorted : act_2004_572_anchorTree.isSorted = true := by decide

theorem act_2004_572_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-6", .between [false, false, false, false, false, false, false, false]), ("paragraf-15.odsek-4", .between [false, false, false, false, false, false, false, false]), ("paragraf-2.pismeno-e", .between [false, false, false, false, false, false, false, false]), ("paragraf-2.pismeno-g", .between [false, false, false, false, false, false, false, false]), ("paragraf-9.odsek-8", .between [false, false, false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2004_572_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_572_sorted (by decide)

end SkLaw.VerifyGaps
