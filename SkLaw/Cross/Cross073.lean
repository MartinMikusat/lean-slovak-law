import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard024
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard122
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157

/-! Generated cross-anchor shard 073 (13 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2009_8_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1964/157" => act_1964_157.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1991/564" => act_1991_564.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/241" => act_1993_241.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2001/154" => act_2001_154.anchorTree.checkMember anchor path
  | "2001/381" => act_2001_381.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/586" => act_2003_586.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/579" => act_2004_579.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/473" => act_2005_473.anchorTree.checkMember anchor path
  | "2005/93" => act_2005_93.anchorTree.checkMember anchor path
  | "2006/280" => act_2006_280.anchorTree.checkMember anchor path
  | "2006/344" => act_2006_344.anchorTree.checkMember anchor path
  | "2006/554" => act_2006_554.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/462" => act_2007_462.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2009/206" => act_2009_206.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2012/317" => act_2012_317.anchorTree.checkMember anchor path
  | "2012/56" => act_2012_56.anchorTree.checkMember anchor path
  | "2013/474" => act_2013_474.anchorTree.checkMember anchor path
  | "2013/488" => act_2013_488.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2016/45" => act_2016_45.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | "2018/134" => act_2018_134.anchorTree.checkMember anchor path
  | "2018/139" => act_2018_139.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2019/189" => act_2019_189.anchorTree.checkMember anchor path
  | "2025/150" => act_2025_150.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_8_cross_anchors : crossAnchorFaults act_2009_8_lookupCross act_2009_8 = [("poznamky.poznamka-22", "2012/56", "paragraf-21")] := by decide

private noncomputable def act_2009_9_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2012/56" => act_2012_56.anchorTree.checkMember anchor path
  | "2016/45" => act_2016_45.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_9_cross_anchors : crossAnchorFaults act_2009_9_lookupCross act_2009_9 = [("paragraf-38", "2009/8", "paragraf-128.odsek-3")] := by decide

private noncomputable def act_2009_12_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1991/520" => act_1991_520.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_12_cross_anchors : crossAnchorFaults act_2009_12_lookupCross act_2009_12 = [] := by decide

private noncomputable def act_2009_15_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_15_cross_anchors : crossAnchorFaults act_2009_15_lookupCross act_2009_15 = [] := by decide

private noncomputable def act_2009_21_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_21_cross_anchors : crossAnchorFaults act_2009_21_lookupCross act_2009_21 = [] := by decide

private noncomputable def act_2009_46_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2010/119" => act_2010_119.anchorTree.checkMember anchor path
  | "2010/67" => act_2010_67.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_46_cross_anchors : crossAnchorFaults act_2009_46_lookupCross act_2009_46 = [("poznamky.poznamka-2", "2010/119", "paragraf-5"), ("poznamky.poznamka-2a", "2010/67", "paragraf-46")] := by decide

private noncomputable def act_2009_66_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_66_cross_anchors : crossAnchorFaults act_2009_66_lookupCross act_2009_66 = [] := by decide

private noncomputable def act_2009_120_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_120_cross_anchors : crossAnchorFaults act_2009_120_lookupCross act_2009_120 = [] := by decide

private noncomputable def act_2009_122_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_122_cross_anchors : crossAnchorFaults act_2009_122_lookupCross act_2009_122 = [] := by decide

private noncomputable def act_2009_151_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_151_cross_anchors : crossAnchorFaults act_2009_151_lookupCross act_2009_151 = [] := by decide

private noncomputable def act_2009_154_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_154_cross_anchors : crossAnchorFaults act_2009_154_lookupCross act_2009_154 = [("frontmatter", "2003/461", "paragraf-11.odsek-4")] := by decide

private noncomputable def act_2009_184_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/30" => act_1992_30.anchorTree.checkMember anchor path
  | "1992/9" => act_1992_9.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/442" => act_2004_442.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2007/103" => act_2007_103.anchorTree.checkMember anchor path
  | "2007/663" => act_2007_663.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2009/317" => act_2009_317.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_184_cross_anchors : crossAnchorFaults act_2009_184_lookupCross act_2009_184 = [("poznamky.poznamka-10", "2008/245", "paragraf-132.odsek-5.pismeno-d"), ("poznamky.poznamka-15", "2008/245", "paragraf-43.odsek-12"), ("poznamky.poznamka-22", "2008/245", "paragraf-43.odsek-5")] := by decide

private noncomputable def act_2009_185_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2016/315" => act_2016_315.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_185_cross_anchors : crossAnchorFaults act_2009_185_lookupCross act_2009_185 = [("poznamky.poznamka-31c", "2005/172", "paragraf-26.odsek-5.pismeno-g")] := by decide

end SkLaw
