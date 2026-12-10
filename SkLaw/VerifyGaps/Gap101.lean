import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard136

/-!
# SkLaw.VerifyGaps.Gap101: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 8 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2016_127_sorted : act_2016_127_anchorTree.isSorted = true := by decide

theorem act_2016_127_gaps_not_mem :
    ∀ p ∈ ([("paragraf-20.odsek-6", .between [false, true, false, true, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2016_127_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2016_127_sorted (by decide)

theorem act_2016_148_sorted : act_2016_148_anchorTree.isSorted = true := by decide

theorem act_2016_148_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14.odsek-6", .between [false, false, true, false, true, false, true, false]), ("paragraf-2.odsek-1.pismeno-a", .between [false, false, true, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2016_148_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2016_148_sorted (by decide)

theorem act_2016_221_not_mem_0 : "paragraf-8.odsek-9.pismeno-b" ∉ act_2016_221_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2016_247_sorted : act_2016_247_anchorTree.isSorted = true := by decide

theorem act_2016_247_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16.odsek-2", .between [false, true, false, true, false, true]), ("paragraf-17", .between [false, true, false, true, false, true]), ("paragraf-17.odsek-2", .between [false, true, false, true, false, true]), ("paragraf-18.odsek-1", .between [false, true, false, true, false, true]), ("paragraf-25", .between [true, true, false, false, false, false]), ("paragraf-26", .between [true, true, false, false, false, false]), ("paragraf-27", .between [true, true, false, false, false, false]), ("paragraf-28", .between [true, true, false, false, false, false]), ("paragraf-32", .between [true, true, false, true, false]), ("paragraf-49", .between [true, true, false, true, true]), ("paragraf-6.odsek-2.pismeno-i", .between [true, true, false, true, true]), ("paragraf-6.odsek-2.pismeno-j", .between [true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2016_247_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2016_247_sorted (by decide)

theorem act_2016_272_sorted : act_2016_272_anchorTree.isSorted = true := by decide

theorem act_2016_272_gaps_not_mem :
    ∀ p ∈ ([("paragraf-60c", .between [true, false, false, false, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2016_272_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2016_272_sorted (by decide)

theorem act_2016_307_sorted : act_2016_307_anchorTree.isSorted = true := by decide

theorem act_2016_307_gaps_not_mem :
    ∀ p ∈ ([("paragraf-126", .between [false, false, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2016_307_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2016_307_sorted (by decide)

theorem act_2016_380_sorted : act_2016_380_anchorTree.isSorted = true := by decide

theorem act_2016_380_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11.odsek-1.pismeno-a", .between [false, true, false]), ("paragraf-11.odsek-7", .between [false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2016_380_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2016_380_sorted (by decide)

theorem act_2017_18_sorted : act_2017_18_anchorTree.isSorted = true := by decide

theorem act_2017_18_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, true, false, false, false, false, false, true, true]), ("paragraf-12.odsek-12", .between [false, true, false, false, false, false, false, true, true]), ("paragraf-12.odsek-16.pismeno-c.bod-1", .between [false, true, false, false, false, false, false, true, true]), ("paragraf-12.odsek-16.pismeno-c.bod-2", .between [false, true, false, false, false, false, false, true, true]), ("paragraf-12.odsek-16.pismeno-c.bod-3", .between [false, true, false, false, false, false, false, true, true]), ("paragraf-18.odsek-2", .between [false, true, false, false, false, false, false, true, true]), ("paragraf-20.odsek-1.pismeno-d", .between [false, true, false, false, true, false, false, false, false, true]), ("paragraf-23.odsek-2.pismeno-e", .between [false, true, false, false, true, false, false, false, false, true]), ("paragraf-23.odsek-8", .between [false, true, false, false, true, false, false, false, false, true]), ("paragraf-26.odsek-7.pismeno-m", .between [false, true, false, false, true, false, false, false, false, true]), ("paragraf-26.odsek-8.pismeno-j", .between [false, true, false, false, true, false, false, false, false, true]), ("paragraf-27.odsek-3.pismeno-d", .between [false, true, false, false, true, false, false, false, false, true]), ("paragraf-32.odsek-7", .between [false, true, false, false, true, true, true, true, true, false]), ("paragraf-35.odsek-6", .between [false, true, false, false, true, true, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2017_18_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2017_18_sorted (by decide)

end SkLaw.VerifyGaps
