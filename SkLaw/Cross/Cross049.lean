import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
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
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard151
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157

/-! Generated cross-anchor shard 049 (17 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2004_98_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2019/161" => act_2019_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_98_cross_anchors : crossAnchorFaults act_2004_98_lookupCross act_2004_98 = [("poznamky.poznamka-2e", "2009/309", "prilohy.priloha-priloha_c_1_k_zakonu_c_309_2009_z_z_v_zneni_zakona_c_492_2010_z_z.oznacenie")] := by decide

private noncomputable def act_2004_105_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2002/467" => act_2002_467.anchorTree.checkMember anchor path
  | "2002/529" => act_2002_529.anchorTree.checkMember anchor path
  | "2002/653" => act_2002_653.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2011/530" => act_2011_530.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_105_cross_anchors : crossAnchorFaults act_2004_105_lookupCross act_2004_105 = [("poznamky.poznamka-9", "1995/152", "paragraf-19.odsek-8.pismeno-a"), ("poznamky.poznamka-11", "2004/199", "paragraf-68"), ("poznamky.poznamka-16", "2002/529", "paragraf-4.odsek-2"), ("poznamky.poznamka-19a", "2011/530", "paragraf-19.odsek-6.pismeno-b")] := by decide

private noncomputable def act_2004_106_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/335" => act_2011_335.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2012/212" => act_2012_212.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2016/89" => act_2016_89.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_106_cross_anchors : crossAnchorFaults act_2004_106_lookupCross act_2004_106 = [("poznamky.poznamka-3", "2004/199", "paragraf-68"), ("poznamky.poznamka-3", "2005/300", "paragraf-83b")] := by decide

private noncomputable def act_2004_108_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_108_cross_anchors : crossAnchorFaults act_2004_108_lookupCross act_2004_108 = [] := by decide

private noncomputable def act_2004_110_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/241" => act_2001_241.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_110_cross_anchors : crossAnchorFaults act_2004_110_lookupCross act_2004_110 = [("poznamky.poznamka-7", "2001/241", "paragraf-2")] := by decide

private noncomputable def act_2004_122_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_122_cross_anchors : crossAnchorFaults act_2004_122_lookupCross act_2004_122 = [] := by decide

private noncomputable def act_2004_136_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_136_cross_anchors : crossAnchorFaults act_2004_136_lookupCross act_2004_136 = [("poznamky.poznamka-4", "1991/513", "paragraf-69.odsek-4"), ("poznamky.poznamka-9", "1993/278", "paragraf-13.odsek-14")] := by decide

private noncomputable def act_2004_142_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_142_cross_anchors : crossAnchorFaults act_2004_142_lookupCross act_2004_142 = [] := by decide

private noncomputable def act_2004_153_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_153_cross_anchors : crossAnchorFaults act_2004_153_lookupCross act_2004_153 = [("frontmatter", "2001/223", "paragraf-50.odsek-1"), ("poznamky.poznamka-1", "2001/223", "paragraf-49.odsek-12"), ("poznamky.poznamka-2", "2001/223", "paragraf-2.odsek-6"), ("poznamky.poznamka-3", "2001/223", "paragraf-49.odsek-13"), ("poznamky.poznamka-4", "2001/223", "paragraf-49.odsek-4")] := by decide

private noncomputable def act_2004_176_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/555" => act_2005_555.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2014/321" => act_2014_321.anchorTree.checkMember anchor path
  | "2016/315" => act_2016_315.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_176_cross_anchors : crossAnchorFaults act_2004_176_lookupCross act_2004_176 = [("poznamky.poznamka-22g", "2014/321", "paragraf-9.odsek-2")] := by decide

private noncomputable def act_2004_199_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2005/15" => act_2005_15.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2009/207" => act_2009_207.anchorTree.checkMember anchor path
  | "2009/466" => act_2009_466.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_199_cross_anchors : crossAnchorFaults act_2004_199_lookupCross act_2004_199 = [("poznamky.poznamka-61d", "2009/466", "paragraf-3.odsek-a.odsek-9")] := by decide

private noncomputable def act_2004_205_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2003/525" => act_2003_525.anchorTree.checkMember anchor path
  | "2013/39" => act_2013_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_205_cross_anchors : crossAnchorFaults act_2004_205_lookupCross act_2004_205 = [] := by decide

private noncomputable def act_2004_208_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/190" => act_2003_190.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_208_cross_anchors : crossAnchorFaults act_2004_208_lookupCross act_2004_208 = [] := by decide

private noncomputable def act_2004_215_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/120" => act_1993_120.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2001/4" => act_2001_4.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2004/216" => act_2004_216.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2018/69" => act_2018_69.anchorTree.checkMember anchor path
  | "2022/500" => act_2022_500.anchorTree.checkMember anchor path
  | "2024/367" => act_2024_367.anchorTree.checkMember anchor path
  | "2025/86" => act_2025_86.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_215_cross_anchors : crossAnchorFaults act_2004_215_lookupCross act_2004_215 = [("poznamky.poznamka-28b", "2000/385", "paragraf-5.odsek-7")] := by decide

private noncomputable def act_2004_216_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/319" => act_2002_319.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_216_cross_anchors : crossAnchorFaults act_2004_216_lookupCross act_2004_216 = [] := by decide

private noncomputable def act_2004_217_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2002/151" => act_2002_151.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_217_cross_anchors : crossAnchorFaults act_2004_217_lookupCross act_2004_217 = [] := by decide

private noncomputable def act_2004_220_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/245" => act_2003_245.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2021/371" => act_2021_371.anchorTree.checkMember anchor path
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_220_cross_anchors : crossAnchorFaults act_2004_220_lookupCross act_2004_220 = [("poznamky.poznamka-7", "2003/245", "paragraf-2.odsek-4"), ("poznamky.poznamka-7a", "2003/245", "paragraf-28")] := by decide

end SkLaw
