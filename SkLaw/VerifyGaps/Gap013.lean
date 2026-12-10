import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard025
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard028
import SkLaw.Acts.Shard029
import SkLaw.Acts.Shard030
import SkLaw.Acts.Shard031

/-!
# SkLaw.VerifyGaps.Gap013: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 25 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1964_53_sorted : act_1964_53_anchorTree.isSorted = true := by decide

theorem act_1964_53_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13.odsek-3", .between [false, true, false, false, false, true]), ("paragraf-142.odsek-3", .between [false, true, false, false, false, true]), ("paragraf-5", .between [true, false, true, true, true]), ("paragraf-5.odsek-1", .between [true, false, true, true, true]), ("paragraf-5.odsek-3", .between [true, false, true, true, true]), ("paragraf-7", .between [true, true, false, false, true, false]), ("paragraf-7.odsek-1", .between [true, true, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1964_53_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1964_53_sorted (by decide)

theorem act_1964_62_sorted : act_1964_62_anchorTree.isSorted = true := by decide

theorem act_1964_62_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1.odsek-1", .between [false, false, false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1964_62_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1964_62_sorted (by decide)

theorem act_1965_147_sorted : act_1965_147_anchorTree.isSorted = true := by decide

theorem act_1965_147_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5", .between [false, false, false, true, false, false, false]), ("paragraf-8", .between [false, false, false, true, true, false, false]), ("paragraf-8a", .between [false, false, false, true, true, false, false]), ("paragraf-9", .between [false, false, false, true, true, false, false]), ("paragraf-9a", .between [false, false, false, true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1965_147_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1965_147_sorted (by decide)

theorem act_1965_97_sorted : act_1965_97_anchorTree.isSorted = true := by decide

theorem act_1965_97_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9.odsek-2", .between [true])] : List (String × GapWitness)),
      p.1 ∉ act_1965_97_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1965_97_sorted (by decide)

theorem act_1966_83_sorted : act_1966_83_anchorTree.isSorted = true := by decide

theorem act_1966_83_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5.odsek-1.pismeno-b", .between [true, true, true, false]), ("paragraf-6.odsek-1", .between [true, true, true, false]), ("paragraf-8.odsek-1", .between [true, true, true, false]), ("paragraf-8.odsek-3", .between [true, true, true, false]), ("paragraf-9.odsek-2.pismeno-e", .between [true, true, true, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1966_83_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1966_83_sorted (by decide)

theorem act_1966_88_sorted : act_1966_88_anchorTree.isSorted = true := by decide

theorem act_1966_88_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9.odsek-2.pismeno-a", .between [true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1966_88_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1966_88_sorted (by decide)

theorem act_1967_1_sorted : act_1967_1_anchorTree.isSorted = true := by decide

theorem act_1967_1_gaps_not_mem :
    ∀ p ∈ ([("paragraf-4.odsek-2", .between [true, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1967_1_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1967_1_sorted (by decide)

theorem act_1967_13_sorted : act_1967_13_anchorTree.isSorted = true := by decide

theorem act_1967_13_gaps_not_mem :
    ∀ p ∈ ([("paragraf-2", .between [false, false, false, false]), ("paragraf-35", .between [false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1967_13_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1967_13_sorted (by decide)

theorem act_1967_71_sorted : act_1967_71_anchorTree.isSorted = true := by decide

theorem act_1967_71_gaps_not_mem :
    ∀ p ∈ ([("paragraf-69.odsek-2", .between [true, false, true, true, true, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1967_71_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1967_71_sorted (by decide)

theorem act_1968_142_sorted : act_1968_142_anchorTree.isSorted = true := by decide

theorem act_1968_142_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9.odsek-2.pismeno-a", .between [true])] : List (String × GapWitness)),
      p.1 ∉ act_1968_142_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1968_142_sorted (by decide)

theorem act_1968_143_not_mem_0 : "ustavnyclanok-10" ∉ act_1968_143_anchorTree.toList :=
  memLinear_false_not_mem (by decide)
theorem act_1968_143_not_mem_1 : "ustavnyclanok-36.odsek-1.pismeno-ch" ∉ act_1968_143_anchorTree.toList :=
  memLinear_false_not_mem (by decide)

theorem act_1968_158_sorted : act_1968_158_anchorTree.isSorted = true := by decide

theorem act_1968_158_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false]), ("paragraf-2", .between [false, false, false, false, false]), ("paragraf-4", .between [false, false, false, true]), ("paragraf-5", .between [false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1968_158_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1968_158_sorted (by decide)

theorem act_1969_109_sorted : act_1969_109_anchorTree.isSorted = true := by decide

theorem act_1969_109_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5", .between [false, false, false]), ("paragraf-5a", .between [false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1969_109_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1969_109_sorted (by decide)

theorem act_1969_117_sorted : act_1969_117_anchorTree.isSorted = true := by decide

theorem act_1969_117_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1969_117_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1969_117_sorted (by decide)

theorem act_1969_24_sorted : act_1969_24_anchorTree.isSorted = true := by decide

theorem act_1969_24_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, false, false, false, false, false]), ("paragraf-14", .between [false, false, false, false, false, false]), ("paragraf-4", .between [false, false, false, false, false, false]), ("paragraf-5", .between [false, false, false, false, false, false]), ("paragraf-7", .between [false, false, false, false, false, false]), ("paragraf-8", .between [false, false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1969_24_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1969_24_sorted (by decide)

theorem act_1969_72_sorted : act_1969_72_anchorTree.isSorted = true := by decide

theorem act_1969_72_gaps_not_mem :
    ∀ p ∈ ([("paragraf-13.odsek-1.pismeno-c", .between [false, false, false]), ("paragraf-28", .between [false, false, false]), ("paragraf-39.odsek-2.pismeno-n", .between [false, false, false]), ("paragraf-48.odsek-3", .between [false, false, false]), ("predpis.clanok-2", .between []), ("predpis.clanok-6", .between [])] : List (String × GapWitness)),
      p.1 ∉ act_1969_72_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1969_72_sorted (by decide)

theorem act_1969_74_sorted : act_1969_74_anchorTree.isSorted = true := by decide

theorem act_1969_74_gaps_not_mem :
    ∀ p ∈ ([("paragraf-11", .between [false, false, false, true, true, true, true]), ("paragraf-14", .between [false, true, false, false, false, true]), ("paragraf-15", .between [false, true, false, false, false, true]), ("paragraf-36", .between [true, false, false, true]), ("paragraf-40", .between [true, false, true, false, false, true]), ("paragraf-51", .between [true, true, false, false, true, false, false]), ("paragraf-7", .between [true, true, false, true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1969_74_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1969_74_sorted (by decide)

theorem act_1969_81_sorted : act_1969_81_anchorTree.isSorted = true := by decide

theorem act_1969_81_gaps_not_mem :
    ∀ p ∈ ([("paragraf-20.odsek-2", .between [false, true, false, true, true, true]), ("paragraf-62", .between [true, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1969_81_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1969_81_sorted (by decide)

theorem act_1969_88_sorted : act_1969_88_anchorTree.isSorted = true := by decide

theorem act_1969_88_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5", .between [true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1969_88_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1969_88_sorted (by decide)

theorem act_1969_159_sorted : act_1969_159_anchorTree.isSorted = true := by decide

theorem act_1969_159_gaps_not_mem :
    ∀ p ∈ ([("paragraf-41", .between [true, true, false, true, false, false, false]), ("paragraf-42.odsek-1", .between [true, true, false, true, false, false, false]), ("paragraf-42.odsek-2", .between [true, true, false, true, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1969_159_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1969_159_sorted (by decide)

theorem act_1969_175_sorted : act_1969_175_anchorTree.isSorted = true := by decide

theorem act_1969_175_gaps_not_mem :
    ∀ p ∈ ([("paragraf-5", .between [true, true, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1969_175_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1969_175_sorted (by decide)

theorem act_1970_5_sorted : act_1970_5_anchorTree.isSorted = true := by decide

theorem act_1970_5_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9", .between [true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1970_5_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1970_5_sorted (by decide)

theorem act_1970_6_sorted : act_1970_6_anchorTree.isSorted = true := by decide

theorem act_1970_6_gaps_not_mem :
    ∀ p ∈ ([("paragraf-16", .between [false, true, true, true, false, true, true]), ("paragraf-22.odsek-4", .between [true, false, false, false]), ("paragraf-5.odsek-2.pismeno-d", .between [true, false, true, true, true, false, true]), ("paragraf-5.odsek-2.pismeno-e", .between [true, false, true, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1970_6_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1970_6_sorted (by decide)

theorem act_1970_65_sorted : act_1970_65_anchorTree.isSorted = true := by decide

theorem act_1970_65_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false]), ("paragraf-22", .between [false, false, false, false, false]), ("paragraf-23", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1970_65_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1970_65_sorted (by decide)

theorem act_1970_147_sorted : act_1970_147_anchorTree.isSorted = true := by decide

theorem act_1970_147_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1", .between [false, false, false, false, false]), ("paragraf-10", .between [false, false, false, false, false]), ("paragraf-11", .between [false, false, false, false, false]), ("paragraf-12", .between [false, false, false, false, false]), ("paragraf-17", .between [false, false, false, true, false]), ("paragraf-18", .between [false, false, false, true, false]), ("paragraf-19", .between [false, false, false, true, false]), ("paragraf-20", .between [false, false, false, true, false]), ("paragraf-22", .between [false, false, false, true, false]), ("paragraf-28", .between [false, false, false, true, false]), ("paragraf-3", .between [false, false, false, true, false]), ("paragraf-36", .between [false, false, false, true, false]), ("paragraf-51", .between [false, false, false, true, false]), ("paragraf-68", .between [false, false, false, true, false]), ("paragraf-78", .between [false, false, false, true, false]), ("paragraf-79", .between [false, false, false, true, false])] : List (String × GapWitness)),
      p.1 ∉ act_1970_147_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1970_147_sorted (by decide)

end SkLaw.VerifyGaps
