import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard014
import SkLaw.Acts.Shard015
import SkLaw.Acts.Shard016
import SkLaw.Acts.Shard017
import SkLaw.Acts.Shard018
import SkLaw.Acts.Shard019

/-!
# SkLaw.VerifyGaps.Gap011: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 25 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1949_276_sorted : act_1949_276_anchorTree.isSorted = true := by decide

theorem act_1949_276_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4", .between [true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_276_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_276_sorted (by decide)

theorem act_1949_277_sorted : act_1949_277_anchorTree.isSorted = true := by decide

theorem act_1949_277_gaps_not_mem :
    ∀ p ∈ ([("paragraf-102", .between [false, true]), ("paragraf-17a", .between [false, true]), ("paragraf-25", .between []), ("paragraf-41", .between [true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_277_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_277_sorted (by decide)

theorem act_1949_279_sorted : act_1949_279_anchorTree.isSorted = true := by decide

theorem act_1949_279_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1.odsek-4", .between [false, false, false, false, false, false]), ("paragraf-76", .between [true, true, true, false, true]), ("paragraf-89", .between [true, true, true, false, true, true, true, false]), ("paragraf-96", .between [true, true, true, true, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_279_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_279_sorted (by decide)

theorem act_1949_284_sorted : act_1949_284_anchorTree.isSorted = true := by decide

theorem act_1949_284_gaps_not_mem :
    ∀ p ∈ ([("paragraf-44", .between [true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_284_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_284_sorted (by decide)

theorem act_1949_287_sorted : act_1949_287_anchorTree.isSorted = true := by decide

theorem act_1949_287_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_287_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_287_sorted (by decide)

theorem act_1949_288_sorted : act_1949_288_anchorTree.isSorted = true := by decide

theorem act_1949_288_gaps_not_mem :
    ∀ p ∈ ([("paragraf-210", .between [false, true, false, true, true]), ("paragraf-31", .between [false, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_288_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_288_sorted (by decide)

theorem act_1949_290_sorted : act_1949_290_anchorTree.isSorted = true := by decide

theorem act_1949_290_gaps_not_mem :
    ∀ p ∈ ([("paragraf-24", .between [true, false]), ("paragraf-26", .between [true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_290_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_290_sorted (by decide)

theorem act_1950_107_sorted : act_1950_107_anchorTree.isSorted = true := by decide

theorem act_1950_107_gaps_not_mem :
    ∀ p ∈ ([("paragraf-40a", .between [false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1950_107_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1950_107_sorted (by decide)

theorem act_1950_161_sorted : act_1950_161_anchorTree.isSorted = true := by decide

theorem act_1950_161_gaps_not_mem :
    ∀ p ∈ ([("paragraf-19", .between [false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1950_161_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1950_161_sorted (by decide)

theorem act_1950_3_sorted : act_1950_3_anchorTree.isSorted = true := by decide

theorem act_1950_3_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5", .between [false, false, false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1950_3_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1950_3_sorted (by decide)

theorem act_1950_64_sorted : act_1950_64_anchorTree.isSorted = true := by decide

theorem act_1950_64_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11.odsek-1", .between [false, false, false, true, false, false, true]), ("paragraf-17.odsek-1", .between [false, true, false, false, true]), ("paragraf-17.odsek-3", .between [false, true, false, false, true]), ("paragraf-18.odsek-1", .between [false, true, false, false, true]), ("paragraf-20.odsek-2", .between [false, true, false, true, true, true, false]), ("paragraf-34", .between [true, true, true, false, false, false]), ("paragraf-4", .between [true, true, true, false, false, false]), ("paragraf-4.odsek-1", .between [true, true, true, false, false, false]), ("paragraf-5.odsek-1", .between [true, true, true, false, false, false]), ("paragraf-6.odsek-2", .between [true, true, true, false, false, false]), ("paragraf-7", .between [true, true, true, false, false, false]), ("paragraf-7.odsek-1", .between [true, true, true, false, false, false]), ("paragraf-7.odsek-2", .between [true, true, true, false, false, false]), ("paragraf-7.odsek-3", .between [true, true, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1950_64_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1950_64_sorted (by decide)

theorem act_1950_82_sorted : act_1950_82_anchorTree.isSorted = true := by decide

theorem act_1950_82_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11.odsek-1", .between [true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1950_82_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1950_82_sorted (by decide)

theorem act_1950_84_sorted : act_1950_84_anchorTree.isSorted = true := by decide

theorem act_1950_84_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-2", .between [false, true, false, false]), ("paragraf-12", .between [false, true, false, false]), ("paragraf-6", .between [true, true, false]), ("paragraf-7.odsek-1", .between [true, true, false]), ("paragraf-9.odsek-2", .between [true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1950_84_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1950_84_sorted (by decide)

theorem act_1950_98_sorted : act_1950_98_anchorTree.isSorted = true := by decide

theorem act_1950_98_gaps_not_mem :
    ∀ p ∈ ([("paragraf-18", .between [false, false, true]), ("paragraf-73", .between [true, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1950_98_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1950_98_sorted (by decide)

theorem act_1951_62_sorted : act_1951_62_anchorTree.isSorted = true := by decide

theorem act_1951_62_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5.odsek-3", .between [true, false, true, true, true]), ("paragraf-5a", .between [true, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1951_62_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1951_62_sorted (by decide)

theorem act_1952_7_sorted : act_1952_7_anchorTree.isSorted = true := by decide

theorem act_1952_7_gaps_not_mem :
    ∀ p ∈ ([("paragraf-111", .between [false, false, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1952_7_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1952_7_sorted (by decide)

theorem act_1953_41_sorted : act_1953_41_anchorTree.isSorted = true := by decide

theorem act_1953_41_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-2", .between [false, false, true, true]), ("paragraf-9.pismeno-b", .between [true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1953_41_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1953_41_sorted (by decide)

theorem act_1955_3_sorted : act_1955_3_anchorTree.isSorted = true := by decide

theorem act_1955_3_gaps_not_mem :
    ∀ p ∈ ([("paragraf-19", .between [false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1955_3_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1955_3_sorted (by decide)

theorem act_1956_12_sorted : act_1956_12_anchorTree.isSorted = true := by decide

theorem act_1956_12_gaps_not_mem :
    ∀ p ∈ ([("paragraf-45", .between [true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1956_12_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1956_12_sorted (by decide)

theorem act_1956_40_sorted : act_1956_40_anchorTree.isSorted = true := by decide

theorem act_1956_40_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, true, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1956_40_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1956_40_sorted (by decide)

theorem act_1957_22_sorted : act_1957_22_anchorTree.isSorted = true := by decide

theorem act_1957_22_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1.odsek-2", .between [true])] : List (String × GapWitness)),
      p.1 ∉ act_1957_22_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1957_22_sorted (by decide)

theorem act_1957_73_sorted : act_1957_73_anchorTree.isSorted = true := by decide

theorem act_1957_73_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1957_73_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1957_73_sorted (by decide)

theorem act_1958_31_sorted : act_1958_31_anchorTree.isSorted = true := by decide

theorem act_1958_31_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false]), ("paragraf-10.odsek-1", .between [false, false, false, false, false]), ("paragraf-12", .between [false, false, true, false, false]), ("paragraf-2", .between [false, false, true, false, false]), ("paragraf-2.odsek-1.pismeno-e", .between [false, false, true, false, false]), ("paragraf-2.odsek-3", .between [false, false, true, false, false]), ("paragraf-9.odsek-1", .between [false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1958_31_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1958_31_sorted (by decide)

theorem act_1958_32_sorted : act_1958_32_anchorTree.isSorted = true := by decide

theorem act_1958_32_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1958_32_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1958_32_sorted (by decide)

theorem act_1958_83_sorted : act_1958_83_anchorTree.isSorted = true := by decide

theorem act_1958_83_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.odsek-2", .between [true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1958_83_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1958_83_sorted (by decide)

end SkLaw.VerifyGaps
