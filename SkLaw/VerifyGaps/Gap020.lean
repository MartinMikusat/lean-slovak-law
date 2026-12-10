import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard060

/-!
# SkLaw.VerifyGaps.Gap020: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 22 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1990_530_sorted : act_1990_530_anchorTree.isSorted = true := by decide

theorem act_1990_530_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-3", .between [false, false, false, true, false, false, true, true, true]), ("paragraf-14", .between [false, false, false, true, true, true, true, false, true]), ("paragraf-22.odsek-4", .between [false, true, false, false, true, false]), ("paragraf-3.odsek-1.pismeno-c.bod-1", .between [false, true, true, true, false, true, true, true, true]), ("paragraf-7.odsek-1", .between [true, true, false, false, true, true, false, true, true]), ("paragraf-8", .between [true, true, false, false, true, true, false, true, true]), ("paragraf-8.odsek-3", .between [true, true, false, false, true, true, false, true, true]), ("predpis.cast-stvrta.oddiel-1", .between [true, true, true, true, false, true, false, true]), ("predpis.cast-stvrta.oddiel-1.skupinaParagrafov-hypotekarne_zalozne_listy", .between [true, true, true, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1990_530_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_530_sorted (by decide)

theorem act_1990_575_sorted : act_1990_575_anchorTree.isSorted = true := by decide

theorem act_1990_575_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false, false, false]), ("paragraf-10", .between [false, false, false, false, false, false, false]), ("paragraf-11", .between [false, false, false, false, false, false, false]), ("paragraf-12", .between [false, false, false, false, false, false, false]), ("paragraf-13", .between [false, false, false, false, false, false, false]), ("paragraf-14", .between [false, false, false, false, false, false, false]), ("paragraf-17", .between [false, false, false, false, false, false, false]), ("paragraf-19", .between [false, false, false, false, false, false, false]), ("paragraf-2", .between [false, false, false, false, false, false, false]), ("paragraf-23", .between [false, false, false, false, false, false, false]), ("paragraf-25", .between [false, false, false, false, false, false, false]), ("paragraf-27", .between [false, false, false, false, false, false, false]), ("paragraf-4", .between [false, false, false, true, true, true, true, true]), ("paragraf-6", .between [false, false, false, true, true, true, true, true]), ("paragraf-7", .between [false, false, false, true, true, true, true, true]), ("paragraf-9", .between [false, false, false, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1990_575_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_575_sorted (by decide)

theorem act_1990_588_sorted : act_1990_588_anchorTree.isSorted = true := by decide

theorem act_1990_588_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6", .between [false, false, true, false, false, true, true]), ("paragraf-8", .between [false, false, true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1990_588_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_588_sorted (by decide)

theorem act_1991_112_sorted : act_1991_112_anchorTree.isSorted = true := by decide

theorem act_1991_112_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_112_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_112_sorted (by decide)

theorem act_1991_115_sorted : act_1991_115_anchorTree.isSorted = true := by decide

theorem act_1991_115_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13", .between [false, false, false, true, true]), ("paragraf-22", .between [false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_115_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_115_sorted (by decide)

theorem act_1991_116_sorted : act_1991_116_anchorTree.isSorted = true := by decide

theorem act_1991_116_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13", .between [false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1991_116_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_116_sorted (by decide)

theorem act_1991_117_sorted : act_1991_117_anchorTree.isSorted = true := by decide

theorem act_1991_117_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_117_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_117_sorted (by decide)

theorem act_1991_25_sorted : act_1991_25_anchorTree.isSorted = true := by decide

theorem act_1991_25_gaps_not_mem :
    ∀ p ∈ ([("paragraf-8", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_25_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_25_sorted (by decide)

theorem act_1991_87_sorted : act_1991_87_anchorTree.isSorted = true := by decide

theorem act_1991_87_gaps_not_mem :
    ∀ p ∈ ([("paragraf-155", .between [false, false, true, false, true, true, true, true, true]), ("paragraf-159", .between [false, false, true, false, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1991_87_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_87_sorted (by decide)

theorem act_1991_9_sorted : act_1991_9_anchorTree.isSorted = true := by decide

theorem act_1991_9_gaps_not_mem :
    ∀ p ∈ ([("paragraf-28", .between [true, false, true, false, false, false, false, true]), ("paragraf-29", .between [true, false, true, false, false, false, false, true]), ("paragraf-43", .between [true, false, true, false, true]), ("paragraf-45", .between [true, false, true, false, true]), ("paragraf-46", .between [true, false, true, false, true]), ("paragraf-54", .between [true, false, true, true, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_9_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_9_sorted (by decide)

theorem act_1991_92_sorted : act_1991_92_anchorTree.isSorted = true := by decide

theorem act_1991_92_gaps_not_mem :
    ∀ p ∈ ([("paragraf-22.odsek-1", .between [false, true, true, true, true, false, true, false, false]), ("paragraf-23", .between [false, true, true, true, true, false, true, false, false]), ("paragraf-24", .between [false, true, true, true, true, false, true, false, false]), ("paragraf-24.odsek-4", .between [false, true, true, true, true, false, true, false, false]), ("paragraf-25.odsek-1.pismeno-b", .between [false, true, true, true, true, false, true, false, false]), ("paragraf-27.odsek-2", .between [false, true, true, true, true, false, true, false, false]), ("paragraf-28", .between [false, true, true, true, true, false, true, false, false]), ("paragraf-28.odsek-3.pismeno-b", .between [false, true, true, true, true, false, true, false, false]), ("paragraf-29.odsek-11", .between [false, true, true, true, true, false, true, false, false]), ("paragraf-32.odsek-3", .between [false, true, true, true, true, true, false, false]), ("paragraf-35.odsek-2", .between [false, true, true, true, true, true, false, false]), ("predpis.cast-piata", .between [true, true, true, true, true, false, false, true, false]), ("predpis.cast-stvrta", .between [true, true, true, true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_92_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_92_sorted (by decide)

theorem act_1991_96_sorted : act_1991_96_anchorTree.isSorted = true := by decide

theorem act_1991_96_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false]), ("paragraf-15", .between [false, false]), ("paragraf-19", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_96_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_96_sorted (by decide)

theorem act_1991_138_sorted : act_1991_138_anchorTree.isSorted = true := by decide

theorem act_1991_138_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9a.odsek-8.pismeno-e", .between [true, false, false, true, false, false, true, true]), ("paragraf-9a.odsek-9.pismeno-c", .between [true, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_138_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_138_sorted (by decide)

theorem act_1991_144_sorted : act_1991_144_anchorTree.isSorted = true := by decide

theorem act_1991_144_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false, false, false, false]), ("paragraf-17", .between [false, false, false, false, true, false, true, true, true]), ("paragraf-2", .between [false, false, false, false, true, true, false, true]), ("paragraf-20", .between [false, false, false, false, true, true, false, true]), ("paragraf-23", .between [false, false, false, false, true, true, true]), ("paragraf-26", .between [false, false, false, false, true, true, true]), ("paragraf-36", .between [false, false, true, false, false, false, false, false, true]), ("paragraf-4", .between [false, false, true, false, true, true, false, true]), ("paragraf-44", .between [false, false, true, true, true, false, false, true]), ("paragraf-45", .between [false, false, true, true, true, false, false, true]), ("paragraf-49", .between [false, false, true, true, true, true]), ("paragraf-4a", .between [false, false, true, true, true, true]), ("paragraf-52", .between [false, true, false, false, false, false, true]), ("paragraf-53", .between [false, true, false, false, false, false, true]), ("paragraf-56", .between [false, true, false, false, true, true, false]), ("paragraf-56b", .between [false, true, false, false, true, true, true, false, false]), ("paragraf-58", .between [false, true, false, false, true, true, true, false, false]), ("paragraf-8", .between [false, true, false, false, true, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_144_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_144_sorted (by decide)

theorem act_1991_166_sorted : act_1991_166_anchorTree.isSorted = true := by decide

theorem act_1991_166_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-2", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1991_166_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_166_sorted (by decide)

theorem act_1991_173_sorted : act_1991_173_anchorTree.isSorted = true := by decide

theorem act_1991_173_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false, false, true, false]), ("paragraf-6", .between [true, false, false, true, true]), ("paragraf-9", .between [true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1991_173_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_173_sorted (by decide)

theorem act_1991_183_sorted : act_1991_183_anchorTree.isSorted = true := by decide

theorem act_1991_183_gaps_not_mem :
    ∀ p ∈ ([("paragraf-158", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_183_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_183_sorted (by decide)

theorem act_1991_187_sorted : act_1991_187_anchorTree.isSorted = true := by decide

theorem act_1991_187_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false, false, false, true]), ("paragraf-14", .between [false, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1991_187_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_187_sorted (by decide)

theorem act_1991_231_sorted : act_1991_231_anchorTree.isSorted = true := by decide

theorem act_1991_231_gaps_not_mem :
    ∀ p ∈ ([("paragraf-20", .between [false, true, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_231_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_231_sorted (by decide)

theorem act_1991_241_sorted : act_1991_241_anchorTree.isSorted = true := by decide

theorem act_1991_241_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1991_241_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_241_sorted (by decide)

theorem act_1991_276_sorted : act_1991_276_anchorTree.isSorted = true := by decide

theorem act_1991_276_gaps_not_mem :
    ∀ p ∈ ([("paragraf-111", .between [false, false, false, true, true, true, true]), ("paragraf-126", .between [false, false, false, true, true, true, true]), ("paragraf-46", .between [false, true, false, false, true, true, true]), ("paragraf-53", .between [false, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1991_276_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_276_sorted (by decide)

theorem act_1991_324_sorted : act_1991_324_anchorTree.isSorted = true := by decide

theorem act_1991_324_gaps_not_mem :
    ∀ p ∈ ([("paragraf-24a", .between [false, false, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1991_324_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1991_324_sorted (by decide)

end SkLaw.VerifyGaps
