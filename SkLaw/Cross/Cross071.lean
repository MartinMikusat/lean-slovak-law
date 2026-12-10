import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157

/-! Generated cross-anchor shard 071 (18 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2008_321_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_321_cross_anchors : crossAnchorFaults act_2008_321_lookupCross act_2008_321 = [("paragraf-4.odsek-6", "2008/245", "paragraf-17.odsek-3")] := by decide

private noncomputable def act_2008_322_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_322_cross_anchors : crossAnchorFaults act_2008_322_lookupCross act_2008_322 = [] := by decide

private noncomputable def act_2008_323_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_323_cross_anchors : crossAnchorFaults act_2008_323_lookupCross act_2008_323 = [("frontmatter", "2008/245", "paragraf-129"), ("paragraf-11.odsek-1", "2008/245", "paragraf-125.odsek-5.pismeno-d"), ("paragraf-11.odsek-1", "2008/245", "paragraf-125.odsek-6")] := by decide

private noncomputable def act_2008_324_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2019/201" => act_2019_201.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_324_cross_anchors : crossAnchorFaults act_2008_324_lookupCross act_2008_324 = [] := by decide

private noncomputable def act_2008_341_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2007/49" => act_2007_49.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_341_cross_anchors : crossAnchorFaults act_2008_341_lookupCross act_2008_341 = [] := by decide

private noncomputable def act_2008_355_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_355_cross_anchors : crossAnchorFaults act_2008_355_lookupCross act_2008_355 = [] := by decide

private noncomputable def act_2008_368_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/4" => act_2001_4.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/579" => act_2004_579.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/475" => act_2005_475.anchorTree.checkMember anchor path
  | "2005/543" => act_2005_543.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_368_cross_anchors : crossAnchorFaults act_2008_368_lookupCross act_2008_368 = [] := by decide

private noncomputable def act_2008_385_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/308" => act_1991_308.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/120" => act_1993_120.anchorTree.checkMember anchor path
  | "1993/39" => act_1993_39.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_385_cross_anchors : crossAnchorFaults act_2008_385_lookupCross act_2008_385 = [("poznamky.poznamka-6", "1995/233", "paragraf-57.odsek-1.pismeno-d")] := by decide

private noncomputable def act_2008_415_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/656" => act_2004_656.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_415_cross_anchors : crossAnchorFaults act_2008_415_lookupCross act_2008_415 = [("frontmatter", "2004/656", "paragraf-19.odsek-8"), ("poznamky.poznamka-1", "2004/656", "paragraf-2.pismeno-b.bod-1"), ("poznamky.poznamka-2", "2004/656", "paragraf-2.pismeno-c.bod-1"), ("poznamky.poznamka-3", "2004/656", "paragraf-2.pismeno-b.bod-7"), ("poznamky.poznamka-4", "2004/656", "paragraf-2.pismeno-b.bod-10"), ("poznamky.poznamka-5", "2004/656", "paragraf-2.pismeno-c.bod-15"), ("poznamky.poznamka-6", "2004/656", "paragraf-2.pismeno-c.bod-16"), ("poznamky.poznamka-7", "2004/656", "paragraf-2.pismeno-c.bod-19"), ("poznamky.poznamka-8", "2004/656", "paragraf-2.pismeno-b.bod-20"), ("poznamky.poznamka-9", "2004/656", "paragraf-2.pismeno-c.bod-18"), ("poznamky.poznamka-10", "2004/656", "paragraf-2.pismeno-b.bod-5"), ("poznamky.poznamka-11", "2004/656", "paragraf-2.pismeno-b.bod-8"), ("poznamky.poznamka-12", "2004/656", "paragraf-2.pismeno-b.bod-19"), ("poznamky.poznamka-12", "2004/656", "paragraf-2.pismeno-b.bod-24"), ("poznamky.poznamka-13", "2004/656", "paragraf-2.pismeno-b.bod-19"), ("poznamky.poznamka-13", "2004/656", "paragraf-2.pismeno-b.bod-25"), ("poznamky.poznamka-14", "2004/656", "paragraf-2.pismeno-c.bod-4"), ("poznamky.poznamka-15", "2004/656", "paragraf-2.pismeno-c.bod-5"), ("poznamky.poznamka-16", "2004/656", "paragraf-2.pismeno-c.bod-8"), ("poznamky.poznamka-17", "2004/656", "paragraf-2"), ("poznamky.poznamka-17", "2004/656", "paragraf-2.pismeno-c.bod-17"), ("poznamky.poznamka-17", "2004/656", "paragraf-2.pismeno-c.bod-25"), ("poznamky.poznamka-18", "2004/656", "paragraf-2.pismeno-c.bod-17"), ("poznamky.poznamka-18", "2004/656", "paragraf-2.pismeno-c.bod-26"), ("poznamky.poznamka-21", "2004/656", "paragraf-19.odsek-4")] := by decide

private noncomputable def act_2008_429_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_429_cross_anchors : crossAnchorFaults act_2008_429_lookupCross act_2008_429 = [] := by decide

private noncomputable def act_2008_433_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_433_cross_anchors : crossAnchorFaults act_2008_433_lookupCross act_2008_433 = [] := by decide

private noncomputable def act_2008_436_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_436_cross_anchors : crossAnchorFaults act_2008_436_lookupCross act_2008_436 = [] := by decide

private noncomputable def act_2008_437_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_437_cross_anchors : crossAnchorFaults act_2008_437_lookupCross act_2008_437 = [] := by decide

private noncomputable def act_2008_438_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_438_cross_anchors : crossAnchorFaults act_2008_438_lookupCross act_2008_438 = [] := by decide

private noncomputable def act_2008_440_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2009/274" => act_2009_274.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_440_cross_anchors : crossAnchorFaults act_2008_440_lookupCross act_2008_440 = [("poznamky.poznamka-6", "2009/274", "prilohy.priloha-1.np-1")] := by decide

private noncomputable def act_2008_447_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2003/600" => act_2003_600.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2013/153" => act_2013_153.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2016/90" => act_2016_90.anchorTree.checkMember anchor path
  | "2024/376" => act_2024_376.anchorTree.checkMember anchor path
  | "2025/150" => act_2025_150.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_447_cross_anchors : crossAnchorFaults act_2008_447_lookupCross act_2008_447 = [] := by decide

private noncomputable def act_2008_448_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2003/600" => act_2003_600.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2004/492" => act_2004_492.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2009/317" => act_2009_317.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2011/406" => act_2011_406.anchorTree.checkMember anchor path
  | "2011/493" => act_2011_493.anchorTree.checkMember anchor path
  | "2014/219" => act_2014_219.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2024/376" => act_2024_376.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_448_cross_anchors : crossAnchorFaults act_2008_448_lookupCross act_2008_448 = [("poznamky.poznamka-17a", "2007/355", "paragraf-62.text.pismeno-i"), ("poznamky.poznamka-19", "2007/355", "paragraf-62.text.pismeno-l"), ("poznamky.poznamka-54b", "2004/523", "paragraf-30aa.odsek-21")] := by decide

private noncomputable def act_2008_450_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_450_cross_anchors : crossAnchorFaults act_2008_450_lookupCross act_2008_450 = [] := by decide

end SkLaw
