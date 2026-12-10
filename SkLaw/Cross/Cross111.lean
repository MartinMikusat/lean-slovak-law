import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141

/-! Generated cross-anchor shard 111 (2 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2018_137_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "2001/381" => act_2001_381.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_137_cross_anchors : crossAnchorFaults act_2018_137_lookupCross act_2018_137 = [] := by decide

private noncomputable def act_2018_138_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "2001/381" => act_2001_381.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_138_cross_anchors : crossAnchorFaults act_2018_138_lookupCross act_2018_138 = [] := by decide

end SkLaw
