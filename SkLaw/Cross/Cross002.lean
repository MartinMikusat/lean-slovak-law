import SkLaw.Basic
import SkLaw.Acts.Shard000
import SkLaw.Acts.Shard001
import SkLaw.Acts.Shard003
import SkLaw.Acts.Shard004
import SkLaw.Acts.Shard005
import SkLaw.Acts.Shard006
import SkLaw.Acts.Shard007
import SkLaw.Acts.Shard009
import SkLaw.Acts.Shard010
import SkLaw.Acts.Shard011
import SkLaw.Acts.Shard012
import SkLaw.Acts.Shard042

/-! Generated cross-anchor shard 002 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1948_118_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/100" => act_1945_100.anchorTree.checkMember anchor path
  | "1945/5" => act_1945_5.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_118_cross_anchors : crossAnchorFaults act_1948_118_lookupCross act_1948_118 = [] := by decide

private noncomputable def act_1948_119_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/100" => act_1945_100.anchorTree.checkMember anchor path
  | "1945/113" => act_1945_113.anchorTree.checkMember anchor path
  | "1946/128" => act_1946_128.anchorTree.checkMember anchor path
  | "1980/42" => act_1980_42.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_119_cross_anchors : crossAnchorFaults act_1948_119_lookupCross act_1948_119 = [("paragraf-29.odsek-1~1", "1980/42", "paragraf-63.odsek-2")] := by decide

private noncomputable def act_1948_120_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1948/118" => act_1948_118.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_120_cross_anchors : crossAnchorFaults act_1948_120_lookupCross act_1948_120 = [] := by decide

private noncomputable def act_1948_121_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/100" => act_1945_100.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_121_cross_anchors : crossAnchorFaults act_1948_121_lookupCross act_1948_121 = [] := by decide

private noncomputable def act_1948_122_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/100" => act_1945_100.anchorTree.checkMember anchor path
  | "1948/118" => act_1948_118.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_122_cross_anchors : crossAnchorFaults act_1948_122_lookupCross act_1948_122 = [] := by decide

private noncomputable def act_1948_123_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/100" => act_1945_100.anchorTree.checkMember anchor path
  | "1946/128" => act_1946_128.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_123_cross_anchors : crossAnchorFaults act_1948_123_lookupCross act_1948_123 = [] := by decide

private noncomputable def act_1948_124_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1948/118" => act_1948_118.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_124_cross_anchors : crossAnchorFaults act_1948_124_lookupCross act_1948_124 = [] := by decide

private noncomputable def act_1948_125_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/100" => act_1945_100.anchorTree.checkMember anchor path
  | "1945/108" => act_1945_108.anchorTree.checkMember anchor path
  | "1945/5" => act_1945_5.anchorTree.checkMember anchor path
  | "1948/124" => act_1948_124.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_125_cross_anchors : crossAnchorFaults act_1948_125_lookupCross act_1948_125 = [("paragraf-11.odsek-2", "1948/124", "paragraf-12.odsek-7")] := by decide

private noncomputable def act_1948_126_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/100" => act_1945_100.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_126_cross_anchors : crossAnchorFaults act_1948_126_lookupCross act_1948_126 = [] := by decide

private noncomputable def act_1948_127_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/108" => act_1945_108.anchorTree.checkMember anchor path
  | "1945/12" => act_1945_12.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_127_cross_anchors : crossAnchorFaults act_1948_127_lookupCross act_1948_127 = [] := by decide

private noncomputable def act_1948_131_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/108" => act_1945_108.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_131_cross_anchors : crossAnchorFaults act_1948_131_lookupCross act_1948_131 = [] := by decide

private noncomputable def act_1948_145_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/101" => act_1945_101.anchorTree.checkMember anchor path
  | "1946/164" => act_1946_164.anchorTree.checkMember anchor path
  | "1946/255" => act_1946_255.anchorTree.checkMember anchor path
  | "1946/74" => act_1946_74.anchorTree.checkMember anchor path
  | "1947/90" => act_1947_90.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_145_cross_anchors : crossAnchorFaults act_1948_145_lookupCross act_1948_145 = [] := by decide

private noncomputable def act_1948_185_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/100" => act_1945_100.anchorTree.checkMember anchor path
  | "1948/125" => act_1948_125.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_185_cross_anchors : crossAnchorFaults act_1948_185_lookupCross act_1948_185 = [] := by decide

private noncomputable def act_1948_208_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/187" => act_1946_187.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_208_cross_anchors : crossAnchorFaults act_1948_208_lookupCross act_1948_208 = [] := by decide

private noncomputable def act_1948_210_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/161" => act_1946_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_210_cross_anchors : crossAnchorFaults act_1948_210_lookupCross act_1948_210 = [] := by decide

private noncomputable def act_1948_211_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1948/59" => act_1948_59.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_211_cross_anchors : crossAnchorFaults act_1948_211_lookupCross act_1948_211 = [] := by decide

private noncomputable def act_1948_216_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1948/59" => act_1948_59.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_216_cross_anchors : crossAnchorFaults act_1948_216_lookupCross act_1948_216 = [] := by decide

private noncomputable def act_1948_218_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/255" => act_1946_255.anchorTree.checkMember anchor path
  | "1947/185" => act_1947_185.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_218_cross_anchors : crossAnchorFaults act_1948_218_lookupCross act_1948_218 = [] := by decide

private noncomputable def act_1948_249_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/100" => act_1945_100.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_249_cross_anchors : crossAnchorFaults act_1948_249_lookupCross act_1948_249 = [] := by decide

private noncomputable def act_1948_273_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/100" => act_1945_100.anchorTree.checkMember anchor path
  | "1945/101" => act_1945_101.anchorTree.checkMember anchor path
  | "1948/118" => act_1948_118.anchorTree.checkMember anchor path
  | "1948/119" => act_1948_119.anchorTree.checkMember anchor path
  | "1948/120" => act_1948_120.anchorTree.checkMember anchor path
  | "1948/121" => act_1948_121.anchorTree.checkMember anchor path
  | "1948/122" => act_1948_122.anchorTree.checkMember anchor path
  | "1948/123" => act_1948_123.anchorTree.checkMember anchor path
  | "1948/124" => act_1948_124.anchorTree.checkMember anchor path
  | "1948/125" => act_1948_125.anchorTree.checkMember anchor path
  | "1948/185" => act_1948_185.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_273_cross_anchors : crossAnchorFaults act_1948_273_lookupCross act_1948_273 = [("paragraf-1.odsek-1~5", "1948/120", "paragraf-6.odsek-1"), ("paragraf-1.odsek-1~7", "1948/122", "paragraf-7.odsek-1"), ("paragraf-1.odsek-1~9", "1948/124", "paragraf-9.odsek-1")] := by decide

private noncomputable def act_1948_277_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/164" => act_1946_164.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_277_cross_anchors : crossAnchorFaults act_1948_277_lookupCross act_1948_277 = [] := by decide

private noncomputable def act_1948_311_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/100" => act_1945_100.anchorTree.checkMember anchor path
  | "1945/5" => act_1945_5.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_311_cross_anchors : crossAnchorFaults act_1948_311_lookupCross act_1948_311 = [] := by decide

private noncomputable def act_1949_51_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/195" => act_1946_195.anchorTree.checkMember anchor path
  | _ => false
theorem act_1949_51_cross_anchors : crossAnchorFaults act_1949_51_lookupCross act_1949_51 = [] := by decide

private noncomputable def act_1949_61_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/86" => act_1946_86.anchorTree.checkMember anchor path
  | _ => false
theorem act_1949_61_cross_anchors : crossAnchorFaults act_1949_61_lookupCross act_1949_61 = [] := by decide

private noncomputable def act_1949_93_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/193" => act_1946_193.anchorTree.checkMember anchor path
  | _ => false
theorem act_1949_93_cross_anchors : crossAnchorFaults act_1949_93_lookupCross act_1949_93 = [] := by decide

end SkLaw
