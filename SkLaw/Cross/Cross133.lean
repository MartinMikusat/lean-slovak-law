import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard139
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard151
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 133 (12 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2024_121_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2006/125" => act_2006_125.anchorTree.checkMember anchor path
  | "2006/355" => act_2006_355.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2018/87" => act_2018_87.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_121_cross_anchors : crossAnchorFaults act_2024_121_lookupCross act_2024_121 = [] := by decide

private noncomputable def act_2024_134_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_134_cross_anchors : crossAnchorFaults act_2024_134_lookupCross act_2024_134 = [] := by decide

private noncomputable def act_2024_137_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | "2022/431" => act_2022_431.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_137_cross_anchors : crossAnchorFaults act_2024_137_lookupCross act_2024_137 = [("paragraf-1.odsek-3", "2021/452", "paragraf-25.odsek-1.pismeno-a")] := by decide

private noncomputable def act_2024_142_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1995/180" => act_1995_180.anchorTree.checkMember anchor path
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "2003/514" => act_2003_514.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2004/492" => act_2004_492.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2013/97" => act_2013_97.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2015/282" => act_2015_282.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2021/371" => act_2021_371.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_142_cross_anchors : crossAnchorFaults act_2024_142_lookupCross act_2024_142 = [] := by decide

private noncomputable def act_2024_146_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2022/312" => act_2022_312.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_146_cross_anchors : crossAnchorFaults act_2024_146_lookupCross act_2024_146 = [] := by decide

private noncomputable def act_2024_147_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2023/208" => act_2023_208.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_147_cross_anchors : crossAnchorFaults act_2024_147_lookupCross act_2024_147 = [("paragraf-2.odsek-1.pismeno-h", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-2"), ("paragraf-2.odsek-1.pismeno-i", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-4"), ("paragraf-2.odsek-1.pismeno-i", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-6"), ("paragraf-2.odsek-1.pismeno-i", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-7"), ("paragraf-19.odsek-2", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-4"), ("paragraf-19.odsek-2", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-6"), ("paragraf-19.odsek-2", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-7")] := by decide

private noncomputable def act_2024_149_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_149_cross_anchors : crossAnchorFaults act_2024_149_lookupCross act_2024_149 = [] := by decide

private noncomputable def act_2024_150_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_150_cross_anchors : crossAnchorFaults act_2024_150_lookupCross act_2024_150 = [] := by decide

private noncomputable def act_2024_151_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2008/259" => act_2008_259.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_151_cross_anchors : crossAnchorFaults act_2024_151_lookupCross act_2024_151 = [] := by decide

private noncomputable def act_2024_152_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2024/142" => act_2024_142.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_152_cross_anchors : crossAnchorFaults act_2024_152_lookupCross act_2024_152 = [] := by decide

private noncomputable def act_2024_153_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "2009/300" => act_2009_300.anchorTree.checkMember anchor path
  | "2010/3" => act_2010_3.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_153_cross_anchors : crossAnchorFaults act_2024_153_lookupCross act_2024_153 = [] := by decide

private noncomputable def act_2024_154_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2012/235" => act_2012_235.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2012/414" => act_2012_414.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2023/207" => act_2023_207.anchorTree.checkMember anchor path
  | _ => false
theorem act_2024_154_cross_anchors : crossAnchorFaults act_2024_154_lookupCross act_2024_154 = [("paragraf-8.odsek-9.pismeno-b.bod-4", "2012/250", "paragraf-12.odsek-7.pismeno-a"), ("paragraf-39.odsek-4", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-3"), ("paragraf-39.odsek-4", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-5"), ("paragraf-39.odsek-4", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-8")] := by decide

end SkLaw
