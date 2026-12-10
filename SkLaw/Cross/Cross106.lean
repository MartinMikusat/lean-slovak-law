import SkLaw.Basic
import SkLaw.Acts.Shard003
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard084
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 106 (23 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2017_35_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/194" => act_1998_194.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2007/543" => act_2007_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_35_cross_anchors : crossAnchorFaults act_2017_35_lookupCross act_2017_35 = [] := by decide

private noncomputable def act_2017_45_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_45_cross_anchors : crossAnchorFaults act_2017_45_lookupCross act_2017_45 = [] := by decide

private noncomputable def act_2017_46_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/54" => act_1946_54.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_46_cross_anchors : crossAnchorFaults act_2017_46_lookupCross act_2017_46 = [] := by decide

private noncomputable def act_2017_54_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_54_cross_anchors : crossAnchorFaults act_2017_54_lookupCross act_2017_54 = [] := by decide

private noncomputable def act_2017_55_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1993/120" => act_1993_120.anchorTree.checkMember anchor path
  | "1993/39" => act_1993_39.anchorTree.checkMember anchor path
  | "1994/152" => act_1994_152.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2001/153" => act_2001_153.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | "2003/453" => act_2003_453.anchorTree.checkMember anchor path
  | "2003/525" => act_2003_525.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/357" => act_2004_357.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/757" => act_2004_757.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2005/474" => act_2005_474.anchorTree.checkMember anchor path
  | "2006/254" => act_2006_254.anchorTree.checkMember anchor path
  | "2007/103" => act_2007_103.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/528" => act_2008_528.anchorTree.checkMember anchor path
  | "2008/583" => act_2008_583.anchorTree.checkMember anchor path
  | "2010/151" => act_2010_151.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2013/402" => act_2013_402.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2015/375" => act_2015_375.anchorTree.checkMember anchor path
  | "2015/422" => act_2015_422.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2019/138" => act_2019_138.anchorTree.checkMember anchor path
  | "2019/30" => act_2019_30.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | "2019/54" => act_2019_54.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | "2024/292" => act_2024_292.anchorTree.checkMember anchor path
  | "2024/99" => act_2024_99.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_55_cross_anchors : crossAnchorFaults act_2017_55_lookupCross act_2017_55 = [] := by decide

private noncomputable def act_2017_68_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_68_cross_anchors : crossAnchorFaults act_2017_68_lookupCross act_2017_68 = [] := by decide

private noncomputable def act_2017_113_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_113_cross_anchors : crossAnchorFaults act_2017_113_lookupCross act_2017_113 = [] := by decide

private noncomputable def act_2017_114_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_114_cross_anchors : crossAnchorFaults act_2017_114_lookupCross act_2017_114 = [] := by decide

private noncomputable def act_2017_123_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_123_cross_anchors : crossAnchorFaults act_2017_123_lookupCross act_2017_123 = [] := by decide

private noncomputable def act_2017_126_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_126_cross_anchors : crossAnchorFaults act_2017_126_lookupCross act_2017_126 = [] := by decide

private noncomputable def act_2017_127_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2024/99" => act_2024_99.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_127_cross_anchors : crossAnchorFaults act_2017_127_lookupCross act_2017_127 = [] := by decide

private noncomputable def act_2017_132_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2005/543" => act_2005_543.anchorTree.checkMember anchor path
  | "2011/149" => act_2011_149.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_132_cross_anchors : crossAnchorFaults act_2017_132_lookupCross act_2017_132 = [("poznamky.poznamka-2", "2000/385", "paragraf-148.odsek-4")] := by decide

private noncomputable def act_2017_136_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_136_cross_anchors : crossAnchorFaults act_2017_136_lookupCross act_2017_136 = [] := by decide

private noncomputable def act_2017_138_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/308" => act_1991_308.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/13" => act_1993_13.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2008/516" => act_2008_516.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2014/284" => act_2014_284.anchorTree.checkMember anchor path
  | "2015/185" => act_2015_185.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2016/315" => act_2016_315.anchorTree.checkMember anchor path
  | "2016/91" => act_2016_91.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | "2018/346" => act_2018_346.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_138_cross_anchors : crossAnchorFaults act_2017_138_lookupCross act_2017_138 = [] := by decide

private noncomputable def act_2017_163_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2017/138" => act_2017_138.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_163_cross_anchors : crossAnchorFaults act_2017_163_lookupCross act_2017_163 = [] := by decide

private noncomputable def act_2017_173_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_173_cross_anchors : crossAnchorFaults act_2017_173_lookupCross act_2017_173 = [("paragraf-1.odsek-1", "2003/601", "paragraf-5.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2017_174_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_174_cross_anchors : crossAnchorFaults act_2017_174_lookupCross act_2017_174 = [] := by decide

private noncomputable def act_2017_190_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_190_cross_anchors : crossAnchorFaults act_2017_190_lookupCross act_2017_190 = [] := by decide

private noncomputable def act_2017_219_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_219_cross_anchors : crossAnchorFaults act_2017_219_lookupCross act_2017_219 = [] := by decide

private noncomputable def act_2017_225_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/475" => act_2005_475.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_225_cross_anchors : crossAnchorFaults act_2017_225_lookupCross act_2017_225 = [] := by decide

private noncomputable def act_2017_227_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_227_cross_anchors : crossAnchorFaults act_2017_227_lookupCross act_2017_227 = [("frontmatter", "2003/461", "paragraf-65a.odsek-3")] := by decide

private noncomputable def act_2017_232_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_232_cross_anchors : crossAnchorFaults act_2017_232_lookupCross act_2017_232 = [] := by decide

private noncomputable def act_2017_236_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_236_cross_anchors : crossAnchorFaults act_2017_236_lookupCross act_2017_236 = [] := by decide

end SkLaw
