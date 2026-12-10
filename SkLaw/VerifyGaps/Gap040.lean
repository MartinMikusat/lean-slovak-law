import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080

/-!
# SkLaw.VerifyGaps.Gap040: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 14 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2001_575_sorted : act_2001_575_anchorTree.isSorted = true := by decide

theorem act_2001_575_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1aaa", .between [false, false, true, true, false, true, false, true, false]), ("paragraf-24.odsek-6", .between [false, true, false, false, true, true, true, true, true]), ("paragraf-24.odsek-9", .between [false, true, false, false, true, true, true, true, true]), ("paragraf-24a", .between [false, true, false, false, true, true, true, true, true, true]), ("paragraf-40.odsek-5", .between [false, true, true, true, true, false, false, true, true, true]), ("paragraf-5.odsek-6", .between [true, true, false, true, false, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2001_575_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_575_sorted (by decide)

theorem act_2001_583_sorted : act_2001_583_anchorTree.isSorted = true := by decide

theorem act_2001_583_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3.odsek-1", .between [false, false, false, false]), ("paragraf-4.odsek-2", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2001_583_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2001_583_sorted (by decide)

theorem act_2002_34_sorted : act_2002_34_anchorTree.isSorted = true := by decide

theorem act_2002_34_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, false, false, false]), ("predpis.clanok-1.cast-druha.skupinaParagrafov-register_nadacii", .between [true, true, true, false, true, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2002_34_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_34_sorted (by decide)

theorem act_2002_41_sorted : act_2002_41_anchorTree.isSorted = true := by decide

theorem act_2002_41_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, false, true, false, true, true, true, true, false]), ("paragraf-4.odsek-3.pismeno-b", .between [false, true, false, false, true, true, false, false, true, true]), ("paragraf-4.odsek-4", .between [false, true, false, false, true, true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2002_41_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_41_sorted (by decide)

theorem act_2002_42_sorted : act_2002_42_anchorTree.isSorted = true := by decide

theorem act_2002_42_gaps_not_mem :
    ∀ p ∈ ([("paragraf-54", .between [true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2002_42_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_42_sorted (by decide)

theorem act_2002_49_sorted : act_2002_49_anchorTree.isSorted = true := by decide

theorem act_2002_49_gaps_not_mem :
    ∀ p ∈ ([("paragraf-35.odsek-10", .between [false, true, true, true, false, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2002_49_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_49_sorted (by decide)

theorem act_2002_95_sorted : act_2002_95_anchorTree.isSorted = true := by decide

theorem act_2002_95_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, false, false, false]), ("paragraf-11.odsek-1", .between [false, false, false, false]), ("paragraf-15", .between [false, false, false, false]), ("paragraf-34.odsek-9", .between [false, false, false, false]), ("paragraf-36.odsek-7", .between [false, false, false, false]), ("paragraf-4", .between [false, false, false, false]), ("paragraf-4.odsek-1", .between [false, false, false, false]), ("paragraf-43", .between [false, false, false, false]), ("paragraf-43.odsek-5.pismeno-i", .between [false, false, false, false]), ("paragraf-43.odsek-5.pismeno-m", .between [false, false, false, false]), ("paragraf-48", .between [false, false, false, false]), ("paragraf-51", .between [false, false, false, false]), ("paragraf-52.odsek-3", .between [false, false, false, false]), ("paragraf-8", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2002_95_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_95_sorted (by decide)

theorem act_2002_96_sorted : act_2002_96_anchorTree.isSorted = true := by decide

theorem act_2002_96_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false, false, false, false]), ("paragraf-2", .between [false, false, false, false, false]), ("paragraf-3.odsek-1.pismeno-a", .between [false, false, false, false, true, true]), ("paragraf-37.odsek-1", .between [false, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2002_96_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_96_sorted (by decide)

theorem act_2002_121_not_mem_0 : "paragraf-59" ∉ act_2002_121_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2002_128_sorted : act_2002_128_anchorTree.isSorted = true := by decide

theorem act_2002_128_gaps_not_mem :
    ∀ p ∈ ([("paragraf-8a", .between [true, false, true, true, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_2002_128_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_128_sorted (by decide)

theorem act_2002_129_sorted : act_2002_129_anchorTree.isSorted = true := by decide

theorem act_2002_129_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9a", .between [true, true, false, true, true, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2002_129_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_129_sorted (by decide)

theorem act_2002_237_sorted : act_2002_237_anchorTree.isSorted = true := by decide

theorem act_2002_237_gaps_not_mem :
    ∀ p ∈ ([("paragraf-22", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2002_237_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_237_sorted (by decide)

theorem act_2002_274_sorted : act_2002_274_anchorTree.isSorted = true := by decide

theorem act_2002_274_gaps_not_mem :
    ∀ p ∈ ([("paragraf-37.odsek-2.pismeno-d", .between [false, true, false, false, true, false, false]), ("paragraf-37.odsek-5.pismeno-c", .between [false, true, false, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2002_274_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_274_sorted (by decide)

theorem act_2002_282_sorted : act_2002_282_anchorTree.isSorted = true := by decide

theorem act_2002_282_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.text.pismeno-c", .between [false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_2002_282_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2002_282_sorted (by decide)

end SkLaw.VerifyGaps
