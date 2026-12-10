import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070

/-!
# SkLaw.VerifyGaps.Gap028: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 8 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1993_278_sorted : act_1993_278_anchorTree.isSorted = true := by decide

theorem act_1993_278_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13.odsek-14", .between [false, false, false, true, false, false, true, true, false]), ("paragraf-14", .between [false, false, true, true, true, true, false, true, true]), ("paragraf-14.odsek-3", .between [false, false, true, true, true, true, false, true, true]), ("paragraf-19.odsek-1", .between [false, true, false, true, true, true, false, true]), ("paragraf-19.odsek-2", .between [false, true, false, true, true, true, false, true]), ("paragraf-6", .between [true, false, false, false, true, false]), ("paragraf-6.odsek-1", .between [true, false, false, false, true, false]), ("paragraf-6.odsek-4", .between [true, false, false, false, true, false]), ("paragraf-6.odsek-5", .between [true, false, false, false, true, false]), ("paragraf-6.odsek-6", .between [true, false, false, false, true, false]), ("paragraf-6.odsek-7", .between [true, false, false, false, true, false]), ("paragraf-6a", .between [true, false, false, false, true, false]), ("paragraf-6a.odsek-1", .between [true, false, false, false, true, false]), ("paragraf-6a.odsek-7.pismeno-b", .between [true, false, false, false, true, false]), ("paragraf-6a.odsek-8", .between [true, false, false, false, true, false]), ("paragraf-8.odsek-4.pismeno-f", .between [true, false, false, true, false, true, false, true, false]), ("paragraf-8.odsek-5.pismeno-h", .between [true, false, false, true, false, true, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1993_278_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1993_278_sorted (by decide)

theorem act_1993_300_sorted : act_1993_300_anchorTree.isSorted = true := by decide

theorem act_1993_300_gaps_not_mem :
    ∀ p ∈ ([("paragraf-40.odsek-2", .between [true, false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1993_300_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1993_300_sorted (by decide)

theorem act_1994_152_sorted : act_1994_152_anchorTree.isSorted = true := by decide

theorem act_1994_152_gaps_not_mem :
    ∀ p ∈ ([("paragraf-7.odsek-3.pismeno-a", .between [true, false, false, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1994_152_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1994_152_sorted (by decide)

theorem act_1994_154_sorted : act_1994_154_anchorTree.isSorted = true := by decide

theorem act_1994_154_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4.odsek-4", .between [true, false, true, true, false, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1994_154_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1994_154_sorted (by decide)

theorem act_1994_42_sorted : act_1994_42_anchorTree.isSorted = true := by decide

theorem act_1994_42_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13.odsek-1.pismeno-n", .between [false, false, false, true, false, true, true, true, false, true]), ("paragraf-14.odsek-5", .between [false, false, true, false, false, true, false, true]), ("paragraf-3.odsek-19", .between [true, false, false, false, true, false, false, true]), ("paragraf-43.odsek-1.pismeno-c", .between [true, true, false, true, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1994_42_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1994_42_sorted (by decide)

theorem act_1994_165_sorted : act_1994_165_anchorTree.isSorted = true := by decide

theorem act_1994_165_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-4", .between [false, false, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1994_165_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1994_165_sorted (by decide)

theorem act_1994_374_sorted : act_1994_374_anchorTree.isSorted = true := by decide

theorem act_1994_374_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17.odsek-5", .between [false, false, false, false, false, true]), ("paragraf-9", .between [false, true, false, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1994_374_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1994_374_sorted (by decide)

theorem act_1995_145_not_mem_0 : "paragraf-15.odsek-4" ∉ act_1995_145_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_1995_145_not_mem_1 : "prilohy.priloha-priloha_zakona_narodnej_rady_slovenskej_republiky_c_145_1995_z_z.op-prehlad.op-cast_6.op-odsek_1~4.op-odsek_1~1.op-bod_6" ∉ act_1995_145_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

end SkLaw.VerifyGaps
