import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard064
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard151
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard154
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157

/-! Generated cross-anchor shard 135 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2024_367_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/319" => act_2002_319.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2015/128" => act_2015_128.anchorTree.checkMember anchor path
  | "2018/60" => act_2018_60.anchorTree.checkMember anchor path
  | "2018/69" => act_2018_69.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_367_cross_anchors : crossAnchorFaults act_2024_367_lookupCross act_2024_367 = [] := by decide

private noncomputable def act_2024_376_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2010/296" => act_2010_296.anchorTree.checkMember anchor path
  | "2013/153" => act_2013_153.anchorTree.checkMember anchor path
  | "2018/112" => act_2018_112.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_376_cross_anchors : crossAnchorFaults act_2024_376_lookupCross act_2024_376 = [("poznamky.poznamka-10", "2008/448", "paragraf-105a.odsek-2.pismeno-d.bod-4")] := by decide

private noncomputable def act_2024_382_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2022/312" => act_2022_312.anchorTree.checkMember anchor path
  | "2022/464" => act_2022_464.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_382_cross_anchors : crossAnchorFaults act_2024_382_lookupCross act_2024_382 = [] := by decide

private noncomputable def act_2024_384_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2015/423" => act_2015_423.anchorTree.checkMember anchor path
  | "2023/463" => act_2023_463.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_384_cross_anchors : crossAnchorFaults act_2024_384_lookupCross act_2024_384 = [("paragraf-3.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-5"), ("paragraf-3.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-8"), ("paragraf-5.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-6"), ("paragraf-5.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-7")] := by decide

private noncomputable def act_2024_386_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_386_cross_anchors : crossAnchorFaults act_2024_386_lookupCross act_2024_386 = [("paragraf-1.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-6"), ("paragraf-1.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-7")] := by decide

private noncomputable def act_2024_389_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_389_cross_anchors : crossAnchorFaults act_2024_389_lookupCross act_2024_389 = [] := by decide

private noncomputable def act_2024_392_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_392_cross_anchors : crossAnchorFaults act_2024_392_lookupCross act_2024_392 = [] := by decide

private noncomputable def act_2024_404_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2014/103" => act_2014_103.anchorTree.checkMember anchor path
  | "2019/138" => act_2019_138.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_404_cross_anchors : crossAnchorFaults act_2024_404_lookupCross act_2024_404 = [("paragraf-1.odsek-1", "2019/138", "paragraf-30.odsek-1.pismeno-e"), ("paragraf-1.odsek-2", "2019/138", "paragraf-30.odsek-1.pismeno-e")] := by decide

private noncomputable def act_2024_405_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2024/292" => act_2024_292.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_405_cross_anchors : crossAnchorFaults act_2024_405_lookupCross act_2024_405 = [] := by decide

private noncomputable def act_2024_418_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2013/474" => act_2013_474.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_418_cross_anchors : crossAnchorFaults act_2024_418_lookupCross act_2024_418 = [] := by decide

private noncomputable def act_2024_425_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_425_cross_anchors : crossAnchorFaults act_2024_425_lookupCross act_2024_425 = [] := by decide

private noncomputable def act_2024_426_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_426_cross_anchors : crossAnchorFaults act_2024_426_lookupCross act_2024_426 = [] := by decide

private noncomputable def act_2024_427_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2013/153" => act_2013_153.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_427_cross_anchors : crossAnchorFaults act_2024_427_lookupCross act_2024_427 = [] := by decide

private noncomputable def act_2024_434_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2013/153" => act_2013_153.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_434_cross_anchors : crossAnchorFaults act_2024_434_lookupCross act_2024_434 = [] := by decide

private noncomputable def act_2025_3_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2023/332" => act_2023_332.anchorTree.checkMember anchor path
  | _ => false
theorem act_2025_3_cross_anchors : crossAnchorFaults act_2025_3_lookupCross act_2025_3 = [] := by decide

private noncomputable def act_2025_15_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1996/18" => act_1996_18.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | _ => false
theorem act_2025_15_cross_anchors : crossAnchorFaults act_2025_15_lookupCross act_2025_15 = [] := by decide

private noncomputable def act_2025_25_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/377" => act_1990_377.anchorTree.checkMember anchor path
  | "1992/124" => act_1992_124.anchorTree.checkMember anchor path
  | "1992/138" => act_1992_138.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2013/39" => act_2013_39.anchorTree.checkMember anchor path
  | "2014/58" => act_2014_58.anchorTree.checkMember anchor path
  | "2015/447" => act_2015_447.anchorTree.checkMember anchor path
  | "2021/487" => act_2021_487.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | _ => false
theorem act_2025_25_cross_anchors : crossAnchorFaults act_2025_25_lookupCross act_2025_25 = [] := by decide

private noncomputable def act_2025_42_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | _ => false
theorem act_2025_42_cross_anchors : crossAnchorFaults act_2025_42_lookupCross act_2025_42 = [] := by decide

private noncomputable def act_2025_45_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/647" => act_2007_647.anchorTree.checkMember anchor path
  | _ => false
theorem act_2025_45_cross_anchors : crossAnchorFaults act_2025_45_lookupCross act_2025_45 = [] := by decide

private noncomputable def act_2025_51_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2024/376" => act_2024_376.anchorTree.checkMember anchor path
  | _ => false
theorem act_2025_51_cross_anchors : crossAnchorFaults act_2025_51_lookupCross act_2025_51 = [] := by decide

private noncomputable def act_2025_59_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2025_59_cross_anchors : crossAnchorFaults act_2025_59_lookupCross act_2025_59 = [] := by decide

private noncomputable def act_2025_60_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2025_60_cross_anchors : crossAnchorFaults act_2025_60_lookupCross act_2025_60 = [] := by decide

private noncomputable def act_2025_62_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | _ => false
theorem act_2025_62_cross_anchors : crossAnchorFaults act_2025_62_lookupCross act_2025_62 = [] := by decide

private noncomputable def act_2025_64_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2011/363" => act_2011_363.anchorTree.checkMember anchor path
  | "2023/522" => act_2023_522.anchorTree.checkMember anchor path
  | _ => false
theorem act_2025_64_cross_anchors : crossAnchorFaults act_2025_64_lookupCross act_2025_64 = [] := by decide

private noncomputable def act_2025_65_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2020/78" => act_2020_78.anchorTree.checkMember anchor path
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | _ => false
theorem act_2025_65_cross_anchors : crossAnchorFaults act_2025_65_lookupCross act_2025_65 = [] := by decide

end SkLaw
