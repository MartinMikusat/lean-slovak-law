import SkLaw.Basic
import SkLaw.Acts.Shard000
import SkLaw.Acts.Shard001
import SkLaw.Acts.Shard002
import SkLaw.Acts.Shard003
import SkLaw.Acts.Shard004
import SkLaw.Acts.Shard005
import SkLaw.Acts.Shard006
import SkLaw.Acts.Shard007
import SkLaw.Acts.Shard008
import SkLaw.Acts.Shard009
import SkLaw.Acts.Shard010
import SkLaw.Acts.Shard014

/-! Generated cross-anchor shard 001 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1946_188_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/187" => act_1946_187.anchorTree.checkMember anchor path
  | _ => false
theorem act_1946_188_cross_anchors : crossAnchorFaults act_1946_188_lookupCross act_1946_188 = [] := by decide

private noncomputable def act_1946_198_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/76" => act_1946_76.anchorTree.checkMember anchor path
  | _ => false
theorem act_1946_198_cross_anchors : crossAnchorFaults act_1946_198_lookupCross act_1946_198 = [] := by decide

private noncomputable def act_1946_218_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/30" => act_1946_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_1946_218_cross_anchors : crossAnchorFaults act_1946_218_lookupCross act_1946_218 = [] := by decide

private noncomputable def act_1946_251_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/128" => act_1946_128.anchorTree.checkMember anchor path
  | _ => false
theorem act_1946_251_cross_anchors : crossAnchorFaults act_1946_251_lookupCross act_1946_251 = [] := by decide

private noncomputable def act_1946_253_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/43" => act_1945_43.anchorTree.checkMember anchor path
  | _ => false
theorem act_1946_253_cross_anchors : crossAnchorFaults act_1946_253_lookupCross act_1946_253 = [] := by decide

private noncomputable def act_1946_255_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/34" => act_1946_34.anchorTree.checkMember anchor path
  | _ => false
theorem act_1946_255_cross_anchors : crossAnchorFaults act_1946_255_lookupCross act_1946_255 = [] := by decide

private noncomputable def act_1947_8_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/60" => act_1945_60.anchorTree.checkMember anchor path
  | "1945/61" => act_1945_61.anchorTree.checkMember anchor path
  | _ => false
theorem act_1947_8_cross_anchors : crossAnchorFaults act_1947_8_lookupCross act_1947_8 = [] := by decide

private noncomputable def act_1947_31_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/108" => act_1945_108.anchorTree.checkMember anchor path
  | "1946/164" => act_1946_164.anchorTree.checkMember anchor path
  | "1946/255" => act_1946_255.anchorTree.checkMember anchor path
  | "1946/74" => act_1946_74.anchorTree.checkMember anchor path
  | "1946/75" => act_1946_75.anchorTree.checkMember anchor path
  | _ => false
theorem act_1947_31_cross_anchors : crossAnchorFaults act_1947_31_lookupCross act_1947_31 = [("paragraf-4.odsek-1.pismeno-e", "1945/108", "paragraf-3.odsek-3")] := by decide

private noncomputable def act_1947_106_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/108" => act_1945_108.anchorTree.checkMember anchor path
  | "1945/5" => act_1945_5.anchorTree.checkMember anchor path
  | "1946/164" => act_1946_164.anchorTree.checkMember anchor path
  | "1946/255" => act_1946_255.anchorTree.checkMember anchor path
  | "1946/34" => act_1946_34.anchorTree.checkMember anchor path
  | "1946/74" => act_1946_74.anchorTree.checkMember anchor path
  | "1946/75" => act_1946_75.anchorTree.checkMember anchor path
  | "1947/15" => act_1947_15.anchorTree.checkMember anchor path
  | "1947/31" => act_1947_31.anchorTree.checkMember anchor path
  | _ => false
theorem act_1947_106_cross_anchors : crossAnchorFaults act_1947_106_lookupCross act_1947_106 = [("paragraf-38.odsek-2", "1945/108", "paragraf-1.odsek-4"), ("paragraf-47.odsek-2", "1945/108", "paragraf-3.odsek-3")] := by decide

private noncomputable def act_1947_125_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/108" => act_1945_108.anchorTree.checkMember anchor path
  | "1945/54" => act_1945_54.anchorTree.checkMember anchor path
  | "1946/128" => act_1946_128.anchorTree.checkMember anchor path
  | _ => false
theorem act_1947_125_cross_anchors : crossAnchorFaults act_1947_125_lookupCross act_1947_125 = [] := by decide

private noncomputable def act_1947_138_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/164" => act_1946_164.anchorTree.checkMember anchor path
  | "1946/255" => act_1946_255.anchorTree.checkMember anchor path
  | "1946/75" => act_1946_75.anchorTree.checkMember anchor path
  | "1947/31" => act_1947_31.anchorTree.checkMember anchor path
  | _ => false
theorem act_1947_138_cross_anchors : crossAnchorFaults act_1947_138_lookupCross act_1947_138 = [] := by decide

private noncomputable def act_1947_142_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/101" => act_1945_101.anchorTree.checkMember anchor path
  | "1946/164" => act_1946_164.anchorTree.checkMember anchor path
  | "1946/255" => act_1946_255.anchorTree.checkMember anchor path
  | "1946/74" => act_1946_74.anchorTree.checkMember anchor path
  | "1947/90" => act_1947_90.anchorTree.checkMember anchor path
  | "1949/214" => act_1949_214.anchorTree.checkMember anchor path
  | _ => false
theorem act_1947_142_cross_anchors : crossAnchorFaults act_1947_142_lookupCross act_1947_142 = [] := by decide

private noncomputable def act_1947_148_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/108" => act_1945_108.anchorTree.checkMember anchor path
  | "1946/75" => act_1946_75.anchorTree.checkMember anchor path
  | _ => false
theorem act_1947_148_cross_anchors : crossAnchorFaults act_1947_148_lookupCross act_1947_148 = [] := by decide

private noncomputable def act_1947_163_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/108" => act_1945_108.anchorTree.checkMember anchor path
  | "1946/164" => act_1946_164.anchorTree.checkMember anchor path
  | "1946/255" => act_1946_255.anchorTree.checkMember anchor path
  | "1946/34" => act_1946_34.anchorTree.checkMember anchor path
  | "1946/74" => act_1946_74.anchorTree.checkMember anchor path
  | "1946/75" => act_1946_75.anchorTree.checkMember anchor path
  | "1947/106" => act_1947_106.anchorTree.checkMember anchor path
  | "1947/31" => act_1947_31.anchorTree.checkMember anchor path
  | _ => false
theorem act_1947_163_cross_anchors : crossAnchorFaults act_1947_163_lookupCross act_1947_163 = [("paragraf-42.odsek-3", "1945/108", "paragraf-1.odsek-4"), ("paragraf-50.odsek-2", "1945/108", "paragraf-3.odsek-3")] := by decide

private noncomputable def act_1947_185_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/255" => act_1946_255.anchorTree.checkMember anchor path
  | _ => false
theorem act_1947_185_cross_anchors : crossAnchorFaults act_1947_185_lookupCross act_1947_185 = [] := by decide

private noncomputable def act_1947_194_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/101" => act_1945_101.anchorTree.checkMember anchor path
  | "1947/142" => act_1947_142.anchorTree.checkMember anchor path
  | _ => false
theorem act_1947_194_cross_anchors : crossAnchorFaults act_1947_194_lookupCross act_1947_194 = [] := by decide

private noncomputable def act_1947_206_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/108" => act_1945_108.anchorTree.checkMember anchor path
  | "1947/172" => act_1947_172.anchorTree.checkMember anchor path
  | _ => false
theorem act_1947_206_cross_anchors : crossAnchorFaults act_1947_206_lookupCross act_1947_206 = [] := by decide

private noncomputable def act_1948_30_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/108" => act_1945_108.anchorTree.checkMember anchor path
  | "1946/164" => act_1946_164.anchorTree.checkMember anchor path
  | "1946/179" => act_1946_179.anchorTree.checkMember anchor path
  | "1946/255" => act_1946_255.anchorTree.checkMember anchor path
  | "1946/75" => act_1946_75.anchorTree.checkMember anchor path
  | "1947/138" => act_1947_138.anchorTree.checkMember anchor path
  | "1947/148" => act_1947_148.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_30_cross_anchors : crossAnchorFaults act_1948_30_lookupCross act_1948_30 = [] := by decide

private noncomputable def act_1948_46_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/5" => act_1945_5.anchorTree.checkMember anchor path
  | "1946/164" => act_1946_164.anchorTree.checkMember anchor path
  | "1946/255" => act_1946_255.anchorTree.checkMember anchor path
  | "1946/74" => act_1946_74.anchorTree.checkMember anchor path
  | "1947/185" => act_1947_185.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_46_cross_anchors : crossAnchorFaults act_1948_46_lookupCross act_1948_46 = [] := by decide

private noncomputable def act_1948_91_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/142" => act_1947_142.anchorTree.checkMember anchor path
  | "1947/194" => act_1947_194.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_91_cross_anchors : crossAnchorFaults act_1948_91_lookupCross act_1948_91 = [] := by decide

private noncomputable def act_1948_107_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/74" => act_1946_74.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_107_cross_anchors : crossAnchorFaults act_1948_107_lookupCross act_1948_107 = [] := by decide

private noncomputable def act_1948_114_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/100" => act_1945_100.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_114_cross_anchors : crossAnchorFaults act_1948_114_lookupCross act_1948_114 = [] := by decide

private noncomputable def act_1948_115_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/100" => act_1945_100.anchorTree.checkMember anchor path
  | "1945/101" => act_1945_101.anchorTree.checkMember anchor path
  | "1948/114" => act_1948_114.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_115_cross_anchors : crossAnchorFaults act_1948_115_lookupCross act_1948_115 = [] := by decide

private noncomputable def act_1948_116_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/128" => act_1946_128.anchorTree.checkMember anchor path
  | "1948/114" => act_1948_114.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_116_cross_anchors : crossAnchorFaults act_1948_116_lookupCross act_1948_116 = [] := by decide

private noncomputable def act_1948_117_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/100" => act_1945_100.anchorTree.checkMember anchor path
  | "1945/101" => act_1945_101.anchorTree.checkMember anchor path
  | "1946/128" => act_1946_128.anchorTree.checkMember anchor path
  | "1948/115" => act_1948_115.anchorTree.checkMember anchor path
  | _ => false
theorem act_1948_117_cross_anchors : crossAnchorFaults act_1948_117_lookupCross act_1948_117 = [] := by decide

end SkLaw
