import SkLaw.Basic
import SkLaw.Acts.Shard006
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard064
import SkLaw.Acts.Shard067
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
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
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
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard139
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157
import SkLaw.Acts.Shard159
import SkLaw.Acts.Shard160

/-! Generated cross-anchor shard 063 (24 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2006_55_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2002/121" => act_2002_121.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2006/388" => act_2006_388.anchorTree.checkMember anchor path
  | "2011/430" => act_2011_430.anchorTree.checkMember anchor path
  | "2018/87" => act_2018_87.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_55_cross_anchors : crossAnchorFaults act_2006_55_lookupCross act_2006_55 = [("frontmatter", "2004/541", "paragraf-17a.odsek-4"), ("poznamky.poznamka-2a", "2018/87", "prilohy.priloha-priloha_c_6_k_zakonu_c_87_2018_z_z.op-skupinaElementov_dokumentacia_k_ziadosti.op-cast_5.op-odrazka~4")] := by decide

private noncomputable def act_2006_57_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2006/55" => act_2006_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_57_cross_anchors : crossAnchorFaults act_2006_57_lookupCross act_2006_57 = [] := by decide

private noncomputable def act_2006_58_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2006/238" => act_2006_238.anchorTree.checkMember anchor path
  | "2011/430" => act_2011_430.anchorTree.checkMember anchor path
  | "2011/431" => act_2011_431.anchorTree.checkMember anchor path
  | "2012/30" => act_2012_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_58_cross_anchors : crossAnchorFaults act_2006_58_lookupCross act_2006_58 = [("frontmatter", "2004/541", "paragraf-17a.odsek-4"), ("frontmatter", "2004/541", "paragraf-18.odsek-5"), ("poznamky.poznamka-6a", "2006/238", "paragraf-3a")] := by decide

private noncomputable def act_2006_87_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_87_cross_anchors : crossAnchorFaults act_2006_87_lookupCross act_2006_87 = [] := by decide

private noncomputable def act_2006_100_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_100_cross_anchors : crossAnchorFaults act_2006_100_lookupCross act_2006_100 = [] := by decide

private noncomputable def act_2006_101_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_101_cross_anchors : crossAnchorFaults act_2006_101_lookupCross act_2006_101 = [] := by decide

private noncomputable def act_2006_113_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/138" => act_1992_138.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_113_cross_anchors : crossAnchorFaults act_2006_113_lookupCross act_2006_113 = [] := by decide

private noncomputable def act_2006_115_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2006/126" => act_2006_126.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_115_cross_anchors : crossAnchorFaults act_2006_115_lookupCross act_2006_115 = [("poznamky.poznamka-3", "2006/124", "paragraf-26"), ("poznamky.poznamka-4", "2006/126", "paragraf-9"), ("poznamky.poznamka-8", "2006/126", "paragraf-37"), ("poznamky.poznamka-11", "2006/124", "paragraf-6.odsek-1.pismeno-h.bod-3"), ("poznamky.poznamka-18", "2006/126", "paragraf-3")] := by decide

private noncomputable def act_2006_124_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2006/125" => act_2006_125.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2024/292" => act_2024_292.anchorTree.checkMember anchor path
  | "2025/150" => act_2025_150.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_124_cross_anchors : crossAnchorFaults act_2006_124_lookupCross act_2006_124 = [] := by decide

private noncomputable def act_2006_125_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/82" => act_2005_82.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/462" => act_2007_462.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/254" => act_2011_254.anchorTree.checkMember anchor path
  | "2013/319" => act_2013_319.anchorTree.checkMember anchor path
  | "2015/351" => act_2015_351.anchorTree.checkMember anchor path
  | "2015/422" => act_2015_422.anchorTree.checkMember anchor path
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | "2019/54" => act_2019_54.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | "2026/262" => act_2026_262.anchorTree.checkMember anchor path
  | "2026/76" => act_2026_76.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_125_cross_anchors : crossAnchorFaults act_2006_125_lookupCross act_2006_125 = [("poznamky.poznamka-17aaa", "2015/440", "paragraf-34.odsek-6")] := by decide

private noncomputable def act_2006_127_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2003/245" => act_2003_245.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/587" => act_2004_587.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_127_cross_anchors : crossAnchorFaults act_2006_127_lookupCross act_2006_127 = [("poznamky.poznamka-11", "2001/223", "paragraf-68.odsek-2.pismeno-h"), ("poznamky.poznamka-11", "2001/223", "paragraf-70"), ("poznamky.poznamka-11", "2001/223", "paragraf-71"), ("poznamky.poznamka-11", "2001/223", "paragraf-72"), ("poznamky.poznamka-11", "2001/223", "paragraf-72b.odsek-1.pismeno-a"), ("poznamky.poznamka-16", "2003/245", "paragraf-28.odsek-1.pismeno-c")] := by decide

private noncomputable def act_2006_154_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_154_cross_anchors : crossAnchorFaults act_2006_154_lookupCross act_2006_154 = [] := by decide

private noncomputable def act_2006_159_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/154" => act_1994_154.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_159_cross_anchors : crossAnchorFaults act_2006_159_lookupCross act_2006_159 = [] := by decide

private noncomputable def act_2006_162_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_162_cross_anchors : crossAnchorFaults act_2006_162_lookupCross act_2006_162 = [] := by decide

private noncomputable def act_2006_169_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2002/121" => act_2002_121.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_169_cross_anchors : crossAnchorFaults act_2006_169_lookupCross act_2006_169 = [] := by decide

private noncomputable def act_2006_184_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2002/151" => act_2002_151.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_184_cross_anchors : crossAnchorFaults act_2006_184_lookupCross act_2006_184 = [] := by decide

private noncomputable def act_2006_219_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/255" => act_1946_255.anchorTree.checkMember anchor path
  | "1991/319" => act_1991_319.anchorTree.checkMember anchor path
  | "1996/125" => act_1996_125.anchorTree.checkMember anchor path
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2003/463" => act_2003_463.anchorTree.checkMember anchor path
  | "2007/274" => act_2007_274.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_219_cross_anchors : crossAnchorFaults act_2006_219_lookupCross act_2006_219 = [] := by decide

private noncomputable def act_2006_221_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/153" => act_2001_153.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/4" => act_2001_4.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/475" => act_2005_475.anchorTree.checkMember anchor path
  | "2005/665" => act_2005_665.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2010/131" => act_2010_131.anchorTree.checkMember anchor path
  | "2010/154" => act_2010_154.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2011/549" => act_2011_549.anchorTree.checkMember anchor path
  | "2014/180" => act_2014_180.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_221_cross_anchors : crossAnchorFaults act_2006_221_lookupCross act_2006_221 = [("poznamky.poznamka-52", "1993/278", "paragraf-6.odsek-5")] := by decide

private noncomputable def act_2006_228_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_228_cross_anchors : crossAnchorFaults act_2006_228_lookupCross act_2006_228 = [("frontmatter", "2003/461", "paragraf-11.odsek-4")] := by decide

private noncomputable def act_2006_229_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_229_cross_anchors : crossAnchorFaults act_2006_229_lookupCross act_2006_229 = [] := by decide

private noncomputable def act_2006_232_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2011/297" => act_2011_297.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_232_cross_anchors : crossAnchorFaults act_2006_232_lookupCross act_2006_232 = [] := by decide

private noncomputable def act_2006_234_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/124" => act_1992_124.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1994/255" => act_1994_255.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_234_cross_anchors : crossAnchorFaults act_2006_234_lookupCross act_2006_234 = [] := by decide

private noncomputable def act_2006_238_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2018/87" => act_2018_87.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_238_cross_anchors : crossAnchorFaults act_2006_238_lookupCross act_2006_238 = [("poznamky.poznamka-1a", "2007/355", "paragraf-45.odsek-2.pismeno-l"), ("poznamky.poznamka-1a", "2007/355", "prilohy.priloha-priloha_c_4_k_zakonu_c_355_2007_z_z.oznacenie"), ("poznamky.poznamka-1b", "2007/355", "paragraf-2.odsek-2.pismeno-t")] := by decide

private noncomputable def act_2006_268_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_268_cross_anchors : crossAnchorFaults act_2006_268_lookupCross act_2006_268 = [] := by decide

end SkLaw
