import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard122
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard151
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 126 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2022_327_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2003/600" => act_2003_600.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2014/103" => act_2014_103.anchorTree.checkMember anchor path
  | "2022/222" => act_2022_222.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_327_cross_anchors : crossAnchorFaults act_2022_327_lookupCross act_2022_327 = [("poznamky.poznamka-17", "2008/447", "paragraf-2.odsek-3")] := by decide

private noncomputable def act_2022_329_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_329_cross_anchors : crossAnchorFaults act_2022_329_lookupCross act_2022_329 = [] := by decide

private noncomputable def act_2022_332_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2022/265" => act_2022_265.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_332_cross_anchors : crossAnchorFaults act_2022_332_lookupCross act_2022_332 = [] := by decide

private noncomputable def act_2022_333_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_333_cross_anchors : crossAnchorFaults act_2022_333_lookupCross act_2022_333 = [("frontmatter", "2019/95", "paragraf-31.odsek-1.pismeno-n")] := by decide

private noncomputable def act_2022_344_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2013/162" => act_2013_162.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2018/382" => act_2018_382.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_344_cross_anchors : crossAnchorFaults act_2022_344_lookupCross act_2022_344 = [] := by decide

private noncomputable def act_2022_345_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_345_cross_anchors : crossAnchorFaults act_2022_345_lookupCross act_2022_345 = [] := by decide

private noncomputable def act_2022_347_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2006/387" => act_2006_387.anchorTree.checkMember anchor path
  | "2009/508" => act_2009_508.anchorTree.checkMember anchor path
  | "2016/1" => act_2016_1.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_347_cross_anchors : crossAnchorFaults act_2022_347_lookupCross act_2022_347 = [] := by decide

private noncomputable def act_2022_351_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2004/22" => act_2004_22.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2009/514" => act_2009_514.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_351_cross_anchors : crossAnchorFaults act_2022_351_lookupCross act_2022_351 = [] := by decide

private noncomputable def act_2022_368_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2020/78" => act_2020_78.anchorTree.checkMember anchor path
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_368_cross_anchors : crossAnchorFaults act_2022_368_lookupCross act_2022_368 = [] := by decide

private noncomputable def act_2022_376_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_376_cross_anchors : crossAnchorFaults act_2022_376_lookupCross act_2022_376 = [("poznamky.poznamka-7", "2008/447", "paragraf-11.odsek-11"), ("poznamky.poznamka-8", "2008/447", "paragraf-11.odsek-1.pismeno-g"), ("poznamky.poznamka-14", "1998/253", "paragraf-23b.odsek-1.pismeno-d.bod-16")] := by decide

private noncomputable def act_2022_385_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2020/78" => act_2020_78.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_385_cross_anchors : crossAnchorFaults act_2022_385_lookupCross act_2022_385 = [] := by decide

private noncomputable def act_2022_395_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2014/180" => act_2014_180.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_395_cross_anchors : crossAnchorFaults act_2022_395_lookupCross act_2022_395 = [] := by decide

private noncomputable def act_2022_417_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2019/231" => act_2019_231.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_417_cross_anchors : crossAnchorFaults act_2022_417_lookupCross act_2022_417 = [] := by decide

private noncomputable def act_2022_424_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/757" => act_2004_757.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_424_cross_anchors : crossAnchorFaults act_2022_424_lookupCross act_2022_424 = [] := by decide

private noncomputable def act_2022_425_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2013/71" => act_2013_71.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_425_cross_anchors : crossAnchorFaults act_2022_425_lookupCross act_2022_425 = [] := by decide

private noncomputable def act_2022_431_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | "2022/286" => act_2022_286.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_431_cross_anchors : crossAnchorFaults act_2022_431_lookupCross act_2022_431 = [] := by decide

private noncomputable def act_2022_435_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2017/280" => act_2017_280.anchorTree.checkMember anchor path
  | "2019/449" => act_2019_449.anchorTree.checkMember anchor path
  | "2022/436" => act_2022_436.anchorTree.checkMember anchor path
  | "2023/120" => act_2023_120.anchorTree.checkMember anchor path
  | "2023/3" => act_2023_3.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_435_cross_anchors : crossAnchorFaults act_2022_435_lookupCross act_2022_435 = [] := by decide

private noncomputable def act_2022_436_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2009/313" => act_2009_313.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | "2012/18" => act_2012_18.anchorTree.checkMember anchor path
  | "2012/20" => act_2012_20.anchorTree.checkMember anchor path
  | "2017/280" => act_2017_280.anchorTree.checkMember anchor path
  | "2019/449" => act_2019_449.anchorTree.checkMember anchor path
  | "2022/236" => act_2022_236.anchorTree.checkMember anchor path
  | "2022/435" => act_2022_435.anchorTree.checkMember anchor path
  | "2023/248" => act_2023_248.anchorTree.checkMember anchor path
  | "2023/3" => act_2023_3.anchorTree.checkMember anchor path
  | "2024/292" => act_2024_292.anchorTree.checkMember anchor path
  | "2024/91" => act_2024_91.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_436_cross_anchors : crossAnchorFaults act_2022_436_lookupCross act_2022_436 = [] := by decide

private noncomputable def act_2022_443_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2022/151" => act_2022_151.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_443_cross_anchors : crossAnchorFaults act_2022_443_lookupCross act_2022_443 = [] := by decide

private noncomputable def act_2022_445_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2004/755" => act_2004_755.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_445_cross_anchors : crossAnchorFaults act_2022_445_lookupCross act_2022_445 = [] := by decide

private noncomputable def act_2022_446_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_446_cross_anchors : crossAnchorFaults act_2022_446_lookupCross act_2022_446 = [] := by decide

private noncomputable def act_2022_461_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2012/266" => act_2012_266.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_461_cross_anchors : crossAnchorFaults act_2022_461_lookupCross act_2022_461 = [] := by decide

private noncomputable def act_2022_464_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2022/312" => act_2022_312.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_464_cross_anchors : crossAnchorFaults act_2022_464_lookupCross act_2022_464 = [] := by decide

private noncomputable def act_2022_465_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2015/423" => act_2015_423.anchorTree.checkMember anchor path
  | "2017/18" => act_2017_18.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_465_cross_anchors : crossAnchorFaults act_2022_465_lookupCross act_2022_465 = [("paragraf-1.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-5"), ("paragraf-1.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-8"), ("paragraf-2.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-6"), ("paragraf-2.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-6"), ("poznamky.poznamka-1", "2017/18", "paragraf-12.odsek-16.pismeno-c.bod-1"), ("poznamky.poznamka-2", "2017/18", "paragraf-12.odsek-16.pismeno-c.bod-2"), ("poznamky.poznamka-3", "2017/18", "paragraf-12.odsek-16.pismeno-c.bod-3")] := by decide

private noncomputable def act_2022_474_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_474_cross_anchors : crossAnchorFaults act_2022_474_lookupCross act_2022_474 = [] := by decide

end SkLaw
