import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard064
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 114 (19 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2018_314_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/120" => act_1993_120.anchorTree.checkMember anchor path
  | "1996/350" => act_1996_350.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2001/154" => act_2001_154.anchorTree.checkMember anchor path
  | "2004/357" => act_2004_357.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2013/402" => act_2013_402.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_314_cross_anchors : crossAnchorFaults act_2018_314_lookupCross act_2018_314 = [("paragraf-58.odsek-1.pismeno-k", "1992/460", "ustavnyclanok-154d.odsek-2"), ("poznamky.poznamka-9", "2013/402", "paragraf-6.odsek-2"), ("poznamky.poznamka-9", "2013/402", "paragraf-6.odsek-3"), ("poznamky.poznamka-11", "2000/385", "paragraf-120.odsek-2"), ("poznamky.poznamka-12", "2000/385", "paragraf-120.odsek-4")] := by decide

private noncomputable def act_2018_324_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/463" => act_2003_463.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_324_cross_anchors : crossAnchorFaults act_2018_324_lookupCross act_2018_324 = [] := by decide

private noncomputable def act_2018_329_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2008/514" => act_2008_514.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2018/330" => act_2018_330.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_329_cross_anchors : crossAnchorFaults act_2018_329_lookupCross act_2018_329 = [] := by decide

private noncomputable def act_2018_330_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2018/329" => act_2018_329.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_330_cross_anchors : crossAnchorFaults act_2018_330_lookupCross act_2018_330 = [] := by decide

private noncomputable def act_2018_342_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2006/582" => act_2006_582.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_342_cross_anchors : crossAnchorFaults act_2018_342_lookupCross act_2018_342 = [] := by decide

private noncomputable def act_2018_346_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_346_cross_anchors : crossAnchorFaults act_2018_346_lookupCross act_2018_346 = [] := by decide

private noncomputable def act_2018_350_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_350_cross_anchors : crossAnchorFaults act_2018_350_lookupCross act_2018_350 = [] := by decide

private noncomputable def act_2018_364_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_364_cross_anchors : crossAnchorFaults act_2018_364_lookupCross act_2018_364 = [] := by decide

private noncomputable def act_2018_370_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/2" => act_1991_2.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_370_cross_anchors : crossAnchorFaults act_2018_370_lookupCross act_2018_370 = [("poznamky.poznamka-13", "2015/281", "paragraf-157.odsek-8")] := by decide

private noncomputable def act_2018_381_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2018/216" => act_2018_216.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_381_cross_anchors : crossAnchorFaults act_2018_381_lookupCross act_2018_381 = [("poznamky.poznamka-4", "2002/543", "paragraf-7a"), ("poznamky.poznamka-5", "2002/543", "paragraf-7a.odsek-7")] := by decide

private noncomputable def act_2018_382_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2010/269" => act_2010_269.anchorTree.checkMember anchor path
  | "2010/7" => act_2010_7.anchorTree.checkMember anchor path
  | "2015/366" => act_2015_366.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2020/78" => act_2020_78.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_382_cross_anchors : crossAnchorFaults act_2018_382_lookupCross act_2018_382 = [] := by decide

private noncomputable def act_2018_383_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2018/216" => act_2018_216.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_383_cross_anchors : crossAnchorFaults act_2018_383_lookupCross act_2018_383 = [] := by decide

private noncomputable def act_2018_402_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_402_cross_anchors : crossAnchorFaults act_2018_402_lookupCross act_2018_402 = [] := by decide

private noncomputable def act_2018_403_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_403_cross_anchors : crossAnchorFaults act_2018_403_lookupCross act_2018_403 = [] := by decide

private noncomputable def act_2018_404_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_404_cross_anchors : crossAnchorFaults act_2018_404_lookupCross act_2018_404 = [] := by decide

private noncomputable def act_2019_11_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_11_cross_anchors : crossAnchorFaults act_2019_11_lookupCross act_2019_11 = [] := by decide

private noncomputable def act_2019_21_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2018/308" => act_2018_308.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_21_cross_anchors : crossAnchorFaults act_2019_21_lookupCross act_2019_21 = [] := by decide

private noncomputable def act_2019_30_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/138" => act_1992_138.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "2001/65" => act_2001_65.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2013/417" => act_2013_417.anchorTree.checkMember anchor path
  | "2014/1" => act_2014_1.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2016/127" => act_2016_127.anchorTree.checkMember anchor path
  | "2016/148" => act_2016_148.anchorTree.checkMember anchor path
  | "2016/193" => act_2016_193.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | "2024/108" => act_2024_108.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_30_cross_anchors : crossAnchorFaults act_2019_30_lookupCross act_2019_30 = [("poznamky.poznamka-23", "2008/245", "paragraf-137.pismeno-a"), ("poznamky.poznamka-23", "2008/245", "paragraf-137.pismeno-b"), ("poznamky.poznamka-63", "2016/148", "paragraf-2.odsek-1.pismeno-a")] := by decide

private noncomputable def act_2019_31_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2018/308" => act_2018_308.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_31_cross_anchors : crossAnchorFaults act_2019_31_lookupCross act_2019_31 = [] := by decide

end SkLaw
