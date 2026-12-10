import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard057

/-!
# SkLaw.VerifyGaps.Gap019: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 24 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1990_210_sorted : act_1990_210_anchorTree.isSorted = true := by decide

theorem act_1990_210_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, true, false, false]), ("paragraf-16", .between [false, false, false, true, false, false]), ("paragraf-17", .between [false, false, false, true, false, false]), ("paragraf-19", .between [false, false, false, true, false, false]), ("paragraf-21", .between [false, false, false, true, true, true, false, true]), ("paragraf-22", .between [false, false, false, true, true, true, false, true]), ("paragraf-23", .between [false, false, false, true, true, true, false, true]), ("paragraf-24", .between [false, false, false, true, true, true, false, true]), ("paragraf-25", .between [false, false, false, true, true, true, false, true]), ("paragraf-27", .between [false, false, false, true, true, true, false, true]), ("paragraf-29", .between [false, false, false, true, true, true, false, true]), ("paragraf-30", .between [false, false, true, false, false, true, false]), ("paragraf-34", .between [false, false, true, false, false, true, false]), ("paragraf-35", .between [false, false, true, false, false, true, false]), ("paragraf-41", .between [false, false, true, false, true, true, false, false]), ("paragraf-54", .between [false, false, true, true, false, true, true, false]), ("paragraf-58", .between [false, true, false, false, true, false, true, false]), ("paragraf-6", .between [false, true, false, false, true, false, true, false]), ("paragraf-77", .between [false, true, false, false, true, true]), ("paragraf-9", .between [false, true, false, false, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1990_210_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_210_sorted (by decide)

theorem act_1990_215_sorted : act_1990_215_anchorTree.isSorted = true := by decide

theorem act_1990_215_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [true, false, true, true]), ("paragraf-3.odsek-3", .between [true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1990_215_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_215_sorted (by decide)

theorem act_1990_221_sorted : act_1990_221_anchorTree.isSorted = true := by decide

theorem act_1990_221_gaps_not_mem :
    ∀ p ∈ ([("paragraf-21", .between [false, false, false]), ("paragraf-23", .between [false, false, false]), ("paragraf-29", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_221_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_221_sorted (by decide)

theorem act_1990_83_sorted : act_1990_83_anchorTree.isSorted = true := by decide

theorem act_1990_83_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, true, false, false]), ("paragraf-11.odsek-4", .between [false, false, false, true, true, false, false]), ("paragraf-16.odsek-3", .between [false, true, false, false, true, true, false, true]), ("paragraf-17b.odsek-7", .between [false, true, false, true, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1990_83_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_83_sorted (by decide)

theorem act_1990_93_sorted : act_1990_93_anchorTree.isSorted = true := by decide

theorem act_1990_93_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_93_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_93_sorted (by decide)

theorem act_1990_248_sorted : act_1990_248_anchorTree.isSorted = true := by decide

theorem act_1990_248_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_248_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_248_sorted (by decide)

theorem act_1990_249_sorted : act_1990_249_anchorTree.isSorted = true := by decide

theorem act_1990_249_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false]), ("paragraf-2", .between [false, false, false, false]), ("paragraf-38", .between [false, false, false, false]), ("paragraf-39", .between [false, false, false, false]), ("paragraf-41", .between [false, false, false, false]), ("paragraf-42", .between [false, false, false, false]), ("paragraf-43", .between [false, false, false, false]), ("paragraf-60", .between [false, false, false, false]), ("paragraf-96", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_249_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_249_sorted (by decide)

theorem act_1990_252_sorted : act_1990_252_anchorTree.isSorted = true := by decide

theorem act_1990_252_gaps_not_mem :
    ∀ p ∈ ([("paragraf-79", .between [true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1990_252_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_252_sorted (by decide)

theorem act_1990_270_sorted : act_1990_270_anchorTree.isSorted = true := by decide

theorem act_1990_270_gaps_not_mem :
    ∀ p ∈ ([("paragraf-46", .between [true, false, true, true, false, true, false]), ("paragraf-51", .between [true, true, false, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1990_270_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_270_sorted (by decide)

theorem act_1990_288_sorted : act_1990_288_anchorTree.isSorted = true := by decide

theorem act_1990_288_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13", .between [false, false, false, false, false, true, true]), ("paragraf-15", .between [false, false, false, false, false, true, true]), ("paragraf-16", .between [false, false, false, false, false, true, true]), ("paragraf-18", .between [false, false, false, false, false, true, true]), ("paragraf-19", .between [false, false, false, false, false, true, true]), ("paragraf-2", .between [false, false, false, false, false, true, true]), ("paragraf-3", .between [false, false, false, false, false, true, true]), ("paragraf-4", .between [false, false, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1990_288_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_288_sorted (by decide)

theorem act_1990_305_sorted : act_1990_305_anchorTree.isSorted = true := by decide

theorem act_1990_305_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false]), ("paragraf-13", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_305_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_305_sorted (by decide)

theorem act_1990_350_sorted : act_1990_350_anchorTree.isSorted = true := by decide

theorem act_1990_350_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, false, false, true]), ("paragraf-41", .between [true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_350_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_350_sorted (by decide)

theorem act_1990_369_sorted : act_1990_369_anchorTree.isSorted = true := by decide

theorem act_1990_369_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11.odsek-7", .between [false, false, false, true, false, false, false, false, true]), ("paragraf-19.odsek-2", .between [false, true, false, false, true, true, true, false, false]), ("paragraf-27.odsek-1.bod-3", .between [true, false, false, false, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1990_369_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_369_sorted (by decide)

theorem act_1990_371_sorted : act_1990_371_anchorTree.isSorted = true := by decide

theorem act_1990_371_gaps_not_mem :
    ∀ p ∈ ([("paragraf-24", .between [false, true, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_371_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_371_sorted (by decide)

theorem act_1990_372_sorted : act_1990_372_anchorTree.isSorted = true := by decide

theorem act_1990_372_gaps_not_mem :
    ∀ p ∈ ([("paragraf-42a", .between [false, true, false, true, false, false, false, false, false]), ("paragraf-49.odsek-1.pismeno-g", .between [false, true, true, false, false, false, false, true, true, false]), ("paragraf-60.odsek-3.pismeno-e", .between [false, true, true, true, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_372_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_372_sorted (by decide)

theorem act_1990_377_sorted : act_1990_377_anchorTree.isSorted = true := by decide

theorem act_1990_377_gaps_not_mem :
    ∀ p ∈ ([("paragraf-26a.odsek-2", .between [false, true, true, false, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1990_377_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_377_sorted (by decide)

theorem act_1990_381_sorted : act_1990_381_anchorTree.isSorted = true := by decide

theorem act_1990_381_gaps_not_mem :
    ∀ p ∈ ([("paragraf-57", .between [true, false, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_381_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_381_sorted (by decide)

theorem act_1990_401_sorted : act_1990_401_anchorTree.isSorted = true := by decide

theorem act_1990_401_gaps_not_mem :
    ∀ p ∈ ([("paragraf-21a.odsek-2", .between [false, true, true, true, false, true, true, false, false]), ("paragraf-30.odsek-1", .between [true, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1990_401_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_401_sorted (by decide)

theorem act_1990_403_sorted : act_1990_403_anchorTree.isSorted = true := by decide

theorem act_1990_403_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15.odsek-1.pismeno-a", .between [false, false, true, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1990_403_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_403_sorted (by decide)

theorem act_1990_425_sorted : act_1990_425_anchorTree.isSorted = true := by decide

theorem act_1990_425_gaps_not_mem :
    ∀ p ∈ ([("paragraf-71", .between [true, true, false]), ("paragraf-73", .between [true, true, false]), ("paragraf-75", .between [true, true, false]), ("paragraf-76", .between [true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_425_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_425_sorted (by decide)

theorem act_1990_459_sorted : act_1990_459_anchorTree.isSorted = true := by decide

theorem act_1990_459_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false]), ("paragraf-15", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_459_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_459_sorted (by decide)

theorem act_1990_475_sorted : act_1990_475_anchorTree.isSorted = true := by decide

theorem act_1990_475_gaps_not_mem :
    ∀ p ∈ ([("paragraf-60", .between [false, false, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_475_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_475_sorted (by decide)

theorem act_1990_481_sorted : act_1990_481_anchorTree.isSorted = true := by decide

theorem act_1990_481_gaps_not_mem :
    ∀ p ∈ ([("paragraf-53", .between [true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1990_481_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_481_sorted (by decide)

theorem act_1990_527_sorted : act_1990_527_anchorTree.isSorted = true := by decide

theorem act_1990_527_gaps_not_mem :
    ∀ p ∈ ([("paragraf-23", .between [false, false, false, false, false, false]), ("paragraf-24", .between [false, false, false, false, false, false]), ("paragraf-42", .between [false, false, false, false, false, false]), ("paragraf-62", .between [false, false, false, false, false, false]), ("paragraf-67", .between [false, false, false, false, false, false]), ("paragraf-77", .between [false, false, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1990_527_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1990_527_sorted (by decide)

end SkLaw.VerifyGaps
