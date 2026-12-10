import SkLaw.Basic
import SkLaw.Acts.Shard017
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard024
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard043
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard056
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
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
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
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard139
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157

/-! Generated cross-anchor shard 067 (19 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2007_343_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/192" => act_1964_192.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1980/133" => act_1980_133.anchorTree.checkMember anchor path
  | "1980/134" => act_1980_134.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2001/147" => act_2001_147.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_343_cross_anchors : crossAnchorFaults act_2007_343_lookupCross act_2007_343 = [] := by decide

private noncomputable def act_2007_355_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/312" => act_2001_312.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2006/125" => act_2006_125.anchorTree.checkMember anchor path
  | "2006/276" => act_2006_276.anchorTree.checkMember anchor path
  | "2006/281" => act_2006_281.anchorTree.checkMember anchor path
  | "2006/391" => act_2006_391.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2010/131" => act_2010_131.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2010/296" => act_2010_296.anchorTree.checkMember anchor path
  | "2010/67" => act_2010_67.anchorTree.checkMember anchor path
  | "2013/153" => act_2013_153.anchorTree.checkMember anchor path
  | "2013/83" => act_2013_83.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2016/209" => act_2016_209.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | "2018/87" => act_2018_87.anchorTree.checkMember anchor path
  | "2024/108" => act_2024_108.anchorTree.checkMember anchor path
  | "2024/121" => act_2024_121.anchorTree.checkMember anchor path
  | "2024/292" => act_2024_292.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | "2025/83" => act_2025_83.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_355_cross_anchors : crossAnchorFaults act_2007_355_lookupCross act_2007_355 = [("poznamky.poznamka-6", "2001/312", "paragraf-30.odsek-3"), ("poznamky.poznamka-7", "2001/312", "paragraf-7.odsek-4"), ("poznamky.poznamka-8a", "2006/124", "paragraf-26.odsek-3"), ("poznamky.poznamka-70", "2001/312", "paragraf-53.odsek-1.pismeno-e")] := by decide

private noncomputable def act_2007_356_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_356_cross_anchors : crossAnchorFaults act_2007_356_lookupCross act_2007_356 = [] := by decide

private noncomputable def act_2007_359_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2002/151" => act_2002_151.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/245" => act_2003_245.anchorTree.checkMember anchor path
  | "2004/205" => act_2004_205.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/587" => act_2004_587.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2008/514" => act_2008_514.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_359_cross_anchors : crossAnchorFaults act_2007_359_lookupCross act_2007_359 = [("poznamky.poznamka-1", "2003/245", "paragraf-2.odsek-4"), ("poznamky.poznamka-3", "2001/223", "paragraf-7.odsek-1"), ("poznamky.poznamka-3", "2001/223", "paragraf-7.odsek-1.pismeno-g"), ("poznamky.poznamka-3", "2001/223", "paragraf-7.odsek-1.pismeno-j"), ("poznamky.poznamka-3", "2001/223", "paragraf-7.odsek-1.pismeno-l"), ("poznamky.poznamka-3", "2001/223", "paragraf-7.odsek-1.pismeno-r"), ("poznamky.poznamka-4", "2001/223", "paragraf-15.odsek-1"), ("poznamky.poznamka-38", "2004/364", "paragraf-4.odsek-14.pismeno-e"), ("poznamky.poznamka-39", "2003/245", "paragraf-6"), ("poznamky.poznamka-39", "2003/245", "paragraf-23"), ("poznamky.poznamka-39", "2006/24", "paragraf-27"), ("poznamky.poznamka-51", "2001/223", "paragraf-76"), ("poznamky.poznamka-52", "2003/245", "paragraf-2.odsek-4")] := by decide

private noncomputable def act_2007_364_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2007/50" => act_2007_50.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_364_cross_anchors : crossAnchorFaults act_2007_364_lookupCross act_2007_364 = [] := by decide

private noncomputable def act_2007_365_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2007/50" => act_2007_50.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_365_cross_anchors : crossAnchorFaults act_2007_365_lookupCross act_2007_365 = [] := by decide

private noncomputable def act_2007_367_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2003/288" => act_2003_288.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_367_cross_anchors : crossAnchorFaults act_2007_367_lookupCross act_2007_367 = [] := by decide

private noncomputable def act_2007_373_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_373_cross_anchors : crossAnchorFaults act_2007_373_lookupCross act_2007_373 = [] := by decide

private noncomputable def act_2007_392_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_392_cross_anchors : crossAnchorFaults act_2007_392_lookupCross act_2007_392 = [("poznamky.poznamka-4", "2004/364", "paragraf-31.odsek-4.pismeno-a.bod-6")] := by decide

private noncomputable def act_2007_401_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2004/94" => act_2004_94.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_401_cross_anchors : crossAnchorFaults act_2007_401_lookupCross act_2007_401 = [] := by decide

private noncomputable def act_2007_409_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/656" => act_2004_656.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_409_cross_anchors : crossAnchorFaults act_2007_409_lookupCross act_2007_409 = [("poznamky.poznamka-1", "2004/656", "paragraf-2.pismeno-c.bod-28"), ("poznamky.poznamka-2", "2004/656", "paragraf-41.odsek-6.pismeno-f"), ("poznamky.poznamka-3", "2004/656", "paragraf-41.odsek-1.pismeno-c"), ("poznamky.poznamka-4", "2004/656", "paragraf-43.odsek-6.pismeno-g"), ("poznamky.poznamka-5", "2004/656", "paragraf-43.odsek-1.pismeno-c"), ("poznamky.poznamka-6", "2004/656", "paragraf-46.odsek-6.pismeno-f"), ("poznamky.poznamka-7", "2004/656", "paragraf-46.odsek-1.pismeno-c"), ("poznamky.poznamka-8", "2004/656", "paragraf-43.odsek-6.pismeno-g"), ("poznamky.poznamka-9", "2004/656", "paragraf-41.odsek-6.pismeno-f"), ("poznamky.poznamka-10", "2004/656", "paragraf-17"), ("poznamky.poznamka-11", "2004/656", "paragraf-41.odsek-6.pismeno-d"), ("poznamky.poznamka-12", "2004/656", "paragraf-15.odsek-1.pismeno-a"), ("poznamky.poznamka-12", "2004/656", "paragraf-15.odsek-3.pismeno-e"), ("poznamky.poznamka-14", "2004/656", "paragraf-43.odsek-6.pismeno-f"), ("poznamky.poznamka-15", "2004/656", "paragraf-40.odsek-2.pismeno-a"), ("poznamky.poznamka-17", "2004/656", "paragraf-20.odsek-1.pismeno-a"), ("poznamky.poznamka-18", "2004/656", "paragraf-46.odsek-6.pismeno-d"), ("poznamky.poznamka-19", "2004/656", "paragraf-45.odsek-2")] := by decide

private noncomputable def act_2007_410_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_410_cross_anchors : crossAnchorFaults act_2007_410_lookupCross act_2007_410 = [("poznamky.poznamka-3", "2006/124", "paragraf-26"), ("poznamky.poznamka-13", "2007/355", "paragraf-6.odsek-5.pismeno-b")] := by decide

private noncomputable def act_2007_448_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_448_cross_anchors : crossAnchorFaults act_2007_448_lookupCross act_2007_448 = [("frontmatter", "2007/355", "paragraf-62.text.pismeno-p")] := by decide

private noncomputable def act_2007_460_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1954/65" => act_1954_65.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2001/302" => act_2001_302.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/583" => act_2004_583.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_460_cross_anchors : crossAnchorFaults act_2007_460_lookupCross act_2007_460 = [] := by decide

private noncomputable def act_2007_461_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2007/462" => act_2007_462.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_461_cross_anchors : crossAnchorFaults act_2007_461_lookupCross act_2007_461 = [] := by decide

private noncomputable def act_2007_462_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2006/125" => act_2006_125.anchorTree.checkMember anchor path
  | "2007/461" => act_2007_461.anchorTree.checkMember anchor path
  | "2009/514" => act_2009_514.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2012/56" => act_2012_56.anchorTree.checkMember anchor path
  | "2015/351" => act_2015_351.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_462_cross_anchors : crossAnchorFaults act_2007_462_lookupCross act_2007_462 = [] := by decide

private noncomputable def act_2007_469_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/544" => act_2002_544.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_469_cross_anchors : crossAnchorFaults act_2007_469_lookupCross act_2007_469 = [] := by decide

private noncomputable def act_2007_474_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_474_cross_anchors : crossAnchorFaults act_2007_474_lookupCross act_2007_474 = [] := by decide

private noncomputable def act_2007_480_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_480_cross_anchors : crossAnchorFaults act_2007_480_lookupCross act_2007_480 = [] := by decide

end SkLaw
