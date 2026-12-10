import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard116
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard147
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard151
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard154

/-! Generated cross-anchor shard 131 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2023_376_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_376_cross_anchors : crossAnchorFaults act_2023_376_lookupCross act_2023_376 = [] := by decide

private noncomputable def act_2023_378_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_378_cross_anchors : crossAnchorFaults act_2023_378_lookupCross act_2023_378 = [] := by decide

private noncomputable def act_2023_380_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2021/170" => act_2021_170.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_380_cross_anchors : crossAnchorFaults act_2023_380_lookupCross act_2023_380 = [] := by decide

private noncomputable def act_2023_383_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_383_cross_anchors : crossAnchorFaults act_2023_383_lookupCross act_2023_383 = [("paragraf-5.odsek-1", "2011/404", "paragraf-17.odsek-8.pismeno-c")] := by decide

private noncomputable def act_2023_386_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_386_cross_anchors : crossAnchorFaults act_2023_386_lookupCross act_2023_386 = [] := by decide

private noncomputable def act_2023_392_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/300" => act_2009_300.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_392_cross_anchors : crossAnchorFaults act_2023_392_lookupCross act_2023_392 = [] := by decide

private noncomputable def act_2023_397_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_397_cross_anchors : crossAnchorFaults act_2023_397_lookupCross act_2023_397 = [] := by decide

private noncomputable def act_2023_401_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2020/78" => act_2020_78.anchorTree.checkMember anchor path
  | "2021/547" => act_2021_547.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_401_cross_anchors : crossAnchorFaults act_2023_401_lookupCross act_2023_401 = [("frontmatter", "2019/95", "paragraf-31.odsek-1.pismeno-g.bod-2"), ("paragraf-1.odsek-1.pismeno-d", "2019/95", "paragraf-15.odsek-4.pismeno-d"), ("paragraf-2.odsek-1.pismeno-x.bod-1.bod-4a", "2019/95", "paragraf-15.odsek-4.pismeno-f"), ("paragraf-2.odsek-1.pismeno-ae.bod-4", "2019/95", "paragraf-15.odsek-4.pismeno-f"), ("paragraf-2.odsek-1.pismeno-af.bod-3", "2019/95", "paragraf-15.odsek-4.pismeno-f"), ("paragraf-3.odsek-2.pismeno-f", "2019/95", "paragraf-15.odsek-4.pismeno-e"), ("paragraf-3.odsek-3", "2019/95", "paragraf-15.odsek-4.pismeno-e"), ("paragraf-3.odsek-4.pismeno-d", "2019/95", "paragraf-15.odsek-4.pismeno-e"), ("paragraf-4.odsek-5", "2019/95", "paragraf-15.odsek-4.pismeno-d"), ("paragraf-4.odsek-5", "2019/95", "paragraf-15.odsek-4.pismeno-d.bod-3"), ("paragraf-4.odsek-5", "2019/95", "paragraf-15.odsek-4.pismeno-d.bod-4")] := by decide

private noncomputable def act_2023_425_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2013/402" => act_2013_402.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_425_cross_anchors : crossAnchorFaults act_2023_425_lookupCross act_2023_425 = [] := by decide

private noncomputable def act_2023_427_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_427_cross_anchors : crossAnchorFaults act_2023_427_lookupCross act_2023_427 = [] := by decide

private noncomputable def act_2023_428_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_428_cross_anchors : crossAnchorFaults act_2023_428_lookupCross act_2023_428 = [] := by decide

private noncomputable def act_2023_429_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_429_cross_anchors : crossAnchorFaults act_2023_429_lookupCross act_2023_429 = [] := by decide

private noncomputable def act_2023_432_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_432_cross_anchors : crossAnchorFaults act_2023_432_lookupCross act_2023_432 = [] := by decide

private noncomputable def act_2023_434_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_434_cross_anchors : crossAnchorFaults act_2023_434_lookupCross act_2023_434 = [] := by decide

private noncomputable def act_2023_440_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_440_cross_anchors : crossAnchorFaults act_2023_440_lookupCross act_2023_440 = [] := by decide

private noncomputable def act_2023_451_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_451_cross_anchors : crossAnchorFaults act_2023_451_lookupCross act_2023_451 = [] := by decide

private noncomputable def act_2023_452_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_452_cross_anchors : crossAnchorFaults act_2023_452_lookupCross act_2023_452 = [] := by decide

private noncomputable def act_2023_461_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_461_cross_anchors : crossAnchorFaults act_2023_461_lookupCross act_2023_461 = [] := by decide

private noncomputable def act_2023_463_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2015/423" => act_2015_423.anchorTree.checkMember anchor path
  | "2022/465" => act_2022_465.anchorTree.checkMember anchor path
  | "2023/19" => act_2023_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_463_cross_anchors : crossAnchorFaults act_2023_463_lookupCross act_2023_463 = [("paragraf-3.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-5"), ("paragraf-3.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-8"), ("paragraf-5.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-6"), ("paragraf-5.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-7")] := by decide

private noncomputable def act_2023_472_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_472_cross_anchors : crossAnchorFaults act_2023_472_lookupCross act_2023_472 = [] := by decide

private noncomputable def act_2023_475_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2022/312" => act_2022_312.anchorTree.checkMember anchor path
  | "2022/464" => act_2022_464.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_475_cross_anchors : crossAnchorFaults act_2023_475_lookupCross act_2023_475 = [] := by decide

private noncomputable def act_2023_477_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_477_cross_anchors : crossAnchorFaults act_2023_477_lookupCross act_2023_477 = [] := by decide

private noncomputable def act_2023_493_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_493_cross_anchors : crossAnchorFaults act_2023_493_lookupCross act_2023_493 = [] := by decide

private noncomputable def act_2023_497_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_497_cross_anchors : crossAnchorFaults act_2023_497_lookupCross act_2023_497 = [] := by decide

private noncomputable def act_2023_507_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2011/203" => act_2011_203.anchorTree.checkMember anchor path
  | "2012/442" => act_2012_442.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_507_cross_anchors : crossAnchorFaults act_2023_507_lookupCross act_2023_507 = [] := by decide

end SkLaw
