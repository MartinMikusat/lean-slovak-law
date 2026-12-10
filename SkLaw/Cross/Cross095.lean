import SkLaw.Basic
import SkLaw.Acts.Shard006
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard122
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard146
import SkLaw.Acts.Shard153

/-! Generated cross-anchor shard 095 (21 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2014_254_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1996/18" => act_1996_18.anchorTree.checkMember anchor path
  | "2004/106" => act_2004_106.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_254_cross_anchors : crossAnchorFaults act_2014_254_lookupCross act_2014_254 = [] := by decide

private noncomputable def act_2014_255_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/106" => act_2004_106.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_255_cross_anchors : crossAnchorFaults act_2014_255_lookupCross act_2014_255 = [] := by decide

private noncomputable def act_2014_256_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/530" => act_2011_530.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_256_cross_anchors : crossAnchorFaults act_2014_256_lookupCross act_2014_256 = [] := by decide

private noncomputable def act_2014_257_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_257_cross_anchors : crossAnchorFaults act_2014_257_lookupCross act_2014_257 = [] := by decide

private noncomputable def act_2014_258_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_258_cross_anchors : crossAnchorFaults act_2014_258_lookupCross act_2014_258 = [] := by decide

private noncomputable def act_2014_262_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2014/58" => act_2014_58.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_262_cross_anchors : crossAnchorFaults act_2014_262_lookupCross act_2014_262 = [] := by decide

private noncomputable def act_2014_264_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/255" => act_1946_255.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_264_cross_anchors : crossAnchorFaults act_2014_264_lookupCross act_2014_264 = [] := by decide

private noncomputable def act_2014_274_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2014/1" => act_2014_1.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_274_cross_anchors : crossAnchorFaults act_2014_274_lookupCross act_2014_274 = [] := by decide

private noncomputable def act_2014_284_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/13" => act_1993_13.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2008/516" => act_2008_516.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2015/185" => act_2015_185.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2016/315" => act_2016_315.anchorTree.checkMember anchor path
  | "2020/299" => act_2020_299.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_284_cross_anchors : crossAnchorFaults act_2014_284_lookupCross act_2014_284 = [] := by decide

private noncomputable def act_2014_286_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | "2002/54" => act_2002_54.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_286_cross_anchors : crossAnchorFaults act_2014_286_lookupCross act_2014_286 = [] := by decide

private noncomputable def act_2014_291_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_291_cross_anchors : crossAnchorFaults act_2014_291_lookupCross act_2014_291 = [("poznamky.poznamka-1", "2001/540", "paragraf-2.pismeno-b"), ("poznamky.poznamka-3", "2001/540", "paragraf-2.pismeno-l")] := by decide

private noncomputable def act_2014_292_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/138" => act_1991_138.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1993/39" => act_1993_39.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/446" => act_2001_446.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/82" => act_2005_82.anchorTree.checkMember anchor path
  | "2006/125" => act_2006_125.anchorTree.checkMember anchor path
  | "2007/543" => act_2007_543.anchorTree.checkMember anchor path
  | "2008/539" => act_2008_539.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2016/315" => act_2016_315.anchorTree.checkMember anchor path
  | "2016/91" => act_2016_91.anchorTree.checkMember anchor path
  | "2017/280" => act_2017_280.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_292_cross_anchors : crossAnchorFaults act_2014_292_lookupCross act_2014_292 = [("poznamky.poznamka-102a", "2015/343", "paragraf-177.odsek-12"), ("poznamky.poznamka-102a", "2015/343", "paragraf-179.odsek-3"), ("poznamky.poznamka-102a", "2015/343", "paragraf-179a.odsek-5"), ("poznamky.poznamka-102b", "2015/343", "paragraf-117")] := by decide

private noncomputable def act_2014_295_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_295_cross_anchors : crossAnchorFaults act_2014_295_lookupCross act_2014_295 = [("frontmatter", "2003/461", "paragraf-82.odsek-12.pismeno-a")] := by decide

private noncomputable def act_2014_321_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/138" => act_1991_138.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1993/258" => act_1993_258.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "2001/446" => act_2001_446.anchorTree.checkMember anchor path
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/176" => act_2004_176.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2005/555" => act_2005_555.anchorTree.checkMember anchor path
  | "2006/25" => act_2006_25.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2010/443" => act_2010_443.anchorTree.checkMember anchor path
  | "2010/529" => act_2010_529.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2012/314" => act_2012_314.anchorTree.checkMember anchor path
  | "2012/364" => act_2012_364.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_321_cross_anchors : crossAnchorFaults act_2014_321_lookupCross act_2014_321 = [("poznamky.poznamka-5", "1993/278", "paragraf-6.odsek-1"), ("poznamky.poznamka-7", "2006/25", "paragraf-6.odsek-1"), ("poznamky.poznamka-10", "2004/657", "paragraf-7.odsek-3"), ("poznamky.poznamka-52", "2007/355", "paragraf-62.text.pismeno-f"), ("poznamky.poznamka-78", "2006/25", "paragraf-3")] := by decide

private noncomputable def act_2014_335_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/244" => act_2002_244.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2003/586" => act_2003_586.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2008/92" => act_2008_92.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_335_cross_anchors : crossAnchorFaults act_2014_335_lookupCross act_2014_335 = [("poznamky.poznamka-32", "1995/233", "paragraf-41.odsek-2.pismeno-i")] := by decide

private noncomputable def act_2014_337_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_337_cross_anchors : crossAnchorFaults act_2014_337_lookupCross act_2014_337 = [] := by decide

private noncomputable def act_2014_343_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2014/58" => act_2014_58.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_343_cross_anchors : crossAnchorFaults act_2014_343_lookupCross act_2014_343 = [] := by decide

private noncomputable def act_2014_344_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2014/58" => act_2014_58.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_344_cross_anchors : crossAnchorFaults act_2014_344_lookupCross act_2014_344 = [] := by decide

private noncomputable def act_2014_345_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2014/58" => act_2014_58.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_345_cross_anchors : crossAnchorFaults act_2014_345_lookupCross act_2014_345 = [] := by decide

private noncomputable def act_2014_355_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2014/335" => act_2014_335.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_355_cross_anchors : crossAnchorFaults act_2014_355_lookupCross act_2014_355 = [] := by decide

private noncomputable def act_2014_361_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2009/514" => act_2009_514.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2012/56" => act_2012_56.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_361_cross_anchors : crossAnchorFaults act_2014_361_lookupCross act_2014_361 = [("poznamky.poznamka-7", "2012/56", "paragraf-21")] := by decide

end SkLaw
