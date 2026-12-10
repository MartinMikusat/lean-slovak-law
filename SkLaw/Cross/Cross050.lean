import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard159

/-! Generated cross-anchor shard 050 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2004_222_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2002/529" => act_2002_529.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/98" => act_2004_98.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2005/93" => act_2005_93.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/406" => act_2011_406.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2016/307" => act_2016_307.anchorTree.checkMember anchor path
  | "2018/112" => act_2018_112.anchorTree.checkMember anchor path
  | "2019/161" => act_2019_161.anchorTree.checkMember anchor path
  | "2019/302" => act_2019_302.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | "2022/222" => act_2022_222.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | "2023/309" => act_2023_309.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | "2025/384" => act_2025_384.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_222_cross_anchors : crossAnchorFaults act_2004_222_lookupCross act_2004_222 = [("poznamky.poznamka-6aa", "2002/529", "paragraf-7.odsek-1"), ("poznamky.poznamka-27bb", "2009/563", "paragraf-10.odsek-3")] := by decide

private noncomputable def act_2004_260_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_260_cross_anchors : crossAnchorFaults act_2004_260_lookupCross act_2004_260 = [] := by decide

private noncomputable def act_2004_272_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2005/416" => act_2005_416.anchorTree.checkMember anchor path
  | "2006/115" => act_2006_115.anchorTree.checkMember anchor path
  | "2006/281" => act_2006_281.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2013/83" => act_2013_83.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_272_cross_anchors : crossAnchorFaults act_2004_272_lookupCross act_2004_272 = [] := by decide

private noncomputable def act_2004_274_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_274_cross_anchors : crossAnchorFaults act_2004_274_lookupCross act_2004_274 = [] := by decide

private noncomputable def act_2004_286_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2005/416" => act_2005_416.anchorTree.checkMember anchor path
  | "2006/115" => act_2006_115.anchorTree.checkMember anchor path
  | "2006/281" => act_2006_281.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/534" => act_2007_534.anchorTree.checkMember anchor path
  | "2013/83" => act_2013_83.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_286_cross_anchors : crossAnchorFaults act_2004_286_lookupCross act_2004_286 = [] := by decide

private noncomputable def act_2004_315_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_315_cross_anchors : crossAnchorFaults act_2004_315_lookupCross act_2004_315 = [] := by decide

private noncomputable def act_2004_319_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_319_cross_anchors : crossAnchorFaults act_2004_319_lookupCross act_2004_319 = [] := by decide

private noncomputable def act_2004_330_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/98" => act_2004_98.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_330_cross_anchors : crossAnchorFaults act_2004_330_lookupCross act_2004_330 = [] := by decide

private noncomputable def act_2004_336_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2001/4" => act_2001_4.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2019/48" => act_2019_48.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_336_cross_anchors : crossAnchorFaults act_2004_336_lookupCross act_2004_336 = [] := by decide

private noncomputable def act_2004_337_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/336" => act_2004_336.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_337_cross_anchors : crossAnchorFaults act_2004_337_lookupCross act_2004_337 = [] := by decide

private noncomputable def act_2004_339_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_339_cross_anchors : crossAnchorFaults act_2004_339_lookupCross act_2004_339 = [] := by decide

private noncomputable def act_2004_340_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2016/135" => act_2016_135.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_340_cross_anchors : crossAnchorFaults act_2004_340_lookupCross act_2004_340 = [] := by decide

private noncomputable def act_2004_341_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2019/138" => act_2019_138.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_341_cross_anchors : crossAnchorFaults act_2004_341_lookupCross act_2004_341 = [] := by decide

private noncomputable def act_2004_342_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/295" => act_2003_295.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_342_cross_anchors : crossAnchorFaults act_2004_342_lookupCross act_2004_342 = [("frontmatter", "2002/488", "paragraf-3.odsek-2")] := by decide

private noncomputable def act_2004_344_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_344_cross_anchors : crossAnchorFaults act_2004_344_lookupCross act_2004_344 = [] := by decide

private noncomputable def act_2004_349_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1992/71" => act_1992_71.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_349_cross_anchors : crossAnchorFaults act_2004_349_lookupCross act_2004_349 = [("poznamky.poznamka-3", "1993/278", "paragraf-13.odsek-14")] := by decide

private noncomputable def act_2004_353_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/319" => act_2002_319.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_353_cross_anchors : crossAnchorFaults act_2004_353_lookupCross act_2004_353 = [] := by decide

private noncomputable def act_2004_364_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1998/194" => act_1998_194.anchorTree.checkMember anchor path
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/525" => act_2003_525.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/755" => act_2004_755.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | "2008/514" => act_2008_514.anchorTree.checkMember anchor path
  | "2010/269" => act_2010_269.anchorTree.checkMember anchor path
  | "2010/7" => act_2010_7.anchorTree.checkMember anchor path
  | "2011/179" => act_2011_179.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2015/167" => act_2015_167.anchorTree.checkMember anchor path
  | "2018/305" => act_2018_305.anchorTree.checkMember anchor path
  | "2021/371" => act_2021_371.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_364_cross_anchors : crossAnchorFaults act_2004_364_lookupCross act_2004_364 = [("poznamky.poznamka-17f", "2007/355", "paragraf-13.odsek-4.pismeno-o"), ("poznamky.poznamka-61h", "2007/355", "paragraf-13.odsek-4.pismeno-n")] := by decide

private noncomputable def act_2004_365_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2008/583" => act_2008_583.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_365_cross_anchors : crossAnchorFaults act_2004_365_lookupCross act_2004_365 = [] := by decide

private noncomputable def act_2004_371_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2004/757" => act_2004_757.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2006/25" => act_2006_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_371_cross_anchors : crossAnchorFaults act_2004_371_lookupCross act_2004_371 = [("poznamky.poznamka-1a", "2004/757", "paragraf-38.odsek-8"), ("poznamky.poznamka-1aa", "2006/25", "paragraf-148a")] := by decide

private noncomputable def act_2004_372_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_372_cross_anchors : crossAnchorFaults act_2004_372_lookupCross act_2004_372 = [("paragraf-1", "2003/601", "paragraf-5.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2004_377_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2003/514" => act_2003_514.anchorTree.checkMember anchor path
  | "2004/106" => act_2004_106.anchorTree.checkMember anchor path
  | "2005/475" => act_2005_475.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2006/387" => act_2006_387.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2009/514" => act_2009_514.anchorTree.checkMember anchor path
  | "2012/56" => act_2012_56.anchorTree.checkMember anchor path
  | "2016/89" => act_2016_89.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_377_cross_anchors : crossAnchorFaults act_2004_377_lookupCross act_2004_377 = [("poznamky.poznamka-2ab", "2012/56", "paragraf-8")] := by decide

private noncomputable def act_2004_382_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1993/63" => act_1993_63.anchorTree.checkMember anchor path
  | "1994/154" => act_1994_154.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/492" => act_2004_492.anchorTree.checkMember anchor path
  | "2004/757" => act_2004_757.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_382_cross_anchors : crossAnchorFaults act_2004_382_lookupCross act_2004_382 = [] := by decide

private noncomputable def act_2004_384_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2002/128" => act_2002_128.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_384_cross_anchors : crossAnchorFaults act_2004_384_lookupCross act_2004_384 = [] := by decide

private noncomputable def act_2004_391_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/120" => act_1993_120.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_391_cross_anchors : crossAnchorFaults act_2004_391_lookupCross act_2004_391 = [] := by decide

end SkLaw
