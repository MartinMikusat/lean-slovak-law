import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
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
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard122
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard146
import SkLaw.Acts.Shard147
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard151
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 127 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2022_478_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2018/308" => act_2018_308.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_478_cross_anchors : crossAnchorFaults act_2022_478_lookupCross act_2022_478 = [] := by decide

private noncomputable def act_2022_492_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2018/69" => act_2018_69.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_492_cross_anchors : crossAnchorFaults act_2022_492_lookupCross act_2022_492 = [] := by decide

private noncomputable def act_2022_493_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2018/69" => act_2018_69.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_493_cross_anchors : crossAnchorFaults act_2022_493_lookupCross act_2022_493 = [] := by decide

private noncomputable def act_2022_497_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2021/187" => act_2021_187.anchorTree.checkMember anchor path
  | "2024/367" => act_2024_367.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_497_cross_anchors : crossAnchorFaults act_2022_497_lookupCross act_2022_497 = [] := by decide

private noncomputable def act_2022_500_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/39" => act_1993_39.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/319" => act_2002_319.anchorTree.checkMember anchor path
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2018/69" => act_2018_69.anchorTree.checkMember anchor path
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | "2024/367" => act_2024_367.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_500_cross_anchors : crossAnchorFaults act_2022_500_lookupCross act_2022_500 = [] := by decide

private noncomputable def act_2022_503_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2005/555" => act_2005_555.anchorTree.checkMember anchor path
  | "2014/321" => act_2014_321.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_503_cross_anchors : crossAnchorFaults act_2022_503_lookupCross act_2022_503 = [] := by decide

private noncomputable def act_2022_511_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2016/272" => act_2016_272.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_511_cross_anchors : crossAnchorFaults act_2022_511_lookupCross act_2022_511 = [("frontmatter", "2013/305", "paragraf-59.odsek-1.pismeno-j")] := by decide

private noncomputable def act_2022_519_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_519_cross_anchors : crossAnchorFaults act_2022_519_lookupCross act_2022_519 = [] := by decide

private noncomputable def act_2022_526_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_526_cross_anchors : crossAnchorFaults act_2022_526_lookupCross act_2022_526 = [("poznamky.poznamka-12", "2004/523", "paragraf-30aa.odsek-22")] := by decide

private noncomputable def act_2023_3_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1998/194" => act_1998_194.anchorTree.checkMember anchor path
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2002/735" => act_2002_735.anchorTree.checkMember anchor path
  | "2003/504" => act_2003_504.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2007/55" => act_2007_55.anchorTree.checkMember anchor path
  | "2007/58" => act_2007_58.anchorTree.checkMember anchor path
  | "2009/313" => act_2009_313.anchorTree.checkMember anchor path
  | "2010/275" => act_2010_275.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | "2011/488" => act_2011_488.anchorTree.checkMember anchor path
  | "2012/18" => act_2012_18.anchorTree.checkMember anchor path
  | "2012/20" => act_2012_20.anchorTree.checkMember anchor path
  | "2013/97" => act_2013_97.anchorTree.checkMember anchor path
  | "2015/75" => act_2015_75.anchorTree.checkMember anchor path
  | "2016/151" => act_2016_151.anchorTree.checkMember anchor path
  | "2016/215" => act_2016_215.anchorTree.checkMember anchor path
  | "2016/315" => act_2016_315.anchorTree.checkMember anchor path
  | "2017/174" => act_2017_174.anchorTree.checkMember anchor path
  | "2017/280" => act_2017_280.anchorTree.checkMember anchor path
  | "2018/305" => act_2018_305.anchorTree.checkMember anchor path
  | "2020/282" => act_2020_282.anchorTree.checkMember anchor path
  | "2022/435" => act_2022_435.anchorTree.checkMember anchor path
  | "2022/436" => act_2022_436.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_3_cross_anchors : crossAnchorFaults act_2023_3_lookupCross act_2023_3 = [] := by decide

private noncomputable def act_2023_15_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_15_cross_anchors : crossAnchorFaults act_2023_15_lookupCross act_2023_15 = [] := by decide

private noncomputable def act_2023_19_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2015/423" => act_2015_423.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_19_cross_anchors : crossAnchorFaults act_2023_19_lookupCross act_2023_19 = [("paragraf-3.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-3"), ("paragraf-5.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-4")] := by decide

private noncomputable def act_2023_29_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/363" => act_2011_363.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_29_cross_anchors : crossAnchorFaults act_2023_29_lookupCross act_2023_29 = [("frontmatter", "2011/363", "paragraf-21.odsek-15"), ("paragraf-1.odsek-1.pismeno-a", "2011/363", "paragraf-14a"), ("paragraf-1.odsek-1.pismeno-d", "2011/363", "paragraf-14a")] := by decide

private noncomputable def act_2023_35_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1999/184" => act_1999_184.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_35_cross_anchors : crossAnchorFaults act_2023_35_lookupCross act_2023_35 = [] := by decide

private noncomputable def act_2023_36_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_36_cross_anchors : crossAnchorFaults act_2023_36_lookupCross act_2023_36 = [] := by decide

private noncomputable def act_2023_38_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_38_cross_anchors : crossAnchorFaults act_2023_38_lookupCross act_2023_38 = [] := by decide

private noncomputable def act_2023_39_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_39_cross_anchors : crossAnchorFaults act_2023_39_lookupCross act_2023_39 = [] := by decide

private noncomputable def act_2023_40_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_40_cross_anchors : crossAnchorFaults act_2023_40_lookupCross act_2023_40 = [] := by decide

private noncomputable def act_2023_51_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2015/107" => act_2015_107.anchorTree.checkMember anchor path
  | "2020/78" => act_2020_78.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_51_cross_anchors : crossAnchorFaults act_2023_51_lookupCross act_2023_51 = [] := by decide

private noncomputable def act_2023_53_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/176" => act_2004_176.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2012/351" => act_2012_351.anchorTree.checkMember anchor path
  | "2012/414" => act_2012_414.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | "2018/60" => act_2018_60.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_53_cross_anchors : crossAnchorFaults act_2023_53_lookupCross act_2023_53 = [] := by decide

private noncomputable def act_2023_56_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_56_cross_anchors : crossAnchorFaults act_2023_56_lookupCross act_2023_56 = [] := by decide

private noncomputable def act_2023_61_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2011/392" => act_2011_392.anchorTree.checkMember anchor path
  | "2018/69" => act_2018_69.anchorTree.checkMember anchor path
  | "2022/264" => act_2022_264.anchorTree.checkMember anchor path
  | "2022/265" => act_2022_265.anchorTree.checkMember anchor path
  | "2022/497" => act_2022_497.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_61_cross_anchors : crossAnchorFaults act_2023_61_lookupCross act_2023_61 = [] := by decide

private noncomputable def act_2023_63_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_63_cross_anchors : crossAnchorFaults act_2023_63_lookupCross act_2023_63 = [] := by decide

private noncomputable def act_2023_64_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2022/497" => act_2022_497.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_64_cross_anchors : crossAnchorFaults act_2023_64_lookupCross act_2023_64 = [] := by decide

private noncomputable def act_2023_75_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | _ => false
theorem act_2023_75_cross_anchors : crossAnchorFaults act_2023_75_lookupCross act_2023_75 = [] := by decide

end SkLaw
