import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard122
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 065 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2006_453_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/217" => act_2004_217.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2009/274" => act_2009_274.anchorTree.checkMember anchor path
  | "2010/138" => act_2010_138.anchorTree.checkMember anchor path
  | "2010/501" => act_2010_501.anchorTree.checkMember anchor path
  | "2011/297" => act_2011_297.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_453_cross_anchors : crossAnchorFaults act_2006_453_lookupCross act_2006_453 = [("poznamky.poznamka-6", "2004/217", "paragraf-2.pismeno-b.bod-8"), ("poznamky.poznamka-8", "2004/217", "paragraf-9.odsek-5"), ("poznamky.poznamka-8", "2004/217", "paragraf-20")] := by decide

private noncomputable def act_2006_483_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_483_cross_anchors : crossAnchorFaults act_2006_483_lookupCross act_2006_483 = [] := by decide

private noncomputable def act_2006_500_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_500_cross_anchors : crossAnchorFaults act_2006_500_lookupCross act_2006_500 = [] := by decide

private noncomputable def act_2006_523_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1998/314" => act_1998_314.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2004/98" => act_2004_98.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_523_cross_anchors : crossAnchorFaults act_2006_523_lookupCross act_2006_523 = [("poznamky.poznamka-1", "2002/129", "paragraf-9a")] := by decide

private noncomputable def act_2006_532_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2000/453" => act_2000_453.anchorTree.checkMember anchor path
  | "2002/121" => act_2002_121.anchorTree.checkMember anchor path
  | "2002/532" => act_2002_532.anchorTree.checkMember anchor path
  | "2006/533" => act_2006_533.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_532_cross_anchors : crossAnchorFaults act_2006_532_lookupCross act_2006_532 = [] := by decide

private noncomputable def act_2006_533_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2006/126" => act_2006_126.anchorTree.checkMember anchor path
  | "2006/388" => act_2006_388.anchorTree.checkMember anchor path
  | "2006/523" => act_2006_523.anchorTree.checkMember anchor path
  | "2006/532" => act_2006_532.anchorTree.checkMember anchor path
  | "2006/55" => act_2006_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_533_cross_anchors : crossAnchorFaults act_2006_533_lookupCross act_2006_533 = [("poznamky.poznamka-9", "2006/532", "paragraf-3.pismeno-a.bod-3.bod-3~1"), ("poznamky.poznamka-9", "2006/532", "paragraf-12.odsek-5"), ("poznamky.poznamka-14", "2006/126", "paragraf-30.odsek-5.pismeno-c"), ("poznamky.poznamka-14", "2002/488", "paragraf-11.odsek-2.pismeno-e"), ("poznamky.poznamka-14", "2002/488", "paragraf-35.odsek-1.pismeno-b"), ("poznamky.poznamka-15", "2006/126", "paragraf-30.odsek-3.pismeno-h"), ("poznamky.poznamka-16", "2006/126", "paragraf-30.odsek-5.pismeno-d")] := by decide

private noncomputable def act_2006_554_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_554_cross_anchors : crossAnchorFaults act_2006_554_lookupCross act_2006_554 = [] := by decide

private noncomputable def act_2006_579_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_579_cross_anchors : crossAnchorFaults act_2006_579_lookupCross act_2006_579 = [] := by decide

private noncomputable def act_2006_580_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_580_cross_anchors : crossAnchorFaults act_2006_580_lookupCross act_2006_580 = [] := by decide

private noncomputable def act_2006_582_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/580" => act_2006_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_582_cross_anchors : crossAnchorFaults act_2006_582_lookupCross act_2006_582 = [] := by decide

private noncomputable def act_2006_586_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_586_cross_anchors : crossAnchorFaults act_2006_586_lookupCross act_2006_586 = [] := by decide

private noncomputable def act_2006_593_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_593_cross_anchors : crossAnchorFaults act_2006_593_lookupCross act_2006_593 = [] := by decide

private noncomputable def act_2006_597_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2007/543" => act_2007_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_597_cross_anchors : crossAnchorFaults act_2006_597_lookupCross act_2006_597 = [] := by decide

private noncomputable def act_2006_599_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_599_cross_anchors : crossAnchorFaults act_2006_599_lookupCross act_2006_599 = [] := by decide

private noncomputable def act_2006_611_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/69" => act_1988_69.anchorTree.checkMember anchor path
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2004/94" => act_2004_94.anchorTree.checkMember anchor path
  | "2006/162" => act_2006_162.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2010/7" => act_2010_7.anchorTree.checkMember anchor path
  | "2014/37" => act_2014_37.anchorTree.checkMember anchor path
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_611_cross_anchors : crossAnchorFaults act_2006_611_lookupCross act_2006_611 = [] := by decide

private noncomputable def act_2006_619_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/105" => act_2004_105.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_619_cross_anchors : crossAnchorFaults act_2006_619_lookupCross act_2006_619 = [("frontmatter", "2004/105", "paragraf-44.odsek-19")] := by decide

private noncomputable def act_2006_641_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_641_cross_anchors : crossAnchorFaults act_2006_641_lookupCross act_2006_641 = [] := by decide

private noncomputable def act_2006_681_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/312" => act_2001_312.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_681_cross_anchors : crossAnchorFaults act_2006_681_lookupCross act_2006_681 = [("poznamky.poznamka-2", "2001/483", "paragraf-84"), ("poznamky.poznamka-3", "2001/483", "paragraf-85a"), ("poznamky.poznamka-4", "2001/312", "paragraf-105")] := by decide

private noncomputable def act_2006_684_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_684_cross_anchors : crossAnchorFaults act_2006_684_lookupCross act_2006_684 = [] := by decide

private noncomputable def act_2007_3_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_3_cross_anchors : crossAnchorFaults act_2007_3_lookupCross act_2007_3 = [] := by decide

private noncomputable def act_2007_17_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2005/555" => act_2005_555.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_17_cross_anchors : crossAnchorFaults act_2007_17_lookupCross act_2007_17 = [] := by decide

private noncomputable def act_2007_21_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2007/218" => act_2007_218.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_21_cross_anchors : crossAnchorFaults act_2007_21_lookupCross act_2007_21 = [] := by decide

private noncomputable def act_2007_39_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1998/178" => act_1998_178.anchorTree.checkMember anchor path
  | "1998/194" => act_1998_194.anchorTree.checkMember anchor path
  | "2002/282" => act_2002_282.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/280" => act_2003_280.anchorTree.checkMember anchor path
  | "2003/292" => act_2003_292.anchorTree.checkMember anchor path
  | "2003/293" => act_2003_293.anchorTree.checkMember anchor path
  | "2003/313" => act_2003_313.anchorTree.checkMember anchor path
  | "2004/41" => act_2004_41.anchorTree.checkMember anchor path
  | "2004/442" => act_2004_442.anchorTree.checkMember anchor path
  | "2005/15" => act_2005_15.anchorTree.checkMember anchor path
  | "2005/271" => act_2005_271.anchorTree.checkMember anchor path
  | "2009/274" => act_2009_274.anchorTree.checkMember anchor path
  | "2009/300" => act_2009_300.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2011/360" => act_2011_360.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2012/178" => act_2012_178.anchorTree.checkMember anchor path
  | "2012/377" => act_2012_377.anchorTree.checkMember anchor path
  | "2012/436" => act_2012_436.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | "2023/277" => act_2023_277.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_39_cross_anchors : crossAnchorFaults act_2007_39_lookupCross act_2007_39 = [] := by decide

private noncomputable def act_2007_49_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_49_cross_anchors : crossAnchorFaults act_2007_49_lookupCross act_2007_49 = [] := by decide

private noncomputable def act_2007_50_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2009/202" => act_2009_202.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_50_cross_anchors : crossAnchorFaults act_2007_50_lookupCross act_2007_50 = [] := by decide

end SkLaw
