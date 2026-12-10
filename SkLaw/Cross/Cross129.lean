import SkLaw.Basic
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard153

/-! Generated cross-anchor shard 129 (12 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2023_192_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/300" => act_1993_300.anchorTree.checkMember anchor path
  | "1993/40" => act_1993_40.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1995/301" => act_1995_301.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2001/153" => act_2001_153.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/475" => act_2005_475.anchorTree.checkMember anchor path
  | "2010/151" => act_2010_151.anchorTree.checkMember anchor path
  | "2011/383" => act_2011_383.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2014/292" => act_2014_292.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2022/121" => act_2022_121.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_192_cross_anchors : crossAnchorFaults act_2023_192_lookupCross act_2023_192 = [] := by decide

private noncomputable def act_2023_196_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_196_cross_anchors : crossAnchorFaults act_2023_196_lookupCross act_2023_196 = [] := by decide

private noncomputable def act_2023_207_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/87" => act_1995_87.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2013/21" => act_2013_21.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_207_cross_anchors : crossAnchorFaults act_2023_207_lookupCross act_2023_207 = [("paragraf-9.odsek-10", "2012/251", "paragraf-17f.odsek-10")] := by decide

private noncomputable def act_2023_208_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_208_cross_anchors : crossAnchorFaults act_2023_208_lookupCross act_2023_208 = [("paragraf-19.odsek-8", "2012/251", "paragraf-17f.odsek-10")] := by decide

private noncomputable def act_2023_209_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_209_cross_anchors : crossAnchorFaults act_2023_209_lookupCross act_2023_209 = [] := by decide

private noncomputable def act_2023_213_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2023/183" => act_2023_183.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_213_cross_anchors : crossAnchorFaults act_2023_213_lookupCross act_2023_213 = [] := by decide

private noncomputable def act_2023_220_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_220_cross_anchors : crossAnchorFaults act_2023_220_lookupCross act_2023_220 = [] := by decide

private noncomputable def act_2023_230_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_230_cross_anchors : crossAnchorFaults act_2023_230_lookupCross act_2023_230 = [] := by decide

private noncomputable def act_2023_248_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2013/39" => act_2013_39.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2023/146" => act_2023_146.anchorTree.checkMember anchor path
  | "2023/249" => act_2023_249.anchorTree.checkMember anchor path
  | "2023/256" => act_2023_256.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_248_cross_anchors : crossAnchorFaults act_2023_248_lookupCross act_2023_248 = [] := by decide

private noncomputable def act_2023_249_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2013/39" => act_2013_39.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2023/146" => act_2023_146.anchorTree.checkMember anchor path
  | "2023/248" => act_2023_248.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_249_cross_anchors : crossAnchorFaults act_2023_249_lookupCross act_2023_249 = [] := by decide

private noncomputable def act_2023_250_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2023/146" => act_2023_146.anchorTree.checkMember anchor path
  | "2023/249" => act_2023_249.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_250_cross_anchors : crossAnchorFaults act_2023_250_lookupCross act_2023_250 = [] := by decide

private noncomputable def act_2023_251_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2010/67" => act_2010_67.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2016/77" => act_2016_77.anchorTree.checkMember anchor path
  | "2023/146" => act_2023_146.anchorTree.checkMember anchor path
  | "2023/248" => act_2023_248.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_251_cross_anchors : crossAnchorFaults act_2023_251_lookupCross act_2023_251 = [] := by decide

end SkLaw
