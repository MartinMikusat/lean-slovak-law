import SkLaw.Basic
import SkLaw.Acts.Shard016
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard042
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard064
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard151
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157
import SkLaw.Acts.Shard158

/-! Generated cross-anchor shard 033 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1997_349_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_349_cross_anchors : crossAnchorFaults act_1997_349_lookupCross act_1997_349 = [("paragraf-2", "1993/278", "paragraf-8.odsek-4.pismeno-f"), ("paragraf-9", "1993/278", "paragraf-14.odsek-3")] := by decide

private noncomputable def act_1997_360_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_360_cross_anchors : crossAnchorFaults act_1997_360_lookupCross act_1997_360 = [] := by decide

private noncomputable def act_1997_375_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/325" => act_1993_325.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_375_cross_anchors : crossAnchorFaults act_1997_375_lookupCross act_1997_375 = [] := by decide

private noncomputable def act_1998_4_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_4_cross_anchors : crossAnchorFaults act_1998_4_lookupCross act_1998_4 = [] := by decide

private noncomputable def act_1998_16_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_16_cross_anchors : crossAnchorFaults act_1998_16_lookupCross act_1998_16 = [("frontmatter", "1993/278", "paragraf-19.odsek-1")] := by decide

private noncomputable def act_1998_24_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_24_cross_anchors : crossAnchorFaults act_1998_24_lookupCross act_1998_24 = [("paragraf-9", "1993/278", "paragraf-14.odsek-3")] := by decide

private noncomputable def act_1998_51_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_51_cross_anchors : crossAnchorFaults act_1998_51_lookupCross act_1998_51 = [("paragraf-9", "1993/278", "paragraf-14.odsek-3")] := by decide

private noncomputable def act_1998_71_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1996/221" => act_1996_221.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_71_cross_anchors : crossAnchorFaults act_1998_71_lookupCross act_1998_71 = [("frontmatter", "1996/221", "paragraf-3.odsek-1"), ("frontmatter", "1996/221", "paragraf-4.odsek-2")] := by decide

private noncomputable def act_1998_73_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/312" => act_2001_312.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2002/96" => act_2002_96.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/583" => act_2008_583.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | "2025/150" => act_2025_150.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_73_cross_anchors : crossAnchorFaults act_1998_73_lookupCross act_1998_73 = [("poznamky.poznamka-10", "2002/328", "paragraf-7.odsek-3"), ("poznamky.poznamka-10f", "2017/55", "paragraf-7.odsek-12"), ("poznamky.poznamka-13ab", "2002/96", "paragraf-3.odsek-1.pismeno-a"), ("poznamky.poznamka-13ab", "2002/96", "paragraf-12"), ("poznamky.poznamka-25", "2001/312", "paragraf-99")] := by decide

private noncomputable def act_1998_84_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_84_cross_anchors : crossAnchorFaults act_1998_84_lookupCross act_1998_84 = [] := by decide

private noncomputable def act_1998_126_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1996/221" => act_1996_221.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_126_cross_anchors : crossAnchorFaults act_1998_126_lookupCross act_1998_126 = [("poznamky.poznamka-2", "1991/455", "paragraf-53.nadpis"), ("poznamky.poznamka-2a", "1991/455", "paragraf-27.odsek-3"), ("poznamky.poznamka-5c", "1991/455", "paragraf-22.odsek-3"), ("poznamky.poznamka-11a", "1991/455", "paragraf-22.odsek-4")] := by decide

private noncomputable def act_1998_129_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_129_cross_anchors : crossAnchorFaults act_1998_129_lookupCross act_1998_129 = [] := by decide

private noncomputable def act_1998_139_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/124" => act_1992_124.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "2001/147" => act_2001_147.anchorTree.checkMember anchor path
  | "2001/4" => act_2001_4.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2007/50" => act_2007_50.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_139_cross_anchors : crossAnchorFaults act_1998_139_lookupCross act_1998_139 = [] := by decide

private noncomputable def act_1998_142_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_142_cross_anchors : crossAnchorFaults act_1998_142_lookupCross act_1998_142 = [("frontmatter", "1993/278", "paragraf-19.odsek-2")] := by decide

private noncomputable def act_1998_143_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1992/124" => act_1992_124.anchorTree.checkMember anchor path
  | "1992/138" => act_1992_138.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | "2003/190" => act_2003_190.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | "2014/58" => act_2014_58.anchorTree.checkMember anchor path
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | "2022/492" => act_2022_492.anchorTree.checkMember anchor path
  | "2022/500" => act_2022_500.anchorTree.checkMember anchor path
  | "2023/146" => act_2023_146.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_143_cross_anchors : crossAnchorFaults act_1998_143_lookupCross act_1998_143 = [("poznamky.poznamka-8i", "1990/372", "paragraf-49.odsek-1.pismeno-g")] := by decide

private noncomputable def act_1998_144_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1950/191" => act_1950_191.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1980/42" => act_1980_42.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1992/600" => act_1992_600.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1996/18" => act_1996_18.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_144_cross_anchors : crossAnchorFaults act_1998_144_lookupCross act_1998_144 = [("poznamky.poznamka-2", "1992/600", "paragraf-3"), ("poznamky.poznamka-25", "1991/455", "paragraf-41"), ("poznamky.poznamka-27", "1995/233", "predpis.clanok-1.cast-tretia.hlava-druha.skupinaParagrafov-exekucny_titul"), ("poznamky.poznamka-28", "1991/513", "paragraf-299")] := by decide

private noncomputable def act_1998_161_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_161_cross_anchors : crossAnchorFaults act_1998_161_lookupCross act_1998_161 = [] := by decide

private noncomputable def act_1998_178_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "1996/18" => act_1996_18.anchorTree.checkMember anchor path
  | "1996/219" => act_1996_219.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/377" => act_2004_377.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2014/58" => act_2014_58.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_178_cross_anchors : crossAnchorFaults act_1998_178_lookupCross act_1998_178 = [("poznamky.poznamka-3a", "2007/355", "paragraf-15.odsek-3.pismeno-c"), ("poznamky.poznamka-9a", "2007/355", "paragraf-15.odsek-3.pismeno-c")] := by decide

private noncomputable def act_1998_194_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/290" => act_2003_290.anchorTree.checkMember anchor path
  | "2003/291" => act_2003_291.anchorTree.checkMember anchor path
  | "2003/296" => act_2003_296.anchorTree.checkMember anchor path
  | "2004/342" => act_2004_342.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_194_cross_anchors : crossAnchorFaults act_1998_194_lookupCross act_1998_194 = [("poznamky.poznamka-3", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-4a", "2002/488", "paragraf-2.pismeno-d"), ("poznamky.poznamka-4b", "2002/488", "paragraf-2.pismeno-b"), ("poznamky.poznamka-7", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-9", "1991/455", "paragraf-26"), ("poznamky.poznamka-9a", "2002/488", "paragraf-16.odsek-4"), ("poznamky.poznamka-10", "2002/488", "paragraf-3.odsek-1.pismeno-a.bod-4"), ("poznamky.poznamka-10a", "2002/488", "paragraf-20.odsek-2.pismeno-c"), ("poznamky.poznamka-10b", "2002/488", "paragraf-20.odsek-2"), ("poznamky.poznamka-10c", "2002/488", "paragraf-20.odsek-2.pismeno-b"), ("poznamky.poznamka-11", "2002/488", "paragraf-3.odsek-1.pismeno-a.bod-5"), ("poznamky.poznamka-11b", "2002/488", "paragraf-33"), ("poznamky.poznamka-13", "2002/488", "paragraf-21.odsek-1")] := by decide

private noncomputable def act_1998_205_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_205_cross_anchors : crossAnchorFaults act_1998_205_lookupCross act_1998_205 = [("paragraf-9", "1993/278", "paragraf-14.odsek-3")] := by decide

private noncomputable def act_1998_238_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/154" => act_1994_154.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_238_cross_anchors : crossAnchorFaults act_1998_238_lookupCross act_1998_238 = [] := by decide

private noncomputable def act_1998_253_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/40" => act_1993_40.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1994/154" => act_1994_154.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2003/31" => act_2003_31.anchorTree.checkMember anchor path
  | "2003/600" => act_2003_600.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2007/647" => act_2007_647.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | "2019/395" => act_2019_395.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2024/106" => act_2024_106.anchorTree.checkMember anchor path
  | "2025/312" => act_2025_312.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_253_cross_anchors : crossAnchorFaults act_1998_253_lookupCross act_1998_253 = [] := by decide

private noncomputable def act_1998_254_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2006/25" => act_2006_25.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_254_cross_anchors : crossAnchorFaults act_1998_254_lookupCross act_1998_254 = [("poznamky.poznamka-2", "2006/25", "paragraf-5")] := by decide

private noncomputable def act_1998_314_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_314_cross_anchors : crossAnchorFaults act_1998_314_lookupCross act_1998_314 = [("poznamky.poznamka-1", "1994/42", "paragraf-3.odsek-19"), ("poznamky.poznamka-5", "1993/278", "paragraf-14"), ("poznamky.poznamka-5a", "1993/278", "paragraf-14")] := by decide

private noncomputable def act_1998_403_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1996/221" => act_1996_221.anchorTree.checkMember anchor path
  | _ => false
theorem act_1998_403_cross_anchors : crossAnchorFaults act_1998_403_lookupCross act_1998_403 = [("frontmatter", "1996/221", "paragraf-4.odsek-2")] := by decide

end SkLaw
