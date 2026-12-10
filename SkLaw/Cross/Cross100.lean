import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard064
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard116
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard122
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard147
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 100 (11 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2015_323_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2011/203" => act_2011_203.anchorTree.checkMember anchor path
  | "2014/292" => act_2014_292.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2018/112" => act_2018_112.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_323_cross_anchors : crossAnchorFaults act_2015_323_lookupCross act_2015_323 = [] := by decide

private noncomputable def act_2015_324_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_324_cross_anchors : crossAnchorFaults act_2015_324_lookupCross act_2015_324 = [] := by decide

private noncomputable def act_2015_327_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/98" => act_2004_98.anchorTree.checkMember anchor path
  | "2005/555" => act_2005_555.anchorTree.checkMember anchor path
  | "2012/364" => act_2012_364.anchorTree.checkMember anchor path
  | "2014/321" => act_2014_321.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_327_cross_anchors : crossAnchorFaults act_2015_327_lookupCross act_2015_327 = [] := by decide

private noncomputable def act_2015_328_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/246" => act_2015_246.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_328_cross_anchors : crossAnchorFaults act_2015_328_lookupCross act_2015_328 = [] := by decide

private noncomputable def act_2015_343_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/138" => act_1992_138.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "1998/254" => act_1998_254.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/435" => act_2001_435.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2003/586" => act_2003_586.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/357" => act_2004_357.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2009/206" => act_2009_206.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2009/514" => act_2009_514.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2012/56" => act_2012_56.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2014/292" => act_2014_292.anchorTree.checkMember anchor path
  | "2015/185" => act_2015_185.anchorTree.checkMember anchor path
  | "2015/40" => act_2015_40.anchorTree.checkMember anchor path
  | "2015/61" => act_2015_61.anchorTree.checkMember anchor path
  | "2016/315" => act_2016_315.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2018/112" => act_2018_112.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | "2018/346" => act_2018_346.anchorTree.checkMember anchor path
  | "2018/60" => act_2018_60.anchorTree.checkMember anchor path
  | "2019/215" => act_2019_215.anchorTree.checkMember anchor path
  | "2021/187" => act_2021_187.anchorTree.checkMember anchor path
  | "2022/121" => act_2022_121.anchorTree.checkMember anchor path
  | "2024/247" => act_2024_247.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_343_cross_anchors : crossAnchorFaults act_2015_343_lookupCross act_2015_343 = [("poznamky.poznamka-30", "2012/56", "paragraf-43"), ("poznamky.poznamka-68", "1967/71", "paragraf-69.odsek-2")] := by decide

private noncomputable def act_2015_351_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2006/125" => act_2006_125.anchorTree.checkMember anchor path
  | "2014/374" => act_2014_374.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_351_cross_anchors : crossAnchorFaults act_2015_351_lookupCross act_2015_351 = [("poznamky.poznamka-10", "1995/233", "paragraf-41.odsek-2.pismeno-i")] := by decide

private noncomputable def act_2015_357_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/583" => act_2004_583.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2012/414" => act_2012_414.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_357_cross_anchors : crossAnchorFaults act_2015_357_lookupCross act_2015_357 = [] := by decide

private noncomputable def act_2015_358_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_358_cross_anchors : crossAnchorFaults act_2015_358_lookupCross act_2015_358 = [] := by decide

private noncomputable def act_2015_359_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2012/442" => act_2012_442.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_359_cross_anchors : crossAnchorFaults act_2015_359_lookupCross act_2015_359 = [] := by decide

private noncomputable def act_2015_365_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_365_cross_anchors : crossAnchorFaults act_2015_365_lookupCross act_2015_365 = [] := by decide

private noncomputable def act_2015_366_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2018/382" => act_2018_382.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_366_cross_anchors : crossAnchorFaults act_2015_366_lookupCross act_2015_366 = [] := by decide

end SkLaw
