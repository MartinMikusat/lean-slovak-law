import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard064
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard151
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157

/-! Generated cross-anchor shard 090 (10 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2013_106_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_106_cross_anchors : crossAnchorFaults act_2013_106_lookupCross act_2013_106 = [] := by decide

private noncomputable def act_2013_119_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2013/94" => act_2013_94.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_119_cross_anchors : crossAnchorFaults act_2013_119_lookupCross act_2013_119 = [] := by decide

private noncomputable def act_2013_123_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_123_cross_anchors : crossAnchorFaults act_2013_123_lookupCross act_2013_123 = [] := by decide

private noncomputable def act_2013_133_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2002/128" => act_2002_128.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2018/60" => act_2018_60.anchorTree.checkMember anchor path
  | "2023/53" => act_2023_53.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | "2025/83" => act_2025_83.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_133_cross_anchors : crossAnchorFaults act_2013_133_lookupCross act_2013_133 = [] := by decide

private noncomputable def act_2013_137_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2013/94" => act_2013_94.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_137_cross_anchors : crossAnchorFaults act_2013_137_lookupCross act_2013_137 = [] := by decide

private noncomputable def act_2013_138_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2013/94" => act_2013_94.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_138_cross_anchors : crossAnchorFaults act_2013_138_lookupCross act_2013_138 = [] := by decide

private noncomputable def act_2013_139_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_139_cross_anchors : crossAnchorFaults act_2013_139_lookupCross act_2013_139 = [] := by decide

private noncomputable def act_2013_147_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2006/392" => act_2006_392.anchorTree.checkMember anchor path
  | "2006/395" => act_2006_395.anchorTree.checkMember anchor path
  | "2006/396" => act_2006_396.anchorTree.checkMember anchor path
  | "2007/356" => act_2007_356.anchorTree.checkMember anchor path
  | "2009/508" => act_2009_508.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_147_cross_anchors : crossAnchorFaults act_2013_147_lookupCross act_2013_147 = [] := by decide

private noncomputable def act_2013_150_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1992/138" => act_1992_138.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2002/532" => act_2002_532.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2005/555" => act_2005_555.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2010/443" => act_2010_443.anchorTree.checkMember anchor path
  | "2011/260" => act_2011_260.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/246" => act_2015_246.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_150_cross_anchors : crossAnchorFaults act_2013_150_lookupCross act_2013_150 = [("poznamky.poznamka-7", "1993/182", "paragraf-2.odsek-4"), ("poznamky.poznamka-7", "1993/182", "paragraf-2.odsek-5"), ("poznamky.poznamka-8a", "2010/443", "paragraf-2.odsek-1.pismeno-p"), ("poznamky.poznamka-13a", "2010/443", "paragraf-7.pismeno-f"), ("poznamky.poznamka-15ba", "2010/443", "paragraf-8.odsek-16"), ("poznamky.poznamka-18", "2008/447", "paragraf-2.odsek-3"), ("poznamky.poznamka-32", "2010/443", "paragraf-3.pismeno-c"), ("poznamky.poznamka-33a", "2010/443", "paragraf-2.odsek-1.pismeno-o.bod-4"), ("poznamky.poznamka-33a", "2010/443", "paragraf-2.odsek-1.pismeno-o.bod-5")] := by decide

private noncomputable def act_2013_152_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2007/543" => act_2007_543.anchorTree.checkMember anchor path
  | "2012/18" => act_2012_18.anchorTree.checkMember anchor path
  | "2012/20" => act_2012_20.anchorTree.checkMember anchor path
  | "2017/280" => act_2017_280.anchorTree.checkMember anchor path
  | "2022/435" => act_2022_435.anchorTree.checkMember anchor path
  | "2022/436" => act_2022_436.anchorTree.checkMember anchor path
  | "2023/120" => act_2023_120.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_152_cross_anchors : crossAnchorFaults act_2013_152_lookupCross act_2013_152 = [] := by decide

end SkLaw
