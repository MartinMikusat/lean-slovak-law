import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard157
import SkLaw.Acts.Shard159

/-! Generated cross-anchor shard 083 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2011_385_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2011/179" => act_2011_179.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_385_cross_anchors : crossAnchorFaults act_2011_385_lookupCross act_2011_385 = [] := by decide

private noncomputable def act_2011_392_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/190" => act_2003_190.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_392_cross_anchors : crossAnchorFaults act_2011_392_lookupCross act_2011_392 = [] := by decide

private noncomputable def act_2011_404_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1991/564" => act_1991_564.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/40" => act_1993_40.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/153" => act_2001_153.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2003/600" => act_2003_600.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/327" => act_2005_327.anchorTree.checkMember anchor path
  | "2005/474" => act_2005_474.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/462" => act_2007_462.anchorTree.checkMember anchor path
  | "2007/647" => act_2007_647.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/259" => act_2008_259.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2010/151" => act_2010_151.anchorTree.checkMember anchor path
  | "2012/56" => act_2012_56.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2013/417" => act_2013_417.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | "2016/289" => act_2016_289.anchorTree.checkMember anchor path
  | "2018/57" => act_2018_57.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | "2025/150" => act_2025_150.anchorTree.checkMember anchor path
  | "2026/69" => act_2026_69.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_404_cross_anchors : crossAnchorFaults act_2011_404_lookupCross act_2011_404 = [("poznamky.poznamka-51b", "2008/245", "paragraf-47.odsek-3.pismeno-b"), ("poznamky.poznamka-51c", "2008/245", "paragraf-47.odsek-3.pismeno-c"), ("poznamky.poznamka-52", "2008/245", "paragraf-47.odsek-3.pismeno-d"), ("poznamky.poznamka-61", "2007/355", "paragraf-62.text.pismeno-f")] := by decide

private noncomputable def act_2011_405_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "1998/178" => act_1998_178.anchorTree.checkMember anchor path
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2002/151" => act_2002_151.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2005/199" => act_2005_199.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2010/119" => act_2010_119.anchorTree.checkMember anchor path
  | "2010/67" => act_2010_67.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_405_cross_anchors : crossAnchorFaults act_2011_405_lookupCross act_2011_405 = [("poznamky.poznamka-8", "2002/543", "paragraf-7.odsek-1.pismeno-c"), ("poznamky.poznamka-11", "2010/119", "paragraf-2.pismeno-a"), ("poznamky.poznamka-50", "2001/223", "paragraf-2.odsek-1")] := by decide

private noncomputable def act_2011_406_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2002/544" => act_2002_544.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2007/460" => act_2007_460.anchorTree.checkMember anchor path
  | "2007/663" => act_2007_663.anchorTree.checkMember anchor path
  | "2008/282" => act_2008_282.anchorTree.checkMember anchor path
  | "2026/69" => act_2026_69.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_406_cross_anchors : crossAnchorFaults act_2011_406_lookupCross act_2011_406 = [("poznamky.poznamka-1", "2008/282", "paragraf-11")] := by decide

private noncomputable def act_2011_409_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "1993/282" => act_1993_282.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/503" => act_2003_503.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2005/161" => act_2005_161.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_409_cross_anchors : crossAnchorFaults act_2011_409_lookupCross act_2011_409 = [("poznamky.poznamka-25", "2001/223", "paragraf-16.odsek-2")] := by decide

private noncomputable def act_2011_416_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2010/418" => act_2010_418.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_416_cross_anchors : crossAnchorFaults act_2011_416_lookupCross act_2011_416 = [("poznamky.poznamka-5", "2010/418", "prilohy.priloha-priloha_c_4_k_vyhlaske_c_418_2010_z_z.op-kriteria_vymedzenia_a_charakterizacie_utvarov_podzemnej_vody.op-odrazka_b.op-bod_1")] := by decide

private noncomputable def act_2011_422_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/363" => act_2011_363.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_422_cross_anchors : crossAnchorFaults act_2011_422_lookupCross act_2011_422 = [] := by decide

private noncomputable def act_2011_423_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/363" => act_2011_363.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_423_cross_anchors : crossAnchorFaults act_2011_423_lookupCross act_2011_423 = [] := by decide

private noncomputable def act_2011_424_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/363" => act_2011_363.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_424_cross_anchors : crossAnchorFaults act_2011_424_lookupCross act_2011_424 = [] := by decide

private noncomputable def act_2011_430_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2000/453" => act_2000_453.anchorTree.checkMember anchor path
  | "2002/532" => act_2002_532.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2006/532" => act_2006_532.anchorTree.checkMember anchor path
  | "2006/533" => act_2006_533.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_430_cross_anchors : crossAnchorFaults act_2011_430_lookupCross act_2011_430 = [("poznamky.poznamka-1", "2007/355", "paragraf-2.odsek-2.pismeno-f"), ("poznamky.poznamka-8", "2007/355", "paragraf-2.odsek-2.pismeno-q")] := by decide

private noncomputable def act_2011_431_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2011/430" => act_2011_430.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_431_cross_anchors : crossAnchorFaults act_2011_431_lookupCross act_2011_431 = [] := by decide

private noncomputable def act_2011_434_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/363" => act_2011_363.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_434_cross_anchors : crossAnchorFaults act_2011_434_lookupCross act_2011_434 = [] := by decide

private noncomputable def act_2011_472_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_472_cross_anchors : crossAnchorFaults act_2011_472_lookupCross act_2011_472 = [] := by decide

private noncomputable def act_2011_473_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2009/330" => act_2009_330.anchorTree.checkMember anchor path
  | "2011/179" => act_2011_179.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_473_cross_anchors : crossAnchorFaults act_2011_473_lookupCross act_2011_473 = [] := by decide

private noncomputable def act_2011_475_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2004/757" => act_2004_757.anchorTree.checkMember anchor path
  | "2005/543" => act_2005_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_475_cross_anchors : crossAnchorFaults act_2011_475_lookupCross act_2011_475 = [] := by decide

private noncomputable def act_2011_476_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/11" => act_2004_11.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_476_cross_anchors : crossAnchorFaults act_2011_476_lookupCross act_2011_476 = [] := by decide

private noncomputable def act_2011_477_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/11" => act_2004_11.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_477_cross_anchors : crossAnchorFaults act_2011_477_lookupCross act_2011_477 = [] := by decide

private noncomputable def act_2011_482_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/757" => act_2004_757.anchorTree.checkMember anchor path
  | "2005/543" => act_2005_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_482_cross_anchors : crossAnchorFaults act_2011_482_lookupCross act_2011_482 = [] := by decide

private noncomputable def act_2011_485_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/199" => act_2005_199.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_485_cross_anchors : crossAnchorFaults act_2011_485_lookupCross act_2011_485 = [("paragraf-5.odsek-4.pismeno-c", "2011/405", "paragraf-16.odsek-3.pismeno-a")] := by decide

private noncomputable def act_2011_486_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_486_cross_anchors : crossAnchorFaults act_2011_486_lookupCross act_2011_486 = [] := by decide

private noncomputable def act_2011_487_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_487_cross_anchors : crossAnchorFaults act_2011_487_lookupCross act_2011_487 = [] := by decide

private noncomputable def act_2011_488_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_488_cross_anchors : crossAnchorFaults act_2011_488_lookupCross act_2011_488 = [] := by decide

private noncomputable def act_2011_489_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_489_cross_anchors : crossAnchorFaults act_2011_489_lookupCross act_2011_489 = [] := by decide

private noncomputable def act_2011_490_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_490_cross_anchors : crossAnchorFaults act_2011_490_lookupCross act_2011_490 = [] := by decide

end SkLaw
