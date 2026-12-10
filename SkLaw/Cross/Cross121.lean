import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard146
import SkLaw.Acts.Shard147

/-! Generated cross-anchor shard 121 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2021_41_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2003/548" => act_2003_548.anchorTree.checkMember anchor path
  | "2005/543" => act_2005_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_41_cross_anchors : crossAnchorFaults act_2021_41_lookupCross act_2021_41 = [] := by decide

private noncomputable def act_2021_56_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_56_cross_anchors : crossAnchorFaults act_2021_56_lookupCross act_2021_56 = [] := by decide

private noncomputable def act_2021_70_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2016/272" => act_2016_272.anchorTree.checkMember anchor path
  | "2020/78" => act_2020_78.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_70_cross_anchors : crossAnchorFaults act_2021_70_lookupCross act_2021_70 = [("frontmatter", "2013/305", "paragraf-59.odsek-1.pismeno-k")] := by decide

private noncomputable def act_2021_88_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_88_cross_anchors : crossAnchorFaults act_2021_88_lookupCross act_2021_88 = [] := by decide

private noncomputable def act_2021_96_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_96_cross_anchors : crossAnchorFaults act_2021_96_lookupCross act_2021_96 = [] := by decide

private noncomputable def act_2021_103_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_103_cross_anchors : crossAnchorFaults act_2021_103_lookupCross act_2021_103 = [] := by decide

private noncomputable def act_2021_158_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2020/391" => act_2020_391.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_158_cross_anchors : crossAnchorFaults act_2021_158_lookupCross act_2021_158 = [] := by decide

private noncomputable def act_2021_170_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2005/15" => act_2005_15.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2007/50" => act_2007_50.anchorTree.checkMember anchor path
  | "2009/344" => act_2009_344.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2018/216" => act_2018_216.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_170_cross_anchors : crossAnchorFaults act_2021_170_lookupCross act_2021_170 = [("poznamky.poznamka-3", "2009/344", "paragraf-71.odsek-1.pismeno-a.bod-6.pismeno-b")] := by decide

private noncomputable def act_2021_187_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_187_cross_anchors : crossAnchorFaults act_2021_187_lookupCross act_2021_187 = [] := by decide

private noncomputable def act_2021_188_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2021/187" => act_2021_187.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_188_cross_anchors : crossAnchorFaults act_2021_188_lookupCross act_2021_188 = [] := by decide

private noncomputable def act_2021_189_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "2021/187" => act_2021_187.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_189_cross_anchors : crossAnchorFaults act_2021_189_lookupCross act_2021_189 = [] := by decide

private noncomputable def act_2021_190_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2021/187" => act_2021_187.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_190_cross_anchors : crossAnchorFaults act_2021_190_lookupCross act_2021_190 = [] := by decide

private noncomputable def act_2021_191_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2021/187" => act_2021_187.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_191_cross_anchors : crossAnchorFaults act_2021_191_lookupCross act_2021_191 = [] := by decide

private noncomputable def act_2021_192_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2021/187" => act_2021_187.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_192_cross_anchors : crossAnchorFaults act_2021_192_lookupCross act_2021_192 = [] := by decide

private noncomputable def act_2021_193_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_193_cross_anchors : crossAnchorFaults act_2021_193_lookupCross act_2021_193 = [] := by decide

private noncomputable def act_2021_194_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_194_cross_anchors : crossAnchorFaults act_2021_194_lookupCross act_2021_194 = [] := by decide

private noncomputable def act_2021_195_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_195_cross_anchors : crossAnchorFaults act_2021_195_lookupCross act_2021_195 = [] := by decide

private noncomputable def act_2021_196_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_196_cross_anchors : crossAnchorFaults act_2021_196_lookupCross act_2021_196 = [] := by decide

private noncomputable def act_2021_197_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_197_cross_anchors : crossAnchorFaults act_2021_197_lookupCross act_2021_197 = [] := by decide

private noncomputable def act_2021_198_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_198_cross_anchors : crossAnchorFaults act_2021_198_lookupCross act_2021_198 = [] := by decide

private noncomputable def act_2021_214_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/4" => act_2001_4.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_214_cross_anchors : crossAnchorFaults act_2021_214_lookupCross act_2021_214 = [] := by decide

private noncomputable def act_2021_215_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2005/82" => act_2005_82.anchorTree.checkMember anchor path
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_215_cross_anchors : crossAnchorFaults act_2021_215_lookupCross act_2021_215 = [] := by decide

private noncomputable def act_2021_233_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/39" => act_2015_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_233_cross_anchors : crossAnchorFaults act_2021_233_lookupCross act_2021_233 = [] := by decide

private noncomputable def act_2021_244_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_244_cross_anchors : crossAnchorFaults act_2021_244_lookupCross act_2021_244 = [("paragraf-1.odsek-1", "2003/601", "paragraf-5.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2021_289_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2021/170" => act_2021_170.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_289_cross_anchors : crossAnchorFaults act_2021_289_lookupCross act_2021_289 = [] := by decide

end SkLaw
