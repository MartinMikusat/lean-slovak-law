import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard064
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard154
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 035 (22 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2001_22_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_22_cross_anchors : crossAnchorFaults act_2001_22_lookupCross act_2001_22 = [] := by decide

private noncomputable def act_2001_59_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_59_cross_anchors : crossAnchorFaults act_2001_59_lookupCross act_2001_59 = [] := by decide

private noncomputable def act_2001_65_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1963/97" => act_1963_97.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1992/71" => act_1992_71.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_65_cross_anchors : crossAnchorFaults act_2001_65_lookupCross act_2001_65 = [("paragraf-15.odsek-1", "1993/278", "paragraf-6")] := by decide

private noncomputable def act_2001_74_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1996/221" => act_1996_221.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_74_cross_anchors : crossAnchorFaults act_2001_74_lookupCross act_2001_74 = [("frontmatter", "1996/221", "paragraf-4.odsek-2")] := by decide

private noncomputable def act_2001_123_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_123_cross_anchors : crossAnchorFaults act_2001_123_lookupCross act_2001_123 = [] := by decide

private noncomputable def act_2001_124_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_124_cross_anchors : crossAnchorFaults act_2001_124_lookupCross act_2001_124 = [] := by decide

private noncomputable def act_2001_147_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "1996/219" => act_1996_219.anchorTree.checkMember anchor path
  | "1998/139" => act_1998_139.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2006/126" => act_2006_126.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2022/265" => act_2022_265.anchorTree.checkMember anchor path
  | "2024/108" => act_2024_108.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_147_cross_anchors : crossAnchorFaults act_2001_147_lookupCross act_2001_147 = [("poznamky.poznamka-12", "1995/152", "paragraf-13"), ("poznamky.poznamka-13a", "2004/576", "paragraf-35"), ("poznamky.poznamka-21a", "2006/126", "paragraf-3.odsek-1.pismeno-b")] := by decide

private noncomputable def act_2001_153_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/2" => act_1991_2.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1993/63" => act_1993_63.anchorTree.checkMember anchor path
  | "1994/221" => act_1994_221.anchorTree.checkMember anchor path
  | "1996/350" => act_1996_350.anchorTree.checkMember anchor path
  | "2001/154" => act_2001_154.anchorTree.checkMember anchor path
  | "2004/371" => act_2004_371.anchorTree.checkMember anchor path
  | "2004/757" => act_2004_757.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/475" => act_2005_475.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2015/400" => act_2015_400.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2019/54" => act_2019_54.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_153_cross_anchors : crossAnchorFaults act_2001_153_lookupCross act_2001_153 = [("poznamky.poznamka-30a", "2004/371", "paragraf-14a")] := by decide

private noncomputable def act_2001_154_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "1991/87" => act_1991_87.anchorTree.checkMember anchor path
  | "1993/120" => act_1993_120.anchorTree.checkMember anchor path
  | "1993/241" => act_1993_241.anchorTree.checkMember anchor path
  | "1993/63" => act_1993_63.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2001/153" => act_2001_153.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/548" => act_2003_548.anchorTree.checkMember anchor path
  | "2004/377" => act_2004_377.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/583" => act_2008_583.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2021/432" => act_2021_432.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_154_cross_anchors : crossAnchorFaults act_2001_154_lookupCross act_2001_154 = [("poznamky.poznamka-57d", "2012/251", "paragraf-91.odsek-6")] := by decide

private noncomputable def act_2001_193_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/180" => act_1995_180.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_193_cross_anchors : crossAnchorFaults act_2001_193_lookupCross act_2001_193 = [("poznamky.poznamka-6", "1991/330", "paragraf-34.odsek-3.pismeno-d")] := by decide

private noncomputable def act_2001_215_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_215_cross_anchors : crossAnchorFaults act_2001_215_lookupCross act_2001_215 = [] := by decide

private noncomputable def act_2001_220_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_220_cross_anchors : crossAnchorFaults act_2001_220_lookupCross act_2001_220 = [] := by decide

private noncomputable def act_2001_221_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_221_cross_anchors : crossAnchorFaults act_2001_221_lookupCross act_2001_221 = [] := by decide

private noncomputable def act_2001_241_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2001/154" => act_2001_154.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_241_cross_anchors : crossAnchorFaults act_2001_241_lookupCross act_2001_241 = [("poznamky.poznamka-25", "2001/154", "paragraf-24b")] := by decide

private noncomputable def act_2001_259_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2023/332" => act_2023_332.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_259_cross_anchors : crossAnchorFaults act_2001_259_lookupCross act_2001_259 = [] := by decide

private noncomputable def act_2001_267_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_267_cross_anchors : crossAnchorFaults act_2001_267_lookupCross act_2001_267 = [("paragraf-2", "1993/278", "paragraf-8.odsek-5.pismeno-h")] := by decide

private noncomputable def act_2001_302_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1996/221" => act_1996_221.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2004/583" => act_2004_583.anchorTree.checkMember anchor path
  | "2013/180" => act_2013_180.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_302_cross_anchors : crossAnchorFaults act_2001_302_lookupCross act_2001_302 = [] := by decide

private noncomputable def act_2001_310_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_310_cross_anchors : crossAnchorFaults act_2001_310_lookupCross act_2001_310 = [("frontmatter", "1964/40", "paragraf-447.odsek-3")] := by decide

private noncomputable def act_2001_314_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1992/138" => act_1992_138.anchorTree.checkMember anchor path
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1996/222" => act_1996_222.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/726" => act_2002_726.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_314_cross_anchors : crossAnchorFaults act_2001_314_lookupCross act_2001_314 = [("paragraf-78.bod-2", "1996/222", "paragraf-3.odsek-1.pismeno-d")] := by decide

private noncomputable def act_2001_315_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1996/219" => act_1996_219.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/121" => act_2002_121.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2002/319" => act_2002_319.anchorTree.checkMember anchor path
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2002/544" => act_2002_544.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2008/583" => act_2008_583.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_315_cross_anchors : crossAnchorFaults act_2001_315_lookupCross act_2001_315 = [("poznamky.poznamka-7a", "1988/51", "paragraf-21.odsek-1"), ("poznamky.poznamka-7b", "1988/51", "paragraf-21.odsek-2"), ("poznamky.poznamka-8", "2001/314", "paragraf-2.odsek-1.pismeno-b")] := by decide

private noncomputable def act_2001_381_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2013/180" => act_2013_180.anchorTree.checkMember anchor path
  | "2015/39" => act_2015_39.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_381_cross_anchors : crossAnchorFaults act_2001_381_lookupCross act_2001_381 = [] := by decide

private noncomputable def act_2001_416_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/302" => act_2001_302.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_416_cross_anchors : crossAnchorFaults act_2001_416_lookupCross act_2001_416 = [] := by decide

end SkLaw
