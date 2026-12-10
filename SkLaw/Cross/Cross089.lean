import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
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
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard122
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard154
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 089 (17 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2012_442_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2003/586" => act_2003_586.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2009/466" => act_2009_466.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2015/359" => act_2015_359.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2023/507" => act_2023_507.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_442_cross_anchors : crossAnchorFaults act_2012_442_lookupCross act_2012_442 = [] := by decide

private noncomputable def act_2012_446_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_446_cross_anchors : crossAnchorFaults act_2012_446_lookupCross act_2012_446 = [] := by decide

private noncomputable def act_2012_449_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_449_cross_anchors : crossAnchorFaults act_2012_449_lookupCross act_2012_449 = [] := by decide

private noncomputable def act_2013_5_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_5_cross_anchors : crossAnchorFaults act_2013_5_lookupCross act_2013_5 = [] := by decide

private noncomputable def act_2013_11_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_11_cross_anchors : crossAnchorFaults act_2013_11_lookupCross act_2013_11 = [] := by decide

private noncomputable def act_2013_16_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_16_cross_anchors : crossAnchorFaults act_2013_16_lookupCross act_2013_16 = [] := by decide

private noncomputable def act_2013_21_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_21_cross_anchors : crossAnchorFaults act_2013_21_lookupCross act_2013_21 = [] := by decide

private noncomputable def act_2013_33_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/98" => act_2004_98.anchorTree.checkMember anchor path
  | "2007/543" => act_2007_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_33_cross_anchors : crossAnchorFaults act_2013_33_lookupCross act_2013_33 = [] := by decide

private noncomputable def act_2013_39_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2002/151" => act_2002_151.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/297" => act_2003_297.anchorTree.checkMember anchor path
  | "2004/205" => act_2004_205.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/572" => act_2004_572.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/359" => act_2007_359.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2011/258" => act_2011_258.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2014/58" => act_2014_58.anchorTree.checkMember anchor path
  | "2015/128" => act_2015_128.anchorTree.checkMember anchor path
  | "2015/371" => act_2015_371.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2023/146" => act_2023_146.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_39_cross_anchors : crossAnchorFaults act_2013_39_lookupCross act_2013_39 = [("poznamky.poznamka-1", "2007/355", "paragraf-2.odsek-2.pismeno-b"), ("poznamky.poznamka-1", "2007/355", "paragraf-2.odsek-2.pismeno-q"), ("poznamky.poznamka-4", "2007/355", "paragraf-2.odsek-2.pismeno-q"), ("poznamky.poznamka-71", "2001/223", "paragraf-2.odsek-13"), ("poznamky.poznamka-73", "2001/223", "paragraf-2.odsek-18"), ("poznamky.poznamka-74", "2001/223", "paragraf-21.odsek-7")] := by decide

private noncomputable def act_2013_44_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/314" => act_2012_314.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_44_cross_anchors : crossAnchorFaults act_2013_44_lookupCross act_2013_44 = [] := by decide

private noncomputable def act_2013_58_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_58_cross_anchors : crossAnchorFaults act_2013_58_lookupCross act_2013_58 = [] := by decide

private noncomputable def act_2013_71_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2012/414" => act_2012_414.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/358" => act_2015_358.anchorTree.checkMember anchor path
  | "2016/315" => act_2016_315.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | "2018/57" => act_2018_57.anchorTree.checkMember anchor path
  | "2021/371" => act_2021_371.anchorTree.checkMember anchor path
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_71_cross_anchors : crossAnchorFaults act_2013_71_lookupCross act_2013_71 = [("poznamky.poznamka-3c", "2012/414", "paragraf-2.pismeno-aa"), ("poznamky.poznamka-17", "2018/57", "paragraf-2.odsek-2.pismeno-d")] := by decide

private noncomputable def act_2013_83_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2006/125" => act_2006_125.anchorTree.checkMember anchor path
  | "2006/392" => act_2006_392.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_83_cross_anchors : crossAnchorFaults act_2013_83_lookupCross act_2013_83 = [("poznamky.poznamka-5", "2007/355", "paragraf-2.odsek-2.pismeno-e")] := by decide

private noncomputable def act_2013_89_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_89_cross_anchors : crossAnchorFaults act_2013_89_lookupCross act_2013_89 = [] := by decide

private noncomputable def act_2013_94_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_94_cross_anchors : crossAnchorFaults act_2013_94_lookupCross act_2013_94 = [("poznamky.poznamka-8", "2004/199", "paragraf-66")] := by decide

private noncomputable def act_2013_97_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1995/180" => act_1995_180.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/319" => act_2002_319.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/503" => act_2003_503.anchorTree.checkMember anchor path
  | "2003/504" => act_2003_504.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2009/274" => act_2009_274.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2010/238" => act_2010_238.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | "2020/67" => act_2020_67.anchorTree.checkMember anchor path
  | "2021/371" => act_2021_371.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_97_cross_anchors : crossAnchorFaults act_2013_97_lookupCross act_2013_97 = [("poznamky.poznamka-9", "1991/513", "paragraf-69b.odsek-7"), ("poznamky.poznamka-16", "1995/162", "paragraf-30.odsek-5.pismeno-a"), ("poznamky.poznamka-19", "1991/330", "paragraf-16"), ("poznamky.poznamka-33", "2001/540", "paragraf-27.odsek-5.pismeno-c")] := by decide

private noncomputable def act_2013_103_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_103_cross_anchors : crossAnchorFaults act_2013_103_lookupCross act_2013_103 = [("frontmatter", "2003/461", "paragraf-11.odsek-4")] := by decide

end SkLaw
