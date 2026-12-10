import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard064
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157

/-! Generated cross-anchor shard 062 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2005_569_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/308" => act_1991_308.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1998/139" => act_1998_139.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/319" => act_2002_319.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2025/150" => act_2025_150.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_569_cross_anchors : crossAnchorFaults act_2005_569_lookupCross act_2005_569 = [] := by decide

private noncomputable def act_2005_577_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_577_cross_anchors : crossAnchorFaults act_2005_577_lookupCross act_2005_577 = [] := by decide

private noncomputable def act_2005_582_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_582_cross_anchors : crossAnchorFaults act_2005_582_lookupCross act_2005_582 = [] := by decide

private noncomputable def act_2005_605_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2004/315" => act_2004_315.anchorTree.checkMember anchor path
  | "2004/636" => act_2004_636.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_605_cross_anchors : crossAnchorFaults act_2005_605_lookupCross act_2005_605 = [] := by decide

private noncomputable def act_2005_618_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2017/274" => act_2017_274.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_618_cross_anchors : crossAnchorFaults act_2005_618_lookupCross act_2005_618 = [] := by decide

private noncomputable def act_2005_619_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_619_cross_anchors : crossAnchorFaults act_2005_619_lookupCross act_2005_619 = [] := by decide

private noncomputable def act_2005_625_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_625_cross_anchors : crossAnchorFaults act_2005_625_lookupCross act_2005_625 = [] := by decide

private noncomputable def act_2005_627_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2003/600" => act_2003_600.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2008/201" => act_2008_201.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2013/383" => act_2013_383.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_627_cross_anchors : crossAnchorFaults act_2005_627_lookupCross act_2005_627 = [] := by decide

private noncomputable def act_2005_634_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/473" => act_2005_473.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_634_cross_anchors : crossAnchorFaults act_2005_634_lookupCross act_2005_634 = [("frontmatter", "2005/473", "paragraf-19.odsek-12"), ("frontmatter", "2005/473", "paragraf-20.odsek-6"), ("frontmatter", "2005/473", "paragraf-40.odsek-5"), ("frontmatter", "2005/473", "paragraf-93.odsek-6")] := by decide

private noncomputable def act_2005_641_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2004/136" => act_2004_136.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_641_cross_anchors : crossAnchorFaults act_2005_641_lookupCross act_2005_641 = [] := by decide

private noncomputable def act_2005_646_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/22" => act_2004_22.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_646_cross_anchors : crossAnchorFaults act_2005_646_lookupCross act_2005_646 = [] := by decide

private noncomputable def act_2005_655_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/312" => act_2001_312.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_655_cross_anchors : crossAnchorFaults act_2005_655_lookupCross act_2005_655 = [("poznamky.poznamka-1", "2001/312", "paragraf-12.odsek-9"), ("poznamky.poznamka-2", "2001/483", "paragraf-84"), ("poznamky.poznamka-3", "2001/312", "paragraf-105")] := by decide

private noncomputable def act_2005_661_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_661_cross_anchors : crossAnchorFaults act_2005_661_lookupCross act_2005_661 = [] := by decide

private noncomputable def act_2005_665_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_665_cross_anchors : crossAnchorFaults act_2005_665_lookupCross act_2005_665 = [("paragraf-40.odsek-1.pismeno-b", "2005/7", "paragraf-76.odsek-3")] := by decide

private noncomputable def act_2005_666_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/8" => act_2005_8.anchorTree.checkMember anchor path
  | "2022/111" => act_2022_111.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_666_cross_anchors : crossAnchorFaults act_2005_666_lookupCross act_2005_666 = [] := by decide

private noncomputable def act_2006_17_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/608" => act_2003_608.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_17_cross_anchors : crossAnchorFaults act_2006_17_lookupCross act_2006_17 = [] := by decide

private noncomputable def act_2006_24_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1997/147" => act_1997_147.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/245" => act_2003_245.anchorTree.checkMember anchor path
  | "2003/525" => act_2003_525.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2013/180" => act_2013_180.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2013/39" => act_2013_39.anchorTree.checkMember anchor path
  | "2015/128" => act_2015_128.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2024/142" => act_2024_142.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_24_cross_anchors : crossAnchorFaults act_2006_24_lookupCross act_2006_24 = [("poznamky.poznamka-16", "2001/223", "paragraf-11")] := by decide

private noncomputable def act_2006_25_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1992/138" => act_1992_138.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1998/254" => act_1998_254.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/435" => act_2001_435.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2004/357" => act_2004_357.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/82" => act_2005_82.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2009/206" => act_2009_206.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_25_cross_anchors : crossAnchorFaults act_2006_25_lookupCross act_2006_25 = [("poznamky.poznamka-18b", "1967/71", "paragraf-69.odsek-2")] := by decide

private noncomputable def act_2006_27_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_27_cross_anchors : crossAnchorFaults act_2006_27_lookupCross act_2006_27 = [] := by decide

private noncomputable def act_2006_31_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_31_cross_anchors : crossAnchorFaults act_2006_31_lookupCross act_2006_31 = [] := by decide

private noncomputable def act_2006_33_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2005/473" => act_2005_473.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_33_cross_anchors : crossAnchorFaults act_2006_33_lookupCross act_2006_33 = [] := by decide

private noncomputable def act_2006_48_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2006/55" => act_2006_55.anchorTree.checkMember anchor path
  | "2011/430" => act_2011_430.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_48_cross_anchors : crossAnchorFaults act_2006_48_lookupCross act_2006_48 = [("frontmatter", "2004/541", "paragraf-27.odsek-7")] := by decide

private noncomputable def act_2006_51_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_51_cross_anchors : crossAnchorFaults act_2006_51_lookupCross act_2006_51 = [] := by decide

private noncomputable def act_2006_52_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2011/430" => act_2011_430.anchorTree.checkMember anchor path
  | "2011/431" => act_2011_431.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_52_cross_anchors : crossAnchorFaults act_2006_52_lookupCross act_2006_52 = [] := by decide

private noncomputable def act_2006_54_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_54_cross_anchors : crossAnchorFaults act_2006_54_lookupCross act_2006_54 = [] := by decide

end SkLaw
