import SkLaw.Basic
import SkLaw.Proofs
import SkLaw.GapCert
import SkLaw.Acts.Shard020
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard022
import SkLaw.Acts.Shard023

/-!
# SkLaw.VerifyGaps.Gap012: O(log N) sorted-tree gap non-membership certificates
Certifies 100% of missing anchor targets for 10 instruments in this batch.
-/

namespace SkLaw.VerifyGaps

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem act_1960_100_sorted : act_1960_100_anchorTree.isSorted = true := by decide

theorem act_1960_100_gaps_not_mem :
    ∀ p ∈ ([("predpis.hlava-siedma.odsek-1", .between [false, false, false, true, false, false]), ("ustavnyclanok-1.odsek-2", .between [false, false, false, true, true]), ("ustavnyclanok-60.odsek-2", .between [true, false, true, false, false, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1960_100_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1960_100_sorted (by decide)

theorem act_1960_115_sorted : act_1960_115_anchorTree.isSorted = true := by decide

theorem act_1960_115_gaps_not_mem :
    ∀ p ∈ ([("prilohy.priloha-2.op-odsek_1~6.op-clanok_2", .between [true, true, true, true, true, true, true]), ("prilohy.priloha-2.op-odsek_1~6.op-clanok_5.op-bod_2", .between [true, true, true, true, true, true, true]), ("prilohy.priloha-2.op-odsek_1~6.op-clanok_5.op-bod_4", .between [true, true, true, true, true, true, true]), ("prilohy.priloha-2.op-odsek_1~6.op-clanok_6", .between [true, true, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1960_115_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1960_115_sorted (by decide)

theorem act_1960_179_sorted : act_1960_179_anchorTree.isSorted = true := by decide

theorem act_1960_179_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3", .between [false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1960_179_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1960_179_sorted (by decide)

theorem act_1960_51_sorted : act_1960_51_anchorTree.isSorted = true := by decide

theorem act_1960_51_gaps_not_mem :
    ∀ p ∈ ([("paragraf-3", .between [true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1960_51_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1960_51_sorted (by decide)

theorem act_1960_80_sorted : act_1960_80_anchorTree.isSorted = true := by decide

theorem act_1960_80_gaps_not_mem :
    ∀ p ∈ ([("paragraf-9", .between [true, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1960_80_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1960_80_sorted (by decide)

theorem act_1961_127_sorted : act_1961_127_anchorTree.isSorted = true := by decide

theorem act_1961_127_gaps_not_mem :
    ∀ p ∈ ([("paragraf-526", .between [true, false, false, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1961_127_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1961_127_sorted (by decide)

theorem act_1961_135_sorted : act_1961_135_anchorTree.isSorted = true := by decide

theorem act_1961_135_gaps_not_mem :
    ∀ p ∈ ([("paragraf-23.odsek-1.pismeno-b", .between [false, true, false, true, false, true, true]), ("paragraf-5", .between [true, false, true, false, true, true, false, false, true, false]), ("paragraf-8.odsek-9", .between [true, false, true, true, true, true, true, true, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1961_135_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1961_135_sorted (by decide)

theorem act_1962_77_sorted : act_1962_77_anchorTree.isSorted = true := by decide

theorem act_1962_77_gaps_not_mem :
    ∀ p ∈ ([("paragraf-1.odsek-1", .between [false, false, false, false, false]), ("paragraf-2.odsek-2", .between [false, false, false, false, false]), ("paragraf-2.odsek-3", .between [false, false, false, false, false]), ("paragraf-3.odsek-1", .between [false, false, false, false, false]), ("paragraf-3.odsek-2", .between [false, false, false, false, false]), ("paragraf-4.odsek-2", .between [false, false, false, false, false]), ("paragraf-5.odsek-2", .between [false, false, false, false, false])] : List (String × GapWitness)),
      p.1 ∉ act_1962_77_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1962_77_sorted (by decide)

theorem act_1964_40_sorted : act_1964_40_anchorTree.isSorted = true := by decide

theorem act_1964_40_gaps_not_mem :
    ∀ p ∈ ([("paragraf-135a.odsek-2", .between [false, false, false, false, true, true, false, false, true, true, true, false]), ("paragraf-179.odsek-1", .between [false, false, true, false, false, false, true, true]), ("paragraf-180.odsek-1", .between [false, false, true, false, false, true, false, false, false]), ("paragraf-181", .between [false, false, true, false, false, true, false, false, false]), ("paragraf-198", .between [false, false, true, false, false, true, false, false, true, false, false]), ("paragraf-20b", .between [false, false, true, false, false, true, true, false, true, false, true]), ("paragraf-233.odsek-1", .between [false, false, true, false, true, false, false, false, true]), ("paragraf-235", .between [false, false, true, false, true, false, false, false, true]), ("paragraf-251", .between [false, false, true, false, true, false, false, false, true, true, true]), ("paragraf-252", .between [false, false, true, false, true, false, false, false, true, true, true]), ("paragraf-264", .between [false, false, true, false, true, false, false, true, false, false]), ("paragraf-268.odsek-1", .between [false, false, true, false, true, false, false, true, false, false]), ("paragraf-273.odsek-1", .between [false, false, true, false, true, false, false, true, true, false, false]), ("paragraf-273.odsek-2", .between [false, false, true, false, true, false, false, true, true, false, false]), ("paragraf-277", .between [false, false, true, false, true, false, false, true, true, false, false]), ("paragraf-281.odsek-1", .between [false, false, true, false, true, false, false, true, true, false, true, true]), ("paragraf-283", .between [false, false, true, false, true, false, false, true, true, false, true, true]), ("paragraf-294", .between [false, false, true, false, true, false, false, true, true, true, true, false]), ("paragraf-325", .between [false, false, true, false, true, false, true, true, false, true, false, true]), ("paragraf-348", .between [false, false, true, false, true, true, false, true, true, false]), ("paragraf-397.odsek-4", .between [false, false, true, false, true, true, true, true, true, false, false]), ("paragraf-406", .between [false, false, true, true, false, false, false, false, true, false, true, true]), ("paragraf-447.odsek-2", .between [false, false, true, true, true, true, true, true, false, true, false, true]), ("paragraf-447.odsek-3", .between [false, false, true, true, true, true, true, true, false, true, false, true]), ("paragraf-55.odsek-1", .between [false, true, true, false, true, false, false, true, false, false, false, true]), ("paragraf-57", .between [false, true, true, false, true, true, true, true, true]), ("paragraf-598", .between [false, true, true, true, false, true, true, false, true, true, true]), ("paragraf-614a", .between [false, true, true, true, true, true, false, false, true, true]), ("paragraf-712.odsek-5", .between [true, false, false, true, true, true, true, true, true, false, true, false]), ("paragraf-97.odsek-1", .between [true, true, true, false, true, false, false, false, true, true, false, true])] : List (String × GapWitness)),
      p.1 ∉ act_1964_40_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1964_40_sorted (by decide)

theorem act_1964_47_sorted : act_1964_47_anchorTree.isSorted = true := by decide

theorem act_1964_47_gaps_not_mem :
    ∀ p ∈ ([("paragraf-19.odsek-3", .between [false, true, false, false, false]), ("paragraf-22", .between [false, true, true, false, false, true, true])] : List (String × GapWitness)),
      p.1 ∉ act_1964_47_anchorTree.toList :=
  IdxTree.checkAllGaps_not_mem act_1964_47_sorted (by decide)

end SkLaw.VerifyGaps
