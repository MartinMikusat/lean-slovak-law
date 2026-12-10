import SkLaw.Basic
import SkLaw.Acts.Shard016
import SkLaw.Acts.Shard018
import SkLaw.Acts.Shard020
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard027
import SkLaw.Acts.Shard032
import SkLaw.Acts.Shard036
import SkLaw.Acts.Shard039
import SkLaw.Acts.Shard040
import SkLaw.Acts.Shard042
import SkLaw.Acts.Shard049
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard052
import SkLaw.Acts.Shard053
import SkLaw.Acts.Shard054
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard142

/-! Generated cross-anchor shard 015 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1989_21_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_21_cross_anchors : crossAnchorFaults act_1989_21_lookupCross act_1989_21 = [("frontmatter", "1988/51", "paragraf-6.odsek-6.pismeno-a")] := by decide

private noncomputable def act_1989_22_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/61" => act_1988_61.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_22_cross_anchors : crossAnchorFaults act_1989_22_lookupCross act_1989_22 = [] := by decide

private noncomputable def act_1989_26_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/61" => act_1988_61.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_26_cross_anchors : crossAnchorFaults act_1989_26_lookupCross act_1989_26 = [] := by decide

private noncomputable def act_1989_29_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_29_cross_anchors : crossAnchorFaults act_1989_29_lookupCross act_1989_29 = [("frontmatter", "1988/51", "paragraf-6.odsek-6.pismeno-a")] := by decide

private noncomputable def act_1989_47_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1980/42" => act_1980_42.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_47_cross_anchors : crossAnchorFaults act_1989_47_lookupCross act_1989_47 = [] := by decide

private noncomputable def act_1989_50_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_50_cross_anchors : crossAnchorFaults act_1989_50_lookupCross act_1989_50 = [("frontmatter", "1988/51", "paragraf-6.odsek-6.pismeno-a")] := by decide

private noncomputable def act_1989_51_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/61" => act_1988_61.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_51_cross_anchors : crossAnchorFaults act_1989_51_lookupCross act_1989_51 = [] := by decide

private noncomputable def act_1989_59_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1978/77" => act_1978_77.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_59_cross_anchors : crossAnchorFaults act_1989_59_lookupCross act_1989_59 = [] := by decide

private noncomputable def act_1989_60_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1988/61" => act_1988_61.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_60_cross_anchors : crossAnchorFaults act_1989_60_lookupCross act_1989_60 = [] := by decide

private noncomputable def act_1989_64_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1980/42" => act_1980_42.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_64_cross_anchors : crossAnchorFaults act_1989_64_lookupCross act_1989_64 = [("frontmatter", "1980/42", "paragraf-48")] := by decide

private noncomputable def act_1989_76_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1980/42" => act_1980_42.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_76_cross_anchors : crossAnchorFaults act_1989_76_lookupCross act_1989_76 = [("poznamky.poznamka-11", "1980/42", "paragraf-7.odsek-1")] := by decide

private noncomputable def act_1989_79_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1953/41" => act_1953_41.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_79_cross_anchors : crossAnchorFaults act_1989_79_lookupCross act_1989_79 = [("frontmatter", "1953/41", "paragraf-3.odsek-2")] := by decide

private noncomputable def act_1989_86_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1987/108" => act_1987_108.anchorTree.checkMember anchor path
  | "1987/43" => act_1987_43.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_86_cross_anchors : crossAnchorFaults act_1989_86_lookupCross act_1989_86 = [] := by decide

private noncomputable def act_1989_87_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1987/108" => act_1987_108.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_87_cross_anchors : crossAnchorFaults act_1989_87_lookupCross act_1989_87 = [] := by decide

private noncomputable def act_1989_102_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1978/76" => act_1978_76.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_102_cross_anchors : crossAnchorFaults act_1989_102_lookupCross act_1989_102 = [] := by decide

private noncomputable def act_1989_121_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1972/26" => act_1972_26.anchorTree.checkMember anchor path
  | "1975/63" => act_1975_63.anchorTree.checkMember anchor path
  | "1979/120" => act_1979_120.anchorTree.checkMember anchor path
  | "1988/104" => act_1988_104.anchorTree.checkMember anchor path
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1988/62" => act_1988_62.anchorTree.checkMember anchor path
  | "1989/8" => act_1989_8.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_121_cross_anchors : crossAnchorFaults act_1989_121_lookupCross act_1989_121 = [] := by decide

private noncomputable def act_1989_187_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1989/37" => act_1989_37.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_187_cross_anchors : crossAnchorFaults act_1989_187_lookupCross act_1989_187 = [] := by decide

private noncomputable def act_1989_197_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1956/40" => act_1956_40.anchorTree.checkMember anchor path
  | "1977/96" => act_1977_96.anchorTree.checkMember anchor path
  | "1978/13" => act_1978_13.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_197_cross_anchors : crossAnchorFaults act_1989_197_lookupCross act_1989_197 = [] := by decide

private noncomputable def act_1989_203_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/1" => act_1988_1.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_203_cross_anchors : crossAnchorFaults act_1989_203_lookupCross act_1989_203 = [] := by decide

private noncomputable def act_1990_47_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/367" => act_1990_367.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1990/377" => act_1990_377.anchorTree.checkMember anchor path
  | "1990/401" => act_1990_401.anchorTree.checkMember anchor path
  | "1990/418" => act_1990_418.anchorTree.checkMember anchor path
  | "1991/451" => act_1991_451.anchorTree.checkMember anchor path
  | "1991/56" => act_1991_56.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_47_cross_anchors : crossAnchorFaults act_1990_47_lookupCross act_1990_47 = [("poznamky.poznamka-15", "1991/451", "paragraf-11")] := by decide

private noncomputable def act_1990_54_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1960/36" => act_1960_36.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_54_cross_anchors : crossAnchorFaults act_1990_54_lookupCross act_1990_54 = [] := by decide

private noncomputable def act_1990_61_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1968/62" => act_1968_62.anchorTree.checkMember anchor path
  | "1989/86" => act_1989_86.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_61_cross_anchors : crossAnchorFaults act_1990_61_lookupCross act_1990_61 = [] := by decide

private noncomputable def act_1990_62_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1987/10" => act_1987_10.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_62_cross_anchors : crossAnchorFaults act_1990_62_lookupCross act_1990_62 = [] := by decide

private noncomputable def act_1990_83_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2018/346" => act_2018_346.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_83_cross_anchors : crossAnchorFaults act_1990_83_lookupCross act_1990_83 = [] := by decide

private noncomputable def act_1990_84_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1993/120" => act_1993_120.anchorTree.checkMember anchor path
  | "2018/314" => act_2018_314.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_84_cross_anchors : crossAnchorFaults act_1990_84_lookupCross act_1990_84 = [] := by decide

end SkLaw
