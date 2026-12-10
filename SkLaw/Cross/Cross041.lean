import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard048
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard116
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard122
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard158

/-! Generated cross-anchor shard 041 (10 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2002_429_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/244" => act_2002_244.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2002/95" => act_2002_95.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2015/423" => act_2015_423.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_429_cross_anchors : crossAnchorFaults act_2002_429_lookupCross act_2002_429 = [("poznamky.poznamka-16", "2002/95", "paragraf-48"), ("poznamky.poznamka-16ab", "2001/566", "paragraf-79i.odsek-2.pismeno-g"), ("poznamky.poznamka-17a", "2001/566", "paragraf-131a"), ("poznamky.poznamka-35a", "2001/566", "paragraf-132a"), ("poznamky.poznamka-36", "2001/566", "paragraf-103.odsek-2.pismeno-k"), ("poznamky.poznamka-55", "2001/566", "paragraf-99.odsek-4.pismeno-a")] := by decide

private noncomputable def act_2002_431_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1985/116" => act_1985_116.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1997/147" => act_1997_147.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2003/594" => act_2003_594.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/562" => act_2004_562.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | "2007/91" => act_2007_91.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/203" => act_2011_203.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2012/396" => act_2012_396.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2015/39" => act_2015_39.anchorTree.checkMember anchor path
  | "2015/400" => act_2015_400.anchorTree.checkMember anchor path
  | "2015/423" => act_2015_423.anchorTree.checkMember anchor path
  | "2018/112" => act_2018_112.anchorTree.checkMember anchor path
  | "2018/170" => act_2018_170.anchorTree.checkMember anchor path
  | "2023/309" => act_2023_309.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_431_cross_anchors : crossAnchorFaults act_2002_431_lookupCross act_2002_431 = [("poznamky.poznamka-7a", "1991/513", "paragraf-69.odsek-6.pismeno-d"), ("poznamky.poznamka-15", "2003/594", "paragraf-3"), ("poznamky.poznamka-28cb", "1985/116", "paragraf-6b.odsek-6"), ("poznamky.poznamka-28cb", "1990/83", "paragraf-17b.odsek-7")] := by decide

private noncomputable def act_2002_442_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_442_cross_anchors : crossAnchorFaults act_2002_442_lookupCross act_2002_442 = [("poznamky.poznamka-25a", "2007/355", "paragraf-13.odsek-4.pismeno-n"), ("poznamky.poznamka-25b", "2007/355", "paragraf-13.odsek-4.pismeno-o")] := by decide

private noncomputable def act_2002_444_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2025/300" => act_2025_300.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_444_cross_anchors : crossAnchorFaults act_2002_444_lookupCross act_2002_444 = [] := by decide

private noncomputable def act_2002_462_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/119" => act_1990_119.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_462_cross_anchors : crossAnchorFaults act_2002_462_lookupCross act_2002_462 = [] := by decide

private noncomputable def act_2002_465_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_465_cross_anchors : crossAnchorFaults act_2002_465_lookupCross act_2002_465 = [] := by decide

private noncomputable def act_2002_467_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2004/105" => act_2004_105.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2011/530" => act_2011_530.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_467_cross_anchors : crossAnchorFaults act_2002_467_lookupCross act_2002_467 = [("poznamky.poznamka-2a", "2004/105", "paragraf-23"), ("poznamky.poznamka-5", "2001/223", "paragraf-6.odsek-1"), ("poznamky.poznamka-6", "2001/223", "paragraf-19.odsek-1.pismeno-d"), ("poznamky.poznamka-10", "1995/152", "paragraf-21.odsek-1.pismeno-e"), ("poznamky.poznamka-11", "1995/152", "paragraf-5.odsek-3.pismeno-f"), ("poznamky.poznamka-21a", "2004/105", "paragraf-19"), ("poznamky.poznamka-27a", "2004/105", "paragraf-45")] := by decide

private noncomputable def act_2002_469_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2003/525" => act_2003_525.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_469_cross_anchors : crossAnchorFaults act_2002_469_lookupCross act_2002_469 = [] := by decide

private noncomputable def act_2002_494_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_494_cross_anchors : crossAnchorFaults act_2002_494_lookupCross act_2002_494 = [("poznamky.poznamka-1", "2002/429", "paragraf-3.odsek-6.pismeno-h"), ("poznamky.poznamka-3", "2002/429", "paragraf-3.odsek-6.pismeno-g")] := by decide

private noncomputable def act_2002_495_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_495_cross_anchors : crossAnchorFaults act_2002_495_lookupCross act_2002_495 = [] := by decide

end SkLaw
