import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard059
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
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157

/-! Generated cross-anchor shard 028 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1993_175_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1993/14" => act_1993_14.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_175_cross_anchors : crossAnchorFaults act_1993_175_lookupCross act_1993_175 = [("poznamky.poznamka-2", "1993/14", "paragraf-8")] := by decide

private noncomputable def act_1993_182_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "1992/189" => act_1992_189.anchorTree.checkMember anchor path
  | "1992/42" => act_1992_42.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2013/150" => act_2013_150.anchorTree.checkMember anchor path
  | "2014/321" => act_2014_321.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_182_cross_anchors : crossAnchorFaults act_1993_182_lookupCross act_1993_182 = [] := by decide

private noncomputable def act_1993_208_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_208_cross_anchors : crossAnchorFaults act_1993_208_lookupCross act_1993_208 = [] := by decide

private noncomputable def act_1993_211_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_211_cross_anchors : crossAnchorFaults act_1993_211_lookupCross act_1993_211 = [] := by decide

private noncomputable def act_1993_224_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_224_cross_anchors : crossAnchorFaults act_1993_224_lookupCross act_1993_224 = [] := by decide

private noncomputable def act_1993_233_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_233_cross_anchors : crossAnchorFaults act_1993_233_lookupCross act_1993_233 = [("frontmatter", "1992/566", "paragraf-31.odsek-2")] := by decide

private noncomputable def act_1993_241_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_241_cross_anchors : crossAnchorFaults act_1993_241_lookupCross act_1993_241 = [] := by decide

private noncomputable def act_1993_258_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2012/414" => act_2012_414.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_258_cross_anchors : crossAnchorFaults act_1993_258_lookupCross act_1993_258 = [] := by decide

private noncomputable def act_1993_259_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/217" => act_2004_217.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_259_cross_anchors : crossAnchorFaults act_1993_259_lookupCross act_1993_259 = [("poznamky.poznamka-1", "2004/217", "paragraf-24.odsek-1")] := by decide

private noncomputable def act_1993_261_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_261_cross_anchors : crossAnchorFaults act_1993_261_lookupCross act_1993_261 = [] := by decide

private noncomputable def act_1993_278_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/138" => act_1991_138.anchorTree.checkMember anchor path
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2001/446" => act_2001_446.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/555" => act_2005_555.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2010/151" => act_2010_151.anchorTree.checkMember anchor path
  | "2011/392" => act_2011_392.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2013/94" => act_2013_94.anchorTree.checkMember anchor path
  | "2014/321" => act_2014_321.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2016/315" => act_2016_315.anchorTree.checkMember anchor path
  | "2018/112" => act_2018_112.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_278_cross_anchors : crossAnchorFaults act_1993_278_lookupCross act_1993_278 = [("poznamky.poznamka-13ad", "1997/213", "paragraf-2.odsek-3"), ("poznamky.poznamka-23aaa", "2001/483", "paragraf-36a"), ("poznamky.poznamka-23bai", "2014/321", "paragraf-9.odsek-2")] := by decide

private noncomputable def act_1993_282_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_282_cross_anchors : crossAnchorFaults act_1993_282_lookupCross act_1993_282 = [] := by decide

private noncomputable def act_1993_283_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_283_cross_anchors : crossAnchorFaults act_1993_283_lookupCross act_1993_283 = [] := by decide

private noncomputable def act_1993_300_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/154" => act_1994_154.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_300_cross_anchors : crossAnchorFaults act_1993_300_lookupCross act_1993_300 = [] := by decide

private noncomputable def act_1993_308_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_308_cross_anchors : crossAnchorFaults act_1993_308_lookupCross act_1993_308 = [] := by decide

private noncomputable def act_1993_325_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | "1993/10" => act_1993_10.anchorTree.checkMember anchor path
  | "1993/14" => act_1993_14.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_325_cross_anchors : crossAnchorFaults act_1993_325_lookupCross act_1993_325 = [("poznamky.poznamka-9", "1993/10", "paragraf-17.odsek-5")] := by decide

private noncomputable def act_1994_42_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1996/222" => act_1996_222.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/600" => act_2003_600.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2015/128" => act_2015_128.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2023/146" => act_2023_146.anchorTree.checkMember anchor path
  | "2025/150" => act_2025_150.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_1994_42_cross_anchors : crossAnchorFaults act_1994_42_lookupCross act_1994_42 = [("poznamky.poznamka-6", "1996/222", "paragraf-1"), ("poznamky.poznamka-31c", "2008/447", "paragraf-2.odsek-3")] := by decide

private noncomputable def act_1994_130_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_1994_130_cross_anchors : crossAnchorFaults act_1994_130_lookupCross act_1994_130 = [] := by decide

private noncomputable def act_1994_152_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/325" => act_1993_325.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/312" => act_2001_312.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2003/600" => act_2003_600.anchorTree.checkMember anchor path
  | "2017/243" => act_2017_243.anchorTree.checkMember anchor path
  | "2018/112" => act_2018_112.anchorTree.checkMember anchor path
  | _ => false
theorem act_1994_152_cross_anchors : crossAnchorFaults act_1994_152_lookupCross act_1994_152 = [("poznamky.poznamka-3", "2001/312", "paragraf-78.odsek-1"), ("poznamky.poznamka-4", "2001/312", "paragraf-98"), ("poznamky.poznamka-4b", "2001/312", "paragraf-99"), ("poznamky.poznamka-4c", "2003/553", "paragraf-23")] := by decide

private noncomputable def act_1994_154_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/300" => act_1993_300.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2010/151" => act_2010_151.anchorTree.checkMember anchor path
  | "2013/153" => act_2013_153.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | _ => false
theorem act_1994_154_cross_anchors : crossAnchorFaults act_1994_154_lookupCross act_1994_154 = [("poznamky.poznamka-10b", "2005/36", "paragraf-49")] := by decide

private noncomputable def act_1994_165_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/325" => act_1993_325.anchorTree.checkMember anchor path
  | _ => false
theorem act_1994_165_cross_anchors : crossAnchorFaults act_1994_165_lookupCross act_1994_165 = [("poznamky.poznamka-3", "1990/111", "paragraf-15.odsek-1.pismeno-a")] := by decide

private noncomputable def act_1994_184_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | _ => false
theorem act_1994_184_cross_anchors : crossAnchorFaults act_1994_184_lookupCross act_1994_184 = [] := by decide

private noncomputable def act_1994_200_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2009/206" => act_2009_206.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | _ => false
theorem act_1994_200_cross_anchors : crossAnchorFaults act_1994_200_lookupCross act_1994_200 = [] := by decide

private noncomputable def act_1994_221_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | _ => false
theorem act_1994_221_cross_anchors : crossAnchorFaults act_1994_221_lookupCross act_1994_221 = [] := by decide

private noncomputable def act_1994_241_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | _ => false
theorem act_1994_241_cross_anchors : crossAnchorFaults act_1994_241_lookupCross act_1994_241 = [] := by decide

end SkLaw
