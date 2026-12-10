import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard013
import SkLaw.Acts.Shard014

/-!
# SkLaw.VerifyGaps.Gap010: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 25 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1949_171_sorted : act_1949_171_anchorTree.isSorted = true := by decide

theorem act_1949_171_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6", .between [true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_171_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_171_sorted (by decide)

theorem act_1949_172_sorted : act_1949_172_anchorTree.isSorted = true := by decide

theorem act_1949_172_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, true]), ("paragraf-9", .between [true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_172_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_172_sorted (by decide)

theorem act_1949_173_sorted : act_1949_173_anchorTree.isSorted = true := by decide

theorem act_1949_173_gaps_not_mem :
    ∀ p ∈ ([("paragraf-177", .between [false, false, true]), ("paragraf-268", .between [false, true, false, true]), ("paragraf-7.odsek-2", .between [true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_173_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_173_sorted (by decide)

theorem act_1949_174_sorted : act_1949_174_anchorTree.isSorted = true := by decide

theorem act_1949_174_gaps_not_mem :
    ∀ p ∈ ([("paragraf-60", .between [true, false]), ("paragraf-61", .between [true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_174_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_174_sorted (by decide)

theorem act_1949_175_sorted : act_1949_175_anchorTree.isSorted = true := by decide

theorem act_1949_175_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_175_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_175_sorted (by decide)

theorem act_1949_179_sorted : act_1949_179_anchorTree.isSorted = true := by decide

theorem act_1949_179_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, true, false]), ("paragraf-162", .between [false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_179_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_179_sorted (by decide)

theorem act_1949_181_sorted : act_1949_181_anchorTree.isSorted = true := by decide

theorem act_1949_181_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14", .between [false, false, true, false, false, false]), ("paragraf-37", .between [false, true, false, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_181_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_181_sorted (by decide)

theorem act_1949_183_sorted : act_1949_183_anchorTree.isSorted = true := by decide

theorem act_1949_183_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [false, false, true, false, false]), ("paragraf-20", .between [false, true, true, true]), ("paragraf-25", .between [false, true, true, true]), ("paragraf-26", .between [false, true, true, true]), ("paragraf-9", .between [true, true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_183_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_183_sorted (by decide)

theorem act_1949_184_sorted : act_1949_184_anchorTree.isSorted = true := by decide

theorem act_1949_184_gaps_not_mem :
    ∀ p ∈ ([("paragraf-41", .between [true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_184_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_184_sorted (by decide)

theorem act_1949_186_sorted : act_1949_186_anchorTree.isSorted = true := by decide

theorem act_1949_186_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, false, true, true, true, true]), ("paragraf-135", .between [false, false, true, true, true, true]), ("paragraf-136", .between [false, false, true, true, true, true]), ("paragraf-137", .between [false, false, true, true, true, true]), ("paragraf-147", .between [false, false, true, true, true, true]), ("paragraf-148", .between [false, false, true, true, true, true]), ("paragraf-15", .between [false, false, true, true, true, true]), ("paragraf-160", .between [false, false, true, true, true, true]), ("paragraf-17", .between [false, false, true, true, true, true]), ("paragraf-19", .between [false, false, true, true, true, true]), ("paragraf-195", .between [false, false, true, true, true, true]), ("paragraf-20", .between [false, true, false, true, false]), ("paragraf-211", .between [false, true, false, true, false]), ("paragraf-42", .between [false, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_186_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_186_sorted (by decide)

theorem act_1949_188_sorted : act_1949_188_anchorTree.isSorted = true := by decide

theorem act_1949_188_gaps_not_mem :
    ∀ p ∈ ([("paragraf-35", .between [false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_188_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_188_sorted (by decide)

theorem act_1949_191_sorted : act_1949_191_anchorTree.isSorted = true := by decide

theorem act_1949_191_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, false, true]), ("paragraf-7", .between [true, true, false]), ("paragraf-8", .between [true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_191_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_191_sorted (by decide)

theorem act_1949_200_sorted : act_1949_200_anchorTree.isSorted = true := by decide

theorem act_1949_200_gaps_not_mem :
    ∀ p ∈ ([("paragraf-145", .between [false, false, true, false, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_200_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_200_sorted (by decide)

theorem act_1949_205_sorted : act_1949_205_anchorTree.isSorted = true := by decide

theorem act_1949_205_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false]), ("paragraf-10", .between [false, false, false, false]), ("paragraf-11", .between [false, false, false, false]), ("paragraf-21", .between [false, false, false, false]), ("paragraf-24", .between [false, false, false, false]), ("paragraf-3", .between [false, false, false, false]), ("paragraf-35", .between [false, false, false, false]), ("paragraf-39", .between [false, false, false, false]), ("paragraf-4", .between [false, false, false, false]), ("paragraf-43.odsek-1", .between [false, false, false, false]), ("paragraf-45", .between [false, false, false, false]), ("paragraf-49", .between [false, false, false, false]), ("paragraf-5", .between [false, false, false, false]), ("paragraf-52.odsek-2", .between [false, false, false, false]), ("paragraf-53", .between [false, false, false, false]), ("paragraf-55", .between [false, false, false, false]), ("paragraf-56", .between [false, false, false, false]), ("paragraf-7", .between [false, false, false, false]), ("paragraf-9", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_205_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_205_sorted (by decide)

theorem act_1949_208_sorted : act_1949_208_anchorTree.isSorted = true := by decide

theorem act_1949_208_gaps_not_mem :
    ∀ p ∈ ([("paragraf-27", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_208_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_208_sorted (by decide)

theorem act_1949_214_sorted : act_1949_214_anchorTree.isSorted = true := by decide

theorem act_1949_214_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17", .between [false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_214_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_214_sorted (by decide)

theorem act_1949_225_sorted : act_1949_225_anchorTree.isSorted = true := by decide

theorem act_1949_225_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, false, false]), ("paragraf-2", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_225_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_225_sorted (by decide)

theorem act_1949_226_sorted : act_1949_226_anchorTree.isSorted = true := by decide

theorem act_1949_226_gaps_not_mem :
    ∀ p ∈ ([("paragraf-41", .between [true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_226_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_226_sorted (by decide)

theorem act_1949_235_sorted : act_1949_235_anchorTree.isSorted = true := by decide

theorem act_1949_235_gaps_not_mem :
    ∀ p ∈ ([("paragraf-42", .between [true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_235_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_235_sorted (by decide)

theorem act_1949_237_sorted : act_1949_237_anchorTree.isSorted = true := by decide

theorem act_1949_237_gaps_not_mem :
    ∀ p ∈ ([("paragraf-41", .between [true, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_237_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_237_sorted (by decide)

theorem act_1949_242_sorted : act_1949_242_anchorTree.isSorted = true := by decide

theorem act_1949_242_gaps_not_mem :
    ∀ p ∈ ([("paragraf-21", .between [false, false]), ("paragraf-43", .between [false, false, true, true, true, true]), ("paragraf-49", .between [false, false, true, true, true, true]), ("paragraf-57", .between [false, true, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_242_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_242_sorted (by decide)

theorem act_1949_243_sorted : act_1949_243_anchorTree.isSorted = true := by decide

theorem act_1949_243_gaps_not_mem :
    ∀ p ∈ ([("paragraf-147", .between [false, true, false, false, true, false, false]), ("paragraf-44", .between [true, false, true, false, true, true, false]), ("paragraf-97", .between [true, true, true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_243_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_243_sorted (by decide)

theorem act_1949_251_sorted : act_1949_251_anchorTree.isSorted = true := by decide

theorem act_1949_251_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_251_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_251_sorted (by decide)

theorem act_1949_271_sorted : act_1949_271_anchorTree.isSorted = true := by decide

theorem act_1949_271_gaps_not_mem :
    ∀ p ∈ ([("paragraf-210", .between [false, true, true]), ("paragraf-42", .between [true, false, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1949_271_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_271_sorted (by decide)

theorem act_1949_275_sorted : act_1949_275_anchorTree.isSorted = true := by decide

theorem act_1949_275_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false]), ("paragraf-2", .between [false, false, false]), ("paragraf-42", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1949_275_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1949_275_sorted (by decide)

end SkLaw.VerifyGaps
