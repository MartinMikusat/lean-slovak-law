import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard139
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard147
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard151
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 128 (20 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2023_77_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_77_cross_anchors : crossAnchorFaults act_2023_77_lookupCross act_2023_77 = [] := by decide

private noncomputable def act_2023_78_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/40" => act_2015_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_78_cross_anchors : crossAnchorFaults act_2023_78_lookupCross act_2023_78 = [] := by decide

private noncomputable def act_2023_91_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_91_cross_anchors : crossAnchorFaults act_2023_91_lookupCross act_2023_91 = [("paragraf-2.odsek-8", "2007/355", "paragraf-17d.odsek-2.pismeno-e"), ("paragraf-4.odsek-3", "2007/355", "paragraf-13.odsek-4.pismeno-n"), ("paragraf-5.odsek-2.pismeno-e", "2007/355", "paragraf-5.odsek-4.pismeno-ao.bod-3"), ("paragraf-7.odsek-5", "2007/355", "paragraf-17d.odsek-2.pismeno-b"), ("paragraf-7.odsek-7", "2007/355", "paragraf-17d.odsek-2.pismeno-f"), ("paragraf-8.odsek-5", "2007/355", "paragraf-5.odsek-4.pismeno-ao.bod-1"), ("paragraf-9.odsek-1.pismeno-c", "2007/355", "paragraf-13.odsek-4.pismeno-o"), ("paragraf-9.odsek-1.pismeno-d", "2007/355", "paragraf-5.odsek-4.pismeno-ao.bod-2")] := by decide

private noncomputable def act_2023_92_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_92_cross_anchors : crossAnchorFaults act_2023_92_lookupCross act_2023_92 = [] := by decide

private noncomputable def act_2023_100_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_100_cross_anchors : crossAnchorFaults act_2023_100_lookupCross act_2023_100 = [] := by decide

private noncomputable def act_2023_113_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2012/56" => act_2012_56.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_113_cross_anchors : crossAnchorFaults act_2023_113_lookupCross act_2023_113 = [("paragraf-5.odsek-1", "2011/404", "paragraf-17.odsek-8.pismeno-c")] := by decide

private noncomputable def act_2023_120_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2003/504" => act_2003_504.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2012/20" => act_2012_20.anchorTree.checkMember anchor path
  | "2013/152" => act_2013_152.anchorTree.checkMember anchor path
  | "2017/280" => act_2017_280.anchorTree.checkMember anchor path
  | "2022/435" => act_2022_435.anchorTree.checkMember anchor path
  | "2022/436" => act_2022_436.anchorTree.checkMember anchor path
  | "2023/3" => act_2023_3.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_120_cross_anchors : crossAnchorFaults act_2023_120_lookupCross act_2023_120 = [("poznamky.poznamka-25", "2012/20", "paragraf-7.odsek-2")] := by decide

private noncomputable def act_2023_125_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2021/170" => act_2021_170.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_125_cross_anchors : crossAnchorFaults act_2023_125_lookupCross act_2023_125 = [] := by decide

private noncomputable def act_2023_126_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2021/170" => act_2021_170.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_126_cross_anchors : crossAnchorFaults act_2023_126_lookupCross act_2023_126 = [] := by decide

private noncomputable def act_2023_127_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2021/170" => act_2021_170.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_127_cross_anchors : crossAnchorFaults act_2023_127_lookupCross act_2023_127 = [] := by decide

private noncomputable def act_2023_134_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_134_cross_anchors : crossAnchorFaults act_2023_134_lookupCross act_2023_134 = [] := by decide

private noncomputable def act_2023_141_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_141_cross_anchors : crossAnchorFaults act_2023_141_lookupCross act_2023_141 = [] := by decide

private noncomputable def act_2023_143_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_143_cross_anchors : crossAnchorFaults act_2023_143_lookupCross act_2023_143 = [] := by decide

private noncomputable def act_2023_146_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/539" => act_2008_539.anchorTree.checkMember anchor path
  | "2009/201" => act_2009_201.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2012/56" => act_2012_56.anchorTree.checkMember anchor path
  | "2013/180" => act_2013_180.anchorTree.checkMember anchor path
  | "2013/39" => act_2013_39.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | "2018/134" => act_2018_134.anchorTree.checkMember anchor path
  | "2018/138" => act_2018_138.anchorTree.checkMember anchor path
  | "2018/87" => act_2018_87.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_146_cross_anchors : crossAnchorFaults act_2023_146_lookupCross act_2023_146 = [("poznamky.poznamka-115", "2012/56", "paragraf-9")] := by decide

private noncomputable def act_2023_154_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2012/432" => act_2012_432.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_154_cross_anchors : crossAnchorFaults act_2023_154_lookupCross act_2023_154 = [] := by decide

private noncomputable def act_2023_165_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2001/491" => act_2001_491.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2007/54" => act_2007_54.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2016/221" => act_2016_221.anchorTree.checkMember anchor path
  | "2016/91" => act_2016_91.anchorTree.checkMember anchor path
  | "2017/280" => act_2017_280.anchorTree.checkMember anchor path
  | "2022/436" => act_2022_436.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_165_cross_anchors : crossAnchorFaults act_2023_165_lookupCross act_2023_165 = [] := by decide

private noncomputable def act_2023_173_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2019/138" => act_2019_138.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_173_cross_anchors : crossAnchorFaults act_2023_173_lookupCross act_2023_173 = [] := by decide

private noncomputable def act_2023_183_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2015/423" => act_2015_423.anchorTree.checkMember anchor path
  | "2023/53" => act_2023_53.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_183_cross_anchors : crossAnchorFaults act_2023_183_lookupCross act_2023_183 = [] := by decide

private noncomputable def act_2023_188_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_188_cross_anchors : crossAnchorFaults act_2023_188_lookupCross act_2023_188 = [] := by decide

private noncomputable def act_2023_190_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/414" => act_2012_414.anchorTree.checkMember anchor path
  | "2013/39" => act_2013_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_190_cross_anchors : crossAnchorFaults act_2023_190_lookupCross act_2023_190 = [] := by decide

end SkLaw
