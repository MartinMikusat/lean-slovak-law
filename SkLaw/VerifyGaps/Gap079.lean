import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113

/-!
# SkLaw.VerifyGaps.Gap079: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 6 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_2009_563_not_mem_0 : "paragraf-10.odsek-3" ∉ act_2009_563_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2010_119_sorted : act_2010_119_anchorTree.isSorted = true := by decide

theorem act_2010_119_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2.pismeno-a", .between [false, false, false, false, false]), ("paragraf-2.pismeno-c", .between [false, false, false, false, false]), ("paragraf-4", .between [false, false, false, false, false]), ("paragraf-5", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2010_119_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2010_119_sorted (by decide)

theorem act_2010_151_not_mem_0 : "paragraf-10a.odsek-1.pismeno-j" ∉ act_2010_151_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2010_67_sorted : act_2010_67_anchorTree.isSorted = true := by decide

theorem act_2010_67_gaps_not_mem :
    ∀ p ∈ ([("paragraf-41", .between [true, false, true, true, false, false, false, false, false]), ("paragraf-44", .between [true, false, true, true, false, false, false, false, false]), ("paragraf-46", .between [true, false, true, true, false, false, false, false, false]), ("paragraf-48", .between [true, false, true, true, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_2010_67_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2010_67_sorted (by decide)

theorem act_2010_7_not_mem_0 : "paragraf-10.odsek-2.pismeno-f" ∉ act_2010_7_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_2010_91_sorted : act_2010_91_anchorTree.isSorted = true := by decide

theorem act_2010_91_gaps_not_mem :
    ∀ p ∈ ([("paragraf-7.odsek-2", .between [true, true, true, false, false, true, true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_2010_91_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_2010_91_sorted (by decide)

end SkLaw.VerifyGaps
