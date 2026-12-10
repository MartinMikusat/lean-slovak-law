import SkLaw.Basic
import SkLaw.Acts.Shard003
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 066 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2007_51_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2007/50" => act_2007_50.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_51_cross_anchors : crossAnchorFaults act_2007_51_lookupCross act_2007_51 = [] := by decide

private noncomputable def act_2007_52_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_52_cross_anchors : crossAnchorFaults act_2007_52_lookupCross act_2007_52 = [] := by decide

private noncomputable def act_2007_53_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2007/50" => act_2007_50.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_53_cross_anchors : crossAnchorFaults act_2007_53_lookupCross act_2007_53 = [] := by decide

private noncomputable def act_2007_54_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2007/50" => act_2007_50.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_54_cross_anchors : crossAnchorFaults act_2007_54_lookupCross act_2007_54 = [] := by decide

private noncomputable def act_2007_55_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2005/199" => act_2005_199.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2007/50" => act_2007_50.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_55_cross_anchors : crossAnchorFaults act_2007_55_lookupCross act_2007_55 = [] := by decide

private noncomputable def act_2007_56_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2005/199" => act_2005_199.anchorTree.checkMember anchor path
  | "2007/50" => act_2007_50.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_56_cross_anchors : crossAnchorFaults act_2007_56_lookupCross act_2007_56 = [] := by decide

private noncomputable def act_2007_57_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2007/50" => act_2007_50.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_57_cross_anchors : crossAnchorFaults act_2007_57_lookupCross act_2007_57 = [] := by decide

private noncomputable def act_2007_58_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2007/50" => act_2007_50.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_58_cross_anchors : crossAnchorFaults act_2007_58_lookupCross act_2007_58 = [] := by decide

private noncomputable def act_2007_67_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_67_cross_anchors : crossAnchorFaults act_2007_67_lookupCross act_2007_67 = [("poznamky.poznamka-13a", "2000/435", "paragraf-40.text.pismeno-s")] := by decide

private noncomputable def act_2007_69_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2006/184" => act_2006_184.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_69_cross_anchors : crossAnchorFaults act_2007_69_lookupCross act_2007_69 = [] := by decide

private noncomputable def act_2007_76_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_76_cross_anchors : crossAnchorFaults act_2007_76_lookupCross act_2007_76 = [] := by decide

private noncomputable def act_2007_90_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/54" => act_1946_54.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_90_cross_anchors : crossAnchorFaults act_2007_90_lookupCross act_2007_90 = [] := by decide

private noncomputable def act_2007_91_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2023/309" => act_2023_309.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_91_cross_anchors : crossAnchorFaults act_2007_91_lookupCross act_2007_91 = [("poznamky.poznamka-18", "1992/323", "paragraf-63"), ("poznamky.poznamka-20", "1991/513", "paragraf-68.odsek-8")] := by decide

private noncomputable def act_2007_103_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1991/2" => act_1991_2.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_103_cross_anchors : crossAnchorFaults act_2007_103_lookupCross act_2007_103 = [] := by decide

private noncomputable def act_2007_194_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_194_cross_anchors : crossAnchorFaults act_2007_194_lookupCross act_2007_194 = [] := by decide

private noncomputable def act_2007_196_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_196_cross_anchors : crossAnchorFaults act_2007_196_lookupCross act_2007_196 = [("frontmatter", "2003/461", "paragraf-11.odsek-4")] := by decide

private noncomputable def act_2007_197_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_197_cross_anchors : crossAnchorFaults act_2007_197_lookupCross act_2007_197 = [] := by decide

private noncomputable def act_2007_205_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/491" => act_2001_491.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_205_cross_anchors : crossAnchorFaults act_2007_205_lookupCross act_2007_205 = [] := by decide

private noncomputable def act_2007_206_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/491" => act_2001_491.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_206_cross_anchors : crossAnchorFaults act_2007_206_lookupCross act_2007_206 = [] := by decide

private noncomputable def act_2007_218_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2006/126" => act_2006_126.anchorTree.checkMember anchor path
  | "2007/21" => act_2007_21.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_218_cross_anchors : crossAnchorFaults act_2007_218_lookupCross act_2007_218 = [("poznamky.poznamka-2", "2006/126", "paragraf-3.odsek-1.pismeno-b"), ("poznamky.poznamka-3", "2006/126", "paragraf-3.odsek-1.pismeno-c"), ("poznamky.poznamka-6", "2007/21", "paragraf-8"), ("poznamky.poznamka-7", "2006/126", "paragraf-30"), ("poznamky.poznamka-11", "2006/126", "paragraf-3.odsek-1"), ("poznamky.poznamka-12", "2006/126", "paragraf-10.odsek-4.pismeno-a")] := by decide

private noncomputable def act_2007_239_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/194" => act_1998_194.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_239_cross_anchors : crossAnchorFaults act_2007_239_lookupCross act_2007_239 = [] := by decide

private noncomputable def act_2007_258_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2002/121" => act_2002_121.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_258_cross_anchors : crossAnchorFaults act_2007_258_lookupCross act_2007_258 = [] := by decide

private noncomputable def act_2007_274_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/319" => act_1991_319.anchorTree.checkMember anchor path
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2006/219" => act_2006_219.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_274_cross_anchors : crossAnchorFaults act_2007_274_lookupCross act_2007_274 = [] := by decide

private noncomputable def act_2007_291_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_291_cross_anchors : crossAnchorFaults act_2007_291_lookupCross act_2007_291 = [("paragraf-1", "2003/601", "paragraf-5.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2007_306_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_306_cross_anchors : crossAnchorFaults act_2007_306_lookupCross act_2007_306 = [] := by decide

end SkLaw
