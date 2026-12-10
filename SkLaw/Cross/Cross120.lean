import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard084
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard122
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard146
import SkLaw.Acts.Shard147
import SkLaw.Acts.Shard150

/-! Generated cross-anchor shard 120 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2020_248_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_248_cross_anchors : crossAnchorFaults act_2020_248_lookupCross act_2020_248 = [] := by decide

private noncomputable def act_2020_262_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/396" => act_2012_396.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_262_cross_anchors : crossAnchorFaults act_2020_262_lookupCross act_2020_262 = [] := by decide

private noncomputable def act_2020_263_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_263_cross_anchors : crossAnchorFaults act_2020_263_lookupCross act_2020_263 = [] := by decide

private noncomputable def act_2020_282_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1998/194" => act_1998_194.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_282_cross_anchors : crossAnchorFaults act_2020_282_lookupCross act_2020_282 = [] := by decide

private noncomputable def act_2020_283_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/322" => act_2003_322.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_283_cross_anchors : crossAnchorFaults act_2020_283_lookupCross act_2020_283 = [("poznamky.poznamka-4", "2005/300", "paragraf-378")] := by decide

private noncomputable def act_2020_299_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/138" => act_1991_138.anchorTree.checkMember anchor path
  | "1991/308" => act_1991_308.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "2001/446" => act_2001_446.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2016/91" => act_2016_91.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | "2019/138" => act_2019_138.anchorTree.checkMember anchor path
  | "2022/264" => act_2022_264.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_299_cross_anchors : crossAnchorFaults act_2020_299_lookupCross act_2020_299 = [] := by decide

private noncomputable def act_2020_307_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2019/223" => act_2019_223.anchorTree.checkMember anchor path
  | "2019/441" => act_2019_441.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_307_cross_anchors : crossAnchorFaults act_2020_307_lookupCross act_2020_307 = [] := by decide

private noncomputable def act_2020_312_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/15" => act_2005_15.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2005/8" => act_2005_8.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2013/94" => act_2013_94.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_312_cross_anchors : crossAnchorFaults act_2020_312_lookupCross act_2020_312 = [("poznamky.poznamka-7", "2008/448", "paragraf-92.odsek-11")] := by decide

private noncomputable def act_2020_332_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_332_cross_anchors : crossAnchorFaults act_2020_332_lookupCross act_2020_332 = [] := by decide

private noncomputable def act_2020_353_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | "2020/67" => act_2020_67.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_353_cross_anchors : crossAnchorFaults act_2020_353_lookupCross act_2020_353 = [] := by decide

private noncomputable def act_2020_391_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1996/350" => act_1996_350.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2015/400" => act_2015_400.anchorTree.checkMember anchor path
  | "2015/422" => act_2015_422.anchorTree.checkMember anchor path
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_391_cross_anchors : crossAnchorFaults act_2020_391_lookupCross act_2020_391 = [] := by decide

private noncomputable def act_2020_397_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/435" => act_2001_435.anchorTree.checkMember anchor path
  | "2002/444" => act_2002_444.anchorTree.checkMember anchor path
  | "2007/517" => act_2007_517.anchorTree.checkMember anchor path
  | "2015/126" => act_2015_126.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_397_cross_anchors : crossAnchorFaults act_2020_397_lookupCross act_2020_397 = [] := by decide

private noncomputable def act_2020_421_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2016/315" => act_2016_315.anchorTree.checkMember anchor path
  | "2016/90" => act_2016_90.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_421_cross_anchors : crossAnchorFaults act_2020_421_lookupCross act_2020_421 = [] := by decide

private noncomputable def act_2020_425_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/2" => act_1991_2.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_425_cross_anchors : crossAnchorFaults act_2020_425_lookupCross act_2020_425 = [] := by decide

private noncomputable def act_2020_431_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_431_cross_anchors : crossAnchorFaults act_2020_431_lookupCross act_2020_431 = [] := by decide

private noncomputable def act_2020_432_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_432_cross_anchors : crossAnchorFaults act_2020_432_lookupCross act_2020_432 = [] := by decide

private noncomputable def act_2020_441_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/98" => act_2004_98.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_441_cross_anchors : crossAnchorFaults act_2020_441_lookupCross act_2020_441 = [] := by decide

private noncomputable def act_2020_445_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2019/142" => act_2019_142.anchorTree.checkMember anchor path
  | "2019/30" => act_2019_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_445_cross_anchors : crossAnchorFaults act_2020_445_lookupCross act_2020_445 = [] := by decide

private noncomputable def act_2020_449_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_449_cross_anchors : crossAnchorFaults act_2020_449_lookupCross act_2020_449 = [] := by decide

private noncomputable def act_2021_24_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_24_cross_anchors : crossAnchorFaults act_2021_24_lookupCross act_2021_24 = [] := by decide

private noncomputable def act_2021_30_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_30_cross_anchors : crossAnchorFaults act_2021_30_lookupCross act_2021_30 = [] := by decide

private noncomputable def act_2021_33_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_33_cross_anchors : crossAnchorFaults act_2021_33_lookupCross act_2021_33 = [] := by decide

private noncomputable def act_2021_34_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_34_cross_anchors : crossAnchorFaults act_2021_34_lookupCross act_2021_34 = [] := by decide

private noncomputable def act_2021_35_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_35_cross_anchors : crossAnchorFaults act_2021_35_lookupCross act_2021_35 = [] := by decide

private noncomputable def act_2021_36_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_36_cross_anchors : crossAnchorFaults act_2021_36_lookupCross act_2021_36 = [] := by decide

end SkLaw
