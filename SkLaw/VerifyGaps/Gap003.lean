import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard004
import SkLaw.Acts.Shard005
import SkLaw.Acts.Shard006

/-!
# SkLaw.VerifyGaps.Gap003: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 25 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1946_157_sorted : act_1946_157_anchorTree.isSorted = true := by decide

theorem act_1946_157_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_157_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_157_sorted (by decide)

theorem act_1946_164_sorted : act_1946_164_anchorTree.isSorted = true := by decide

theorem act_1946_164_gaps_not_mem :
    ∀ p ∈ ([("paragraf-164", .between [false, false, true, false, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_164_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_164_sorted (by decide)

theorem act_1946_85_sorted : act_1946_85_anchorTree.isSorted = true := by decide

theorem act_1946_85_gaps_not_mem :
    ∀ p ∈ ([("paragraf-23", .between [false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_85_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_85_sorted (by decide)

theorem act_1946_88_sorted : act_1946_88_anchorTree.isSorted = true := by decide

theorem act_1946_88_gaps_not_mem :
    ∀ p ∈ ([("paragraf-26", .between [true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_88_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_88_sorted (by decide)

theorem act_1946_89_sorted : act_1946_89_anchorTree.isSorted = true := by decide

theorem act_1946_89_gaps_not_mem :
    ∀ p ∈ ([("paragraf-30", .between [false, false]), ("paragraf-5", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_89_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_89_sorted (by decide)

theorem act_1946_97_sorted : act_1946_97_anchorTree.isSorted = true := by decide

theorem act_1946_97_gaps_not_mem :
    ∀ p ∈ ([("paragraf-27", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_97_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_97_sorted (by decide)

theorem act_1946_190_sorted : act_1946_190_anchorTree.isSorted = true := by decide

theorem act_1946_190_gaps_not_mem :
    ∀ p ∈ ([("paragraf-27", .between [false, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_190_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_190_sorted (by decide)

theorem act_1946_193_sorted : act_1946_193_anchorTree.isSorted = true := by decide

theorem act_1946_193_gaps_not_mem :
    ∀ p ∈ ([("paragraf-217", .between [false, true, true, true, true, false]), ("paragraf-40", .between [true, false, false]), ("paragraf-41", .between [true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_193_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_193_sorted (by decide)

theorem act_1946_195_sorted : act_1946_195_anchorTree.isSorted = true := by decide

theorem act_1946_195_gaps_not_mem :
    ∀ p ∈ ([("paragraf-48", .between [false, true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_195_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_195_sorted (by decide)

theorem act_1946_210_sorted : act_1946_210_anchorTree.isSorted = true := by decide

theorem act_1946_210_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_210_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_210_sorted (by decide)

theorem act_1946_211_sorted : act_1946_211_anchorTree.isSorted = true := by decide

theorem act_1946_211_gaps_not_mem :
    ∀ p ∈ ([("paragraf-23", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_211_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_211_sorted (by decide)

theorem act_1946_214_sorted : act_1946_214_anchorTree.isSorted = true := by decide

theorem act_1946_214_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17", .between [false, false]), ("paragraf-18", .between [false, false]), ("paragraf-19", .between [false, false]), ("paragraf-4", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_214_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_214_sorted (by decide)

theorem act_1946_218_sorted : act_1946_218_anchorTree.isSorted = true := by decide

theorem act_1946_218_gaps_not_mem :
    ∀ p ∈ ([("paragraf-18", .between [true, false, false, true]), ("paragraf-3", .between [true]), ("paragraf-543", .between [true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_218_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_218_sorted (by decide)

theorem act_1946_224_sorted : act_1946_224_anchorTree.isSorted = true := by decide

theorem act_1946_224_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, true]), ("paragraf-162", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_224_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_224_sorted (by decide)

theorem act_1946_227_sorted : act_1946_227_anchorTree.isSorted = true := by decide

theorem act_1946_227_gaps_not_mem :
    ∀ p ∈ ([("paragraf-28", .between [false, true, false, true, false, true]), ("paragraf-29", .between [false, true, false, true, false, true]), ("paragraf-69", .between [true, false, true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_227_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_227_sorted (by decide)

theorem act_1946_230_sorted : act_1946_230_anchorTree.isSorted = true := by decide

theorem act_1946_230_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_230_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_230_sorted (by decide)

theorem act_1946_232_sorted : act_1946_232_anchorTree.isSorted = true := by decide

theorem act_1946_232_gaps_not_mem :
    ∀ p ∈ ([("paragraf-344", .between [false, true, false, false, false, false, false, true, false]), ("paragraf-403", .between [false, true, false, true, false, false, true, true, false]), ("paragraf-403a", .between [false, true, false, true, false, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_232_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_232_sorted (by decide)

theorem act_1946_240_sorted : act_1946_240_anchorTree.isSorted = true := by decide

theorem act_1946_240_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_240_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_240_sorted (by decide)

theorem act_1946_241_sorted : act_1946_241_anchorTree.isSorted = true := by decide

theorem act_1946_241_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3", .between [false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_241_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_241_sorted (by decide)

theorem act_1946_244_sorted : act_1946_244_anchorTree.isSorted = true := by decide

theorem act_1946_244_gaps_not_mem :
    ∀ p ∈ ([("paragraf-27", .between [false, true, false]), ("paragraf-28", .between [false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_244_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_244_sorted (by decide)

theorem act_1946_251_sorted : act_1946_251_anchorTree.isSorted = true := by decide

theorem act_1946_251_gaps_not_mem :
    ∀ p ∈ ([("paragraf-212", .between [true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_251_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_251_sorted (by decide)

theorem act_1946_252_sorted : act_1946_252_anchorTree.isSorted = true := by decide

theorem act_1946_252_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, true, true, true]), ("paragraf-73", .between [true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_252_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_252_sorted (by decide)

theorem act_1946_253_sorted : act_1946_253_anchorTree.isSorted = true := by decide

theorem act_1946_253_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_253_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_253_sorted (by decide)

theorem act_1946_255_sorted : act_1946_255_anchorTree.isSorted = true := by decide

theorem act_1946_255_gaps_not_mem :
    ∀ p ∈ ([("paragraf-179", .between [false, true, true, true, true, true]), ("paragraf-210", .between [true, false, true, true, false, true, true]), ("paragraf-73", .between [true, true, true, true, false, false, false, true]), ("paragraf-81", .between [true, true, true, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1946_255_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_255_sorted (by decide)

theorem act_1946_257_sorted : act_1946_257_anchorTree.isSorted = true := by decide

theorem act_1946_257_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1946_257_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1946_257_sorted (by decide)

end SkLaw.VerifyGaps
