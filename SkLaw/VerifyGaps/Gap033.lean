import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard075

/-!
# SkLaw.VerifyGaps.Gap033: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 4 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2000_385_sorted : act_2000_385_anchorTree.isSorted = true := by decide

theorem act_2000_385_gaps_not_mem :
    ∀ p ∈ ([("paragraf-117.odsek-1.pismeno-d", .between [false, false, false, true, false, true, false, true, true, true, true]), ("paragraf-117.odsek-3.pismeno-d", .between [false, false, false, true, false, true, true]), ("paragraf-119.odsek-3", .between [false, false, false, true, true, false, true, false, false, true, false]), ("paragraf-119a.odsek-1", .between [false, false, false, true, true, false, true, false, false, true]), ("paragraf-119a.odsek-1.pismeno-a", .between [false, false, false, true, true, false, true, false, false, true]), ("paragraf-119a.odsek-1.pismeno-b", .between [false, false, false, true, true, false, true, false, false, true]), ("paragraf-119a.odsek-1.pismeno-c", .between [false, false, false, true, true, false, true, false, false, true]), ("paragraf-119d.odsek-1", .between [false, false, false, true, true, false, true, false, false, true]), ("paragraf-120.odsek-2", .between [false, false, false, true, true, true, true, false, true, true]), ("paragraf-120.odsek-4", .between [false, false, false, true, true, true, true, false, true, true]), ("paragraf-131.odsek-1", .between [false, false, true, false, false, false, false, true, true]), ("paragraf-13c", .between [false, false, true, false, false, true, true, false, false, false, true]), ("paragraf-148.odsek-4", .between [false, false, true, false, true, true, true, true, false, false, true]), ("paragraf-148.odsek-8", .between [false, false, true, false, true, true, true, true, false, false, true]), ("paragraf-5.odsek-7", .between [true, false, true, false, true, true, false, false, false, true, true]), ("paragraf-73.odsek-3", .between [true, true, false, false, true, true, true, false, true]), ("predpis.clanok-1.cast-tretia.hlava-tretia", .between [true, true, true, true, true, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2000_385_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2000_385_sorted (by decide)

theorem act_2000_435_not_mem_0 : "paragraf-40.text.pismeno-s" ∉ act_2000_435_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_2000_435_not_mem_1 : "paragraf-56.odsek-9" ∉ act_2000_435_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2001_147_sorted : act_2001_147_anchorTree.isSorted = true := by decide

theorem act_2001_147_gaps_not_mem :
    ∀ p ∈ ([("paragraf-23.odsek-1.pismeno-l", .between [false, false, true, true, true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2001_147_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_147_sorted (by decide)

theorem act_2001_153_sorted : act_2001_153_anchorTree.isSorted = true := by decide

theorem act_2001_153_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14.odsek-2.pismeno-e", .between [false, false, false, false, true, false, true, false, true, false]), ("paragraf-55j.odsek-1", .between [true, false, false, true, false, true, false, true]), ("paragraf-55j.odsek-3", .between [true, false, false, true, false, true, false, true]), ("paragraf-6b", .between [true, false, true, false, true, true, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2001_153_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_153_sorted (by decide)

end SkLaw.VerifyGaps
