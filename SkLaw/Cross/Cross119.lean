import SkLaw.Basic
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard146
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard151

/-! Generated cross-anchor shard 119 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2020_78_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2016/272" => act_2016_272.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2021/547" => act_2021_547.anchorTree.checkMember anchor path
  | "2022/385" => act_2022_385.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_78_cross_anchors : crossAnchorFaults act_2020_78_lookupCross act_2020_78 = [("paragraf-31.odsek-3", "2019/95", "paragraf-15.odsek-2.pismeno-d.bod-1"), ("paragraf-31.odsek-5", "2019/95", "paragraf-15.odsek-2.pismeno-d.bod-1")] := by decide

private noncomputable def act_2020_100_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2019/223" => act_2019_223.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_100_cross_anchors : crossAnchorFaults act_2020_100_lookupCross act_2020_100 = [] := by decide

private noncomputable def act_2020_101_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_101_cross_anchors : crossAnchorFaults act_2020_101_lookupCross act_2020_101 = [] := by decide

private noncomputable def act_2020_103_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "2003/600" => act_2003_600.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2010/544" => act_2010_544.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_103_cross_anchors : crossAnchorFaults act_2020_103_lookupCross act_2020_103 = [] := by decide

private noncomputable def act_2020_104_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2020/67" => act_2020_67.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_104_cross_anchors : crossAnchorFaults act_2020_104_lookupCross act_2020_104 = [] := by decide

private noncomputable def act_2020_112_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_112_cross_anchors : crossAnchorFaults act_2020_112_lookupCross act_2020_112 = [] := by decide

private noncomputable def act_2020_131_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_131_cross_anchors : crossAnchorFaults act_2020_131_lookupCross act_2020_131 = [] := by decide

private noncomputable def act_2020_146_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_146_cross_anchors : crossAnchorFaults act_2020_146_lookupCross act_2020_146 = [] := by decide

private noncomputable def act_2020_149_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_149_cross_anchors : crossAnchorFaults act_2020_149_lookupCross act_2020_149 = [] := by decide

private noncomputable def act_2020_159_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_159_cross_anchors : crossAnchorFaults act_2020_159_lookupCross act_2020_159 = [] := by decide

private noncomputable def act_2020_160_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_160_cross_anchors : crossAnchorFaults act_2020_160_lookupCross act_2020_160 = [] := by decide

private noncomputable def act_2020_161_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_161_cross_anchors : crossAnchorFaults act_2020_161_lookupCross act_2020_161 = [] := by decide

private noncomputable def act_2020_162_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_162_cross_anchors : crossAnchorFaults act_2020_162_lookupCross act_2020_162 = [] := by decide

private noncomputable def act_2020_163_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_163_cross_anchors : crossAnchorFaults act_2020_163_lookupCross act_2020_163 = [] := by decide

private noncomputable def act_2020_174_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_174_cross_anchors : crossAnchorFaults act_2020_174_lookupCross act_2020_174 = [("paragraf-1.odsek-1", "2003/601", "paragraf-5.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2020_179_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_179_cross_anchors : crossAnchorFaults act_2020_179_lookupCross act_2020_179 = [] := by decide

private noncomputable def act_2020_182_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_182_cross_anchors : crossAnchorFaults act_2020_182_lookupCross act_2020_182 = [] := by decide

private noncomputable def act_2020_183_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_183_cross_anchors : crossAnchorFaults act_2020_183_lookupCross act_2020_183 = [] := by decide

private noncomputable def act_2020_193_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_193_cross_anchors : crossAnchorFaults act_2020_193_lookupCross act_2020_193 = [] := by decide

private noncomputable def act_2020_228_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2013/474" => act_2013_474.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_228_cross_anchors : crossAnchorFaults act_2020_228_lookupCross act_2020_228 = [] := by decide

private noncomputable def act_2020_237_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_237_cross_anchors : crossAnchorFaults act_2020_237_lookupCross act_2020_237 = [] := by decide

private noncomputable def act_2020_244_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_244_cross_anchors : crossAnchorFaults act_2020_244_lookupCross act_2020_244 = [] := by decide

private noncomputable def act_2020_245_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_245_cross_anchors : crossAnchorFaults act_2020_245_lookupCross act_2020_245 = [] := by decide

private noncomputable def act_2020_246_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_246_cross_anchors : crossAnchorFaults act_2020_246_lookupCross act_2020_246 = [] := by decide

private noncomputable def act_2020_247_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_247_cross_anchors : crossAnchorFaults act_2020_247_lookupCross act_2020_247 = [] := by decide

end SkLaw
