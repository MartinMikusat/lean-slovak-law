import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard145

/-! Generated cross-anchor shard 110 (6 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2018_131_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_131_cross_anchors : crossAnchorFaults act_2018_131_lookupCross act_2018_131 = [] := by decide

private noncomputable def act_2018_132_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/9" => act_2009_9.anchorTree.checkMember anchor path
  | "2012/56" => act_2012_56.anchorTree.checkMember anchor path
  | "2016/45" => act_2016_45.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_132_cross_anchors : crossAnchorFaults act_2018_132_lookupCross act_2018_132 = [("poznamky.poznamka-21", "2009/9", "paragraf-1"), ("poznamky.poznamka-24", "2012/56", "paragraf-30.odsek-1.pismeno-f")] := by decide

private noncomputable def act_2018_133_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_133_cross_anchors : crossAnchorFaults act_2018_133_lookupCross act_2018_133 = [] := by decide

private noncomputable def act_2018_134_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "2006/387" => act_2006_387.anchorTree.checkMember anchor path
  | "2006/554" => act_2006_554.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2010/131" => act_2010_131.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | "2020/30" => act_2020_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_134_cross_anchors : crossAnchorFaults act_2018_134_lookupCross act_2018_134 = [] := by decide

private noncomputable def act_2018_135_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/462" => act_2007_462.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_135_cross_anchors : crossAnchorFaults act_2018_135_lookupCross act_2018_135 = [] := by decide

private noncomputable def act_2018_136_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_136_cross_anchors : crossAnchorFaults act_2018_136_lookupCross act_2018_136 = [] := by decide

end SkLaw
