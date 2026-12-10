import SkLaw.Basic
import SkLaw.Acts.Shard006
import SkLaw.Acts.Shard010
import SkLaw.Acts.Shard020
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard029
import SkLaw.Acts.Shard032
import SkLaw.Acts.Shard038
import SkLaw.Acts.Shard040
import SkLaw.Acts.Shard041
import SkLaw.Acts.Shard042
import SkLaw.Acts.Shard045
import SkLaw.Acts.Shard046
import SkLaw.Acts.Shard047
import SkLaw.Acts.Shard048
import SkLaw.Acts.Shard049

/-! Generated cross-anchor shard 013 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1983_123_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_1983_123_cross_anchors : crossAnchorFaults act_1983_123_lookupCross act_1983_123 = [("poznamky.poznamka-3", "1964/40", "paragraf-268.odsek-1"), ("poznamky.poznamka-3", "1964/40", "paragraf-277"), ("poznamky.poznamka-5", "1964/40", "paragraf-397.odsek-4")] := by decide

private noncomputable def act_1983_131_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1978/76" => act_1978_76.anchorTree.checkMember anchor path
  | _ => false
theorem act_1983_131_cross_anchors : crossAnchorFaults act_1983_131_lookupCross act_1983_131 = [] := by decide

private noncomputable def act_1984_4_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1980/42" => act_1980_42.anchorTree.checkMember anchor path
  | _ => false
theorem act_1984_4_cross_anchors : crossAnchorFaults act_1984_4_lookupCross act_1984_4 = [("frontmatter", "1980/42", "paragraf-8.odsek-1")] := by decide

private noncomputable def act_1984_9_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_1984_9_cross_anchors : crossAnchorFaults act_1984_9_lookupCross act_1984_9 = [] := by decide

private noncomputable def act_1984_35_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | _ => false
theorem act_1984_35_cross_anchors : crossAnchorFaults act_1984_35_lookupCross act_1984_35 = [("paragraf-8", "1961/135", "paragraf-5")] := by decide

private noncomputable def act_1984_63_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1983/120" => act_1983_120.anchorTree.checkMember anchor path
  | _ => false
theorem act_1984_63_cross_anchors : crossAnchorFaults act_1984_63_lookupCross act_1984_63 = [] := by decide

private noncomputable def act_1984_84_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1978/77" => act_1978_77.anchorTree.checkMember anchor path
  | _ => false
theorem act_1984_84_cross_anchors : crossAnchorFaults act_1984_84_lookupCross act_1984_84 = [] := by decide

private noncomputable def act_1984_91_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | _ => false
theorem act_1984_91_cross_anchors : crossAnchorFaults act_1984_91_lookupCross act_1984_91 = [] := by decide

private noncomputable def act_1984_95_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1978/77" => act_1978_77.anchorTree.checkMember anchor path
  | "1979/102" => act_1979_102.anchorTree.checkMember anchor path
  | _ => false
theorem act_1984_95_cross_anchors : crossAnchorFaults act_1984_95_lookupCross act_1984_95 = [] := by decide

private noncomputable def act_1984_120_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1948/59" => act_1948_59.anchorTree.checkMember anchor path
  | _ => false
theorem act_1984_120_cross_anchors : crossAnchorFaults act_1984_120_lookupCross act_1984_120 = [] := by decide

private noncomputable def act_1984_128_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1969/43" => act_1969_43.anchorTree.checkMember anchor path
  | _ => false
theorem act_1984_128_cross_anchors : crossAnchorFaults act_1984_128_lookupCross act_1984_128 = [] := by decide

private noncomputable def act_1984_150_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1984/146" => act_1984_146.anchorTree.checkMember anchor path
  | _ => false
theorem act_1984_150_cross_anchors : crossAnchorFaults act_1984_150_lookupCross act_1984_150 = [] := by decide

private noncomputable def act_1985_21_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1980/42" => act_1980_42.anchorTree.checkMember anchor path
  | _ => false
theorem act_1985_21_cross_anchors : crossAnchorFaults act_1985_21_lookupCross act_1985_21 = [("poznamky.poznamka-4", "1980/42", "paragraf-29")] := by decide

private noncomputable def act_1985_59_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1978/76" => act_1978_76.anchorTree.checkMember anchor path
  | _ => false
theorem act_1985_59_cross_anchors : crossAnchorFaults act_1985_59_lookupCross act_1985_59 = [] := by decide

private noncomputable def act_1985_61_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1978/77" => act_1978_77.anchorTree.checkMember anchor path
  | _ => false
theorem act_1985_61_cross_anchors : crossAnchorFaults act_1985_61_lookupCross act_1985_61 = [] := by decide

private noncomputable def act_1985_92_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1972/24" => act_1972_24.anchorTree.checkMember anchor path
  | "1977/13" => act_1977_13.anchorTree.checkMember anchor path
  | _ => false
theorem act_1985_92_cross_anchors : crossAnchorFaults act_1985_92_lookupCross act_1985_92 = [] := by decide

private noncomputable def act_1985_118_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_1985_118_cross_anchors : crossAnchorFaults act_1985_118_lookupCross act_1985_118 = [] := by decide

private noncomputable def act_1985_133_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/111" => act_1967_111.anchorTree.checkMember anchor path
  | _ => false
theorem act_1985_133_cross_anchors : crossAnchorFaults act_1985_133_lookupCross act_1985_133 = [] := by decide

private noncomputable def act_1986_34_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1985/133" => act_1985_133.anchorTree.checkMember anchor path
  | _ => false
theorem act_1986_34_cross_anchors : crossAnchorFaults act_1986_34_lookupCross act_1986_34 = [] := by decide

private noncomputable def act_1986_37_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1982/154" => act_1982_154.anchorTree.checkMember anchor path
  | "1985/133" => act_1985_133.anchorTree.checkMember anchor path
  | _ => false
theorem act_1986_37_cross_anchors : crossAnchorFaults act_1986_37_lookupCross act_1986_37 = [] := by decide

private noncomputable def act_1986_74_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1986/73" => act_1986_73.anchorTree.checkMember anchor path
  | _ => false
theorem act_1986_74_cross_anchors : crossAnchorFaults act_1986_74_lookupCross act_1986_74 = [] := by decide

private noncomputable def act_1986_75_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1986/66" => act_1986_66.anchorTree.checkMember anchor path
  | _ => false
theorem act_1986_75_cross_anchors : crossAnchorFaults act_1986_75_lookupCross act_1986_75 = [] := by decide

private noncomputable def act_1987_15_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/30" => act_1947_30.anchorTree.checkMember anchor path
  | "1960/115" => act_1960_115.anchorTree.checkMember anchor path
  | _ => false
theorem act_1987_15_cross_anchors : crossAnchorFaults act_1987_15_lookupCross act_1987_15 = [] := by decide

private noncomputable def act_1987_18_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1982/48" => act_1982_48.anchorTree.checkMember anchor path
  | _ => false
theorem act_1987_18_cross_anchors : crossAnchorFaults act_1987_18_lookupCross act_1987_18 = [] := by decide

private noncomputable def act_1987_31_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1978/77" => act_1978_77.anchorTree.checkMember anchor path
  | _ => false
theorem act_1987_31_cross_anchors : crossAnchorFaults act_1987_31_lookupCross act_1987_31 = [] := by decide

end SkLaw
