import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard047
import SkLaw.Acts.Shard048
import SkLaw.Acts.Shard049
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard051

/-!
# SkLaw.VerifyGaps.Gap017: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 20 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1985_15_sorted : act_1985_15_anchorTree.isSorted = true := by decide

theorem act_1985_15_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [])] : List (String × GapWitness)),
      p.1 ∉ act_1985_15_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1985_15_sorted (by decide)

theorem act_1985_7_sorted : act_1985_7_anchorTree.isSorted = true := by decide

theorem act_1985_7_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3", .between [true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1985_7_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1985_7_sorted (by decide)

theorem act_1985_111_sorted : act_1985_111_anchorTree.isSorted = true := by decide

theorem act_1985_111_gaps_not_mem :
    ∀ p ∈ ([("paragraf-33", .between [true, false, false, false]), ("paragraf-56", .between [true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1985_111_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1985_111_sorted (by decide)

theorem act_1985_116_sorted : act_1985_116_anchorTree.isSorted = true := by decide

theorem act_1985_116_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6b.odsek-6", .between [true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1985_116_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1985_116_sorted (by decide)

theorem act_1985_133_sorted : act_1985_133_anchorTree.isSorted = true := by decide

theorem act_1985_133_gaps_not_mem :
    ∀ p ∈ ([("paragraf-22a", .between [false, false, true, true, false, false, false, false, true, true]), ("paragraf-22b", .between [false, false, true, true, false, false, false, false, true, true]), ("paragraf-26a", .between [false, false, true, true, true, true, false, false, false, true]), ("paragraf-26b", .between [false, false, true, true, true, true, false, false, false, true]), ("paragraf-32a", .between [false, true, false, true, false, true, false, true]), ("paragraf-32b", .between [false, true, false, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1985_133_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1985_133_sorted (by decide)

theorem act_1985_26_sorted : act_1985_26_anchorTree.isSorted = true := by decide

theorem act_1985_26_gaps_not_mem :
    ∀ p ∈ ([("paragraf-85", .between [true, true, false]), ("paragraf-92", .between [true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1985_26_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1985_26_sorted (by decide)

theorem act_1985_58_sorted : act_1985_58_anchorTree.isSorted = true := by decide

theorem act_1985_58_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-2", .between [false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1985_58_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1985_58_sorted (by decide)

theorem act_1985_59_sorted : act_1985_59_anchorTree.isSorted = true := by decide

theorem act_1985_59_gaps_not_mem :
    ∀ p ∈ ([("paragraf-45", .between [false, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1985_59_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1985_59_sorted (by decide)

theorem act_1986_34_sorted : act_1986_34_anchorTree.isSorted = true := by decide

theorem act_1986_34_gaps_not_mem :
    ∀ p ∈ ([("paragraf-81", .between [true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1986_34_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1986_34_sorted (by decide)

theorem act_1987_31_sorted : act_1987_31_anchorTree.isSorted = true := by decide

theorem act_1987_31_gaps_not_mem :
    ∀ p ∈ ([("paragraf-25", .between [true, false, false, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1987_31_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1987_31_sorted (by decide)

theorem act_1987_43_sorted : act_1987_43_anchorTree.isSorted = true := by decide

theorem act_1987_43_gaps_not_mem :
    ∀ p ∈ ([("paragraf-62", .between [true, false, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1987_43_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1987_43_sorted (by decide)

theorem act_1987_104_sorted : act_1987_104_anchorTree.isSorted = true := by decide

theorem act_1987_104_gaps_not_mem :
    ∀ p ∈ ([("paragraf-189", .between [false, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1987_104_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1987_104_sorted (by decide)

theorem act_1987_66_sorted : act_1987_66_anchorTree.isSorted = true := by decide

theorem act_1987_66_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1987_66_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1987_66_sorted (by decide)

theorem act_1987_98_sorted : act_1987_98_anchorTree.isSorted = true := by decide

theorem act_1987_98_gaps_not_mem :
    ∀ p ∈ ([("paragraf-18", .between [false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1987_98_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1987_98_sorted (by decide)

theorem act_1988_44_not_mem_0 : "paragraf-12" ∉ act_1988_44_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_1988_44_not_mem_1 : "paragraf-9" ∉ act_1988_44_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_1988_51_sorted : act_1988_51_anchorTree.isSorted = true := by decide

theorem act_1988_51_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.odsek-1", .between [false, false, true, false, true, true, false, false, false, true]), ("paragraf-21.odsek-1", .between [false, false, true, true, false, false, false, false, false, true]), ("paragraf-21.odsek-2", .between [false, false, true, true, false, false, false, false, false, true]), ("paragraf-21.odsek-5", .between [false, false, true, true, false, false, false, false, false, true]), ("paragraf-22", .between [false, false, true, true, false, false, false, false, false, true]), ("paragraf-23.odsek-1", .between [false, false, true, true, false, false, false, false, false, true]), ("paragraf-24", .between [false, false, true, true, false, false, false, false, false, true]), ("paragraf-24.odsek-1", .between [false, false, true, true, false, false, false, false, false, true]), ("paragraf-25.odsek-1", .between [false, false, true, true, false, false, false, false, false, true]), ("paragraf-25.odsek-5", .between [false, false, true, true, false, false, false, false, false, true]), ("paragraf-27", .between [false, false, true, true, false, false, false, false, false, true]), ("paragraf-33.odsek-1", .between [false, false, true, true, false]), ("paragraf-33.odsek-6", .between [false, false, true, true, false]), ("paragraf-6.odsek-6.pismeno-a", .between [true, false, true, false, true, true, false, false]), ("paragraf-6.odsek-6.pismeno-c", .between [true, false, true, false, true, true, false, false]), ("paragraf-8a.odsek-3.pismeno-b", .between [true, true, false, false, false, true, true, true, true, true]), ("predpis.cast-tretia", .between [true, true, true, true, true, false, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1988_51_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1988_51_sorted (by decide)

theorem act_1988_60_sorted : act_1988_60_anchorTree.isSorted = true := by decide

theorem act_1988_60_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14", .between [false, true, false, false]), ("paragraf-19", .between [false, true, false, true, true, false, false]), ("paragraf-1a", .between [false, true, false, true, true, false, false]), ("paragraf-2", .between [false, true, false, true, true, false, false]), ("paragraf-5", .between [false, true, true, false, false]), ("paragraf-7", .between [false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1988_60_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1988_60_sorted (by decide)

theorem act_1988_66_sorted : act_1988_66_anchorTree.isSorted = true := by decide

theorem act_1988_66_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [false, true, false, false, false]), ("paragraf-45", .between [true, false, false, true, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1988_66_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1988_66_sorted (by decide)

theorem act_1988_69_sorted : act_1988_69_anchorTree.isSorted = true := by decide

theorem act_1988_69_gaps_not_mem :
    ∀ p ∈ ([("paragraf-21.odsek-6", .between [true, false, false, false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1988_69_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1988_69_sorted (by decide)

theorem act_1988_72_not_mem_0 : "paragraf-82" ∉ act_1988_72_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

end SkLaw.VerifyGaps
