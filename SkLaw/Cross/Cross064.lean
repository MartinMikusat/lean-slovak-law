import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard140

/-! Generated cross-anchor shard 064 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2006_276_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2006/126" => act_2006_126.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_276_cross_anchors : crossAnchorFaults act_2006_276_lookupCross act_2006_276 = [("poznamky.poznamka-4", "2006/126", "paragraf-19.odsek-3"), ("poznamky.poznamka-5", "2006/126", "paragraf-4")] := by decide

private noncomputable def act_2006_280_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/93" => act_2005_93.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2009/9" => act_2009_9.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | "2016/45" => act_2016_45.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_280_cross_anchors : crossAnchorFaults act_2006_280_lookupCross act_2006_280 = [] := by decide

private noncomputable def act_2006_281_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2006/126" => act_2006_126.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_281_cross_anchors : crossAnchorFaults act_2006_281_lookupCross act_2006_281 = [("poznamky.poznamka-3", "2006/124", "paragraf-26"), ("poznamky.poznamka-6", "2006/126", "paragraf-4")] := by decide

private noncomputable def act_2006_283_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/215" => act_2001_215.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_283_cross_anchors : crossAnchorFaults act_2006_283_lookupCross act_2006_283 = [] := by decide

private noncomputable def act_2006_291_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/757" => act_2004_757.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_291_cross_anchors : crossAnchorFaults act_2006_291_lookupCross act_2006_291 = [] := by decide

private noncomputable def act_2006_309_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/128" => act_2002_128.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_309_cross_anchors : crossAnchorFaults act_2006_309_lookupCross act_2006_309 = [] := by decide

private noncomputable def act_2006_344_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_344_cross_anchors : crossAnchorFaults act_2006_344_lookupCross act_2006_344 = [] := by decide

private noncomputable def act_2006_355_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "1998/139" => act_1998_139.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2006/126" => act_2006_126.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_355_cross_anchors : crossAnchorFaults act_2006_355_lookupCross act_2006_355 = [("poznamky.poznamka-17", "1995/152", "paragraf-2.odsek-1"), ("poznamky.poznamka-22", "2006/126", "paragraf-9.odsek-6"), ("poznamky.poznamka-25b", "2006/124", "paragraf-26")] := by decide

private noncomputable def act_2006_387_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_387_cross_anchors : crossAnchorFaults act_2006_387_lookupCross act_2006_387 = [] := by decide

private noncomputable def act_2006_388_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/94" => act_2004_94.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_388_cross_anchors : crossAnchorFaults act_2006_388_lookupCross act_2006_388 = [] := by decide

private noncomputable def act_2006_391_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2016/99" => act_2016_99.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_391_cross_anchors : crossAnchorFaults act_2006_391_lookupCross act_2006_391 = [] := by decide

private noncomputable def act_2006_392_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_392_cross_anchors : crossAnchorFaults act_2006_392_lookupCross act_2006_392 = [] := by decide

private noncomputable def act_2006_393_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/355" => act_2006_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_393_cross_anchors : crossAnchorFaults act_2006_393_lookupCross act_2006_393 = [] := by decide

private noncomputable def act_2006_395_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_395_cross_anchors : crossAnchorFaults act_2006_395_lookupCross act_2006_395 = [] := by decide

private noncomputable def act_2006_396_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_396_cross_anchors : crossAnchorFaults act_2006_396_lookupCross act_2006_396 = [] := by decide

private noncomputable def act_2006_397_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_397_cross_anchors : crossAnchorFaults act_2006_397_lookupCross act_2006_397 = [("poznamky.poznamka-1", "2004/577", "paragraf-38.odsek-11")] := by decide

private noncomputable def act_2006_411_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_411_cross_anchors : crossAnchorFaults act_2006_411_lookupCross act_2006_411 = [] := by decide

private noncomputable def act_2006_415_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_415_cross_anchors : crossAnchorFaults act_2006_415_lookupCross act_2006_415 = [("paragraf-1", "2003/601", "paragraf-5.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2006_435_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/194" => act_1998_194.anchorTree.checkMember anchor path
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/188" => act_2003_188.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_435_cross_anchors : crossAnchorFaults act_2006_435_lookupCross act_2006_435 = [("poznamky.poznamka-7", "2000/136", "paragraf-2.odsek-2")] := by decide

private noncomputable def act_2006_437_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/4" => act_2001_4.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/579" => act_2004_579.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/475" => act_2005_475.anchorTree.checkMember anchor path
  | "2005/543" => act_2005_543.anchorTree.checkMember anchor path
  | "2006/221" => act_2006_221.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_437_cross_anchors : crossAnchorFaults act_2006_437_lookupCross act_2006_437 = [] := by decide

private noncomputable def act_2006_438_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2005/271" => act_2005_271.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_438_cross_anchors : crossAnchorFaults act_2006_438_lookupCross act_2006_438 = [] := by decide

private noncomputable def act_2006_441_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_441_cross_anchors : crossAnchorFaults act_2006_441_lookupCross act_2006_441 = [] := by decide

private noncomputable def act_2006_446_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_446_cross_anchors : crossAnchorFaults act_2006_446_lookupCross act_2006_446 = [] := by decide

private noncomputable def act_2006_447_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/4" => act_2001_4.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2005/475" => act_2005_475.anchorTree.checkMember anchor path
  | "2006/221" => act_2006_221.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_447_cross_anchors : crossAnchorFaults act_2006_447_lookupCross act_2006_447 = [] := by decide

private noncomputable def act_2006_451_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2006_451_cross_anchors : crossAnchorFaults act_2006_451_lookupCross act_2006_451 = [] := by decide

end SkLaw
