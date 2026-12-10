import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard084
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard151
import SkLaw.Acts.Shard158

/-! Generated cross-anchor shard 059 (17 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2005_172_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2008/528" => act_2008_528.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2014/292" => act_2014_292.anchorTree.checkMember anchor path
  | "2015/185" => act_2015_185.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2015/358" => act_2015_358.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_172_cross_anchors : crossAnchorFaults act_2005_172_lookupCross act_2005_172 = [("poznamky.poznamka-34b", "2001/540", "paragraf-2.pismeno-k")] := by decide

private noncomputable def act_2005_173_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_173_cross_anchors : crossAnchorFaults act_2005_173_lookupCross act_2005_173 = [] := by decide

private noncomputable def act_2005_195_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/2" => act_2005_2.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_195_cross_anchors : crossAnchorFaults act_2005_195_lookupCross act_2005_195 = [] := by decide

private noncomputable def act_2005_199_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/105" => act_1990_105.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2004/65" => act_2004_65.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_199_cross_anchors : crossAnchorFaults act_2005_199_lookupCross act_2005_199 = [] := by decide

private noncomputable def act_2005_211_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_211_cross_anchors : crossAnchorFaults act_2005_211_lookupCross act_2005_211 = [] := by decide

private noncomputable def act_2005_216_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_216_cross_anchors : crossAnchorFaults act_2005_216_lookupCross act_2005_216 = [] := by decide

private noncomputable def act_2005_217_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/95" => act_2002_95.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_217_cross_anchors : crossAnchorFaults act_2005_217_lookupCross act_2005_217 = [("poznamky.poznamka-3", "2002/95", "paragraf-43.odsek-5.pismeno-m"), ("poznamky.poznamka-4", "2002/95", "paragraf-4.odsek-1"), ("poznamky.poznamka-5", "2002/95", "paragraf-11.odsek-1"), ("poznamky.poznamka-6", "2002/95", "paragraf-43.odsek-5.pismeno-i")] := by decide

private noncomputable def act_2005_236_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_236_cross_anchors : crossAnchorFaults act_2005_236_lookupCross act_2005_236 = [] := by decide

private noncomputable def act_2005_245_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_245_cross_anchors : crossAnchorFaults act_2005_245_lookupCross act_2005_245 = [] := by decide

private noncomputable def act_2005_262_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_262_cross_anchors : crossAnchorFaults act_2005_262_lookupCross act_2005_262 = [("paragraf-1", "2003/601", "paragraf-5.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2005_271_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_271_cross_anchors : crossAnchorFaults act_2005_271_lookupCross act_2005_271 = [("poznamky.poznamka-6", "2002/488", "paragraf-8.odsek-3.pismeno-k.bod-1"), ("poznamky.poznamka-14", "2002/488", "paragraf-4.odsek-1.pismeno-b"), ("poznamky.poznamka-14", "2002/488", "paragraf-4.odsek-2"), ("poznamky.poznamka-23", "2002/488", "paragraf-9.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2005_291_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/8" => act_2005_8.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_291_cross_anchors : crossAnchorFaults act_2005_291_lookupCross act_2005_291 = [] := by decide

private noncomputable def act_2005_301_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_301_cross_anchors : crossAnchorFaults act_2005_301_lookupCross act_2005_301 = [] := by decide

private noncomputable def act_2005_305_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2003/453" => act_2003_453.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/327" => act_2005_327.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2008/528" => act_2008_528.anchorTree.checkMember anchor path
  | "2010/296" => act_2010_296.anchorTree.checkMember anchor path
  | "2013/417" => act_2013_417.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2022/376" => act_2022_376.anchorTree.checkMember anchor path
  | "2025/242" => act_2025_242.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_305_cross_anchors : crossAnchorFaults act_2005_305_lookupCross act_2005_305 = [] := by decide

private noncomputable def act_2005_306_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_306_cross_anchors : crossAnchorFaults act_2005_306_lookupCross act_2005_306 = [] := by decide

private noncomputable def act_2005_321_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2009/9" => act_2009_9.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_321_cross_anchors : crossAnchorFaults act_2005_321_lookupCross act_2005_321 = [] := by decide

private noncomputable def act_2005_322_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/93" => act_2005_93.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_322_cross_anchors : crossAnchorFaults act_2005_322_lookupCross act_2005_322 = [] := by decide

end SkLaw
