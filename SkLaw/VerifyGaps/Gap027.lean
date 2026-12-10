import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069

/-!
# SkLaw.VerifyGaps.Gap027: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 16 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1992_589_sorted : act_1992_589_anchorTree.isSorted = true := by decide

theorem act_1992_589_gaps_not_mem :
    ∀ p ∈ ([("paragraf-145a", .between [false, false, false, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_589_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_589_sorted (by decide)

theorem act_1992_591_sorted : act_1992_591_anchorTree.isSorted = true := by decide

theorem act_1992_591_gaps_not_mem :
    ∀ p ∈ ([("paragraf-124", .between [false, false, true, false, false, false, false, false, true]), ("paragraf-155", .between [false, false, true, false, false, true, false]), ("paragraf-187", .between [false, false, true, false, true, false, false, true, false]), ("paragraf-217", .between [false, false, true, false, true, true, false, true, true]), ("paragraf-261", .between [false, false, true, true, false, true, true, false, true]), ("paragraf-469", .between [false, true, true, false, false, true, false, true, true, false]), ("paragraf-470", .between [false, true, true, false, true, false, true, false]), ("paragraf-642", .between [true, false, false, true, true, false, false, true, false]), ("paragraf-762", .between [true, false, true, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_591_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_591_sorted (by decide)

theorem act_1992_600_sorted : act_1992_600_anchorTree.isSorted = true := by decide

theorem act_1992_600_gaps_not_mem :
    ∀ p ∈ ([("paragraf-124.odsek-1", .between [false, true, false, true, true, true, false, true]), ("paragraf-13", .between [false, true, false, true, true, true, false, true]), ("paragraf-13.odsek-3", .between [false, true, false, true, true, true, false, true]), ("paragraf-155.odsek-3", .between [false, true, false, true, true, true, false, true]), ("paragraf-156.odsek-3", .between [false, true, false, true, true, true, false, true]), ("paragraf-157", .between [false, true, false, true, true, true, false, true]), ("paragraf-187.odsek-1", .between [false, true, false, true, true, true, false, true]), ("paragraf-19", .between [false, true, false, true, true, true, false, true]), ("paragraf-217", .between [false, true, false, true, true, true, false, true]), ("paragraf-217.odsek-1", .between [false, true, false, true, true, true, false, true]), ("paragraf-261.odsek-3.pismeno-a", .between [false, true, false, true, true, true, false, true]), ("paragraf-261.odsek-4", .between [false, true, false, true, true, true, false, true]), ("paragraf-3", .between [false, true, false, true, true, true, false, true]), ("paragraf-3.odsek-1.pismeno-c", .between [false, true, false, true, true, true, false, true]), ("paragraf-3.odsek-2.pismeno-a", .between [false, true, false, true, true, true, false, true]), ("paragraf-37", .between [false, true, false, true, true, true, false, true]), ("paragraf-45", .between [false, true, false, true, true, true, false, true]), ("paragraf-49", .between [false, true, false, true, true, true, false, true]), ("paragraf-5.odsek-5", .between [false, true, false, true, true, true, false, true]), ("paragraf-50", .between [false, true, false, true, true, true, false, true]), ("paragraf-50.odsek-4", .between [false, true, false, true, true, true, false, true]), ("paragraf-642", .between [false, true, false, true, true, true, false, true]), ("paragraf-67", .between [false, true, false, true, true, true, false, true]), ("paragraf-67.odsek-1", .between [false, true, false, true, true, true, false, true]), ("paragraf-67.odsek-2", .between [false, true, false, true, true, true, false, true]), ("paragraf-707", .between [false, true, true, false, false, false, false]), ("paragraf-72.odsek-1", .between [false, true, true, false, false, false, false]), ("paragraf-74", .between [false, true, true, false, false, false, false]), ("paragraf-762", .between [false, true, true, false, false, false, false]), ("paragraf-79.odsek-3", .between [false, true, true, false, false, false, false]), ("paragraf-80", .between [false, true, true, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_600_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_600_sorted (by decide)

theorem act_1992_612_sorted : act_1992_612_anchorTree.isSorted = true := by decide

theorem act_1992_612_gaps_not_mem :
    ∀ p ∈ ([("paragraf-107", .between [false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_612_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_612_sorted (by decide)

theorem act_1992_613_sorted : act_1992_613_anchorTree.isSorted = true := by decide

theorem act_1992_613_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17", .between [false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_613_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_613_sorted (by decide)

theorem act_1992_614_sorted : act_1992_614_anchorTree.isSorted = true := by decide

theorem act_1992_614_gaps_not_mem :
    ∀ p ∈ ([("paragraf-12", .between [false, false, false, true, true, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1992_614_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_614_sorted (by decide)

theorem act_1992_616_sorted : act_1992_616_anchorTree.isSorted = true := by decide

theorem act_1992_616_gaps_not_mem :
    ∀ p ∈ ([("paragraf-19.odsek-4", .between [false, false, true, true, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1992_616_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1992_616_sorted (by decide)

theorem act_1993_10_sorted : act_1993_10_anchorTree.isSorted = true := by decide

theorem act_1993_10_gaps_not_mem :
    ∀ p ∈ ([("paragraf-17.odsek-5", .between [false, false, false, false, false, false]), ("paragraf-18.odsek-3", .between [false, false, false, false, false, false]), ("paragraf-18.odsek-4", .between [false, false, false, false, false, false]), ("paragraf-18.odsek-6", .between [false, false, false, false, false, false]), ("paragraf-20.odsek-2", .between [false, false, false, false, false, false]), ("paragraf-25.odsek-4", .between [false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1993_10_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1993_10_sorted (by decide)

theorem act_1993_13_sorted : act_1993_13_anchorTree.isSorted = true := by decide

theorem act_1993_13_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5.odsek-1", .between [true, true, false, true, true, false, true]), ("paragraf-5.odsek-2", .between [true, true, false, true, true, false, true]), ("paragraf-6.odsek-1", .between [true, true, false, true, true, false, true]), ("paragraf-6.odsek-2", .between [true, true, false, true, true, false, true]), ("paragraf-6.odsek-3", .between [true, true, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1993_13_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1993_13_sorted (by decide)

theorem act_1993_14_sorted : act_1993_14_anchorTree.isSorted = true := by decide

theorem act_1993_14_gaps_not_mem :
    ∀ p ∈ ([("paragraf-36.odsek-1", .between [false, true, true, false, true, true]), ("paragraf-8", .between [true, false, false, false, true, false]), ("paragraf-9.odsek-1", .between [true, false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1993_14_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1993_14_sorted (by decide)

theorem act_1993_17_sorted : act_1993_17_anchorTree.isSorted = true := by decide

theorem act_1993_17_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1993_17_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1993_17_sorted (by decide)

theorem act_1993_32_sorted : act_1993_32_anchorTree.isSorted = true := by decide

theorem act_1993_32_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10", .between [false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1993_32_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1993_32_sorted (by decide)

theorem act_1993_40_sorted : act_1993_40_anchorTree.isSorted = true := by decide

theorem act_1993_40_gaps_not_mem :
    ∀ p ∈ ([("paragraf-31", .between [false, false, true, true, false, false]), ("paragraf-34", .between [false, false, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1993_40_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1993_40_sorted (by decide)

theorem act_1993_83_sorted : act_1993_83_anchorTree.isSorted = true := by decide

theorem act_1993_83_gaps_not_mem :
    ∀ p ∈ ([("paragraf-10.odsek-2", .between [false, false, false, false, false, true, true]), ("paragraf-6.odsek-3", .between [false, false, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1993_83_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1993_83_sorted (by decide)

theorem act_1993_182_sorted : act_1993_182_anchorTree.isSorted = true := by decide

theorem act_1993_182_gaps_not_mem :
    ∀ p ∈ ([("paragraf-14.odsek-7", .between [false, false, false, true, false, true, false, false, false, true]), ("paragraf-2.odsek-4", .between [false, true, false, true, false, true, false, false, true]), ("paragraf-2.odsek-5", .between [false, true, false, true, false, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1993_182_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1993_182_sorted (by decide)

theorem act_1993_258_sorted : act_1993_258_anchorTree.isSorted = true := by decide

theorem act_1993_258_gaps_not_mem :
    ∀ p ∈ ([("prilohy.priloha-priloha_zakona_narodnej_rady_slovenskej_republiky_c_258_1993_z_z.op-pismeno_g", .aboveMax)] : List (String × GapWitness)),
      p.1 ∉ act_1993_258_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1993_258_sorted (by decide)

end SkLaw.VerifyGaps
