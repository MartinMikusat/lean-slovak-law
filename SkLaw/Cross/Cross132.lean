import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard067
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
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard116
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard139
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard154
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard158

/-! Generated cross-anchor shard 132 (20 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2023_522_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2020/78" => act_2020_78.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_522_cross_anchors : crossAnchorFaults act_2023_522_lookupCross act_2023_522 = [] := by decide

private noncomputable def act_2023_527_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2018/305" => act_2018_305.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_527_cross_anchors : crossAnchorFaults act_2023_527_lookupCross act_2023_527 = [] := by decide

private noncomputable def act_2023_531_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2021/540" => act_2021_540.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_531_cross_anchors : crossAnchorFaults act_2023_531_lookupCross act_2023_531 = [] := by decide

private noncomputable def act_2023_534_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/2" => act_1991_2.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_534_cross_anchors : crossAnchorFaults act_2023_534_lookupCross act_2023_534 = [] := by decide

private noncomputable def act_2024_15_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2020/78" => act_2020_78.anchorTree.checkMember anchor path
  | "2022/123" => act_2022_123.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_15_cross_anchors : crossAnchorFaults act_2024_15_lookupCross act_2024_15 = [] := by decide

private noncomputable def act_2024_45_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/636" => act_2004_636.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2018/87" => act_2018_87.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_45_cross_anchors : crossAnchorFaults act_2024_45_lookupCross act_2024_45 = [] := by decide

private noncomputable def act_2024_48_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_48_cross_anchors : crossAnchorFaults act_2024_48_lookupCross act_2024_48 = [] := by decide

private noncomputable def act_2024_49_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_49_cross_anchors : crossAnchorFaults act_2024_49_lookupCross act_2024_49 = [] := by decide

private noncomputable def act_2024_54_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_54_cross_anchors : crossAnchorFaults act_2024_54_lookupCross act_2024_54 = [] := by decide

private noncomputable def act_2024_55_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_55_cross_anchors : crossAnchorFaults act_2024_55_lookupCross act_2024_55 = [] := by decide

private noncomputable def act_2024_57_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2018/87" => act_2018_87.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_57_cross_anchors : crossAnchorFaults act_2024_57_lookupCross act_2024_57 = [] := by decide

private noncomputable def act_2024_69_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/94" => act_2004_94.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_69_cross_anchors : crossAnchorFaults act_2024_69_lookupCross act_2024_69 = [] := by decide

private noncomputable def act_2024_73_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_73_cross_anchors : crossAnchorFaults act_2024_73_lookupCross act_2024_73 = [] := by decide

private noncomputable def act_2024_91_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2003/504" => act_2003_504.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2007/49" => act_2007_49.anchorTree.checkMember anchor path
  | "2009/313" => act_2009_313.anchorTree.checkMember anchor path
  | "2009/350" => act_2009_350.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | "2016/91" => act_2016_91.anchorTree.checkMember anchor path
  | "2017/280" => act_2017_280.anchorTree.checkMember anchor path
  | "2023/120" => act_2023_120.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_91_cross_anchors : crossAnchorFaults act_2024_91_lookupCross act_2024_91 = [] := by decide

private noncomputable def act_2024_99_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2019/215" => act_2019_215.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_99_cross_anchors : crossAnchorFaults act_2024_99_lookupCross act_2024_99 = [] := by decide

private noncomputable def act_2024_106_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/128" => act_2002_128.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2009/186" => act_2009_186.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2011/203" => act_2011_203.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2015/39" => act_2015_39.anchorTree.checkMember anchor path
  | "2016/289" => act_2016_289.anchorTree.checkMember anchor path
  | "2016/90" => act_2016_90.anchorTree.checkMember anchor path
  | "2019/395" => act_2019_395.anchorTree.checkMember anchor path
  | "2025/312" => act_2025_312.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_106_cross_anchors : crossAnchorFaults act_2024_106_lookupCross act_2024_106 = [("poznamky.poznamka-29", "2008/297", "paragraf-5.odsek-1.pismeno-q")] := by decide

private noncomputable def act_2024_108_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/241" => act_1993_241.anchorTree.checkMember anchor path
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "1996/18" => act_1996_18.anchorTree.checkMember anchor path
  | "1998/178" => act_1998_178.anchorTree.checkMember anchor path
  | "2001/147" => act_2001_147.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/128" => act_2002_128.anchorTree.checkMember anchor path
  | "2004/22" => act_2004_22.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2011/161" => act_2011_161.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2013/71" => act_2013_71.anchorTree.checkMember anchor path
  | "2015/391" => act_2015_391.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2018/170" => act_2018_170.anchorTree.checkMember anchor path
  | "2019/30" => act_2019_30.anchorTree.checkMember anchor path
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | "2023/251" => act_2023_251.anchorTree.checkMember anchor path
  | "2025/311" => act_2025_311.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_108_cross_anchors : crossAnchorFaults act_2024_108_lookupCross act_2024_108 = [] := by decide

private noncomputable def act_2024_110_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2010/151" => act_2010_151.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2019/54" => act_2019_54.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_110_cross_anchors : crossAnchorFaults act_2024_110_lookupCross act_2024_110 = [] := by decide

private noncomputable def act_2024_112_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2017/127" => act_2017_127.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2019/54" => act_2019_54.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | "2024/99" => act_2024_99.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_112_cross_anchors : crossAnchorFaults act_2024_112_lookupCross act_2024_112 = [] := by decide

private noncomputable def act_2024_116_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/508" => act_2009_508.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2024/292" => act_2024_292.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_116_cross_anchors : crossAnchorFaults act_2024_116_lookupCross act_2024_116 = [] := by decide

end SkLaw
