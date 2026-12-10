import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 094 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2014_85_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/414" => act_2012_414.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_85_cross_anchors : crossAnchorFaults act_2014_85_lookupCross act_2014_85 = [("frontmatter", "2012/414", "paragraf-26.odsek-2.pismeno-a")] := by decide

private noncomputable def act_2014_98_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_98_cross_anchors : crossAnchorFaults act_2014_98_lookupCross act_2014_98 = [] := by decide

private noncomputable def act_2014_103_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2001/147" => act_2001_147.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2022/265" => act_2022_265.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_103_cross_anchors : crossAnchorFaults act_2014_103_lookupCross act_2014_103 = [] := by decide

private noncomputable def act_2014_109_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_109_cross_anchors : crossAnchorFaults act_2014_109_lookupCross act_2014_109 = [("frontmatter", "2003/461", "paragraf-11.odsek-4")] := by decide

private noncomputable def act_2014_123_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_123_cross_anchors : crossAnchorFaults act_2014_123_lookupCross act_2014_123 = [] := by decide

private noncomputable def act_2014_127_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_127_cross_anchors : crossAnchorFaults act_2014_127_lookupCross act_2014_127 = [] := by decide

private noncomputable def act_2014_132_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_132_cross_anchors : crossAnchorFaults act_2014_132_lookupCross act_2014_132 = [] := by decide

private noncomputable def act_2014_140_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "1992/30" => act_1992_30.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/582" => act_2004_582.anchorTree.checkMember anchor path
  | "2010/238" => act_2010_238.anchorTree.checkMember anchor path
  | "2013/97" => act_2013_97.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_140_cross_anchors : crossAnchorFaults act_2014_140_lookupCross act_2014_140 = [] := by decide

private noncomputable def act_2014_159_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2010/7" => act_2010_7.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_159_cross_anchors : crossAnchorFaults act_2014_159_lookupCross act_2014_159 = [] := by decide

private noncomputable def act_2014_162_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_162_cross_anchors : crossAnchorFaults act_2014_162_lookupCross act_2014_162 = [] := by decide

private noncomputable def act_2014_163_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "2012/41" => act_2012_41.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_163_cross_anchors : crossAnchorFaults act_2014_163_lookupCross act_2014_163 = [] := by decide

private noncomputable def act_2014_164_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_164_cross_anchors : crossAnchorFaults act_2014_164_lookupCross act_2014_164 = [] := by decide

private noncomputable def act_2014_165_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2008/516" => act_2008_516.anchorTree.checkMember anchor path
  | "2015/185" => act_2015_185.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_165_cross_anchors : crossAnchorFaults act_2014_165_lookupCross act_2014_165 = [] := by decide

private noncomputable def act_2014_180_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_180_cross_anchors : crossAnchorFaults act_2014_180_lookupCross act_2014_180 = [] := by decide

private noncomputable def act_2014_181_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/85" => act_2005_85.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_181_cross_anchors : crossAnchorFaults act_2014_181_lookupCross act_2014_181 = [("poznamky.poznamka-7", "2005/85", "paragraf-23.odsek-8")] := by decide

private noncomputable def act_2014_193_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_193_cross_anchors : crossAnchorFaults act_2014_193_lookupCross act_2014_193 = [] := by decide

private noncomputable def act_2014_208_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/473" => act_2005_473.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/542" => act_2007_542.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_208_cross_anchors : crossAnchorFaults act_2014_208_lookupCross act_2014_208 = [("frontmatter", "2007/355", "paragraf-62.pismeno-w")] := by decide

private noncomputable def act_2014_209_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_209_cross_anchors : crossAnchorFaults act_2014_209_lookupCross act_2014_209 = [("frontmatter", "2007/355", "paragraf-62.text.pismeno-c")] := by decide

private noncomputable def act_2014_214_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_214_cross_anchors : crossAnchorFaults act_2014_214_lookupCross act_2014_214 = [] := by decide

private noncomputable def act_2014_219_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2024/292" => act_2024_292.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_219_cross_anchors : crossAnchorFaults act_2014_219_lookupCross act_2014_219 = [] := by decide

private noncomputable def act_2014_229_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_229_cross_anchors : crossAnchorFaults act_2014_229_lookupCross act_2014_229 = [] := by decide

private noncomputable def act_2014_230_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2014/103" => act_2014_103.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_230_cross_anchors : crossAnchorFaults act_2014_230_lookupCross act_2014_230 = [] := by decide

private noncomputable def act_2014_232_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_232_cross_anchors : crossAnchorFaults act_2014_232_lookupCross act_2014_232 = [] := by decide

private noncomputable def act_2014_233_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_233_cross_anchors : crossAnchorFaults act_2014_233_lookupCross act_2014_233 = [("frontmatter", "2007/355", "paragraf-62.pismeno-x")] := by decide

private noncomputable def act_2014_252_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1996/18" => act_1996_18.anchorTree.checkMember anchor path
  | "2011/530" => act_2011_530.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_252_cross_anchors : crossAnchorFaults act_2014_252_lookupCross act_2014_252 = [] := by decide

end SkLaw
