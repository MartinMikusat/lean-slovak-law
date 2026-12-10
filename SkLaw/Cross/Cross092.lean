import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard152

/-! Generated cross-anchor shard 092 (18 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2013_284_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2005/627" => act_2005_627.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2010/443" => act_2010_443.anchorTree.checkMember anchor path
  | "2013/150" => act_2013_150.anchorTree.checkMember anchor path
  | "2015/358" => act_2015_358.anchorTree.checkMember anchor path
  | "2023/53" => act_2023_53.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_284_cross_anchors : crossAnchorFaults act_2013_284_lookupCross act_2013_284 = [("poznamky.poznamka-4a", "1993/182", "paragraf-14.odsek-7")] := by decide

private noncomputable def act_2013_286_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_286_cross_anchors : crossAnchorFaults act_2013_286_lookupCross act_2013_286 = [("frontmatter", "2001/483", "paragraf-37.odsek-22")] := by decide

private noncomputable def act_2013_287_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_287_cross_anchors : crossAnchorFaults act_2013_287_lookupCross act_2013_287 = [] := by decide

private noncomputable def act_2013_292_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2012/37" => act_2012_37.anchorTree.checkMember anchor path
  | "2012/41" => act_2012_41.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_292_cross_anchors : crossAnchorFaults act_2013_292_lookupCross act_2013_292 = [] := by decide

private noncomputable def act_2013_301_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_301_cross_anchors : crossAnchorFaults act_2013_301_lookupCross act_2013_301 = [] := by decide

private noncomputable def act_2013_305_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1992/71" => act_1992_71.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "1995/301" => act_1995_301.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | "2002/527" => act_2002_527.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2011/200" => act_2011_200.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2014/214" => act_2014_214.anchorTree.checkMember anchor path
  | "2014/371" => act_2014_371.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | "2016/272" => act_2016_272.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_305_cross_anchors : crossAnchorFaults act_2013_305_lookupCross act_2013_305 = [("poznamky.poznamka-7", "2001/540", "paragraf-27.odsek-4"), ("poznamky.poznamka-13", "2005/7", "paragraf-204a")] := by decide

private noncomputable def act_2013_319_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2002/128" => act_2002_128.anchorTree.checkMember anchor path
  | "2003/525" => act_2003_525.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/587" => act_2004_587.anchorTree.checkMember anchor path
  | "2006/125" => act_2006_125.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2010/67" => act_2010_67.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_319_cross_anchors : crossAnchorFaults act_2013_319_lookupCross act_2013_319 = [] := by decide

private noncomputable def act_2013_327_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_327_cross_anchors : crossAnchorFaults act_2013_327_lookupCross act_2013_327 = [] := by decide

private noncomputable def act_2013_328_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_328_cross_anchors : crossAnchorFaults act_2013_328_lookupCross act_2013_328 = [("frontmatter", "2003/461", "paragraf-4.odsek-5")] := by decide

private noncomputable def act_2013_329_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_329_cross_anchors : crossAnchorFaults act_2013_329_lookupCross act_2013_329 = [("frontmatter", "2003/461", "paragraf-82.odsek-12.pismeno-a")] := by decide

private noncomputable def act_2013_337_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_337_cross_anchors : crossAnchorFaults act_2013_337_lookupCross act_2013_337 = [] := by decide

private noncomputable def act_2013_340_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2013/319" => act_2013_319.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_340_cross_anchors : crossAnchorFaults act_2013_340_lookupCross act_2013_340 = [] := by decide

private noncomputable def act_2013_341_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_341_cross_anchors : crossAnchorFaults act_2013_341_lookupCross act_2013_341 = [] := by decide

private noncomputable def act_2013_342_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_342_cross_anchors : crossAnchorFaults act_2013_342_lookupCross act_2013_342 = [("frontmatter", "2007/39", "paragraf-53.pismeno-g")] := by decide

private noncomputable def act_2013_358_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_358_cross_anchors : crossAnchorFaults act_2013_358_lookupCross act_2013_358 = [] := by decide

private noncomputable def act_2013_383_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_383_cross_anchors : crossAnchorFaults act_2013_383_lookupCross act_2013_383 = [] := by decide

private noncomputable def act_2013_387_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2010/138" => act_2010_138.anchorTree.checkMember anchor path
  | "2010/67" => act_2010_67.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_387_cross_anchors : crossAnchorFaults act_2013_387_lookupCross act_2013_387 = [] := by decide

private noncomputable def act_2013_402_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | _ => false
theorem act_2013_402_cross_anchors : crossAnchorFaults act_2013_402_lookupCross act_2013_402 = [] := by decide

end SkLaw
