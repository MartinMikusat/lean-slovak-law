import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard158

/-! Generated cross-anchor shard 116 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2019_95_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | "2018/69" => act_2018_69.anchorTree.checkMember anchor path
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | "2024/367" => act_2024_367.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_95_cross_anchors : crossAnchorFaults act_2019_95_lookupCross act_2019_95 = [("poznamky.poznamka-23", "2018/69", "paragraf-20.odsek-3.pismeno-k")] := by decide

private noncomputable def act_2019_100_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2016/89" => act_2016_89.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_100_cross_anchors : crossAnchorFaults act_2019_100_lookupCross act_2019_100 = [] := by decide

private noncomputable def act_2019_106_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_106_cross_anchors : crossAnchorFaults act_2019_106_lookupCross act_2019_106 = [] := by decide

private noncomputable def act_2019_107_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/555" => act_2005_555.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_107_cross_anchors : crossAnchorFaults act_2019_107_lookupCross act_2019_107 = [("paragraf-1.odsek-1.pismeno-a", "2005/555", "paragraf-9.odsek-1.pismeno-e.bod-1"), ("paragraf-1.odsek-1.pismeno-c", "2005/555", "paragraf-9.odsek-1.pismeno-e.bod-2")] := by decide

private noncomputable def act_2019_108_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/530" => act_2011_530.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_108_cross_anchors : crossAnchorFaults act_2019_108_lookupCross act_2019_108 = [] := by decide

private noncomputable def act_2019_114_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_114_cross_anchors : crossAnchorFaults act_2019_114_lookupCross act_2019_114 = [] := by decide

private noncomputable def act_2019_115_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2018/112" => act_2018_112.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_115_cross_anchors : crossAnchorFaults act_2019_115_lookupCross act_2019_115 = [] := by decide

private noncomputable def act_2019_134_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2019/30" => act_2019_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_134_cross_anchors : crossAnchorFaults act_2019_134_lookupCross act_2019_134 = [] := by decide

private noncomputable def act_2019_138_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/341" => act_2004_341.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2010/296" => act_2010_296.anchorTree.checkMember anchor path
  | "2014/103" => act_2014_103.anchorTree.checkMember anchor path
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | "2015/61" => act_2015_61.anchorTree.checkMember anchor path
  | "2024/292" => act_2024_292.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_138_cross_anchors : crossAnchorFaults act_2019_138_lookupCross act_2019_138 = [("poznamky.poznamka-27", "2008/245", "paragraf-134")] := by decide

private noncomputable def act_2019_142_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2019/30" => act_2019_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_142_cross_anchors : crossAnchorFaults act_2019_142_lookupCross act_2019_142 = [] := by decide

private noncomputable def act_2019_150_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/133" => act_2002_133.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2009/274" => act_2009_274.anchorTree.checkMember anchor path
  | "2010/3" => act_2010_3.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2018/216" => act_2018_216.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_150_cross_anchors : crossAnchorFaults act_2019_150_lookupCross act_2019_150 = [] := by decide

private noncomputable def act_2019_151_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/583" => act_2004_583.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_151_cross_anchors : crossAnchorFaults act_2019_151_lookupCross act_2019_151 = [] := by decide

private noncomputable def act_2019_161_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2016/126" => act_2016_126.anchorTree.checkMember anchor path
  | "2016/145" => act_2016_145.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_161_cross_anchors : crossAnchorFaults act_2019_161_lookupCross act_2019_161 = [] := by decide

private noncomputable def act_2019_168_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_168_cross_anchors : crossAnchorFaults act_2019_168_lookupCross act_2019_168 = [] := by decide

private noncomputable def act_2019_174_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_174_cross_anchors : crossAnchorFaults act_2019_174_lookupCross act_2019_174 = [] := by decide

private noncomputable def act_2019_181_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2005/555" => act_2005_555.anchorTree.checkMember anchor path
  | "2010/443" => act_2010_443.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_181_cross_anchors : crossAnchorFaults act_2019_181_lookupCross act_2019_181 = [("frontmatter", "2010/443", "paragraf-23.odsek-2"), ("paragraf-3.odsek-1", "2010/443", "paragraf-5.pismeno-c"), ("paragraf-6.odsek-1", "2010/443", "paragraf-6"), ("poznamky.poznamka-2", "1993/182", "paragraf-2.odsek-5")] := by decide

private noncomputable def act_2019_183_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_183_cross_anchors : crossAnchorFaults act_2019_183_lookupCross act_2019_183 = [("paragraf-1.odsek-1", "2003/601", "paragraf-5.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2019_184_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_184_cross_anchors : crossAnchorFaults act_2019_184_lookupCross act_2019_184 = [] := by decide

private noncomputable def act_2019_189_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2006/391" => act_2006_391.anchorTree.checkMember anchor path
  | "2006/554" => act_2006_554.anchorTree.checkMember anchor path
  | "2018/133" => act_2018_133.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_189_cross_anchors : crossAnchorFaults act_2019_189_lookupCross act_2019_189 = [] := by decide

private noncomputable def act_2019_200_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2013/292" => act_2013_292.anchorTree.checkMember anchor path
  | "2016/91" => act_2016_91.anchorTree.checkMember anchor path
  | "2017/280" => act_2017_280.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | "2025/322" => act_2025_322.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_200_cross_anchors : crossAnchorFaults act_2019_200_lookupCross act_2019_200 = [] := by decide

private noncomputable def act_2019_201_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2019/138" => act_2019_138.anchorTree.checkMember anchor path
  | "2025/321" => act_2025_321.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_201_cross_anchors : crossAnchorFaults act_2019_201_lookupCross act_2019_201 = [] := by decide

private noncomputable def act_2019_202_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_202_cross_anchors : crossAnchorFaults act_2019_202_lookupCross act_2019_202 = [] := by decide

private noncomputable def act_2019_207_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_207_cross_anchors : crossAnchorFaults act_2019_207_lookupCross act_2019_207 = [] := by decide

private noncomputable def act_2019_213_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/136" => act_2004_136.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/583" => act_2004_583.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2015/358" => act_2015_358.anchorTree.checkMember anchor path
  | "2016/315" => act_2016_315.anchorTree.checkMember anchor path
  | "2016/91" => act_2016_91.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_213_cross_anchors : crossAnchorFaults act_2019_213_lookupCross act_2019_213 = [("poznamky.poznamka-62", "1998/143", "paragraf-27.odsek-3")] := by decide

private noncomputable def act_2019_215_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/179" => act_2011_179.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2014/292" => act_2014_292.anchorTree.checkMember anchor path
  | "2014/374" => act_2014_374.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2017/243" => act_2017_243.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_215_cross_anchors : crossAnchorFaults act_2019_215_lookupCross act_2019_215 = [("poznamky.poznamka-36", "2017/55", "paragraf-25"), ("poznamky.poznamka-40", "2017/55", "paragraf-28")] := by decide

end SkLaw
