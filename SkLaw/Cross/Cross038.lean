import SkLaw.Basic
import SkLaw.Acts.Shard016
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard062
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
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard116
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard153

/-! Generated cross-anchor shard 038 (10 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2001_540_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1996/350" => act_1996_350.anchorTree.checkMember anchor path
  | "2001/302" => act_2001_302.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2009/274" => act_2009_274.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2010/3" => act_2010_3.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/125" => act_2015_125.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_540_cross_anchors : crossAnchorFaults act_2001_540_lookupCross act_2001_540 = [] := by decide

private noncomputable def act_2001_564_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/120" => act_1993_120.anchorTree.checkMember anchor path
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2001/153" => act_2001_153.anchorTree.checkMember anchor path
  | "2001/154" => act_2001_154.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2015/176" => act_2015_176.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_564_cross_anchors : crossAnchorFaults act_2001_564_lookupCross act_2001_564 = [("poznamky.poznamka-3", "2001/154", "paragraf-197.odsek-1")] := by decide

private noncomputable def act_2001_566_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1950/191" => act_1950_191.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1995/87" => act_1995_87.anchorTree.checkMember anchor path
  | "1996/118" => act_1996_118.anchorTree.checkMember anchor path
  | "1997/147" => act_1997_147.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "1998/144" => act_1998_144.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2000/329" => act_2000_329.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/185" => act_2002_185.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2002/510" => act_2002_510.anchorTree.checkMember anchor path
  | "2003/586" => act_2003_586.anchorTree.checkMember anchor path
  | "2003/594" => act_2003_594.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | "2008/8" => act_2008_8.anchorTree.checkMember anchor path
  | "2009/186" => act_2009_186.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2011/203" => act_2011_203.anchorTree.checkMember anchor path
  | "2012/414" => act_2012_414.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2014/371" => act_2014_371.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | "2015/375" => act_2015_375.anchorTree.checkMember anchor path
  | "2015/39" => act_2015_39.anchorTree.checkMember anchor path
  | "2015/423" => act_2015_423.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | "2023/309" => act_2023_309.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_566_cross_anchors : crossAnchorFaults act_2001_566_lookupCross act_2001_566 = [("poznamky.poznamka-4", "2003/594", "paragraf-40"), ("poznamky.poznamka-16aa", "1990/530", "paragraf-8"), ("poznamky.poznamka-21b", "2008/8", "paragraf-3.pismeno-a"), ("poznamky.poznamka-24b", "1992/566", "paragraf-31.odsek-2"), ("poznamky.poznamka-26a", "2003/594", "paragraf-40.odsek-5"), ("poznamky.poznamka-27", "1991/92", "paragraf-22.odsek-1"), ("poznamky.poznamka-29", "2003/594", "paragraf-36"), ("poznamky.poznamka-47e", "2002/510", "paragraf-39"), ("poznamky.poznamka-47f", "2002/510", "paragraf-32.odsek-4"), ("poznamky.poznamka-50", "1991/513", "paragraf-28.odsek-3"), ("poznamky.poznamka-58b", "2002/34", "paragraf-10"), ("poznamky.poznamka-58hb", "2003/594", "paragraf-90"), ("poznamky.poznamka-60r", "2002/429", "paragraf-18a"), ("poznamky.poznamka-60r", "2002/429", "paragraf-39a"), ("poznamky.poznamka-73a", "2003/594", "paragraf-11"), ("poznamky.poznamka-73a", "2003/594", "paragraf-75"), ("poznamky.poznamka-89p", "2015/272", "paragraf-3a"), ("poznamky.poznamka-102a", "2003/594", "paragraf-4.odsek-6"), ("poznamky.poznamka-110", "2000/329", "paragraf-13"), ("poznamky.poznamka-110b", "2008/8", "paragraf-2"), ("poznamky.poznamka-114b", "2002/429", "paragraf-39a"), ("poznamky.poznamka-121", "1991/513", "paragraf-31.odsek-3"), ("poznamky.poznamka-122", "1991/513", "paragraf-68.odsek-7")] := by decide

private noncomputable def act_2001_575_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_575_cross_anchors : crossAnchorFaults act_2001_575_lookupCross act_2001_575 = [] := by decide

private noncomputable def act_2001_583_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1996/221" => act_1996_221.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_583_cross_anchors : crossAnchorFaults act_2001_583_lookupCross act_2001_583 = [] := by decide

private noncomputable def act_2001_586_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2000/472" => act_2000_472.anchorTree.checkMember anchor path
  | "2001/312" => act_2001_312.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_586_cross_anchors : crossAnchorFaults act_2001_586_lookupCross act_2001_586 = [("poznamky.poznamka-7", "2001/483", "paragraf-84"), ("poznamky.poznamka-26", "2001/312", "paragraf-105.odsek-1")] := by decide

private noncomputable def act_2002_19_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1996/350" => act_1996_350.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_19_cross_anchors : crossAnchorFaults act_2002_19_lookupCross act_2002_19 = [] := by decide

private noncomputable def act_2002_34_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | "2018/346" => act_2018_346.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_34_cross_anchors : crossAnchorFaults act_2002_34_lookupCross act_2002_34 = [] := by decide

private noncomputable def act_2002_41_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/105" => act_1990_105.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_41_cross_anchors : crossAnchorFaults act_2002_41_lookupCross act_2002_41 = [] := by decide

private noncomputable def act_2002_42_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_42_cross_anchors : crossAnchorFaults act_2002_42_lookupCross act_2002_42 = [] := by decide

end SkLaw
