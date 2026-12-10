import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard047
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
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
import SkLaw.Acts.Shard074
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
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 042 (17 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2002_510_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1995/301" => act_1995_301.anchorTree.checkMember anchor path
  | "1996/118" => act_1996_118.anchorTree.checkMember anchor path
  | "1997/147" => act_1997_147.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/244" => act_2002_244.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/594" => act_2003_594.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2008/8" => act_2008_8.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_510_cross_anchors : crossAnchorFaults act_2002_510_lookupCross act_2002_510 = [("poznamky.poznamka-18", "1992/566", "paragraf-31.odsek-5"), ("poznamky.poznamka-20", "2001/483", "paragraf-104.odsek-1.pismeno-a"), ("poznamky.poznamka-24", "2001/483", "paragraf-104.odsek-1.pismeno-a"), ("poznamky.poznamka-27g", "2003/594", "paragraf-5.pismeno-n"), ("poznamky.poznamka-27g", "2008/8", "paragraf-3.pismeno-b"), ("poznamky.poznamka-27h", "2003/594", "paragraf-6.odsek-10"), ("poznamky.poznamka-27h", "2008/8", "paragraf-3.pismeno-a"), ("poznamky.poznamka-27k", "2001/483", "paragraf-32.odsek-3"), ("poznamky.poznamka-48b", "2002/34", "paragraf-10"), ("poznamky.poznamka-52", "1992/566", "paragraf-31.odsek-6")] := by decide

private noncomputable def act_2002_527_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_527_cross_anchors : crossAnchorFaults act_2002_527_lookupCross act_2002_527 = [] := by decide

private noncomputable def act_2002_532_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/189" => act_1992_189.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_532_cross_anchors : crossAnchorFaults act_2002_532_lookupCross act_2002_532 = [] := by decide

private noncomputable def act_2002_543_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1984/35" => act_1984_35.anchorTree.checkMember anchor path
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1991/138" => act_1991_138.anchorTree.checkMember anchor path
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/124" => act_1992_124.anchorTree.checkMember anchor path
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1994/255" => act_1994_255.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1995/180" => act_1995_180.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "1998/194" => act_1998_194.anchorTree.checkMember anchor path
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2001/241" => act_2001_241.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/312" => act_2001_312.anchorTree.checkMember anchor path
  | "2002/319" => act_2002_319.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2002/544" => act_2002_544.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/504" => act_2003_504.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/508" => act_2004_508.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/110" => act_2005_110.anchorTree.checkMember anchor path
  | "2005/15" => act_2005_15.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2006/453" => act_2006_453.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | "2009/274" => act_2009_274.anchorTree.checkMember anchor path
  | "2009/313" => act_2009_313.anchorTree.checkMember anchor path
  | "2009/344" => act_2009_344.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2010/138" => act_2010_138.anchorTree.checkMember anchor path
  | "2010/3" => act_2010_3.anchorTree.checkMember anchor path
  | "2013/97" => act_2013_97.anchorTree.checkMember anchor path
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | "2015/75" => act_2015_75.anchorTree.checkMember anchor path
  | "2018/216" => act_2018_216.anchorTree.checkMember anchor path
  | "2019/150" => act_2019_150.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_543_cross_anchors : crossAnchorFaults act_2002_543_lookupCross act_2002_543 = [("poznamky.poznamka-65", "1995/162", "paragraf-39.odsek-4"), ("poznamky.poznamka-93h", "1964/40", "paragraf-598"), ("poznamky.poznamka-103", "2001/241", "paragraf-39"), ("poznamky.poznamka-104", "2001/312", "paragraf-149")] := by decide

private noncomputable def act_2002_544_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_544_cross_anchors : crossAnchorFaults act_2002_544_lookupCross act_2002_544 = [] := by decide

private noncomputable def act_2002_553_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2001/241" => act_2001_241.anchorTree.checkMember anchor path
  | "2006/219" => act_2006_219.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_553_cross_anchors : crossAnchorFaults act_2002_553_lookupCross act_2002_553 = [("poznamky.poznamka-7a", "2001/241", "paragraf-20")] := by decide

private noncomputable def act_2002_597_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_597_cross_anchors : crossAnchorFaults act_2002_597_lookupCross act_2002_597 = [] := by decide

private noncomputable def act_2002_599_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_599_cross_anchors : crossAnchorFaults act_2002_599_lookupCross act_2002_599 = [] := by decide

private noncomputable def act_2002_628_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/121" => act_2002_121.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/94" => act_2004_94.anchorTree.checkMember anchor path
  | "2008/478" => act_2008_478.anchorTree.checkMember anchor path
  | "2010/7" => act_2010_7.anchorTree.checkMember anchor path
  | "2015/410" => act_2015_410.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_628_cross_anchors : crossAnchorFaults act_2002_628_lookupCross act_2002_628 = [] := by decide

private noncomputable def act_2002_629_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2002/444" => act_2002_444.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2020/78" => act_2020_78.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_629_cross_anchors : crossAnchorFaults act_2002_629_lookupCross act_2002_629 = [] := by decide

private noncomputable def act_2002_652_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/467" => act_2002_467.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_652_cross_anchors : crossAnchorFaults act_2002_652_lookupCross act_2002_652 = [] := by decide

private noncomputable def act_2002_653_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/467" => act_2002_467.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_653_cross_anchors : crossAnchorFaults act_2002_653_lookupCross act_2002_653 = [] := by decide

private noncomputable def act_2002_654_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_654_cross_anchors : crossAnchorFaults act_2002_654_lookupCross act_2002_654 = [] := by decide

private noncomputable def act_2002_670_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/87" => act_1991_87.anchorTree.checkMember anchor path
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_670_cross_anchors : crossAnchorFaults act_2002_670_lookupCross act_2002_670 = [] := by decide

private noncomputable def act_2002_691_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_691_cross_anchors : crossAnchorFaults act_2002_691_lookupCross act_2002_691 = [("poznamky.poznamka-3", "1995/152", "paragraf-19.odsek-3.pismeno-d")] := by decide

private noncomputable def act_2002_726_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_726_cross_anchors : crossAnchorFaults act_2002_726_lookupCross act_2002_726 = [] := by decide

private noncomputable def act_2002_730_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_730_cross_anchors : crossAnchorFaults act_2002_730_lookupCross act_2002_730 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("poznamky.poznamka-2a", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-2b", "2002/488", "paragraf-2"), ("poznamky.poznamka-3", "2002/488", "paragraf-8.odsek-3.pismeno-b"), ("poznamky.poznamka-4", "2002/488", "paragraf-2")] := by decide

end SkLaw
