import SkLaw.Basic
import SkLaw.Acts.Shard003
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard064
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard116
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard139
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard146
import SkLaw.Acts.Shard152

/-! Generated cross-anchor shard 085 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2012_20_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2003/278" => act_2003_278.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_20_cross_anchors : crossAnchorFaults act_2012_20_lookupCross act_2012_20 = [("poznamky.poznamka-3", "2001/223", "paragraf-18.odsek-4")] := by decide

private noncomputable def act_2012_21_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_21_cross_anchors : crossAnchorFaults act_2012_21_lookupCross act_2012_21 = [] := by decide

private noncomputable def act_2012_30_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2006/57" => act_2006_57.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_30_cross_anchors : crossAnchorFaults act_2012_30_lookupCross act_2012_30 = [("poznamky.poznamka-3", "2001/314", "paragraf-2.odsek-1.pismeno-b")] := by decide

private noncomputable def act_2012_33_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2011/430" => act_2011_430.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_33_cross_anchors : crossAnchorFaults act_2012_33_lookupCross act_2012_33 = [] := by decide

private noncomputable def act_2012_37_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_37_cross_anchors : crossAnchorFaults act_2012_37_lookupCross act_2012_37 = [] := by decide

private noncomputable def act_2012_39_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_39_cross_anchors : crossAnchorFaults act_2012_39_lookupCross act_2012_39 = [] := by decide

private noncomputable def act_2012_40_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_40_cross_anchors : crossAnchorFaults act_2012_40_lookupCross act_2012_40 = [] := by decide

private noncomputable def act_2012_41_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_41_cross_anchors : crossAnchorFaults act_2012_41_lookupCross act_2012_41 = [] := by decide

private noncomputable def act_2012_44_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_44_cross_anchors : crossAnchorFaults act_2012_44_lookupCross act_2012_44 = [] := by decide

private noncomputable def act_2012_51_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/54" => act_1946_54.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_51_cross_anchors : crossAnchorFaults act_2012_51_lookupCross act_2012_51 = [] := by decide

private noncomputable def act_2012_56_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1991/564" => act_1991_564.anchorTree.checkMember anchor path
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2001/302" => act_2001_302.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/151" => act_2002_151.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/462" => act_2007_462.anchorTree.checkMember anchor path
  | "2009/514" => act_2009_514.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2010/119" => act_2010_119.anchorTree.checkMember anchor path
  | "2010/67" => act_2010_67.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2020/283" => act_2020_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_56_cross_anchors : crossAnchorFaults act_2012_56_lookupCross act_2012_56 = [("poznamky.poznamka-49", "1988/51", "paragraf-22"), ("poznamky.poznamka-49", "2001/223", "paragraf-23"), ("poznamky.poznamka-49", "2001/223", "paragraf-24"), ("poznamky.poznamka-49", "2007/355", "paragraf-45"), ("poznamky.poznamka-49", "2010/119", "paragraf-4"), ("poznamky.poznamka-67", "2001/302", "paragraf-22.odsek-2")] := by decide

private noncomputable def act_2012_59_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_59_cross_anchors : crossAnchorFaults act_2012_59_lookupCross act_2012_59 = [] := by decide

private noncomputable def act_2012_60_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_60_cross_anchors : crossAnchorFaults act_2012_60_lookupCross act_2012_60 = [] := by decide

private noncomputable def act_2012_63_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_63_cross_anchors : crossAnchorFaults act_2012_63_lookupCross act_2012_63 = [] := by decide

private noncomputable def act_2012_78_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/128" => act_2002_128.anchorTree.checkMember anchor path
  | "2010/119" => act_2010_119.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_78_cross_anchors : crossAnchorFaults act_2012_78_lookupCross act_2012_78 = [("poznamky.poznamka-17", "2010/119", "paragraf-2.pismeno-c")] := by decide

private noncomputable def act_2012_82_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_82_cross_anchors : crossAnchorFaults act_2012_82_lookupCross act_2012_82 = [] := by decide

private noncomputable def act_2012_93_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_93_cross_anchors : crossAnchorFaults act_2012_93_lookupCross act_2012_93 = [] := by decide

private noncomputable def act_2012_99_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_99_cross_anchors : crossAnchorFaults act_2012_99_lookupCross act_2012_99 = [] := by decide

private noncomputable def act_2012_112_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_112_cross_anchors : crossAnchorFaults act_2012_112_lookupCross act_2012_112 = [] := by decide

private noncomputable def act_2012_114_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/319" => act_2002_319.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_114_cross_anchors : crossAnchorFaults act_2012_114_lookupCross act_2012_114 = [] := by decide

private noncomputable def act_2012_124_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/78" => act_1992_78.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2012/56" => act_2012_56.anchorTree.checkMember anchor path
  | "2015/423" => act_2015_423.anchorTree.checkMember anchor path
  | "2023/53" => act_2023_53.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_124_cross_anchors : crossAnchorFaults act_2012_124_lookupCross act_2012_124 = [("paragraf-11b.odsek-1", "2012/56", "paragraf-41.odsek-1.pismeno-v")] := by decide

private noncomputable def act_2012_128_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_128_cross_anchors : crossAnchorFaults act_2012_128_lookupCross act_2012_128 = [] := by decide

private noncomputable def act_2012_129_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1996/18" => act_1996_18.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2006/391" => act_2006_391.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2010/296" => act_2010_296.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2011/363" => act_2011_363.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2018/87" => act_2018_87.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_129_cross_anchors : crossAnchorFaults act_2012_129_lookupCross act_2012_129 = [] := by decide

private noncomputable def act_2012_133_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_133_cross_anchors : crossAnchorFaults act_2012_133_lookupCross act_2012_133 = [] := by decide

private noncomputable def act_2012_135_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/138" => act_1992_138.anchorTree.checkMember anchor path
  | "2011/249" => act_2011_249.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_135_cross_anchors : crossAnchorFaults act_2012_135_lookupCross act_2012_135 = [] := by decide

end SkLaw
