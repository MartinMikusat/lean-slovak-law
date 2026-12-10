import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard139
import SkLaw.Acts.Shard147
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard153

/-! Generated cross-anchor shard 082 (19 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2011_260_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "2002/532" => act_2002_532.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_260_cross_anchors : crossAnchorFaults act_2011_260_lookupCross act_2011_260 = [] := by decide

private noncomputable def act_2011_261_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2003/608" => act_2003_608.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2010/443" => act_2010_443.anchorTree.checkMember anchor path
  | "2011/260" => act_2011_260.anchorTree.checkMember anchor path
  | "2013/150" => act_2013_150.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_261_cross_anchors : crossAnchorFaults act_2011_261_lookupCross act_2011_261 = [] := by decide

private noncomputable def act_2011_296_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_296_cross_anchors : crossAnchorFaults act_2011_296_lookupCross act_2011_296 = [] := by decide

private noncomputable def act_2011_297_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2006/453" => act_2006_453.anchorTree.checkMember anchor path
  | "2010/138" => act_2010_138.anchorTree.checkMember anchor path
  | "2010/501" => act_2010_501.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_297_cross_anchors : crossAnchorFaults act_2011_297_lookupCross act_2011_297 = [("poznamky.poznamka-1", "2006/453", "paragraf-27.odsek-8"), ("poznamky.poznamka-1", "2006/453", "paragraf-27.odsek-10"), ("poznamky.poznamka-4", "2006/453", "paragraf-27.odsek-9")] := by decide

private noncomputable def act_2011_324_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1996/18" => act_1996_18.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/15" => act_2005_15.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_324_cross_anchors : crossAnchorFaults act_2011_324_lookupCross act_2011_324 = [] := by decide

private noncomputable def act_2011_326_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/260" => act_2011_260.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_326_cross_anchors : crossAnchorFaults act_2011_326_lookupCross act_2011_326 = [] := by decide

private noncomputable def act_2011_335_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "2004/106" => act_2004_106.anchorTree.checkMember anchor path
  | "2016/89" => act_2016_89.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_335_cross_anchors : crossAnchorFaults act_2011_335_lookupCross act_2011_335 = [] := by decide

private noncomputable def act_2011_337_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/420" => act_2004_420.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_337_cross_anchors : crossAnchorFaults act_2011_337_lookupCross act_2011_337 = [] := by decide

private noncomputable def act_2011_338_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/261" => act_2011_261.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_338_cross_anchors : crossAnchorFaults act_2011_338_lookupCross act_2011_338 = [] := by decide

private noncomputable def act_2011_344_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_344_cross_anchors : crossAnchorFaults act_2011_344_lookupCross act_2011_344 = [] := by decide

private noncomputable def act_2011_352_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2010/3" => act_2010_3.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_352_cross_anchors : crossAnchorFaults act_2011_352_lookupCross act_2011_352 = [] := by decide

private noncomputable def act_2011_359_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/178" => act_1998_178.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_359_cross_anchors : crossAnchorFaults act_2011_359_lookupCross act_2011_359 = [] := by decide

private noncomputable def act_2011_360_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "1998/178" => act_1998_178.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2003/280" => act_2003_280.anchorTree.checkMember anchor path
  | "2005/47" => act_2005_47.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2012/44" => act_2012_44.anchorTree.checkMember anchor path
  | "2013/292" => act_2013_292.anchorTree.checkMember anchor path
  | "2014/132" => act_2014_132.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_360_cross_anchors : crossAnchorFaults act_2011_360_lookupCross act_2011_360 = [] := by decide

private noncomputable def act_2011_362_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1996/18" => act_1996_18.anchorTree.checkMember anchor path
  | "1998/139" => act_1998_139.anchorTree.checkMember anchor path
  | "2001/147" => act_2001_147.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2002/151" => act_2002_151.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2002/319" => act_2002_319.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/41" => act_2004_41.anchorTree.checkMember anchor path
  | "2004/442" => act_2004_442.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/331" => act_2005_331.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2010/67" => act_2010_67.anchorTree.checkMember anchor path
  | "2011/363" => act_2011_363.anchorTree.checkMember anchor path
  | "2013/153" => act_2013_153.anchorTree.checkMember anchor path
  | "2015/158" => act_2015_158.anchorTree.checkMember anchor path
  | "2015/392" => act_2015_392.anchorTree.checkMember anchor path
  | "2016/317" => act_2016_317.anchorTree.checkMember anchor path
  | "2017/243" => act_2017_243.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | "2018/87" => act_2018_87.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_362_cross_anchors : crossAnchorFaults act_2011_362_lookupCross act_2011_362 = [("poznamky.poznamka-20", "2004/581", "paragraf-6.odsek-13.pismeno-b"), ("poznamky.poznamka-29", "2004/577", "paragraf-38.odsek-3.pismeno-e"), ("poznamky.poznamka-80aaa", "2004/578", "paragraf-7.odsek-3.pismeno-a.bod-3.bod-3a"), ("poznamky.poznamka-94a", "2004/581", "paragraf-6.odsek-13.pismeno-b")] := by decide

private noncomputable def act_2011_363_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2021/358" => act_2021_358.anchorTree.checkMember anchor path
  | "2022/298" => act_2022_298.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_363_cross_anchors : crossAnchorFaults act_2011_363_lookupCross act_2011_363 = [("poznamky.poznamka-8a", "2004/581", "paragraf-6.odsek-13.pismeno-b.bod-1"), ("poznamky.poznamka-16", "2011/362", "paragraf-29")] := by decide

private noncomputable def act_2011_373_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2014/321" => act_2014_321.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_373_cross_anchors : crossAnchorFaults act_2011_373_lookupCross act_2011_373 = [("paragraf-11.odsek-1.pismeno-i", "2009/309", "prilohy.priloha-priloha_c_1a_k_zakonu_c_309_2009_z_z")] := by decide

private noncomputable def act_2011_378_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_378_cross_anchors : crossAnchorFaults act_2011_378_lookupCross act_2011_378 = [] := by decide

private noncomputable def act_2011_381_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2008/264" => act_2008_264.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_381_cross_anchors : crossAnchorFaults act_2011_381_lookupCross act_2011_381 = [("paragraf-3.bod-1", "2008/264", "predpis.clanok-1")] := by decide

private noncomputable def act_2011_383_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_383_cross_anchors : crossAnchorFaults act_2011_383_lookupCross act_2011_383 = [] := by decide

end SkLaw
