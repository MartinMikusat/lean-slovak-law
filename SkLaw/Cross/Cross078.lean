import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard064
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard139
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 078 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2010_131_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1994/154" => act_1994_154.anchorTree.checkMember anchor path
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/130" => act_2005_130.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2018/87" => act_2018_87.anchorTree.checkMember anchor path
  | "2024/292" => act_2024_292.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_131_cross_anchors : crossAnchorFaults act_2010_131_lookupCross act_2010_131 = [] := by decide

private noncomputable def act_2010_136_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/138" => act_1992_138.anchorTree.checkMember anchor path
  | "1992/78" => act_1992_78.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2002/128" => act_2002_128.anchorTree.checkMember anchor path
  | "2003/586" => act_2003_586.anchorTree.checkMember anchor path
  | "2004/420" => act_2004_420.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2005/473" => act_2005_473.anchorTree.checkMember anchor path
  | "2006/25" => act_2006_25.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/476" => act_2008_476.anchorTree.checkMember anchor path
  | "2024/108" => act_2024_108.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_136_cross_anchors : crossAnchorFaults act_2010_136_lookupCross act_2010_136 = [("poznamky.poznamka-16", "2006/25", "paragraf-19.odsek-3"), ("poznamky.poznamka-18", "2008/476", "paragraf-9.odsek-1"), ("poznamky.poznamka-25", "2008/476", "paragraf-13")] := by decide

private noncomputable def act_2010_138_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2002/151" => act_2002_151.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2006/453" => act_2006_453.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_138_cross_anchors : crossAnchorFaults act_2010_138_lookupCross act_2010_138 = [] := by decide

private noncomputable def act_2010_148_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_148_cross_anchors : crossAnchorFaults act_2010_148_lookupCross act_2010_148 = [("frontmatter", "2006/124", "paragraf-30.odsek-3.pismeno-c")] := by decide

private noncomputable def act_2010_151_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2003/190" => act_2003_190.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_151_cross_anchors : crossAnchorFaults act_2010_151_lookupCross act_2010_151 = [] := by decide

private noncomputable def act_2010_154_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_154_cross_anchors : crossAnchorFaults act_2010_154_lookupCross act_2010_154 = [] := by decide

private noncomputable def act_2010_158_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/139" => act_1998_139.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_158_cross_anchors : crossAnchorFaults act_2010_158_lookupCross act_2010_158 = [] := by decide

private noncomputable def act_2010_164_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_164_cross_anchors : crossAnchorFaults act_2010_164_lookupCross act_2010_164 = [("frontmatter", "2003/461", "paragraf-11.odsek-4")] := by decide

private noncomputable def act_2010_187_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_187_cross_anchors : crossAnchorFaults act_2010_187_lookupCross act_2010_187 = [] := by decide

private noncomputable def act_2010_189_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_189_cross_anchors : crossAnchorFaults act_2010_189_lookupCross act_2010_189 = [] := by decide

private noncomputable def act_2010_192_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_192_cross_anchors : crossAnchorFaults act_2010_192_lookupCross act_2010_192 = [] := by decide

private noncomputable def act_2010_193_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_193_cross_anchors : crossAnchorFaults act_2010_193_lookupCross act_2010_193 = [] := by decide

private noncomputable def act_2010_194_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_194_cross_anchors : crossAnchorFaults act_2010_194_lookupCross act_2010_194 = [] := by decide

private noncomputable def act_2010_195_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_195_cross_anchors : crossAnchorFaults act_2010_195_lookupCross act_2010_195 = [] := by decide

private noncomputable def act_2010_196_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_196_cross_anchors : crossAnchorFaults act_2010_196_lookupCross act_2010_196 = [] := by decide

private noncomputable def act_2010_204_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2009/201" => act_2009_201.anchorTree.checkMember anchor path
  | "2010/7" => act_2010_7.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_204_cross_anchors : crossAnchorFaults act_2010_204_lookupCross act_2010_204 = [] := by decide

private noncomputable def act_2010_205_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_205_cross_anchors : crossAnchorFaults act_2010_205_lookupCross act_2010_205 = [] := by decide

private noncomputable def act_2010_237_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2003/503" => act_2003_503.anchorTree.checkMember anchor path
  | "2005/271" => act_2005_271.anchorTree.checkMember anchor path
  | "2006/184" => act_2006_184.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2009/202" => act_2009_202.anchorTree.checkMember anchor path
  | "2009/313" => act_2009_313.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | "2013/387" => act_2013_387.anchorTree.checkMember anchor path
  | "2015/61" => act_2015_61.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_237_cross_anchors : crossAnchorFaults act_2010_237_lookupCross act_2010_237 = [] := by decide

private noncomputable def act_2010_238_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/42" => act_1992_42.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1995/180" => act_1995_180.anchorTree.checkMember anchor path
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/504" => act_2003_504.anchorTree.checkMember anchor path
  | "2005/271" => act_2005_271.anchorTree.checkMember anchor path
  | "2006/184" => act_2006_184.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2009/202" => act_2009_202.anchorTree.checkMember anchor path
  | "2009/313" => act_2009_313.anchorTree.checkMember anchor path
  | "2011/359" => act_2011_359.anchorTree.checkMember anchor path
  | "2011/360" => act_2011_360.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | "2013/387" => act_2013_387.anchorTree.checkMember anchor path
  | "2013/97" => act_2013_97.anchorTree.checkMember anchor path
  | "2017/280" => act_2017_280.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_238_cross_anchors : crossAnchorFaults act_2010_238_lookupCross act_2010_238 = [("paragraf-2a.odsek-3", "1991/330", "paragraf-14.odsek-12")] := by decide

private noncomputable def act_2010_245_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2009/514" => act_2009_514.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_245_cross_anchors : crossAnchorFaults act_2010_245_lookupCross act_2010_245 = [("frontmatter", "2009/514", "paragraf-36.odsek-2.pismeno-d")] := by decide

private noncomputable def act_2010_252_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2006/388" => act_2006_388.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2009/9" => act_2009_9.anchorTree.checkMember anchor path
  | "2010/7" => act_2010_7.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_252_cross_anchors : crossAnchorFaults act_2010_252_lookupCross act_2010_252 = [("poznamky.poznamka-3", "2009/9", "paragraf-36.odsek-2")] := by decide

private noncomputable def act_2010_253_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_253_cross_anchors : crossAnchorFaults act_2010_253_lookupCross act_2010_253 = [("frontmatter", "2002/49", "paragraf-35.odsek-10")] := by decide

private noncomputable def act_2010_255_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "2003/245" => act_2003_245.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2008/514" => act_2008_514.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_255_cross_anchors : crossAnchorFaults act_2010_255_lookupCross act_2010_255 = [("poznamky.poznamka-2", "2004/220", "prilohy.priloha-priloha_c_2_k_zakonu_c_220_2004_z_z.oznacenie"), ("poznamky.poznamka-9", "2003/245", "paragraf-5")] := by decide

private noncomputable def act_2010_261_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2006/523" => act_2006_523.anchorTree.checkMember anchor path
  | "2006/533" => act_2006_533.anchorTree.checkMember anchor path
  | "2010/7" => act_2010_7.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_261_cross_anchors : crossAnchorFaults act_2010_261_lookupCross act_2010_261 = [("paragraf-4.odsek-1", "2010/7", "paragraf-10.odsek-2.pismeno-f")] := by decide

private noncomputable def act_2010_262_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_262_cross_anchors : crossAnchorFaults act_2010_262_lookupCross act_2010_262 = [] := by decide

end SkLaw
