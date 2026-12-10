import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089

/-!
# SkLaw.VerifyGaps.Gap049: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 2 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2004_5_sorted : act_2004_5_anchorTree.isSorted = true := by decide

theorem act_2004_5_gaps_not_mem :
    ∀ p ∈ ([("paragraf-23a.odsek-1.pismeno-ag.bod-3", .between [false, false, true, true, false, false, false, true, false]), ("paragraf-26.odsek-7", .between [false, false, true, true, true, false, true]), ("paragraf-48b", .between [false, true, true, false, true, false, true, false, false, false, true]), ("paragraf-50a", .between [false, true, true, true, false, false, false, false, false]), ("paragraf-50b.odsek-1.pismeno-a", .between [false, true, true, true, false, false, false, false, false]), ("paragraf-50b.odsek-1.pismeno-b", .between [false, true, true, true, false, false, false, false, false]), ("paragraf-50b.odsek-12.pismeno-d", .between [false, true, true, true, false, false, false, false, false]), ("paragraf-50b.odsek-3.pismeno-a", .between [false, true, true, true, false, false, false, false, false]), ("paragraf-50c", .between [false, true, true, true, false, false, false, false, false]), ("paragraf-50d", .between [false, true, true, true, false, false, false, false, false]), ("paragraf-50e", .between [false, true, true, true, false, false, false, false, false]), ("paragraf-50i", .between [false, true, true, true, false, false, false, false, false]), ("paragraf-53d.odsek-2", .between [false, true, true, true, true, true, true, true, false, true, true]), ("paragraf-53f", .between [false, true, true, true, true, true, true, true, false, true, true]), ("paragraf-53g", .between [false, true, true, true, true, true, true, true, false, true, true]), ("paragraf-56.odsek-12", .between [true, false, false, false, false, true, true, false, false, true, false, true]), ("paragraf-56a", .between [true, false, false, false, true, false, false, false, true]), ("paragraf-69.odsek-1", .between [true, false, true, false, false, true, true, true, false, true, false]), ("paragraf-69.odsek-2", .between [true, false, true, false, false, true, true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2004_5_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_5_sorted (by decide)

theorem act_2004_105_sorted : act_2004_105_anchorTree.isSorted = true := by decide

theorem act_2004_105_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, false, false, false, false]), ("paragraf-10.odsek-11", .between [false, false, false, false, false, false, false]), ("paragraf-10.odsek-13", .between [false, false, false, false, false, false, false]), ("paragraf-10.odsek-9", .between [false, false, false, false, false, false, false]), ("paragraf-19", .between [false, false, false, false, false, true]), ("paragraf-23", .between [false, false, false, false, false, true]), ("paragraf-24", .between [false, false, false, false, false, true]), ("paragraf-44.odsek-19", .between [false, false, false, false, false, true]), ("paragraf-45", .between [false, false, false, false, false, true]), ("paragraf-47", .between [false, false, false, false, false, true]), ("paragraf-47.odsek-1.pismeno-p", .between [false, false, false, false, false, true]), ("paragraf-47.odsek-2.pismeno-o", .between [false, false, false, false, false, true]), ("predpis.clanok-1", .between [true, false, true, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2004_105_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_105_sorted (by decide)

end SkLaw.VerifyGaps
