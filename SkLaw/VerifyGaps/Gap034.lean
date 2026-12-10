import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076

/-!
# SkLaw.VerifyGaps.Gap034: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 6 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2001_65_sorted : act_2001_65_anchorTree.isSorted = true := by decide

theorem act_2001_65_gaps_not_mem :
    ∀ p ∈ ([("paragraf-7.odsek-2", .between [true, true, false, true, false, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2001_65_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_65_sorted (by decide)

theorem act_2001_154_sorted : act_2001_154_anchorTree.isSorted = true := by decide

theorem act_2001_154_gaps_not_mem :
    ∀ p ∈ ([("paragraf-189.odsek-1.pismeno-c", .between [false, true, false, false, false, false, true, true, false, true, false]), ("paragraf-192.odsek-2", .between [false, true, false, false, false, true, false, true, true, true, true]), ("paragraf-197.odsek-1", .between [false, true, false, false, false, true, true, true, false, false, true]), ("paragraf-197.odsek-1.pismeno-b", .between [false, true, false, false, false, true, true, true, false, false, true]), ("paragraf-208.odsek-3", .between [false, true, false, false, true, false, false, false, false, true, false]), ("paragraf-209", .between [false, true, false, false, true, false, false, false, false, true, false]), ("paragraf-212.odsek-2", .between [false, true, false, false, true, false, true, false, false, false]), ("paragraf-24a.odsek-1", .between [false, true, true, true, false, true, false, true, false, true, false]), ("paragraf-24b", .between [false, true, true, true, false, true, false, true, false, true, false]), ("paragraf-9.odsek-6", .between [true, true, false, true, true, true, false, false, true, true, false]), ("paragraf-98a", .between [true, true, true, false, false, true, true, true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2001_154_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_154_sorted (by decide)

theorem act_2001_223_sorted : act_2001_223_anchorTree.isSorted = true := by decide

theorem act_2001_223_gaps_not_mem_p0 :
    ∀ p ∈ ([("paragraf-11", .between [false, false, false, false]), ("paragraf-15.odsek-1", .between [false, false, false, false]), ("paragraf-16.odsek-1.pismeno-a", .between [false, false, false, false]), ("paragraf-16.odsek-2", .between [false, false, false, false]), ("paragraf-18", .between [false, false, false, false]), ("paragraf-18.odsek-3.pismeno-g", .between [false, false, false, false]), ("paragraf-18.odsek-3.pismeno-l", .between [false, false, false, false]), ("paragraf-18.odsek-4", .between [false, false, false, false]), ("paragraf-19.odsek-1.pismeno-a", .between [false, false, false, false]), ("paragraf-19.odsek-1.pismeno-d", .between [false, false, false, false]), ("paragraf-19.odsek-1.pismeno-g", .between [false, false, false, false]), ("paragraf-2.odsek-1", .between [false, false, false, false]), ("paragraf-2.odsek-11", .between [false, false, false, false]), ("paragraf-2.odsek-13", .between [false, false, false, false]), ("paragraf-2.odsek-16", .between [false, false, false, false]), ("paragraf-2.odsek-17", .between [false, false, false, false]), ("paragraf-2.odsek-18", .between [false, false, false, false]), ("paragraf-2.odsek-6", .between [false, false, false, false]), ("paragraf-2.odsek-7", .between [false, false, false, false]), ("paragraf-21", .between [false, false, false, false]), ("paragraf-21.odsek-7", .between [false, false, false, false]), ("paragraf-21.odsek-8", .between [false, false, false, false]), ("paragraf-22", .between [false, false, false, false]), ("paragraf-23", .between [false, false, false, false]), ("paragraf-24", .between [false, false, false, false]), ("paragraf-39.odsek-4", .between [false, false, false, false]), ("paragraf-39.odsek-6", .between [false, false, false, false]), ("paragraf-40", .between [false, false, false, false]), ("paragraf-40.odsek-7", .between [false, false, false, false]), ("paragraf-40.odsek-9", .between [false, false, false, false]), ("paragraf-41.odsek-10", .between [false, false, false, false]), ("paragraf-41.odsek-11", .between [false, false, false, false]), ("paragraf-42.odsek-7", .between [false, false, false, false]), ("paragraf-42.odsek-8", .between [false, false, false, false]), ("paragraf-43.odsek-1", .between [false, false, false, false]), ("paragraf-44.odsek-1", .between [false, false, false, false]), ("paragraf-45.odsek-1", .between [false, false, false, false]), ("paragraf-46.odsek-1", .between [false, false, false, false]), ("paragraf-47.odsek-1", .between [false, false, false, false]), ("paragraf-48.odsek-1", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2001_223_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_223_sorted (by decide)
theorem act_2001_223_gaps_not_mem_p1 :
    ∀ p ∈ ([("paragraf-49", .between [false, false, false, false]), ("paragraf-49.odsek-12", .between [false, false, false, false]), ("paragraf-49.odsek-13", .between [false, false, false, false]), ("paragraf-49.odsek-4", .between [false, false, false, false]), ("paragraf-50.odsek-1", .between [false, false, false, false]), ("paragraf-54", .between [false, false, false, false]), ("paragraf-6", .between [false, false, false, false]), ("paragraf-6.odsek-1", .between [false, false, false, false]), ("paragraf-68.odsek-2.pismeno-h", .between [false, false, false, false]), ("paragraf-68.odsek-3.pismeno-e", .between [false, false, false, false]), ("paragraf-7", .between [false, false, false, false]), ("paragraf-7.odsek-1", .between [false, false, false, false]), ("paragraf-7.odsek-1.pismeno-a", .between [false, false, false, false]), ("paragraf-7.odsek-1.pismeno-g", .between [false, false, false, false]), ("paragraf-7.odsek-1.pismeno-j", .between [false, false, false, false]), ("paragraf-7.odsek-1.pismeno-k", .between [false, false, false, false]), ("paragraf-7.odsek-1.pismeno-l", .between [false, false, false, false]), ("paragraf-7.odsek-1.pismeno-r", .between [false, false, false, false]), ("paragraf-7.odsek-10", .between [false, false, false, false]), ("paragraf-70", .between [false, false, false, false]), ("paragraf-71", .between [false, false, false, false]), ("paragraf-72", .between [false, false, false, false]), ("paragraf-72b.odsek-1.pismeno-a", .between [false, false, false, false]), ("paragraf-76", .between [false, false, false, false]), ("paragraf-8.odsek-2", .between [false, false, false, false]), ("prilohy.priloha-priloha_c_2_k_zakonu_c_223_2001_z_z.oznacenie", .aboveMax), ("prilohy.priloha-priloha_c_3_k_zakonu_c_223_2001_z_z.op-zneskodnovanie_odpadov.op-odsek_1", .aboveMax)] : List (String × GapWitness)),
      p.1 ∉ act_2001_223_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_223_sorted (by decide)

theorem act_2001_232_sorted : act_2001_232_anchorTree.isSorted = true := by decide

theorem act_2001_232_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2001_232_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_232_sorted (by decide)

theorem act_2001_241_sorted : act_2001_241_anchorTree.isSorted = true := by decide

theorem act_2001_241_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false, false, false, false]), ("paragraf-20", .between [false, false, false, false, false, false]), ("paragraf-26", .between [false, false, false, false, true, false]), ("paragraf-39", .between [false, false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2001_241_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_241_sorted (by decide)

theorem act_2001_302_sorted : act_2001_302_anchorTree.isSorted = true := by decide

theorem act_2001_302_gaps_not_mem :
    ∀ p ∈ ([("paragraf-22.odsek-2", .between [true, false, false, true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2001_302_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_302_sorted (by decide)

end SkLaw.VerifyGaps
