import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard122
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard145

/-! Generated cross-anchor shard 117 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2019_223_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1995/301" => act_1995_301.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2001/4" => act_2001_4.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2015/125" => act_2015_125.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_223_cross_anchors : crossAnchorFaults act_2019_223_lookupCross act_2019_223 = [("poznamky.poznamka-29", "2001/540", "paragraf-2.pismeno-l"), ("poznamky.poznamka-51", "2001/540", "paragraf-2.pismeno-f")] := by decide

private noncomputable def act_2019_228_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_228_cross_anchors : crossAnchorFaults act_2019_228_lookupCross act_2019_228 = [] := by decide

private noncomputable def act_2019_231_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "2001/153" => act_2001_153.anchorTree.checkMember anchor path
  | "2001/4" => act_2001_4.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/475" => act_2005_475.anchorTree.checkMember anchor path
  | "2006/221" => act_2006_221.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2010/131" => act_2010_131.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_231_cross_anchors : crossAnchorFaults act_2019_231_lookupCross act_2019_231 = [] := by decide

private noncomputable def act_2019_233_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2014/355" => act_2014_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_233_cross_anchors : crossAnchorFaults act_2019_233_lookupCross act_2019_233 = [] := by decide

private noncomputable def act_2019_263_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_263_cross_anchors : crossAnchorFaults act_2019_263_lookupCross act_2019_263 = [] := by decide

private noncomputable def act_2019_264_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_264_cross_anchors : crossAnchorFaults act_2019_264_lookupCross act_2019_264 = [] := by decide

private noncomputable def act_2019_265_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_265_cross_anchors : crossAnchorFaults act_2019_265_lookupCross act_2019_265 = [("frontmatter", "2003/461", "paragraf-65a.odsek-3")] := by decide

private noncomputable def act_2019_274_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/151" => act_2002_151.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2010/67" => act_2010_67.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_274_cross_anchors : crossAnchorFaults act_2019_274_lookupCross act_2019_274 = [] := by decide

private noncomputable def act_2019_278_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_278_cross_anchors : crossAnchorFaults act_2019_278_lookupCross act_2019_278 = [] := by decide

private noncomputable def act_2019_283_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_283_cross_anchors : crossAnchorFaults act_2019_283_lookupCross act_2019_283 = [] := by decide

private noncomputable def act_2019_289_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/396" => act_2012_396.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_289_cross_anchors : crossAnchorFaults act_2019_289_lookupCross act_2019_289 = [] := by decide

private noncomputable def act_2019_293_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_293_cross_anchors : crossAnchorFaults act_2019_293_lookupCross act_2019_293 = [] := by decide

private noncomputable def act_2019_302_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_302_cross_anchors : crossAnchorFaults act_2019_302_lookupCross act_2019_302 = [] := by decide

private noncomputable def act_2019_310_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2007/103" => act_2007_103.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_310_cross_anchors : crossAnchorFaults act_2019_310_lookupCross act_2019_310 = [] := by decide

private noncomputable def act_2019_324_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/663" => act_2007_663.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_324_cross_anchors : crossAnchorFaults act_2019_324_lookupCross act_2019_324 = [] := by decide

private noncomputable def act_2019_347_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2019/302" => act_2019_302.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_347_cross_anchors : crossAnchorFaults act_2019_347_lookupCross act_2019_347 = [] := by decide

private noncomputable def act_2019_350_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_350_cross_anchors : crossAnchorFaults act_2019_350_lookupCross act_2019_350 = [] := by decide

private noncomputable def act_2019_361_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2019/138" => act_2019_138.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_361_cross_anchors : crossAnchorFaults act_2019_361_lookupCross act_2019_361 = [] := by decide

private noncomputable def act_2019_370_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/308" => act_1991_308.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/582" => act_2004_582.anchorTree.checkMember anchor path
  | "2005/161" => act_2005_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_370_cross_anchors : crossAnchorFaults act_2019_370_lookupCross act_2019_370 = [] := by decide

private noncomputable def act_2019_385_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_385_cross_anchors : crossAnchorFaults act_2019_385_lookupCross act_2019_385 = [] := by decide

private noncomputable def act_2019_395_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1993/40" => act_1993_40.anchorTree.checkMember anchor path
  | "1994/154" => act_1994_154.anchorTree.checkMember anchor path
  | "1995/301" => act_1995_301.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_395_cross_anchors : crossAnchorFaults act_2019_395_lookupCross act_2019_395 = [] := by decide

private noncomputable def act_2019_400_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_400_cross_anchors : crossAnchorFaults act_2019_400_lookupCross act_2019_400 = [("frontmatter", "2017/55", "paragraf-21.odsek-1.pismeno-h"), ("paragraf-2.odsek-1", "2017/55", "predpis.clanok-1.clanok-1"), ("paragraf-3.odsek-1", "2017/55", "predpis.clanok-1.clanok-5"), ("paragraf-8.odsek-6", "2017/55", "paragraf-14.odsek-1.pismeno-a")] := by decide

private noncomputable def act_2019_403_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2019/223" => act_2019_223.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_403_cross_anchors : crossAnchorFaults act_2019_403_lookupCross act_2019_403 = [] := by decide

private noncomputable def act_2019_405_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_405_cross_anchors : crossAnchorFaults act_2019_405_lookupCross act_2019_405 = [] := by decide

private noncomputable def act_2019_435_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2019/223" => act_2019_223.anchorTree.checkMember anchor path
  | "2019/395" => act_2019_395.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_435_cross_anchors : crossAnchorFaults act_2019_435_lookupCross act_2019_435 = [] := by decide

end SkLaw
