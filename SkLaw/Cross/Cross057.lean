import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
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
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard116
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard155

/-! Generated cross-anchor shard 057 (14 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2004_726_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/87" => act_1991_87.anchorTree.checkMember anchor path
  | "1994/154" => act_1994_154.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_726_cross_anchors : crossAnchorFaults act_2004_726_lookupCross act_2004_726 = [] := by decide

private noncomputable def act_2004_747_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/105" => act_1990_105.anchorTree.checkMember anchor path
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "1995/87" => act_1995_87.anchorTree.checkMember anchor path
  | "1996/118" => act_1996_118.anchorTree.checkMember anchor path
  | "1996/350" => act_1996_350.anchorTree.checkMember anchor path
  | "1997/147" => act_1997_147.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "1997/80" => act_1997_80.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/153" => act_2001_153.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/381" => act_2001_381.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2002/95" => act_2002_95.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/514" => act_2003_514.anchorTree.checkMember anchor path
  | "2003/594" => act_2003_594.anchorTree.checkMember anchor path
  | "2004/22" => act_2004_22.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2008/8" => act_2008_8.anchorTree.checkMember anchor path
  | "2009/186" => act_2009_186.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2011/203" => act_2011_203.anchorTree.checkMember anchor path
  | "2014/374" => act_2014_374.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2015/400" => act_2015_400.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | "2024/108" => act_2024_108.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_747_cross_anchors : crossAnchorFaults act_2004_747_lookupCross act_2004_747 = [("poznamky.poznamka-23a", "1990/530", "paragraf-22.odsek-4"), ("poznamky.poznamka-23a", "2008/8", "paragraf-67.odsek-10"), ("poznamky.poznamka-28", "2003/594", "paragraf-109"), ("poznamky.poznamka-28", "2002/95", "paragraf-51"), ("poznamky.poznamka-29a", "2008/8", "paragraf-67.odsek-5"), ("poznamky.poznamka-29b", "2008/8", "paragraf-86.odsek-1"), ("poznamky.poznamka-31", "2002/34", "paragraf-10"), ("poznamky.poznamka-32", "2002/95", "paragraf-34.odsek-9")] := by decide

private noncomputable def act_2004_752_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_752_cross_anchors : crossAnchorFaults act_2004_752_lookupCross act_2004_752 = [] := by decide

private noncomputable def act_2004_755_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2010/7" => act_2010_7.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_755_cross_anchors : crossAnchorFaults act_2004_755_lookupCross act_2004_755 = [] := by decide

private noncomputable def act_2004_757_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2001/312" => act_2001_312.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2002/185" => act_2002_185.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_757_cross_anchors : crossAnchorFaults act_2004_757_lookupCross act_2004_757 = [("poznamky.poznamka-8", "2001/312", "paragraf-25.odsek-1"), ("poznamky.poznamka-8", "2001/312", "paragraf-25.odsek-2.pismeno-a"), ("poznamky.poznamka-15", "2000/385", "paragraf-73.odsek-3"), ("poznamky.poznamka-32", "2000/385", "predpis.clanok-1.cast-tretia.hlava-tretia")] := by decide

private noncomputable def act_2004_764_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_764_cross_anchors : crossAnchorFaults act_2004_764_lookupCross act_2004_764 = [] := by decide

private noncomputable def act_2004_765_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_765_cross_anchors : crossAnchorFaults act_2004_765_lookupCross act_2004_765 = [] := by decide

private noncomputable def act_2004_767_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_767_cross_anchors : crossAnchorFaults act_2004_767_lookupCross act_2004_767 = [] := by decide

private noncomputable def act_2004_771_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_771_cross_anchors : crossAnchorFaults act_2004_771_lookupCross act_2004_771 = [] := by decide

private noncomputable def act_2004_776_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_776_cross_anchors : crossAnchorFaults act_2004_776_lookupCross act_2004_776 = [] := by decide

private noncomputable def act_2004_777_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_777_cross_anchors : crossAnchorFaults act_2004_777_lookupCross act_2004_777 = [] := by decide

private noncomputable def act_2005_2_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2005/43" => act_2005_43.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_2_cross_anchors : crossAnchorFaults act_2005_2_lookupCross act_2005_2 = [] := by decide

private noncomputable def act_2005_7_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1996/118" => act_1996_118.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2002/527" => act_2002_527.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2008/528" => act_2008_528.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/203" => act_2011_203.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2014/371" => act_2014_371.anchorTree.checkMember anchor path
  | "2014/374" => act_2014_374.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2016/90" => act_2016_90.anchorTree.checkMember anchor path
  | "2022/111" => act_2022_111.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_7_cross_anchors : crossAnchorFaults act_2005_7_lookupCross act_2005_7 = [("poznamky.poznamka-9a", "2001/483", "paragraf-31.odsek-2.pismeno-c")] := by decide

private noncomputable def act_2005_8_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/95" => act_2002_95.anchorTree.checkMember anchor path
  | "2003/548" => act_2003_548.anchorTree.checkMember anchor path
  | "2003/594" => act_2003_594.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | "2022/111" => act_2022_111.anchorTree.checkMember anchor path
  | "2023/309" => act_2023_309.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_8_cross_anchors : crossAnchorFaults act_2005_8_lookupCross act_2005_8 = [("poznamky.poznamka-3", "2002/95", "paragraf-52.odsek-3"), ("poznamky.poznamka-3", "2003/594", "paragraf-110"), ("poznamky.poznamka-12", "1990/372", "paragraf-42a")] := by decide

end SkLaw
