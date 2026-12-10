import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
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
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard153

/-! Generated cross-anchor shard 105 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2016_236_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2023/207" => act_2023_207.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_236_cross_anchors : crossAnchorFaults act_2016_236_lookupCross act_2016_236 = [("poznamky.poznamka-18", "2012/251", "paragraf-6.odsek-4.pismeno-a")] := by decide

private noncomputable def act_2016_242_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2010/418" => act_2010_418.anchorTree.checkMember anchor path
  | "2011/416" => act_2011_416.anchorTree.checkMember anchor path
  | "2013/39" => act_2013_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_242_cross_anchors : crossAnchorFaults act_2016_242_lookupCross act_2016_242 = [] := by decide

private noncomputable def act_2016_247_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/543" => act_2007_543.anchorTree.checkMember anchor path
  | "2014/292" => act_2014_292.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_247_cross_anchors : crossAnchorFaults act_2016_247_lookupCross act_2016_247 = [] := by decide

private noncomputable def act_2016_257_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_257_cross_anchors : crossAnchorFaults act_2016_257_lookupCross act_2016_257 = [] := by decide

private noncomputable def act_2016_261_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_261_cross_anchors : crossAnchorFaults act_2016_261_lookupCross act_2016_261 = [] := by decide

private noncomputable def act_2016_262_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_262_cross_anchors : crossAnchorFaults act_2016_262_lookupCross act_2016_262 = [] := by decide

private noncomputable def act_2016_269_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_269_cross_anchors : crossAnchorFaults act_2016_269_lookupCross act_2016_269 = [("frontmatter", "2003/461", "paragraf-65a.odsek-3")] := by decide

private noncomputable def act_2016_272_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2018/69" => act_2018_69.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_272_cross_anchors : crossAnchorFaults act_2016_272_lookupCross act_2016_272 = [] := by decide

private noncomputable def act_2016_289_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/308" => act_1991_308.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1991/96" => act_1991_96.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2009/206" => act_2009_206.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2013/180" => act_2013_180.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2015/400" => act_2015_400.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_289_cross_anchors : crossAnchorFaults act_2016_289_lookupCross act_2016_289 = [("poznamky.poznamka-18", "2001/566", "paragraf-99.odsek-3.pismeno-a"), ("poznamky.poznamka-18", "2001/566", "paragraf-99.odsek-3.pismeno-b")] := by decide

private noncomputable def act_2016_290_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2009/185" => act_2009_185.anchorTree.checkMember anchor path
  | "2013/71" => act_2013_71.anchorTree.checkMember anchor path
  | "2014/292" => act_2014_292.anchorTree.checkMember anchor path
  | "2015/358" => act_2015_358.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_290_cross_anchors : crossAnchorFaults act_2016_290_lookupCross act_2016_290 = [] := by decide

private noncomputable def act_2016_302_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_302_cross_anchors : crossAnchorFaults act_2016_302_lookupCross act_2016_302 = [] := by decide

private noncomputable def act_2016_307_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_307_cross_anchors : crossAnchorFaults act_2016_307_lookupCross act_2016_307 = [] := by decide

private noncomputable def act_2016_308_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2009/599" => act_2009_599.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_308_cross_anchors : crossAnchorFaults act_2016_308_lookupCross act_2016_308 = [] := by decide

private noncomputable def act_2016_315_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1997/80" => act_1997_80.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | "2002/527" => act_2002_527.anchorTree.checkMember anchor path
  | "2004/357" => act_2004_357.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2004/757" => act_2004_757.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2017/280" => act_2017_280.anchorTree.checkMember anchor path
  | "2018/57" => act_2018_57.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_315_cross_anchors : crossAnchorFaults act_2016_315_lookupCross act_2016_315 = [] := by decide

private noncomputable def act_2016_316_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/190" => act_2003_190.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2005/15" => act_2005_15.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2016/91" => act_2016_91.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_316_cross_anchors : crossAnchorFaults act_2016_316_lookupCross act_2016_316 = [] := by decide

private noncomputable def act_2016_317_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/579" => act_2004_579.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2007/553" => act_2007_553.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_317_cross_anchors : crossAnchorFaults act_2016_317_lookupCross act_2016_317 = [("poznamky.poznamka-28", "2001/540", "paragraf-2.pismeno-f")] := by decide

private noncomputable def act_2016_322_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2016/302" => act_2016_302.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_322_cross_anchors : crossAnchorFaults act_2016_322_lookupCross act_2016_322 = [] := by decide

private noncomputable def act_2016_327_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_327_cross_anchors : crossAnchorFaults act_2016_327_lookupCross act_2016_327 = [] := by decide

private noncomputable def act_2016_328_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2016/315" => act_2016_315.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_328_cross_anchors : crossAnchorFaults act_2016_328_lookupCross act_2016_328 = [] := by decide

private noncomputable def act_2016_331_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_331_cross_anchors : crossAnchorFaults act_2016_331_lookupCross act_2016_331 = [] := by decide

private noncomputable def act_2016_357_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/2" => act_1991_2.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_357_cross_anchors : crossAnchorFaults act_2016_357_lookupCross act_2016_357 = [("poznamky.poznamka-2", "2001/483", "paragraf-84"), ("poznamky.poznamka-3", "2001/483", "paragraf-85a"), ("poznamky.poznamka-13", "2015/281", "paragraf-157.odsek-8")] := by decide

private noncomputable def act_2016_379_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_379_cross_anchors : crossAnchorFaults act_2016_379_lookupCross act_2016_379 = [] := by decide

private noncomputable def act_2016_380_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_380_cross_anchors : crossAnchorFaults act_2016_380_lookupCross act_2016_380 = [] := by decide

private noncomputable def act_2016_390_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_390_cross_anchors : crossAnchorFaults act_2016_390_lookupCross act_2016_390 = [("frontmatter", "2003/553", "paragraf-23.odsek-3")] := by decide

private noncomputable def act_2017_18_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_18_cross_anchors : crossAnchorFaults act_2017_18_lookupCross act_2017_18 = [("poznamky.poznamka-29", "2009/309", "paragraf-5.odsek-14"), ("poznamky.poznamka-52d", "2012/250", "paragraf-12.odsek-7.pismeno-a"), ("poznamky.poznamka-58aa", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-5")] := by decide

end SkLaw
