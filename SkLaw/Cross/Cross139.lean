import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard046
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard075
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
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard122
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard147
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard154
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard157
import SkLaw.Acts.Shard158
import SkLaw.Acts.Shard159
import SkLaw.Acts.Shard160

/-! Generated cross-anchor shard 139 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2025_421_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | _ => false
theorem act_2025_421_cross_anchors : crossAnchorFaults act_2025_421_lookupCross act_2025_421 = [] := by decide

private noncomputable def act_2026_15_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2021/170" => act_2021_170.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_15_cross_anchors : crossAnchorFaults act_2026_15_lookupCross act_2026_15 = [] := by decide

private noncomputable def act_2026_17_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2011/493" => act_2011_493.anchorTree.checkMember anchor path
  | "2023/522" => act_2023_522.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_17_cross_anchors : crossAnchorFaults act_2026_17_lookupCross act_2026_17 = [] := by decide

private noncomputable def act_2026_18_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_18_cross_anchors : crossAnchorFaults act_2026_18_lookupCross act_2026_18 = [] := by decide

private noncomputable def act_2026_29_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1963/97" => act_1963_97.anchorTree.checkMember anchor path
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/562" => act_2004_562.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2004/757" => act_2004_757.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2007/91" => act_2007_91.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2012/396" => act_2012_396.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2014/371" => act_2014_371.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | "2016/91" => act_2016_91.anchorTree.checkMember anchor path
  | "2018/112" => act_2018_112.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | "2023/309" => act_2023_309.anchorTree.checkMember anchor path
  | "2024/157" => act_2024_157.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_29_cross_anchors : crossAnchorFaults act_2026_29_lookupCross act_2026_29 = [] := by decide

private noncomputable def act_2026_31_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2012/414" => act_2012_414.anchorTree.checkMember anchor path
  | "2023/146" => act_2023_146.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_31_cross_anchors : crossAnchorFaults act_2026_31_lookupCross act_2026_31 = [] := by decide

private noncomputable def act_2026_32_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_32_cross_anchors : crossAnchorFaults act_2026_32_lookupCross act_2026_32 = [] := by decide

private noncomputable def act_2026_33_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_33_cross_anchors : crossAnchorFaults act_2026_33_lookupCross act_2026_33 = [] := by decide

private noncomputable def act_2026_38_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2002/121" => act_2002_121.anchorTree.checkMember anchor path
  | "2002/467" => act_2002_467.anchorTree.checkMember anchor path
  | "2004/699" => act_2004_699.anchorTree.checkMember anchor path
  | "2004/94" => act_2004_94.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | "2008/436" => act_2008_436.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2014/58" => act_2014_58.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | "2021/214" => act_2021_214.anchorTree.checkMember anchor path
  | "2023/251" => act_2023_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_38_cross_anchors : crossAnchorFaults act_2026_38_lookupCross act_2026_38 = [] := by decide

private noncomputable def act_2026_54_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2025/321" => act_2025_321.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_54_cross_anchors : crossAnchorFaults act_2026_54_lookupCross act_2026_54 = [] := by decide

private noncomputable def act_2026_61_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2017/280" => act_2017_280.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_61_cross_anchors : crossAnchorFaults act_2026_61_lookupCross act_2026_61 = [] := by decide

private noncomputable def act_2026_64_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_64_cross_anchors : crossAnchorFaults act_2026_64_lookupCross act_2026_64 = [] := by decide

private noncomputable def act_2026_69_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1983/95" => act_1983_95.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/327" => act_2005_327.anchorTree.checkMember anchor path
  | "2008/259" => act_2008_259.anchorTree.checkMember anchor path
  | "2008/585" => act_2008_585.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2013/417" => act_2013_417.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | "2022/131" => act_2022_131.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_69_cross_anchors : crossAnchorFaults act_2026_69_lookupCross act_2026_69 = [] := by decide

private noncomputable def act_2026_72_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_72_cross_anchors : crossAnchorFaults act_2026_72_lookupCross act_2026_72 = [] := by decide

private noncomputable def act_2026_76_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2001/154" => act_2001_154.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/365" => act_2004_365.anchorTree.checkMember anchor path
  | "2006/125" => act_2006_125.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_76_cross_anchors : crossAnchorFaults act_2026_76_lookupCross act_2026_76 = [] := by decide

private noncomputable def act_2026_78_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1993/63" => act_1993_63.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | "2007/647" => act_2007_647.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2013/180" => act_2013_180.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2019/395" => act_2019_395.anchorTree.checkMember anchor path
  | "2025/300" => act_2025_300.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_78_cross_anchors : crossAnchorFaults act_2026_78_lookupCross act_2026_78 = [] := by decide

private noncomputable def act_2026_89_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | "2022/351" => act_2022_351.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_89_cross_anchors : crossAnchorFaults act_2026_89_lookupCross act_2026_89 = [] := by decide

private noncomputable def act_2026_111_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2018/69" => act_2018_69.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_111_cross_anchors : crossAnchorFaults act_2026_111_lookupCross act_2026_111 = [] := by decide

private noncomputable def act_2026_112_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/78" => act_2012_78.anchorTree.checkMember anchor path
  | "2025/83" => act_2025_83.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_112_cross_anchors : crossAnchorFaults act_2026_112_lookupCross act_2026_112 = [] := by decide

private noncomputable def act_2026_113_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_113_cross_anchors : crossAnchorFaults act_2026_113_lookupCross act_2026_113 = [] := by decide

private noncomputable def act_2026_117_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_117_cross_anchors : crossAnchorFaults act_2026_117_lookupCross act_2026_117 = [] := by decide

private noncomputable def act_2026_118_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_118_cross_anchors : crossAnchorFaults act_2026_118_lookupCross act_2026_118 = [] := by decide

private noncomputable def act_2026_134_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_134_cross_anchors : crossAnchorFaults act_2026_134_lookupCross act_2026_134 = [] := by decide

private noncomputable def act_2026_155_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_155_cross_anchors : crossAnchorFaults act_2026_155_lookupCross act_2026_155 = [] := by decide

private noncomputable def act_2026_163_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2017/280" => act_2017_280.anchorTree.checkMember anchor path
  | _ => false
theorem act_2026_163_cross_anchors : crossAnchorFaults act_2026_163_lookupCross act_2026_163 = [] := by decide

end SkLaw
