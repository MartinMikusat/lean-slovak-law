import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108

/-!
# SkLaw.VerifyGaps.Gap072: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 4 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2008_264_sorted : act_2008_264_anchorTree.isSorted = true := by decide

theorem act_2008_264_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-2", .between [false, false, false, false, false, false]), ("predpis.clanok-1", .between [false, true, false, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2008_264_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2008_264_sorted (by decide)

theorem act_2008_282_sorted : act_2008_282_anchorTree.isSorted = true := by decide

theorem act_2008_282_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2008_282_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2008_282_sorted (by decide)

theorem act_2008_297_sorted : act_2008_297_anchorTree.isSorted = true := by decide

theorem act_2008_297_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15.pismeno-a", .between [false, false, true, false, true, false, false, true]), ("paragraf-24.odsek-5", .between [false, true, false, false, true, true, false, false, true, false]), ("paragraf-5.odsek-1.pismeno-q", .between [true, false, true, false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2008_297_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2008_297_sorted (by decide)

theorem act_2008_447_sorted : act_2008_447_anchorTree.isSorted = true := by decide

theorem act_2008_447_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11.odsek-1.pismeno-g", .between [false, false, false, false, true, true, false, true, false, false, true]), ("paragraf-11.odsek-11", .between [false, false, false, false, true, true, false, true, false]), ("paragraf-14.odsek-1", .between [false, false, false, false, true, true, false, true, true, true, false]), ("paragraf-14.odsek-10", .between [false, false, false, false, true, true, false, true, true, true, false]), ("paragraf-14.odsek-12", .between [false, false, false, false, true, true, false, true, true, true, false]), ("paragraf-14.odsek-6", .between [false, false, false, false, true, true, false, true, true, true, false]), ("paragraf-15", .between [false, false, false, false, true, true, false, true, true, true, false]), ("paragraf-2.odsek-3", .between [false, false, true, true, false, false, false, false, false, false, true]), ("paragraf-40.odsek-8.pismeno-a", .between [false, true, true, true, false, true, false, true, true, true]), ("paragraf-40.odsek-8.pismeno-b", .between [false, true, true, true, false, true, false, true, true, true]), ("paragraf-63.odsek-1", .between [true, false, true, true, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2008_447_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2008_447_sorted (by decide)

end SkLaw.VerifyGaps
