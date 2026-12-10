import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard010
import SkLaw.Acts.Shard011
import SkLaw.Acts.Shard012

/-!
# SkLaw.VerifyGaps.Gap008: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 25 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1948_86_sorted : act_1948_86_anchorTree.isSorted = true := by decide

theorem act_1948_86_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [true, false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_86_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_86_sorted (by decide)

theorem act_1948_171_sorted : act_1948_171_anchorTree.isSorted = true := by decide

theorem act_1948_171_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_171_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_171_sorted (by decide)

theorem act_1948_174_sorted : act_1948_174_anchorTree.isSorted = true := by decide

theorem act_1948_174_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, true, false, true]), ("paragraf-11", .between [false, false, true, false, true]), ("paragraf-17", .between [false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_174_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_174_sorted (by decide)

theorem act_1948_185_sorted : act_1948_185_anchorTree.isSorted = true := by decide

theorem act_1948_185_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9", .between [true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_185_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_185_sorted (by decide)

theorem act_1948_211_sorted : act_1948_211_anchorTree.isSorted = true := by decide

theorem act_1948_211_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_211_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_211_sorted (by decide)

theorem act_1948_216_sorted : act_1948_216_anchorTree.isSorted = true := by decide

theorem act_1948_216_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_216_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_216_sorted (by decide)

theorem act_1948_226_sorted : act_1948_226_anchorTree.isSorted = true := by decide

theorem act_1948_226_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_226_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_226_sorted (by decide)

theorem act_1948_249_sorted : act_1948_249_anchorTree.isSorted = true := by decide

theorem act_1948_249_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9", .between [true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_249_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_249_sorted (by decide)

theorem act_1948_262_sorted : act_1948_262_anchorTree.isSorted = true := by decide

theorem act_1948_262_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_262_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_262_sorted (by decide)

theorem act_1948_273_sorted : act_1948_273_anchorTree.isSorted = true := by decide

theorem act_1948_273_gaps_not_mem :
    ∀ p ∈ ([("paragraf-54", .between [true, true, false, true, false]), ("paragraf-55", .between [true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_273_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_273_sorted (by decide)

theorem act_1948_288_sorted : act_1948_288_anchorTree.isSorted = true := by decide

theorem act_1948_288_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_288_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_288_sorted (by decide)

theorem act_1948_289_sorted : act_1948_289_anchorTree.isSorted = true := by decide

theorem act_1948_289_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_289_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_289_sorted (by decide)

theorem act_1948_290_sorted : act_1948_290_anchorTree.isSorted = true := by decide

theorem act_1948_290_gaps_not_mem :
    ∀ p ∈ ([("paragraf-38", .between [false, true, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_290_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_290_sorted (by decide)

theorem act_1948_294_sorted : act_1948_294_anchorTree.isSorted = true := by decide

theorem act_1948_294_gaps_not_mem :
    ∀ p ∈ ([("paragraf-33", .between [true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_294_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_294_sorted (by decide)

theorem act_1948_295_sorted : act_1948_295_anchorTree.isSorted = true := by decide

theorem act_1948_295_gaps_not_mem :
    ∀ p ∈ ([("paragraf-28", .between [true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_295_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_295_sorted (by decide)

theorem act_1948_296_sorted : act_1948_296_anchorTree.isSorted = true := by decide

theorem act_1948_296_gaps_not_mem :
    ∀ p ∈ ([("paragraf-195", .between [false, true, false, true, true, false, true, false]), ("paragraf-41", .between [true, false, true, false, true, false, true]), ("paragraf-42", .between [true, false, true, false, true, false, true]), ("paragraf-51", .between [true, false, true, true, true, false, true]), ("paragraf-55", .between [true, false, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_296_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_296_sorted (by decide)

theorem act_1948_298_sorted : act_1948_298_anchorTree.isSorted = true := by decide

theorem act_1948_298_gaps_not_mem :
    ∀ p ∈ ([("paragraf-41", .between [true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_298_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_298_sorted (by decide)

theorem act_1948_301_sorted : act_1948_301_anchorTree.isSorted = true := by decide

theorem act_1948_301_gaps_not_mem :
    ∀ p ∈ ([("paragraf-19", .between [false, true, true, true]), ("paragraf-8", .between [true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_301_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_301_sorted (by decide)

theorem act_1948_302_sorted : act_1948_302_anchorTree.isSorted = true := by decide

theorem act_1948_302_gaps_not_mem :
    ∀ p ∈ ([("paragraf-19", .between [false, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_302_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_302_sorted (by decide)

theorem act_1948_303_sorted : act_1948_303_anchorTree.isSorted = true := by decide

theorem act_1948_303_gaps_not_mem :
    ∀ p ∈ ([("paragraf-19", .between [false, true, true, true, false]), ("paragraf-37", .between [true, true, false, false, false]), ("paragraf-8", .between [true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_303_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_303_sorted (by decide)

theorem act_1948_307_sorted : act_1948_307_anchorTree.isSorted = true := by decide

theorem act_1948_307_gaps_not_mem :
    ∀ p ∈ ([("paragraf-57", .between [true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_307_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_307_sorted (by decide)

theorem act_1948_308_sorted : act_1948_308_anchorTree.isSorted = true := by decide

theorem act_1948_308_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_308_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_308_sorted (by decide)

theorem act_1948_309_sorted : act_1948_309_anchorTree.isSorted = true := by decide

theorem act_1948_309_gaps_not_mem :
    ∀ p ∈ ([("paragraf-53", .between [false, false]), ("paragraf-54", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_309_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_309_sorted (by decide)

theorem act_1948_311_sorted : act_1948_311_anchorTree.isSorted = true := by decide

theorem act_1948_311_gaps_not_mem :
    ∀ p ∈ ([("paragraf-156", .between [false, true, false, true, true]), ("paragraf-43", .between [true, true, false]), ("paragraf-7", .between [true, true, true, true, false, false]), ("paragraf-7.odsek-1", .between [true, true, true, true, false, false]), ("paragraf-7.odsek-2", .between [true, true, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1948_311_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_311_sorted (by decide)

theorem act_1948_313_sorted : act_1948_313_anchorTree.isSorted = true := by decide

theorem act_1948_313_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [false, false, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1948_313_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1948_313_sorted (by decide)

end SkLaw.VerifyGaps
