import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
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
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard083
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
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 072 (22 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2008_476_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2005/555" => act_2005_555.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_476_cross_anchors : crossAnchorFaults act_2008_476_lookupCross act_2008_476 = [] := by decide

private noncomputable def act_2008_478_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2004/656" => act_2004_656.anchorTree.checkMember anchor path
  | "2004/94" => act_2004_94.anchorTree.checkMember anchor path
  | "2005/475" => act_2005_475.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2006/221" => act_2006_221.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_478_cross_anchors : crossAnchorFaults act_2008_478_lookupCross act_2008_478 = [("poznamky.poznamka-10", "2001/314", "paragraf-2.odsek-1.pismeno-b"), ("poznamky.poznamka-26", "2004/656", "paragraf-2.pismeno-b.bod-14"), ("poznamky.poznamka-27", "2004/656", "paragraf-2.pismeno-c.bod-33")] := by decide

private noncomputable def act_2008_493_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_493_cross_anchors : crossAnchorFaults act_2008_493_lookupCross act_2008_493 = [("poznamky.poznamka-7", "2007/39", "paragraf-47.odsek-6")] := by decide

private noncomputable def act_2008_495_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/435" => act_2001_435.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_495_cross_anchors : crossAnchorFaults act_2008_495_lookupCross act_2008_495 = [] := by decide

private noncomputable def act_2008_514_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2003/245" => act_2003_245.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_514_cross_anchors : crossAnchorFaults act_2008_514_lookupCross act_2008_514 = [("poznamky.poznamka-3", "2001/223", "paragraf-2.odsek-1"), ("poznamky.poznamka-8", "2003/245", "paragraf-5"), ("poznamky.poznamka-9", "2001/223", "paragraf-2.odsek-13"), ("poznamky.poznamka-10", "2001/223", "paragraf-68.odsek-3.pismeno-e"), ("poznamky.poznamka-13", "2001/223", "paragraf-6"), ("poznamky.poznamka-14", "2001/223", "paragraf-71"), ("poznamky.poznamka-26", "2001/223", "paragraf-2.odsek-11"), ("poznamky.poznamka-26", "2001/223", "paragraf-2.odsek-17"), ("poznamky.poznamka-26", "2001/223", "paragraf-2.odsek-18"), ("poznamky.poznamka-26", "2001/223", "paragraf-7"), ("poznamky.poznamka-26", "2001/223", "paragraf-21"), ("poznamky.poznamka-26", "2001/223", "paragraf-22"), ("poznamky.poznamka-35", "1991/513", "paragraf-68.odsek-3.pismeno-d"), ("poznamky.poznamka-1~1", "2001/223", "paragraf-2.odsek-13"), ("poznamky.poznamka-1~1", "2001/223", "paragraf-19.odsek-1.pismeno-a")] := by decide

private noncomputable def act_2008_516_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/13" => act_1993_13.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2007/343" => act_2007_343.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2015/185" => act_2015_185.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2015/40" => act_2015_40.anchorTree.checkMember anchor path
  | "2022/264" => act_2022_264.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_516_cross_anchors : crossAnchorFaults act_2008_516_lookupCross act_2008_516 = [("poznamky.poznamka-2", "2007/343", "paragraf-36"), ("poznamky.poznamka-3", "2007/343", "paragraf-34"), ("poznamky.poznamka-5", "2007/343", "paragraf-37"), ("poznamky.poznamka-15", "2007/343", "paragraf-2.odsek-3"), ("poznamky.poznamka-18", "2007/343", "paragraf-37"), ("poznamky.poznamka-19", "2007/343", "paragraf-2.odsek-1"), ("poznamky.poznamka-20", "2007/343", "paragraf-2.odsek-17"), ("poznamky.poznamka-21", "2007/343", "paragraf-2.odsek-14"), ("poznamky.poznamka-29", "2007/343", "paragraf-11")] := by decide

private noncomputable def act_2008_522_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1996/350" => act_1996_350.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_522_cross_anchors : crossAnchorFaults act_2008_522_lookupCross act_2008_522 = [] := by decide

private noncomputable def act_2008_528_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/82" => act_2005_82.anchorTree.checkMember anchor path
  | "2006/25" => act_2006_25.anchorTree.checkMember anchor path
  | "2007/543" => act_2007_543.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2016/91" => act_2016_91.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_528_cross_anchors : crossAnchorFaults act_2008_528_lookupCross act_2008_528 = [("poznamky.poznamka-66b", "2006/25", "paragraf-149"), ("poznamky.poznamka-66c", "2006/25", "paragraf-146c"), ("poznamky.poznamka-66d", "2006/25", "paragraf-146.odsek-4"), ("poznamky.poznamka-85", "1993/278", "paragraf-6.odsek-7"), ("poznamky.poznamka-92", "2006/25", "paragraf-146c.odsek-5")] := by decide

private noncomputable def act_2008_539_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1990/377" => act_1990_377.anchorTree.checkMember anchor path
  | "1998/254" => act_1998_254.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2002/528" => act_2002_528.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2010/91" => act_2010_91.anchorTree.checkMember anchor path
  | "2022/121" => act_2022_121.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_539_cross_anchors : crossAnchorFaults act_2008_539_lookupCross act_2008_539 = [] := by decide

private noncomputable def act_2008_561_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/600" => act_2003_600.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2009/571" => act_2009_571.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_561_cross_anchors : crossAnchorFaults act_2008_561_lookupCross act_2008_561 = [] := by decide

private noncomputable def act_2008_570_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_570_cross_anchors : crossAnchorFaults act_2008_570_lookupCross act_2008_570 = [] := by decide

private noncomputable def act_2008_583_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/564" => act_1991_564.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "2001/153" => act_2001_153.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2017/274" => act_2017_274.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_583_cross_anchors : crossAnchorFaults act_2008_583_lookupCross act_2008_583 = [] := by decide

private noncomputable def act_2008_585_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_585_cross_anchors : crossAnchorFaults act_2008_585_lookupCross act_2008_585 = [("frontmatter", "2007/355", "paragraf-62.text.pismeno-a")] := by decide

private noncomputable def act_2008_592_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_592_cross_anchors : crossAnchorFaults act_2008_592_lookupCross act_2008_592 = [("frontmatter", "2003/461", "paragraf-64.odsek-7")] := by decide

private noncomputable def act_2008_596_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/312" => act_2001_312.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_596_cross_anchors : crossAnchorFaults act_2008_596_lookupCross act_2008_596 = [("poznamky.poznamka-2", "2001/483", "paragraf-84"), ("poznamky.poznamka-3", "2001/483", "paragraf-85"), ("poznamky.poznamka-4", "2001/312", "paragraf-105")] := by decide

private noncomputable def act_2008_606_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_606_cross_anchors : crossAnchorFaults act_2008_606_lookupCross act_2008_606 = [] := by decide

private noncomputable def act_2008_607_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_607_cross_anchors : crossAnchorFaults act_2008_607_lookupCross act_2008_607 = [] := by decide

private noncomputable def act_2008_609_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2003/301" => act_2003_301.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_609_cross_anchors : crossAnchorFaults act_2008_609_lookupCross act_2008_609 = [] := by decide

private noncomputable def act_2008_632_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_632_cross_anchors : crossAnchorFaults act_2008_632_lookupCross act_2008_632 = [] := by decide

private noncomputable def act_2008_640_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_640_cross_anchors : crossAnchorFaults act_2008_640_lookupCross act_2008_640 = [] := by decide

private noncomputable def act_2009_6_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_6_cross_anchors : crossAnchorFaults act_2009_6_lookupCross act_2009_6 = [] := by decide

private noncomputable def act_2009_7_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_7_cross_anchors : crossAnchorFaults act_2009_7_lookupCross act_2009_7 = [] := by decide

end SkLaw
