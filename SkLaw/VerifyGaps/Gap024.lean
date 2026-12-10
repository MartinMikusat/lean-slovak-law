import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard064
import SkLaw.Acts.Shard065

/-!
# SkLaw.VerifyGaps.Gap024: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 22 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1992_71_sorted : act_1992_71_anchorTree.isSorted = true := by decide

theorem act_1992_71_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4.odsek-2.pismeno-z", .between [true, false, true, false, false, true, false, false, true]), ("prilohy.priloha-priloha_zakona_snr_c_71_1992_zb.op-sadzobnik_sudnych_poplatkov.text", .aboveMax), ("prilohy.priloha-priloha_zakona_snr_c_71_1992_zb.oznacenie", .aboveMax)] : List (String × GapWitness)),
      p.1 ∉ act_1992_71_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_71_sorted (by decide)

theorem act_1992_82_sorted : act_1992_82_anchorTree.isSorted = true := by decide

theorem act_1992_82_gaps_not_mem :
    ∀ p ∈ ([("paragraf-60", .between [true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_82_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_82_sorted (by decide)

theorem act_1992_87_sorted : act_1992_87_anchorTree.isSorted = true := by decide

theorem act_1992_87_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13", .between [false, false, false, true]), ("paragraf-45", .between [false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_87_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_87_sorted (by decide)

theorem act_1992_98_sorted : act_1992_98_anchorTree.isSorted = true := by decide

theorem act_1992_98_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_98_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_98_sorted (by decide)

theorem act_1992_162_sorted : act_1992_162_anchorTree.isSorted = true := by decide

theorem act_1992_162_gaps_not_mem :
    ∀ p ∈ ([("paragraf-23a", .between [false, false, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_162_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_162_sorted (by decide)

theorem act_1992_167_sorted : act_1992_167_anchorTree.isSorted = true := by decide

theorem act_1992_167_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false]), ("paragraf-3", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_167_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_167_sorted (by decide)

theorem act_1992_171_sorted : act_1992_171_anchorTree.isSorted = true := by decide

theorem act_1992_171_gaps_not_mem :
    ∀ p ∈ ([("paragraf-23", .between [false, false, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_171_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_171_sorted (by decide)

theorem act_1992_174_sorted : act_1992_174_anchorTree.isSorted = true := by decide

theorem act_1992_174_gaps_not_mem :
    ∀ p ∈ ([("paragraf-21", .between [false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_174_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_174_sorted (by decide)

theorem act_1992_175_sorted : act_1992_175_anchorTree.isSorted = true := by decide

theorem act_1992_175_gaps_not_mem :
    ∀ p ∈ ([("paragraf-19", .between [false, false, false, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_175_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_175_sorted (by decide)

theorem act_1992_186_sorted : act_1992_186_anchorTree.isSorted = true := by decide

theorem act_1992_186_gaps_not_mem :
    ∀ p ∈ ([("paragraf-110a", .between [false, false, false, true, false, true, false, false, false]), ("paragraf-241", .between [false, true, true, true, false, false, false, false, true, false]), ("paragraf-245", .between [false, true, true, true, false, false, false, false, true, false]), ("paragraf-246", .between [false, true, true, true, false, false, false, false, true, false]), ("paragraf-265", .between [false, true, true, true, false, false, false, true, true, true]), ("paragraf-273", .between [false, true, true, true, false, false, true, true, true]), ("paragraf-274", .between [false, true, true, true, false, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_186_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_186_sorted (by decide)

theorem act_1992_189_sorted : act_1992_189_anchorTree.isSorted = true := by decide

theorem act_1992_189_gaps_not_mem :
    ∀ p ∈ ([("paragraf-20", .between [false, true, true, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_189_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_189_sorted (by decide)

theorem act_1992_208_sorted : act_1992_208_anchorTree.isSorted = true := by decide

theorem act_1992_208_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4", .between [false, false, false, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_208_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_208_sorted (by decide)

theorem act_1992_216_sorted : act_1992_216_anchorTree.isSorted = true := by decide

theorem act_1992_216_gaps_not_mem :
    ∀ p ∈ ([("paragraf-127", .between [false, false, false, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_216_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_216_sorted (by decide)

theorem act_1992_247_not_mem_0 : "paragraf-9a" ∉ act_1992_247_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_1992_253_not_mem_0 : "paragraf-73" ∉ act_1992_253_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_1992_255_sorted : act_1992_255_anchorTree.isSorted = true := by decide

theorem act_1992_255_gaps_not_mem :
    ∀ p ∈ ([("paragraf-73", .between [true, false, false, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_255_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_255_sorted (by decide)

theorem act_1992_258_sorted : act_1992_258_anchorTree.isSorted = true := by decide

theorem act_1992_258_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13", .between [false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_258_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_258_sorted (by decide)

theorem act_1992_277_sorted : act_1992_277_anchorTree.isSorted = true := by decide

theorem act_1992_277_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17", .between [true]), ("paragraf-18", .between [true]), ("paragraf-35", .between [true, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_277_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_277_sorted (by decide)

theorem act_1992_290_sorted : act_1992_290_anchorTree.isSorted = true := by decide

theorem act_1992_290_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_290_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_290_sorted (by decide)

theorem act_1992_293_sorted : act_1992_293_anchorTree.isSorted = true := by decide

theorem act_1992_293_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, true, true, true, false, true, false]), ("paragraf-2.odsek-1", .between [false, true, true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_293_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_293_sorted (by decide)

theorem act_1992_295_sorted : act_1992_295_anchorTree.isSorted = true := by decide

theorem act_1992_295_gaps_not_mem :
    ∀ p ∈ ([("predpis.clanok-5", .between [true, true, true, false, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_295_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_295_sorted (by decide)

theorem act_1992_310_sorted : act_1992_310_anchorTree.isSorted = true := by decide

theorem act_1992_310_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.odsek-1.pismeno-b", .between [false, true, true, true, true, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_310_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_310_sorted (by decide)

end SkLaw.VerifyGaps
