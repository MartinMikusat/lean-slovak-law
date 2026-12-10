import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard093

/-!
# SkLaw.VerifyGaps.Gap058: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 1 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2004_581_sorted : act_2004_581_anchorTree.isSorted = true := by decide

theorem act_2004_581_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14.odsek-2.pismeno-a", .between [false, false, false, false, false, true, true, true, true, false, true]), ("paragraf-14.odsek-8", .between [false, false, false, false, true, false, false, false, true, false]), ("paragraf-27d.odsek-5", .between [false, false, true, true, true, false, true, false, true, false, false, false]), ("paragraf-43.odsek-13", .between [false, true, false, true, false, false, false, false, false, true, true, false]), ("paragraf-47d.odsek-2", .between [false, true, true, false, false, false, false, true]), ("paragraf-47d.odsek-4", .between [false, true, true, false, false, false, false, true]), ("paragraf-47d.odsek-7", .between [false, true, true, false, false, false, false, true]), ("paragraf-47d.odsek-8", .between [false, true, true, false, false, false, false, true]), ("paragraf-47d.odsek-9", .between [false, true, true, false, false, false, false, true]), ("paragraf-47da.odsek-11", .between [false, true, true, false, false, false, false, true, true]), ("paragraf-47da.odsek-3.pismeno-b", .between [false, true, true, false, false, false, false, true, true, true, true, false]), ("paragraf-47da.odsek-3.pismeno-e", .between [false, true, true, false, false, false, false, true, true, true, true, false]), ("paragraf-47da.odsek-5.pismeno-d", .between [false, true, true, false, false, false, true, false, false, false, false]), ("paragraf-50.odsek-2.pismeno-b", .between [false, true, true, false, true, false, true, false, false, false]), ("paragraf-6.odsek-11.pismeno-d", .between [false, true, true, true, false, true, true, false, false]), ("paragraf-6.odsek-12.pismeno-b", .between [false, true, true, true, false, true, true, false, false, true, false, true]), ("paragraf-6.odsek-13.pismeno-b", .between [false, true, true, true, false, true, true, false, false, true, true]), ("paragraf-6.odsek-13.pismeno-b.bod-1", .between [false, true, true, true, false, true, true, false, false, true, true]), ("paragraf-6.odsek-4.pismeno-l", .between [false, true, true, true, true, false, false, false, true, false, false, true]), ("paragraf-61.odsek-5.pismeno-f", .between [false, true, true, true, true, false, true, true, true, false, true, false]), ("paragraf-6a.odsek-5.pismeno-c", .between [true, false, false, true, false, false, true, false, true, false, true]), ("paragraf-6c.odsek-1", .between [true, false, false, true, false, true, true, true, true, true, true]), ("paragraf-6c.odsek-2", .between [true, false, false, true, false, true, true, true, true, true, true]), ("paragraf-7.odsek-9.pismeno-h", .between [true, false, false, true, true, true, false, true, false, true, false, true]), ("paragraf-7a.odsek-2.pismeno-d", .between [true, false, true, false, true, false, true, false, true, false]), ("predpis.clanok-1.cast-siesta.skupinaElementov-nutena_sprava_nad_zdravotnou_poistovnou.skupinaParagrafov-prevod_poistneho_kmena", .between [true, true, true, true, false, false, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2004_581_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2004_581_sorted (by decide)

end SkLaw.VerifyGaps
