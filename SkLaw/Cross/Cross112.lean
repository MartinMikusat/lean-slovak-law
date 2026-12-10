import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard139
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 112 (6 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2018_139_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_139_cross_anchors : crossAnchorFaults act_2018_139_lookupCross act_2018_139 = [] := by decide

private noncomputable def act_2018_140_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "2016/145" => act_2016_145.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | "2019/161" => act_2019_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_140_cross_anchors : crossAnchorFaults act_2018_140_lookupCross act_2018_140 = [] := by decide

private noncomputable def act_2018_141_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_141_cross_anchors : crossAnchorFaults act_2018_141_lookupCross act_2018_141 = [] := by decide

private noncomputable def act_2018_146_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/139" => act_1998_139.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_146_cross_anchors : crossAnchorFaults act_2018_146_lookupCross act_2018_146 = [] := by decide

private noncomputable def act_2018_157_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2007/461" => act_2007_461.anchorTree.checkMember anchor path
  | "2009/508" => act_2009_508.anchorTree.checkMember anchor path
  | "2016/126" => act_2016_126.anchorTree.checkMember anchor path
  | "2016/145" => act_2016_145.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | "2018/87" => act_2018_87.anchorTree.checkMember anchor path
  | "2024/292" => act_2024_292.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_157_cross_anchors : crossAnchorFaults act_2018_157_lookupCross act_2018_157 = [] := by decide

private noncomputable def act_2018_158_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2018/69" => act_2018_69.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_158_cross_anchors : crossAnchorFaults act_2018_158_lookupCross act_2018_158 = [("poznamky.poznamka-4", "2017/55", "predpis.clanok-1.clanok-9")] := by decide

end SkLaw
