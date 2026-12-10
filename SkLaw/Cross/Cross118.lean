import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard146

/-! Generated cross-anchor shard 118 (20 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2019_437_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | "2019/30" => act_2019_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_437_cross_anchors : crossAnchorFaults act_2019_437_lookupCross act_2019_437 = [("paragraf-5", "2019/30", "paragraf-5.odsek-3.pismeno-f"), ("paragraf-5.odsek-1", "2019/30", "paragraf-5.odsek-3.pismeno-f")] := by decide

private noncomputable def act_2019_440_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2018/69" => act_2018_69.anchorTree.checkMember anchor path
  | "2019/223" => act_2019_223.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_440_cross_anchors : crossAnchorFaults act_2019_440_lookupCross act_2019_440 = [] := by decide

private noncomputable def act_2019_441_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2019/223" => act_2019_223.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_441_cross_anchors : crossAnchorFaults act_2019_441_lookupCross act_2019_441 = [] := by decide

private noncomputable def act_2019_444_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_444_cross_anchors : crossAnchorFaults act_2019_444_lookupCross act_2019_444 = [] := by decide

private noncomputable def act_2019_446_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_446_cross_anchors : crossAnchorFaults act_2019_446_lookupCross act_2019_446 = [] := by decide

private noncomputable def act_2019_447_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_447_cross_anchors : crossAnchorFaults act_2019_447_lookupCross act_2019_447 = [] := by decide

private noncomputable def act_2019_449_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2019/150" => act_2019_150.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_449_cross_anchors : crossAnchorFaults act_2019_449_lookupCross act_2019_449 = [] := by decide

private noncomputable def act_2019_450_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | "2013/387" => act_2013_387.anchorTree.checkMember anchor path
  | "2019/150" => act_2019_150.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_450_cross_anchors : crossAnchorFaults act_2019_450_lookupCross act_2019_450 = [] := by decide

private noncomputable def act_2019_468_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_468_cross_anchors : crossAnchorFaults act_2019_468_lookupCross act_2019_468 = [("poznamky.poznamka-8", "2015/281", "paragraf-157.odsek-8")] := by decide

private noncomputable def act_2019_491_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2004/136" => act_2004_136.anchorTree.checkMember anchor path
  | "2013/402" => act_2013_402.anchorTree.checkMember anchor path
  | "2019/213" => act_2019_213.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_491_cross_anchors : crossAnchorFaults act_2019_491_lookupCross act_2019_491 = [] := by decide

private noncomputable def act_2020_2_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_2_cross_anchors : crossAnchorFaults act_2020_2_lookupCross act_2020_2 = [] := by decide

private noncomputable def act_2020_28_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2009/300" => act_2009_300.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_28_cross_anchors : crossAnchorFaults act_2020_28_lookupCross act_2020_28 = [] := by decide

private noncomputable def act_2020_30_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/564" => act_1991_564.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "1999/184" => act_1999_184.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/473" => act_2005_473.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_30_cross_anchors : crossAnchorFaults act_2020_30_lookupCross act_2020_30 = [] := by decide

private noncomputable def act_2020_37_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2014/24" => act_2014_24.anchorTree.checkMember anchor path
  | "2019/91" => act_2019_91.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_37_cross_anchors : crossAnchorFaults act_2020_37_lookupCross act_2020_37 = [] := by decide

private noncomputable def act_2020_41_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_41_cross_anchors : crossAnchorFaults act_2020_41_lookupCross act_2020_41 = [] := by decide

private noncomputable def act_2020_42_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2016/317" => act_2016_317.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_42_cross_anchors : crossAnchorFaults act_2020_42_lookupCross act_2020_42 = [] := by decide

private noncomputable def act_2020_44_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2019/223" => act_2019_223.anchorTree.checkMember anchor path
  | "2019/435" => act_2019_435.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_44_cross_anchors : crossAnchorFaults act_2020_44_lookupCross act_2020_44 = [("poznamky.poznamka-6", "2001/540", "paragraf-2.pismeno-l")] := by decide

private noncomputable def act_2020_48_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_48_cross_anchors : crossAnchorFaults act_2020_48_lookupCross act_2020_48 = [] := by decide

private noncomputable def act_2020_67_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/106" => act_2004_106.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/583" => act_2004_583.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2004/98" => act_2004_98.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2009/186" => act_2009_186.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2011/530" => act_2011_530.anchorTree.checkMember anchor path
  | "2012/442" => act_2012_442.anchorTree.checkMember anchor path
  | "2013/486" => act_2013_486.anchorTree.checkMember anchor path
  | "2014/361" => act_2014_361.anchorTree.checkMember anchor path
  | "2014/374" => act_2014_374.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2015/359" => act_2015_359.anchorTree.checkMember anchor path
  | "2015/447" => act_2015_447.anchorTree.checkMember anchor path
  | "2016/90" => act_2016_90.anchorTree.checkMember anchor path
  | "2018/170" => act_2018_170.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | "2019/30" => act_2019_30.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | "2019/468" => act_2019_468.anchorTree.checkMember anchor path
  | "2020/299" => act_2020_299.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_67_cross_anchors : crossAnchorFaults act_2020_67_lookupCross act_2020_67 = [("poznamky.poznamka-40r", "2004/98", "paragraf-7.odsek-2"), ("poznamky.poznamka-40s", "2004/98", "paragraf-7.odsek-4.pismeno-a")] := by decide

private noncomputable def act_2020_76_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2020_76_cross_anchors : crossAnchorFaults act_2020_76_lookupCross act_2020_76 = [] := by decide

end SkLaw
