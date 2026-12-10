import SkLaw.Basic
import SkLaw.Acts.Shard006
import SkLaw.Acts.Shard016
import SkLaw.Acts.Shard018
import SkLaw.Acts.Shard020
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard029
import SkLaw.Acts.Shard032
import SkLaw.Acts.Shard037
import SkLaw.Acts.Shard038
import SkLaw.Acts.Shard039
import SkLaw.Acts.Shard040
import SkLaw.Acts.Shard041
import SkLaw.Acts.Shard042
import SkLaw.Acts.Shard043
import SkLaw.Acts.Shard044
import SkLaw.Acts.Shard045
import SkLaw.Acts.Shard046

/-! Generated cross-anchor shard 012 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1979_87_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1978/77" => act_1978_77.anchorTree.checkMember anchor path
  | _ => false
theorem act_1979_87_cross_anchors : crossAnchorFaults act_1979_87_lookupCross act_1979_87 = [] := by decide

private noncomputable def act_1979_91_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1978/76" => act_1978_76.anchorTree.checkMember anchor path
  | "1978/77" => act_1978_77.anchorTree.checkMember anchor path
  | _ => false
theorem act_1979_91_cross_anchors : crossAnchorFaults act_1979_91_lookupCross act_1979_91 = [] := by decide

private noncomputable def act_1979_120_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1960/36" => act_1960_36.anchorTree.checkMember anchor path
  | _ => false
theorem act_1979_120_cross_anchors : crossAnchorFaults act_1979_120_lookupCross act_1979_120 = [] := by decide

private noncomputable def act_1979_139_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1953/41" => act_1953_41.anchorTree.checkMember anchor path
  | _ => false
theorem act_1979_139_cross_anchors : crossAnchorFaults act_1979_139_lookupCross act_1979_139 = [("frontmatter", "1953/41", "paragraf-3.odsek-2")] := by decide

private noncomputable def act_1980_21_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/53" => act_1964_53.anchorTree.checkMember anchor path
  | _ => false
theorem act_1980_21_cross_anchors : crossAnchorFaults act_1980_21_lookupCross act_1980_21 = [] := by decide

private noncomputable def act_1981_22_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1969/32" => act_1969_32.anchorTree.checkMember anchor path
  | _ => false
theorem act_1981_22_cross_anchors : crossAnchorFaults act_1981_22_lookupCross act_1981_22 = [] := by decide

private noncomputable def act_1981_23_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/30" => act_1947_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_1981_23_cross_anchors : crossAnchorFaults act_1981_23_lookupCross act_1981_23 = [] := by decide

private noncomputable def act_1981_24_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/30" => act_1947_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_1981_24_cross_anchors : crossAnchorFaults act_1981_24_lookupCross act_1981_24 = [] := by decide

private noncomputable def act_1981_25_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/30" => act_1947_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_1981_25_cross_anchors : crossAnchorFaults act_1981_25_lookupCross act_1981_25 = [] := by decide

private noncomputable def act_1981_26_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/30" => act_1947_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_1981_26_cross_anchors : crossAnchorFaults act_1981_26_lookupCross act_1981_26 = [] := by decide

private noncomputable def act_1981_57_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1978/33" => act_1978_33.anchorTree.checkMember anchor path
  | _ => false
theorem act_1981_57_cross_anchors : crossAnchorFaults act_1981_57_lookupCross act_1981_57 = [] := by decide

private noncomputable def act_1981_63_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/30" => act_1947_30.anchorTree.checkMember anchor path
  | "1960/115" => act_1960_115.anchorTree.checkMember anchor path
  | _ => false
theorem act_1981_63_cross_anchors : crossAnchorFaults act_1981_63_lookupCross act_1981_63 = [] := by decide

private noncomputable def act_1981_64_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1975/130" => act_1975_130.anchorTree.checkMember anchor path
  | "1978/76" => act_1978_76.anchorTree.checkMember anchor path
  | "1978/77" => act_1978_77.anchorTree.checkMember anchor path
  | _ => false
theorem act_1981_64_cross_anchors : crossAnchorFaults act_1981_64_lookupCross act_1981_64 = [] := by decide

private noncomputable def act_1981_77_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1979/102" => act_1979_102.anchorTree.checkMember anchor path
  | _ => false
theorem act_1981_77_cross_anchors : crossAnchorFaults act_1981_77_lookupCross act_1981_77 = [] := by decide

private noncomputable def act_1981_85_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1977/6" => act_1977_6.anchorTree.checkMember anchor path
  | _ => false
theorem act_1981_85_cross_anchors : crossAnchorFaults act_1981_85_lookupCross act_1981_85 = [] := by decide

private noncomputable def act_1982_82_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/53" => act_1964_53.anchorTree.checkMember anchor path
  | _ => false
theorem act_1982_82_cross_anchors : crossAnchorFaults act_1982_82_lookupCross act_1982_82 = [("frontmatter", "1964/53", "paragraf-13.odsek-3")] := by decide

private noncomputable def act_1982_116_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_1982_116_cross_anchors : crossAnchorFaults act_1982_116_lookupCross act_1982_116 = [("poznamky.poznamka-3", "1964/40", "paragraf-233.odsek-1"), ("poznamky.poznamka-3", "1964/40", "paragraf-294"), ("poznamky.poznamka-3", "1964/40", "paragraf-294"), ("poznamky.poznamka-3", "1964/40", "paragraf-235"), ("poznamky.poznamka-3", "1964/40", "paragraf-251"), ("poznamky.poznamka-3", "1964/40", "paragraf-252"), ("poznamky.poznamka-3", "1964/40", "paragraf-273.odsek-2"), ("poznamky.poznamka-4", "1964/40", "paragraf-235"), ("poznamky.poznamka-4", "1964/40", "paragraf-251"), ("poznamky.poznamka-4", "1964/40", "paragraf-273.odsek-2")] := by decide

private noncomputable def act_1982_154_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | _ => false
theorem act_1982_154_cross_anchors : crossAnchorFaults act_1982_154_lookupCross act_1982_154 = [] := by decide

private noncomputable def act_1983_12_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1983/11" => act_1983_11.anchorTree.checkMember anchor path
  | _ => false
theorem act_1983_12_cross_anchors : crossAnchorFaults act_1983_12_lookupCross act_1983_12 = [] := by decide

private noncomputable def act_1983_17_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_1983_17_cross_anchors : crossAnchorFaults act_1983_17_lookupCross act_1983_17 = [("frontmatter", "1964/40", "paragraf-447.odsek-3"), ("paragraf-2.odsek-1", "1964/40", "paragraf-447.odsek-2")] := by decide

private noncomputable def act_1983_23_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1980/42" => act_1980_42.anchorTree.checkMember anchor path
  | _ => false
theorem act_1983_23_cross_anchors : crossAnchorFaults act_1983_23_lookupCross act_1983_23 = [("poznamky.poznamka-3", "1980/42", "paragraf-21"), ("poznamky.poznamka-4", "1980/42", "paragraf-18.odsek-2.pismeno-b")] := by decide

private noncomputable def act_1983_58_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1972/40" => act_1972_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_1983_58_cross_anchors : crossAnchorFaults act_1983_58_lookupCross act_1983_58 = [] := by decide

private noncomputable def act_1983_67_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1983/62" => act_1983_62.anchorTree.checkMember anchor path
  | _ => false
theorem act_1983_67_cross_anchors : crossAnchorFaults act_1983_67_lookupCross act_1983_67 = [] := by decide

private noncomputable def act_1983_76_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1957/39" => act_1957_39.anchorTree.checkMember anchor path
  | "1964/62" => act_1964_62.anchorTree.checkMember anchor path
  | _ => false
theorem act_1983_76_cross_anchors : crossAnchorFaults act_1983_76_lookupCross act_1983_76 = [] := by decide

private noncomputable def act_1983_120_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1977/96" => act_1977_96.anchorTree.checkMember anchor path
  | _ => false
theorem act_1983_120_cross_anchors : crossAnchorFaults act_1983_120_lookupCross act_1983_120 = [] := by decide

end SkLaw
