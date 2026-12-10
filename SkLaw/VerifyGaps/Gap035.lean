import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard076

/-!
# SkLaw.VerifyGaps.Gap035: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 3 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2001_311_sorted : act_2001_311_anchorTree.isSorted = true := by decide

theorem act_2001_311_gaps_not_mem :
    ∀ p ∈ ([("paragraf-201.odsek-1", .between [false, true, false, true, true, false, false, true, true, false, false, true]), ("paragraf-207", .between [false, true, false, true, true, false, false, true, true, false, false, true]), ("paragraf-219.odsek-2", .between [false, true, false, true, true, false, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2001_311_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_311_sorted (by decide)

theorem act_2001_312_sorted : act_2001_312_anchorTree.isSorted = true := by decide

theorem act_2001_312_gaps_not_mem :
    ∀ p ∈ ([("paragraf-105", .between [false, false, false, false, false]), ("paragraf-105.odsek-1", .between [false, false, false, false, false]), ("paragraf-105a", .between [false, false, false, false, false]), ("paragraf-12.odsek-9", .between [false, false, false, false, false]), ("paragraf-122", .between [false, false, false, false, false]), ("paragraf-124", .between [false, false, false, false, false]), ("paragraf-149", .between [false, false, false, false, false]), ("paragraf-25.odsek-1", .between [false, true, false, false, true, true]), ("paragraf-25.odsek-2.pismeno-a", .between [false, true, false, false, true, true]), ("paragraf-25.odsek-2.pismeno-b", .between [false, true, false, false, true, true]), ("paragraf-26.odsek-4", .between [false, true, false, false, true, true]), ("paragraf-30.odsek-3", .between [false, true, false, false, true, true]), ("paragraf-40", .between [false, true, false, false, true, true]), ("paragraf-40.odsek-2.pismeno-b", .between [false, true, false, false, true, true]), ("paragraf-43.odsek-1.pismeno-a", .between [false, true, false, false, true, true]), ("paragraf-5.odsek-3", .between [false, true, false, false, true, true]), ("paragraf-51", .between [false, true, false, false, true, true]), ("paragraf-53.odsek-1.pismeno-e", .between [false, true, false, false, true, true]), ("paragraf-7.odsek-4", .between [false, true, false, false, true, true]), ("paragraf-78", .between [false, true, false, false, true, true]), ("paragraf-78.odsek-1", .between [false, true, false, false, true, true]), ("paragraf-78.odsek-5", .between [false, true, false, false, true, true]), ("paragraf-9", .between [false, true, false, false, true, true]), ("paragraf-98", .between [false, true, false, false, true, true]), ("paragraf-99", .between [false, true, false, false, true, true]), ("paragraf-99.odsek-4", .between [false, true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2001_312_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_312_sorted (by decide)

theorem act_2001_314_sorted : act_2001_314_anchorTree.isSorted = true := by decide

theorem act_2001_314_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.odsek-1.pismeno-b", .between [false, true, false, false, false, true, true, false, false, false]), ("paragraf-24.odsek-5.pismeno-b", .between [false, true, false, true, true, false, false, false, true, false]), ("paragraf-77b.odsek-11", .between [true, true, false, true, false, true, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2001_314_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_314_sorted (by decide)

end SkLaw.VerifyGaps
