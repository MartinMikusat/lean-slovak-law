import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard064
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard139
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 113 (21 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2018_159_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_159_cross_anchors : crossAnchorFaults act_2018_159_lookupCross act_2018_159 = [] := by decide

private noncomputable def act_2018_166_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2018/69" => act_2018_69.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_166_cross_anchors : crossAnchorFaults act_2018_166_lookupCross act_2018_166 = [] := by decide

private noncomputable def act_2018_170_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/128" => act_2002_128.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2015/39" => act_2015_39.anchorTree.checkMember anchor path
  | "2024/108" => act_2024_108.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_170_cross_anchors : crossAnchorFaults act_2018_170_lookupCross act_2018_170 = [("poznamky.poznamka-10", "2002/128", "paragraf-8a")] := by decide

private noncomputable def act_2018_172_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "2003/504" => act_2003_504.anchorTree.checkMember anchor path
  | "2004/582" => act_2004_582.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_172_cross_anchors : crossAnchorFaults act_2018_172_lookupCross act_2018_172 = [] := by decide

private noncomputable def act_2018_173_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_173_cross_anchors : crossAnchorFaults act_2018_173_lookupCross act_2018_173 = [] := by decide

private noncomputable def act_2018_177_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/138" => act_1992_138.anchorTree.checkMember anchor path
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2004/757" => act_2004_757.anchorTree.checkMember anchor path
  | "2006/125" => act_2006_125.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2013/153" => act_2013_153.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2018/112" => act_2018_112.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_177_cross_anchors : crossAnchorFaults act_2018_177_lookupCross act_2018_177 = [("poznamky.poznamka-1", "2004/220", "paragraf-9.odsek-4.pismeno-a"), ("poznamky.poznamka-3cd", "2013/153", "paragraf-12.odsek-3.pismeno-w.bod-1"), ("poznamky.poznamka-3ce", "2013/153", "paragraf-12.odsek-3.pismeno-w.bod-2"), ("poznamky.poznamka-3cf", "2013/153", "paragraf-12.odsek-3.pismeno-w.bod-3"), ("poznamky.poznamka-3cg", "2013/153", "paragraf-12.odsek-3.pismeno-w.bod-4")] := by decide

private noncomputable def act_2018_187_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2018/57" => act_2018_57.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_187_cross_anchors : crossAnchorFaults act_2018_187_lookupCross act_2018_187 = [] := by decide

private noncomputable def act_2018_188_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_188_cross_anchors : crossAnchorFaults act_2018_188_lookupCross act_2018_188 = [] := by decide

private noncomputable def act_2018_195_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2018/57" => act_2018_57.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_195_cross_anchors : crossAnchorFaults act_2018_195_lookupCross act_2018_195 = [] := by decide

private noncomputable def act_2018_196_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_196_cross_anchors : crossAnchorFaults act_2018_196_lookupCross act_2018_196 = [("paragraf-1.odsek-1", "2003/601", "paragraf-5.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2018_200_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_200_cross_anchors : crossAnchorFaults act_2018_200_lookupCross act_2018_200 = [] := by decide

private noncomputable def act_2018_213_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1997/80" => act_1997_80.anchorTree.checkMember anchor path
  | "2001/381" => act_2001_381.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2015/39" => act_2015_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_213_cross_anchors : crossAnchorFaults act_2018_213_lookupCross act_2018_213 = [] := by decide

private noncomputable def act_2018_216_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2010/7" => act_2010_7.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_216_cross_anchors : crossAnchorFaults act_2018_216_lookupCross act_2018_216 = [("poznamky.poznamka-17", "2002/543", "paragraf-7a.odsek-1"), ("poznamky.poznamka-25", "2002/543", "paragraf-7a.odsek-3")] := by decide

private noncomputable def act_2018_228_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_228_cross_anchors : crossAnchorFaults act_2018_228_lookupCross act_2018_228 = [] := by decide

private noncomputable def act_2018_233_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/627" => act_2005_627.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_233_cross_anchors : crossAnchorFaults act_2018_233_lookupCross act_2018_233 = [("frontmatter", "2005/627", "paragraf-18.odsek-2")] := by decide

private noncomputable def act_2018_245_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_245_cross_anchors : crossAnchorFaults act_2018_245_lookupCross act_2018_245 = [] := by decide

private noncomputable def act_2018_269_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2007/103" => act_2007_103.anchorTree.checkMember anchor path
  | "2024/292" => act_2024_292.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_269_cross_anchors : crossAnchorFaults act_2018_269_lookupCross act_2018_269 = [] := by decide

private noncomputable def act_2018_286_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/154" => act_2001_154.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2016/134" => act_2016_134.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_286_cross_anchors : crossAnchorFaults act_2018_286_lookupCross act_2018_286 = [] := by decide

private noncomputable def act_2018_305_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_305_cross_anchors : crossAnchorFaults act_2018_305_lookupCross act_2018_305 = [] := by decide

private noncomputable def act_2018_307_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_307_cross_anchors : crossAnchorFaults act_2018_307_lookupCross act_2018_307 = [] := by decide

private noncomputable def act_2018_308_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2018/87" => act_2018_87.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_308_cross_anchors : crossAnchorFaults act_2018_308_lookupCross act_2018_308 = [] := by decide

end SkLaw
