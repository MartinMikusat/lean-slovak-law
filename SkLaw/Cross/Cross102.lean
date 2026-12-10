import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard064
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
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
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 102 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2015_392_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1997/80" => act_1997_80.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2006/25" => act_2006_25.anchorTree.checkMember anchor path
  | "2010/151" => act_2010_151.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_392_cross_anchors : crossAnchorFaults act_2015_392_lookupCross act_2015_392 = [("poznamky.poznamka-7", "2006/25", "paragraf-1.odsek-3.pismeno-c"), ("poznamky.poznamka-10", "2011/404", "paragraf-24.odsek-1.pismeno-d")] := by decide

private noncomputable def act_2015_398_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2011/533" => act_2011_533.anchorTree.checkMember anchor path
  | "2013/161" => act_2013_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_398_cross_anchors : crossAnchorFaults act_2015_398_lookupCross act_2015_398 = [] := by decide

private noncomputable def act_2015_400_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "1996/350" => act_1996_350.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2007/103" => act_2007_103.anchorTree.checkMember anchor path
  | "2014/180" => act_2014_180.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_400_cross_anchors : crossAnchorFaults act_2015_400_lookupCross act_2015_400 = [] := by decide

private noncomputable def act_2015_410_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2002/628" => act_2002_628.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2016/272" => act_2016_272.anchorTree.checkMember anchor path
  | "2019/48" => act_2019_48.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2020/78" => act_2020_78.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_410_cross_anchors : crossAnchorFaults act_2015_410_lookupCross act_2015_410 = [] := by decide

private noncomputable def act_2015_411_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/2" => act_1991_2.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_411_cross_anchors : crossAnchorFaults act_2015_411_lookupCross act_2015_411 = [("poznamky.poznamka-2", "2001/483", "paragraf-84"), ("poznamky.poznamka-3", "2001/483", "paragraf-85a"), ("poznamky.poznamka-12", "2015/281", "paragraf-157.odsek-8"), ("poznamky.poznamka-13", "2015/281", "paragraf-157.odsek-8")] := by decide

private noncomputable def act_2015_413_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_413_cross_anchors : crossAnchorFaults act_2015_413_lookupCross act_2015_413 = [] := by decide

private noncomputable def act_2015_414_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_414_cross_anchors : crossAnchorFaults act_2015_414_lookupCross act_2015_414 = [] := by decide

private noncomputable def act_2015_422_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1992/138" => act_1992_138.anchorTree.checkMember anchor path
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "2002/544" => act_2002_544.anchorTree.checkMember anchor path
  | "2003/586" => act_2003_586.anchorTree.checkMember anchor path
  | "2004/344" => act_2004_344.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2006/125" => act_2006_125.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2019/138" => act_2019_138.anchorTree.checkMember anchor path
  | "2024/292" => act_2024_292.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_422_cross_anchors : crossAnchorFaults act_2015_422_lookupCross act_2015_422 = [] := by decide

private noncomputable def act_2015_423_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1990/377" => act_1990_377.anchorTree.checkMember anchor path
  | "1990/401" => act_1990_401.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/42" => act_1992_42.anchorTree.checkMember anchor path
  | "1992/78" => act_1992_78.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/583" => act_2004_583.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2005/85" => act_2005_85.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2015/422" => act_2015_422.anchorTree.checkMember anchor path
  | "2016/91" => act_2016_91.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | "2023/53" => act_2023_53.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_423_cross_anchors : crossAnchorFaults act_2015_423_lookupCross act_2015_423 = [("poznamky.poznamka-23", "2001/566", "paragraf-71f.odsek-3.pismeno-b"), ("poznamky.poznamka-23", "2001/566", "paragraf-132d.odsek-1.pismeno-c"), ("poznamky.poznamka-23", "2001/566", "paragraf-132d.odsek-1.pismeno-d"), ("poznamky.poznamka-23", "2001/566", "paragraf-132d.odsek-1.pismeno-e")] := by decide

private noncomputable def act_2015_436_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_436_cross_anchors : crossAnchorFaults act_2015_436_lookupCross act_2015_436 = [] := by decide

private noncomputable def act_2015_440_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/583" => act_2004_583.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2010/524" => act_2010_524.anchorTree.checkMember anchor path
  | "2010/526" => act_2010_526.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2011/406" => act_2011_406.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2014/1" => act_2014_1.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/422" => act_2015_422.anchorTree.checkMember anchor path
  | "2019/310" => act_2019_310.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_440_cross_anchors : crossAnchorFaults act_2015_440_lookupCross act_2015_440 = [("poznamky.poznamka-28", "2010/524", "paragraf-2.odsek-1.pismeno-f"), ("poznamky.poznamka-29", "2010/524", "paragraf-2.odsek-1.pismeno-f")] := by decide

private noncomputable def act_2015_441_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_441_cross_anchors : crossAnchorFaults act_2015_441_lookupCross act_2015_441 = [] := by decide

private noncomputable def act_2015_446_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/359" => act_2015_359.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_446_cross_anchors : crossAnchorFaults act_2015_446_lookupCross act_2015_446 = [] := by decide

private noncomputable def act_2015_447_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1990/401" => act_1990_401.anchorTree.checkMember anchor path
  | "2001/193" => act_2001_193.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/582" => act_2004_582.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/539" => act_2008_539.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2010/443" => act_2010_443.anchorTree.checkMember anchor path
  | "2015/61" => act_2015_61.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_447_cross_anchors : crossAnchorFaults act_2015_447_lookupCross act_2015_447 = [] := by decide

private noncomputable def act_2016_1_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | "2023/53" => act_2023_53.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_1_cross_anchors : crossAnchorFaults act_2016_1_lookupCross act_2016_1 = [] := by decide

private noncomputable def act_2016_5_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2014/219" => act_2014_219.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_5_cross_anchors : crossAnchorFaults act_2016_5_lookupCross act_2016_5 = [] := by decide

private noncomputable def act_2016_11_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "2013/39" => act_2013_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_11_cross_anchors : crossAnchorFaults act_2016_11_lookupCross act_2016_11 = [("paragraf-5.odsek-1.pismeno-b", "2013/39", "paragraf-11.odsek-4.pismeno-d")] := by decide

private noncomputable def act_2016_13_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2014/321" => act_2014_321.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_13_cross_anchors : crossAnchorFaults act_2016_13_lookupCross act_2016_13 = [] := by decide

private noncomputable def act_2016_14_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2014/321" => act_2014_321.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_14_cross_anchors : crossAnchorFaults act_2016_14_lookupCross act_2016_14 = [] := by decide

private noncomputable def act_2016_15_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_15_cross_anchors : crossAnchorFaults act_2016_15_lookupCross act_2016_15 = [] := by decide

private noncomputable def act_2016_16_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/422" => act_2015_422.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_16_cross_anchors : crossAnchorFaults act_2016_16_lookupCross act_2016_16 = [] := by decide

private noncomputable def act_2016_19_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2013/488" => act_2013_488.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_19_cross_anchors : crossAnchorFaults act_2016_19_lookupCross act_2016_19 = [] := by decide

private noncomputable def act_2016_41_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_41_cross_anchors : crossAnchorFaults act_2016_41_lookupCross act_2016_41 = [] := by decide

private noncomputable def act_2016_42_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_42_cross_anchors : crossAnchorFaults act_2016_42_lookupCross act_2016_42 = [] := by decide

private noncomputable def act_2016_44_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2006/280" => act_2006_280.anchorTree.checkMember anchor path
  | "2009/9" => act_2009_9.anchorTree.checkMember anchor path
  | "2015/387" => act_2015_387.anchorTree.checkMember anchor path
  | "2016/45" => act_2016_45.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_44_cross_anchors : crossAnchorFaults act_2016_44_lookupCross act_2016_44 = [] := by decide

end SkLaw
