import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard042
import SkLaw.Acts.Shard043
import SkLaw.Acts.Shard044
import SkLaw.Acts.Shard045
import SkLaw.Acts.Shard046
import SkLaw.Acts.Shard047

/-!
# SkLaw.VerifyGaps.Gap016: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 25 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1980_42_sorted : act_1980_42_anchorTree.isSorted = true := by decide

theorem act_1980_42_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, false, false, false, false, false, false]), ("paragraf-17.odsek-2.pismeno-c", .between [false, true, true, true, true, false, true]), ("paragraf-18.odsek-1", .between [false, true, true, true, true, false, true]), ("paragraf-18.odsek-2.pismeno-b", .between [false, true, true, true, true, false, true]), ("paragraf-19", .between [false, true, true, true, true, false, true]), ("paragraf-19.odsek-1.pismeno-i", .between [false, true, true, true, true, false, true]), ("paragraf-21", .between [false, true, true, true, true, true, true, true]), ("paragraf-22", .between [false, true, true, true, true, true, true, true]), ("paragraf-22.pismeno-j", .between [false, true, true, true, true, true, true, true]), ("paragraf-23", .between [false, true, true, true, true, true, true, true]), ("paragraf-29", .between [false, true, true, true, true, true, true, true]), ("paragraf-43", .between [true, false, false, false]), ("paragraf-48", .between [true, false, false, false]), ("paragraf-6.odsek-1.pismeno-f", .between [true, false, true, true, true, true, true, true]), ("paragraf-63.odsek-2", .between [true, false, true, true, true, true, true, true]), ("paragraf-7", .between [true, true, false, false, false]), ("paragraf-7.odsek-1", .between [true, true, false, false, false]), ("paragraf-7.odsek-2.pismeno-b", .between [true, true, false, false, false]), ("paragraf-8.odsek-1", .between [true, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1980_42_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1980_42_sorted (by decide)

theorem act_1980_49_sorted : act_1980_49_anchorTree.isSorted = true := by decide

theorem act_1980_49_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false]), ("paragraf-3", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1980_49_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1980_49_sorted (by decide)

theorem act_1980_125_sorted : act_1980_125_anchorTree.isSorted = true := by decide

theorem act_1980_125_gaps_not_mem :
    ∀ p ∈ ([("paragraf-152", .between [false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1980_125_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1980_125_sorted (by decide)

theorem act_1980_146_sorted : act_1980_146_anchorTree.isSorted = true := by decide

theorem act_1980_146_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false]), ("paragraf-14", .between [false, false, false, false]), ("paragraf-195", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1980_146_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1980_146_sorted (by decide)

theorem act_1980_98_sorted : act_1980_98_anchorTree.isSorted = true := by decide

theorem act_1980_98_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1980_98_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1980_98_sorted (by decide)

theorem act_1981_13_sorted : act_1981_13_anchorTree.isSorted = true := by decide

theorem act_1981_13_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1981_13_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1981_13_sorted (by decide)

theorem act_1981_73_sorted : act_1981_73_anchorTree.isSorted = true := by decide

theorem act_1981_73_gaps_not_mem :
    ∀ p ∈ ([("paragraf-21", .between [false, false, false, false]), ("paragraf-22", .between [false, false, false, false]), ("paragraf-3", .between [false, false, false, false]), ("paragraf-5", .between [false, false, false, false]), ("paragraf-9", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1981_73_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1981_73_sorted (by decide)

theorem act_1982_10_sorted : act_1982_10_anchorTree.isSorted = true := by decide

theorem act_1982_10_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, false]), ("paragraf-25", .between [false, false, false, false]), ("paragraf-26", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1982_10_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1982_10_sorted (by decide)

theorem act_1982_4_sorted : act_1982_4_anchorTree.isSorted = true := by decide

theorem act_1982_4_gaps_not_mem :
    ∀ p ∈ ([("paragraf-50", .between [false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1982_4_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1982_4_sorted (by decide)

theorem act_1982_151_sorted : act_1982_151_anchorTree.isSorted = true := by decide

theorem act_1982_151_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, true, false, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1982_151_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1982_151_sorted (by decide)

theorem act_1982_152_sorted : act_1982_152_anchorTree.isSorted = true := by decide

theorem act_1982_152_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1982_152_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1982_152_sorted (by decide)

theorem act_1983_11_sorted : act_1983_11_anchorTree.isSorted = true := by decide

theorem act_1983_11_gaps_not_mem :
    ∀ p ∈ ([("paragraf-149", .between [false, false, true, false, false, true, false, true, true]), ("paragraf-349", .between [true, false, false, false, false, false, true, true, true]), ("paragraf-356", .between [true, false, false, false, false, true, false, true, true]), ("paragraf-357", .between [true, false, false, false, false, true, false, true, true]), ("paragraf-359", .between [true, false, false, false, false, true, false, true, true]), ("paragraf-363", .between [true, false, false, false, false, true, true, true, true]), ("paragraf-367", .between [true, false, false, false, false, true, true, true, true]), ("paragraf-370", .between [true, false, false, false, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1983_11_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1983_11_sorted (by decide)

theorem act_1983_12_sorted : act_1983_12_anchorTree.isSorted = true := by decide

theorem act_1983_12_gaps_not_mem :
    ∀ p ∈ ([("paragraf-349", .between [true, false, true, true, false, true]), ("paragraf-355", .between [true, false, true, true, false, true]), ("paragraf-359", .between [true, false, true, true, false, true]), ("paragraf-377", .between [true, false, true, true, false, true]), ("paragraf-381", .between [true, false, true, true, false, true]), ("paragraf-383", .between [true, false, true, true, false, true]), ("paragraf-425", .between [true, false, true, true, true]), ("paragraf-427", .between [true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1983_12_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1983_12_sorted (by decide)

theorem act_1983_131_sorted : act_1983_131_anchorTree.isSorted = true := by decide

theorem act_1983_131_gaps_not_mem :
    ∀ p ∈ ([("paragraf-141", .between [false, false, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1983_131_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1983_131_sorted (by decide)

theorem act_1983_39_sorted : act_1983_39_anchorTree.isSorted = true := by decide

theorem act_1983_39_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false, false]), ("paragraf-3", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1983_39_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1983_39_sorted (by decide)

theorem act_1983_59_sorted : act_1983_59_anchorTree.isSorted = true := by decide

theorem act_1983_59_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1983_59_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1983_59_sorted (by decide)

theorem act_1984_127_sorted : act_1984_127_anchorTree.isSorted = true := by decide

theorem act_1984_127_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false]), ("paragraf-14", .between [false, false, false]), ("paragraf-195", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1984_127_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1984_127_sorted (by decide)

theorem act_1984_150_sorted : act_1984_150_anchorTree.isSorted = true := by decide

theorem act_1984_150_gaps_not_mem :
    ∀ p ∈ ([("paragraf-200", .between [false, false, true, true, false, false, false, true]), ("paragraf-23", .between [false, false, true, true, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1984_150_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1984_150_sorted (by decide)

theorem act_1984_35_sorted : act_1984_35_anchorTree.isSorted = true := by decide

theorem act_1984_35_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-3.pismeno-f", .between [true, false, true, true, true, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1984_35_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1984_35_sorted (by decide)

theorem act_1984_63_sorted : act_1984_63_anchorTree.isSorted = true := by decide

theorem act_1984_63_gaps_not_mem :
    ∀ p ∈ ([("paragraf-397", .between [false, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1984_63_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1984_63_sorted (by decide)

theorem act_1984_68_sorted : act_1984_68_anchorTree.isSorted = true := by decide

theorem act_1984_68_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-2", .between [false])] : List (String × GapWitness)),
      p.1 ∉ act_1984_68_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1984_68_sorted (by decide)

theorem act_1984_83_sorted : act_1984_83_anchorTree.isSorted = true := by decide

theorem act_1984_83_gaps_not_mem :
    ∀ p ∈ ([("paragraf-46", .between [true, false, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1984_83_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1984_83_sorted (by decide)

theorem act_1984_84_sorted : act_1984_84_anchorTree.isSorted = true := by decide

theorem act_1984_84_gaps_not_mem :
    ∀ p ∈ ([("paragraf-46", .between [false, true, false, true, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1984_84_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1984_84_sorted (by decide)

theorem act_1984_91_sorted : act_1984_91_anchorTree.isSorted = true := by decide

theorem act_1984_91_gaps_not_mem :
    ∀ p ∈ ([("paragraf-189", .between [false, false, true, false, true, true, true, true, true]), ("paragraf-76", .between [true, true, false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1984_91_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1984_91_sorted (by decide)

theorem act_1984_95_sorted : act_1984_95_anchorTree.isSorted = true := by decide

theorem act_1984_95_gaps_not_mem :
    ∀ p ∈ ([("paragraf-24", .between [false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1984_95_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1984_95_sorted (by decide)

end SkLaw.VerifyGaps
