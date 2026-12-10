import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard117

/-!
# SkLaw.VerifyGaps.Gap082: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2011_362_sorted : act_2011_362_anchorTree.isSorted = true := by decide

theorem act_2011_362_gaps_not_mem :
    ∀ p ∈ ([("paragraf-110.odsek-5", .between [false, false, false, false, false, true, true, false, true, false, true]), ("paragraf-111a", .between [false, false, false, false, true, false, false, true, true, false, false, true, true]), ("paragraf-20.odsek-1.pismeno-i", .between [true, false, false, true, false, false, true, false, true, true, true, false, false]), ("paragraf-242a.odsek-2.pismeno-b", .between [true, false, true, false, false, false, false, false, false, true, true, false, false]), ("paragraf-29", .between [true, false, true, false, false, false, false, true, false, true, true, true, true]), ("paragraf-29.odsek-11", .between [true, false, true, false, false, false, false, true, false, true, true, true, true]), ("paragraf-29.odsek-16", .between [true, false, true, false, false, false, false, true, false, true, true, true, true]), ("paragraf-29b.odsek-1.pismeno-a", .between [true, false, true, false, false, false, true, false, false, false]), ("paragraf-29b.odsek-1.pismeno-b", .between [true, false, true, false, false, false, true, false, false, false]), ("paragraf-29b.odsek-2.pismeno-a", .between [true, false, true, false, false, false, true, false, false, false]), ("paragraf-29b.odsek-2.pismeno-b", .between [true, false, true, false, false, false, true, false, false, false]), ("paragraf-29b.odsek-2.pismeno-c", .between [true, false, true, false, false, false, true, false, false, false]), ("paragraf-29b.odsek-3", .between [true, false, true, false, false, false, true, false, false, false]), ("paragraf-29e", .between [true, false, true, false, false, false, true, false, false, false]), ("paragraf-29i", .between [true, false, true, false, false, false, true, false, false, true, true, false, true]), ("paragraf-38.odsek-4", .between [true, false, true, false, false, true, false, true, true, false, true, true, false]), ("paragraf-40.odsek-6", .between [true, false, true, false, false, true, true, false, false, false, true, true]), ("paragraf-41.odsek-5", .between [true, false, true, false, false, true, true, false, false, false, true, true]), ("paragraf-41.odsek-7", .between [true, false, true, false, false, true, true, false, false, false, true, true]), ("paragraf-43.pismeno-r", .between [true, false, true, false, false, true, true, false, false, false, true, true]), ("paragraf-44.pismeno-m", .between [true, false, true, false, false, true, true, false, false, false, true, true]), ("paragraf-44.pismeno-o", .between [true, false, true, false, false, true, true, false, false, false, true, true]), ("paragraf-6.odsek-4.pismeno-j", .between [true, false, true, true, true, false, false, true, false, true, true, true, true]), ("paragraf-68.odsek-13.pismeno-a", .between [true, true, false, false, true, false, true, false, false, true, false, false]), ("paragraf-68.odsek-13.pismeno-b", .between [true, true, false, false, true, false, true, false, false, true, false, false]), ("predpis.clanok-1.cast-tretia.oddiel-prvy.skupinaParagrafov-klinicke_skusanie_humannych_produktov_a_humannych_liekov", .between [true, true, true, true, true, false, false, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2011_362_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2011_362_sorted (by decide)

end SkLaw.VerifyGaps
