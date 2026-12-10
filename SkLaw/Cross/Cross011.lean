import SkLaw.Basic
import SkLaw.Acts.Shard006
import SkLaw.Acts.Shard016
import SkLaw.Acts.Shard018
import SkLaw.Acts.Shard020
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard032
import SkLaw.Acts.Shard034
import SkLaw.Acts.Shard035
import SkLaw.Acts.Shard036
import SkLaw.Acts.Shard038
import SkLaw.Acts.Shard039
import SkLaw.Acts.Shard040
import SkLaw.Acts.Shard041

/-! Generated cross-anchor shard 011 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1976_116_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1974/95" => act_1974_95.anchorTree.checkMember anchor path
  | _ => false
theorem act_1976_116_cross_anchors : crossAnchorFaults act_1976_116_lookupCross act_1976_116 = [] := by decide

private noncomputable def act_1976_118_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1974/130" => act_1974_130.anchorTree.checkMember anchor path
  | _ => false
theorem act_1976_118_cross_anchors : crossAnchorFaults act_1976_118_lookupCross act_1976_118 = [] := by decide

private noncomputable def act_1976_119_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/30" => act_1947_30.anchorTree.checkMember anchor path
  | "1960/115" => act_1960_115.anchorTree.checkMember anchor path
  | _ => false
theorem act_1976_119_cross_anchors : crossAnchorFaults act_1976_119_lookupCross act_1976_119 = [("frontmatter", "1960/115", "prilohy.priloha-2.op-odsek_1~6.op-clanok_6")] := by decide

private noncomputable def act_1976_126_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1974/130" => act_1974_130.anchorTree.checkMember anchor path
  | "1975/28" => act_1975_28.anchorTree.checkMember anchor path
  | _ => false
theorem act_1976_126_cross_anchors : crossAnchorFaults act_1976_126_lookupCross act_1976_126 = [] := by decide

private noncomputable def act_1977_6_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1974/130" => act_1974_130.anchorTree.checkMember anchor path
  | _ => false
theorem act_1977_6_cross_anchors : crossAnchorFaults act_1977_6_lookupCross act_1977_6 = [] := by decide

private noncomputable def act_1977_58_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/30" => act_1947_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_1977_58_cross_anchors : crossAnchorFaults act_1977_58_lookupCross act_1977_58 = [] := by decide

private noncomputable def act_1977_64_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | _ => false
theorem act_1977_64_cross_anchors : crossAnchorFaults act_1977_64_lookupCross act_1977_64 = [] := by decide

private noncomputable def act_1977_65_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/53" => act_1964_53.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1977/64" => act_1977_64.anchorTree.checkMember anchor path
  | _ => false
theorem act_1977_65_cross_anchors : crossAnchorFaults act_1977_65_lookupCross act_1977_65 = [("paragraf-1.odsek-1", "1964/53", "paragraf-5.odsek-1"), ("paragraf-1.odsek-3", "1964/53", "paragraf-5.odsek-3"), ("paragraf-13.odsek-2", "1964/53", "paragraf-7"), ("paragraf-32.pismeno-a", "1964/53", "paragraf-7"), ("paragraf-42.odsek-2", "1964/53", "paragraf-7.odsek-1")] := by decide

private noncomputable def act_1977_66_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1953/41" => act_1953_41.anchorTree.checkMember anchor path
  | _ => false
theorem act_1977_66_cross_anchors : crossAnchorFaults act_1977_66_lookupCross act_1977_66 = [("frontmatter", "1953/41", "paragraf-3.odsek-2")] := by decide

private noncomputable def act_1977_97_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1977/96" => act_1977_96.anchorTree.checkMember anchor path
  | _ => false
theorem act_1977_97_cross_anchors : crossAnchorFaults act_1977_97_lookupCross act_1977_97 = [] := by decide

private noncomputable def act_1978_13_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1977/96" => act_1977_96.anchorTree.checkMember anchor path
  | _ => false
theorem act_1978_13_cross_anchors : crossAnchorFaults act_1978_13_lookupCross act_1978_13 = [] := by decide

private noncomputable def act_1978_19_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1974/130" => act_1974_130.anchorTree.checkMember anchor path
  | _ => false
theorem act_1978_19_cross_anchors : crossAnchorFaults act_1978_19_lookupCross act_1978_19 = [] := by decide

private noncomputable def act_1978_33_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_1978_33_cross_anchors : crossAnchorFaults act_1978_33_lookupCross act_1978_33 = [] := by decide

private noncomputable def act_1978_40_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1956/40" => act_1956_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_1978_40_cross_anchors : crossAnchorFaults act_1978_40_lookupCross act_1978_40 = [] := by decide

private noncomputable def act_1978_77_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1978/76" => act_1978_76.anchorTree.checkMember anchor path
  | _ => false
theorem act_1978_77_cross_anchors : crossAnchorFaults act_1978_77_lookupCross act_1978_77 = [] := by decide

private noncomputable def act_1978_92_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1978/76" => act_1978_76.anchorTree.checkMember anchor path
  | _ => false
theorem act_1978_92_cross_anchors : crossAnchorFaults act_1978_92_lookupCross act_1978_92 = [] := by decide

private noncomputable def act_1978_124_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1953/41" => act_1953_41.anchorTree.checkMember anchor path
  | _ => false
theorem act_1978_124_cross_anchors : crossAnchorFaults act_1978_124_lookupCross act_1978_124 = [("frontmatter", "1953/41", "paragraf-3.odsek-2")] := by decide

private noncomputable def act_1978_131_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/30" => act_1947_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_1978_131_cross_anchors : crossAnchorFaults act_1978_131_lookupCross act_1978_131 = [] := by decide

private noncomputable def act_1978_133_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/30" => act_1947_30.anchorTree.checkMember anchor path
  | "1975/64" => act_1975_64.anchorTree.checkMember anchor path
  | _ => false
theorem act_1978_133_cross_anchors : crossAnchorFaults act_1978_133_lookupCross act_1978_133 = [] := by decide

private noncomputable def act_1978_144_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1974/10" => act_1974_10.anchorTree.checkMember anchor path
  | _ => false
theorem act_1978_144_cross_anchors : crossAnchorFaults act_1978_144_lookupCross act_1978_144 = [] := by decide

private noncomputable def act_1979_18_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1972/24" => act_1972_24.anchorTree.checkMember anchor path
  | _ => false
theorem act_1979_18_cross_anchors : crossAnchorFaults act_1979_18_lookupCross act_1979_18 = [] := by decide

private noncomputable def act_1979_19_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1972/24" => act_1972_24.anchorTree.checkMember anchor path
  | _ => false
theorem act_1979_19_cross_anchors : crossAnchorFaults act_1979_19_lookupCross act_1979_19 = [] := by decide

private noncomputable def act_1979_20_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1972/24" => act_1972_24.anchorTree.checkMember anchor path
  | _ => false
theorem act_1979_20_cross_anchors : crossAnchorFaults act_1979_20_lookupCross act_1979_20 = [] := by decide

private noncomputable def act_1979_21_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1972/24" => act_1972_24.anchorTree.checkMember anchor path
  | _ => false
theorem act_1979_21_cross_anchors : crossAnchorFaults act_1979_21_lookupCross act_1979_21 = [] := by decide

private noncomputable def act_1979_60_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1978/77" => act_1978_77.anchorTree.checkMember anchor path
  | _ => false
theorem act_1979_60_cross_anchors : crossAnchorFaults act_1979_60_lookupCross act_1979_60 = [] := by decide

end SkLaw
