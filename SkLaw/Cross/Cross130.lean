import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard042
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard146
import SkLaw.Acts.Shard147
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard151
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard154

/-! Generated cross-anchor shard 130 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2023_252_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "1998/161" => act_1998_161.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2006/533" => act_2006_533.anchorTree.checkMember anchor path
  | "2015/128" => act_2015_128.anchorTree.checkMember anchor path
  | "2023/146" => act_2023_146.anchorTree.checkMember anchor path
  | "2023/248" => act_2023_248.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_252_cross_anchors : crossAnchorFaults act_2023_252_lookupCross act_2023_252 = [] := by decide

private noncomputable def act_2023_253_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2023/146" => act_2023_146.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_253_cross_anchors : crossAnchorFaults act_2023_253_lookupCross act_2023_253 = [] := by decide

private noncomputable def act_2023_254_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2013/39" => act_2013_39.anchorTree.checkMember anchor path
  | "2015/128" => act_2015_128.anchorTree.checkMember anchor path
  | "2023/146" => act_2023_146.anchorTree.checkMember anchor path
  | "2023/248" => act_2023_248.anchorTree.checkMember anchor path
  | "2023/249" => act_2023_249.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_254_cross_anchors : crossAnchorFaults act_2023_254_lookupCross act_2023_254 = [] := by decide

private noncomputable def act_2023_255_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2023/146" => act_2023_146.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_255_cross_anchors : crossAnchorFaults act_2023_255_lookupCross act_2023_255 = [] := by decide

private noncomputable def act_2023_256_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2023/146" => act_2023_146.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_256_cross_anchors : crossAnchorFaults act_2023_256_lookupCross act_2023_256 = [] := by decide

private noncomputable def act_2023_261_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2002/128" => act_2002_128.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2022/264" => act_2022_264.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_261_cross_anchors : crossAnchorFaults act_2023_261_lookupCross act_2023_261 = [] := by decide

private noncomputable def act_2023_277_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/308" => act_1991_308.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/30" => act_1992_30.anchorTree.checkMember anchor path
  | "1993/259" => act_1993_259.anchorTree.checkMember anchor path
  | "1997/147" => act_1997_147.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/587" => act_2004_587.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2009/274" => act_2009_274.anchorTree.checkMember anchor path
  | "2012/414" => act_2012_414.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/358" => act_2015_358.anchorTree.checkMember anchor path
  | "2016/91" => act_2016_91.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_277_cross_anchors : crossAnchorFaults act_2023_277_lookupCross act_2023_277 = [] := by decide

private noncomputable def act_2023_283_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2022/351" => act_2022_351.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_283_cross_anchors : crossAnchorFaults act_2023_283_lookupCross act_2023_283 = [] := by decide

private noncomputable def act_2023_284_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_284_cross_anchors : crossAnchorFaults act_2023_284_lookupCross act_2023_284 = [] := by decide

private noncomputable def act_2023_289_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2023/261" => act_2023_261.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_289_cross_anchors : crossAnchorFaults act_2023_289_lookupCross act_2023_289 = [] := by decide

private noncomputable def act_2023_299_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2023/146" => act_2023_146.anchorTree.checkMember anchor path
  | "2023/248" => act_2023_248.anchorTree.checkMember anchor path
  | "2023/249" => act_2023_249.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_299_cross_anchors : crossAnchorFaults act_2023_299_lookupCross act_2023_299 = [] := by decide

private noncomputable def act_2023_309_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2004/562" => act_2004_562.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/423" => act_2015_423.anchorTree.checkMember anchor path
  | "2016/91" => act_2016_91.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_309_cross_anchors : crossAnchorFaults act_2023_309_lookupCross act_2023_309 = [] := by decide

private noncomputable def act_2023_318_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2022/264" => act_2022_264.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_318_cross_anchors : crossAnchorFaults act_2023_318_lookupCross act_2023_318 = [] := by decide

private noncomputable def act_2023_326_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2009/300" => act_2009_300.anchorTree.checkMember anchor path
  | "2010/269" => act_2010_269.anchorTree.checkMember anchor path
  | "2010/418" => act_2010_418.anchorTree.checkMember anchor path
  | "2015/167" => act_2015_167.anchorTree.checkMember anchor path
  | "2016/242" => act_2016_242.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_326_cross_anchors : crossAnchorFaults act_2023_326_lookupCross act_2023_326 = [] := by decide

private noncomputable def act_2023_327_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2022/376" => act_2022_376.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_327_cross_anchors : crossAnchorFaults act_2023_327_lookupCross act_2023_327 = [("frontmatter", "2022/376", "paragraf-23.odsek-3.pismeno-b")] := by decide

private noncomputable def act_2023_328_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/40" => act_2015_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_328_cross_anchors : crossAnchorFaults act_2023_328_lookupCross act_2023_328 = [] := by decide

private noncomputable def act_2023_332_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/564" => act_1991_564.anchorTree.checkMember anchor path
  | "1993/258" => act_1993_258.anchorTree.checkMember anchor path
  | "1996/18" => act_1996_18.anchorTree.checkMember anchor path
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2009/514" => act_2009_514.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2010/351" => act_2010_351.anchorTree.checkMember anchor path
  | "2012/56" => act_2012_56.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | "2020/283" => act_2020_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_332_cross_anchors : crossAnchorFaults act_2023_332_lookupCross act_2023_332 = [] := by decide

private noncomputable def act_2023_335_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_335_cross_anchors : crossAnchorFaults act_2023_335_lookupCross act_2023_335 = [] := by decide

private noncomputable def act_2023_339_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_339_cross_anchors : crossAnchorFaults act_2023_339_lookupCross act_2023_339 = [] := by decide

private noncomputable def act_2023_346_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2017/280" => act_2017_280.anchorTree.checkMember anchor path
  | "2023/120" => act_2023_120.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_346_cross_anchors : crossAnchorFaults act_2023_346_lookupCross act_2023_346 = [] := by decide

private noncomputable def act_2023_357_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_357_cross_anchors : crossAnchorFaults act_2023_357_lookupCross act_2023_357 = [] := by decide

private noncomputable def act_2023_358_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_358_cross_anchors : crossAnchorFaults act_2023_358_lookupCross act_2023_358 = [] := by decide

private noncomputable def act_2023_364_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1980/42" => act_1980_42.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_364_cross_anchors : crossAnchorFaults act_2023_364_lookupCross act_2023_364 = [] := by decide

private noncomputable def act_2023_366_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2020/67" => act_2020_67.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_366_cross_anchors : crossAnchorFaults act_2023_366_lookupCross act_2023_366 = [] := by decide

private noncomputable def act_2023_375_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2021/170" => act_2021_170.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_375_cross_anchors : crossAnchorFaults act_2023_375_lookupCross act_2023_375 = [] := by decide

end SkLaw
