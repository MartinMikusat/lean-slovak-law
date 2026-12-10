import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard062

/-!
# SkLaw.VerifyGaps.Gap022: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1991_513_sorted : act_1991_513_anchorTree.isSorted = true := by decide

theorem act_1991_513_gaps_not_mem :
    ∀ p ∈ ([("paragraf-115.odsek-7", .between [false, false, false, false, false, true, false, true, true, true, true, false, true]), ("paragraf-158", .between [false, false, false, true, false, true, true, false, false, false, false]), ("paragraf-218a", .between [false, true, false, false, false, false, true, false, true]), ("paragraf-218i", .between [false, true, false, false, false, false, true, false, true]), ("paragraf-218i.odsek-1", .between [false, true, false, false, false, false, true, false, true]), ("paragraf-218ja", .between [false, true, false, false, false, false, true, false, true]), ("paragraf-218jb", .between [false, true, false, false, false, false, true, false, true]), ("paragraf-28", .between [false, true, true, false, false, true, true, false, true]), ("paragraf-28.odsek-3", .between [false, true, true, false, false, true, true, false, true]), ("paragraf-28b.odsek-3", .between [false, true, true, false, true, false, false, false, false, true, false, true, true]), ("paragraf-29", .between [false, true, true, false, true, false, false, false, false, true, false, true, true]), ("paragraf-295.odsek-2", .between [false, true, true, false, true, false, false, true, false, true, false, true, true]), ("paragraf-297", .between [false, true, true, false, true, false, false, true, false, true, true, true, true]), ("paragraf-299", .between [false, true, true, false, true, false, false, true, false, true, true, true, true]), ("paragraf-31.odsek-3", .between [false, true, true, false, true, false, true, true, false, false, false, true, true]), ("paragraf-68.odsek-3.pismeno-c", .between [true, true, false, false, false, true, true, false, false, false, true, false, true]), ("paragraf-68.odsek-3.pismeno-d", .between [true, true, false, false, false, true, true, false, false, false, true, false, true]), ("paragraf-68.odsek-3.pismeno-e", .between [true, true, false, false, false, true, true, false, false, false, true, false, true]), ("paragraf-68.odsek-6.pismeno-b", .between [true, true, false, false, false, true, true, false, true, false, true, false]), ("paragraf-68.odsek-7", .between [true, true, false, false, false, true, true, false, true, false, true, false, true]), ("paragraf-68.odsek-8", .between [true, true, false, false, false, true, true, false, true, false, true, false, true]), ("paragraf-68.odsek-9", .between [true, true, false, false, false, true, true, false, true, false, true, false, true]), ("paragraf-69.odsek-4", .between [true, true, false, false, true, false]), ("paragraf-69.odsek-6.pismeno-d", .between [true, true, false, false, true, false]), ("paragraf-69b.odsek-7", .between [true, true, false, false, true, false, true, true, false, true, false, true]), ("paragraf-71.odsek-5", .between [true, true, false, false, true, true, false, true]), ("paragraf-761.odsek-1", .between [true, true, false, true, true, false, true, false, false, true, true, true, true]), ("predpis.cast-druha.hlava-1.diel-1.skupinaParagrafov-likvidacia_spolocnosti", .between [true, true, true, true, false, false, true, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_513_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_513_sorted (by decide)

end SkLaw.VerifyGaps
