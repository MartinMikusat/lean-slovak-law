import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard008
import SkLaw.Acts.Shard009

/-!
# SkLaw.VerifyGaps.Gap006: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 25 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1947_152_sorted : act_1947_152_anchorTree.isSorted = true := by decide

theorem act_1947_152_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_152_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_152_sorted (by decide)

theorem act_1947_153_sorted : act_1947_153_anchorTree.isSorted = true := by decide

theorem act_1947_153_gaps_not_mem :
    ∀ p ∈ ([("paragraf-65", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_153_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_153_sorted (by decide)

theorem act_1947_156_sorted : act_1947_156_anchorTree.isSorted = true := by decide

theorem act_1947_156_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [false, false, false, true]), ("paragraf-16", .between [false, false, false, true]), ("paragraf-18", .between [false, false, false, true]), ("paragraf-20", .between [false, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_156_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_156_sorted (by decide)

theorem act_1947_157_sorted : act_1947_157_anchorTree.isSorted = true := by decide

theorem act_1947_157_gaps_not_mem :
    ∀ p ∈ ([("paragraf-51", .between [true, true, false, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_157_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_157_sorted (by decide)

theorem act_1947_159_sorted : act_1947_159_anchorTree.isSorted = true := by decide

theorem act_1947_159_gaps_not_mem :
    ∀ p ∈ ([("paragraf-100", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_159_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_159_sorted (by decide)

theorem act_1947_163_sorted : act_1947_163_anchorTree.isSorted = true := by decide

theorem act_1947_163_gaps_not_mem :
    ∀ p ∈ ([("paragraf-38", .between [true, false, false, false, true, false, true, true, true]), ("paragraf-43", .between [true, false, true, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_163_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_163_sorted (by decide)

theorem act_1947_173_sorted : act_1947_173_anchorTree.isSorted = true := by decide

theorem act_1947_173_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5", .between [false, false, true, false]), ("paragraf-7", .between [false, false, true, false]), ("paragraf-8", .between [false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_173_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_173_sorted (by decide)

theorem act_1947_175_sorted : act_1947_175_anchorTree.isSorted = true := by decide

theorem act_1947_175_gaps_not_mem :
    ∀ p ∈ ([("paragraf-100", .between [false, false, true, false, true]), ("paragraf-147", .between [false, true, false, false, false]), ("paragraf-149", .between [false, true, false, false, false]), ("paragraf-151", .between [false, true, false, false, false]), ("paragraf-152", .between [false, true, false, false, false]), ("paragraf-154", .between [false, true, false, false, false]), ("paragraf-155", .between [false, true, false, false, false]), ("paragraf-156", .between [false, true, false, false, false]), ("paragraf-159", .between [false, true, false, false, false]), ("paragraf-161", .between [false, true, false, false, false]), ("paragraf-24", .between [false, true, false]), ("paragraf-88", .between [true, false, true, true, true, true]), ("paragraf-89", .between [true, false, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_175_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_175_sorted (by decide)

theorem act_1947_177_sorted : act_1947_177_anchorTree.isSorted = true := by decide

theorem act_1947_177_gaps_not_mem :
    ∀ p ∈ ([("paragraf-15", .between [true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_177_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_177_sorted (by decide)

theorem act_1947_179_sorted : act_1947_179_anchorTree.isSorted = true := by decide

theorem act_1947_179_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_179_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_179_sorted (by decide)

theorem act_1947_180_sorted : act_1947_180_anchorTree.isSorted = true := by decide

theorem act_1947_180_gaps_not_mem :
    ∀ p ∈ ([("paragraf-120", .between [false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_180_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_180_sorted (by decide)

theorem act_1947_193_sorted : act_1947_193_anchorTree.isSorted = true := by decide

theorem act_1947_193_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, false, false, true, false]), ("paragraf-17", .between [false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_193_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_193_sorted (by decide)

theorem act_1947_194_sorted : act_1947_194_anchorTree.isSorted = true := by decide

theorem act_1947_194_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, true, false, true]), ("paragraf-11", .between [false, true, false, true]), ("paragraf-18c", .between [false, true, false, true]), ("paragraf-20", .between [true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_194_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_194_sorted (by decide)

theorem act_1947_212_sorted : act_1947_212_anchorTree.isSorted = true := by decide

theorem act_1947_212_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, false, false, false, false]), ("paragraf-105", .between [false, false, false, false, false, false, false]), ("paragraf-108", .between [false, false, false, false, false, false, false]), ("paragraf-11", .between [false, false, false, false, false, false, false]), ("paragraf-12", .between [false, false, false, false, false, false, false]), ("paragraf-17", .between [false, false, false, false, false, false, false]), ("paragraf-176", .between [false, false, false, false, false, false, false]), ("paragraf-2", .between [false, false, false, false, false, false, false]), ("paragraf-20", .between [false, false, false, false, false, false, false]), ("paragraf-214", .between [false, false, false, false, false, false, false]), ("paragraf-215", .between [false, false, false, false, false, false, false]), ("paragraf-216", .between [false, false, false, false, false, false, false]), ("paragraf-40", .between [false, false, false, false, false, false, false]), ("paragraf-6", .between [false, false, false, false, false, false, false]), ("paragraf-62", .between [false, false, false, false, false, false, false]), ("paragraf-69", .between [false, false, false, false, false, false, false]), ("paragraf-8", .between [false, false, false, false, false, false, false]), ("paragraf-87", .between [false, false, false, false, false, false, false]), ("paragraf-9", .between [false, false, false, false, false, false, false]), ("paragraf-92", .between [false, false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_212_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_212_sorted (by decide)

theorem act_1947_213_sorted : act_1947_213_anchorTree.isSorted = true := by decide

theorem act_1947_213_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, true, true, true]), ("paragraf-17", .between [false, true, true, true]), ("paragraf-7", .between [true, false, true, true]), ("paragraf-9", .between [true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_213_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_213_sorted (by decide)

theorem act_1947_218_sorted : act_1947_218_anchorTree.isSorted = true := by decide

theorem act_1947_218_gaps_not_mem :
    ∀ p ∈ ([("paragraf-19", .between [false, false, false, true]), ("paragraf-21", .between [false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_218_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_218_sorted (by decide)

theorem act_1947_219_sorted : act_1947_219_anchorTree.isSorted = true := by decide

theorem act_1947_219_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false]), ("paragraf-6", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_219_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_219_sorted (by decide)

theorem act_1947_221_sorted : act_1947_221_anchorTree.isSorted = true := by decide

theorem act_1947_221_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_221_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_221_sorted (by decide)

theorem act_1947_222_sorted : act_1947_222_anchorTree.isSorted = true := by decide

theorem act_1947_222_gaps_not_mem :
    ∀ p ∈ ([("paragraf-99", .between [true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_222_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_222_sorted (by decide)

theorem act_1947_224_sorted : act_1947_224_anchorTree.isSorted = true := by decide

theorem act_1947_224_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_224_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_224_sorted (by decide)

theorem act_1947_228_sorted : act_1947_228_anchorTree.isSorted = true := by decide

theorem act_1947_228_gaps_not_mem :
    ∀ p ∈ ([("paragraf-23", .between [true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_228_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_228_sorted (by decide)

theorem act_1947_230_sorted : act_1947_230_anchorTree.isSorted = true := by decide

theorem act_1947_230_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1947_230_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_230_sorted (by decide)

theorem act_1947_231_sorted : act_1947_231_anchorTree.isSorted = true := by decide

theorem act_1947_231_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [false, false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1947_231_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1947_231_sorted (by decide)

theorem act_1948_10_sorted : act_1948_10_anchorTree.isSorted = true := by decide

theorem act_1948_10_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_10_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_10_sorted (by decide)

theorem act_1948_16_sorted : act_1948_16_anchorTree.isSorted = true := by decide

theorem act_1948_16_gaps_not_mem :
    ∀ p ∈ ([("paragraf-6", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_16_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_16_sorted (by decide)

end SkLaw.VerifyGaps
