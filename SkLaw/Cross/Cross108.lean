import SkLaw.Basic
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard139
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard146
import SkLaw.Acts.Shard151
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 108 (11 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2018_60_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2009/317" => act_2009_317.anchorTree.checkMember anchor path
  | "2018/55" => act_2018_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_60_cross_anchors : crossAnchorFaults act_2018_60_lookupCross act_2018_60 = [] := by decide

private noncomputable def act_2018_67_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2020/78" => act_2020_78.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_67_cross_anchors : crossAnchorFaults act_2018_67_lookupCross act_2018_67 = [] := by decide

private noncomputable def act_2018_69_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/319" => act_2002_319.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2003/586" => act_2003_586.anchorTree.checkMember anchor path
  | "2004/110" => act_2004_110.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/179" => act_2011_179.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2015/400" => act_2015_400.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2020/179" => act_2020_179.anchorTree.checkMember anchor path
  | "2022/500" => act_2022_500.anchorTree.checkMember anchor path
  | "2023/53" => act_2023_53.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_69_cross_anchors : crossAnchorFaults act_2018_69_lookupCross act_2018_69 = [] := by decide

private noncomputable def act_2018_82_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_82_cross_anchors : crossAnchorFaults act_2018_82_lookupCross act_2018_82 = [] := by decide

private noncomputable def act_2018_85_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_85_cross_anchors : crossAnchorFaults act_2018_85_lookupCross act_2018_85 = [] := by decide

private noncomputable def act_2018_87_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2006/238" => act_2006_238.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2010/296" => act_2010_296.anchorTree.checkMember anchor path
  | "2015/422" => act_2015_422.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2018/308" => act_2018_308.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_87_cross_anchors : crossAnchorFaults act_2018_87_lookupCross act_2018_87 = [("poznamky.poznamka-26", "2006/238", "paragraf-8.odsek-1.pismeno-i"), ("poznamky.poznamka-61", "2004/578", "paragraf-9a.odsek-6"), ("poznamky.poznamka-61", "2004/578", "paragraf-9a.odsek-7")] := by decide

private noncomputable def act_2018_89_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_89_cross_anchors : crossAnchorFaults act_2018_89_lookupCross act_2018_89 = [] := by decide

private noncomputable def act_2018_92_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_92_cross_anchors : crossAnchorFaults act_2018_92_lookupCross act_2018_92 = [] := by decide

private noncomputable def act_2018_96_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2018/87" => act_2018_87.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_96_cross_anchors : crossAnchorFaults act_2018_96_lookupCross act_2018_96 = [] := by decide

private noncomputable def act_2018_99_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2006/55" => act_2006_55.anchorTree.checkMember anchor path
  | "2012/30" => act_2012_30.anchorTree.checkMember anchor path
  | "2018/87" => act_2018_87.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_99_cross_anchors : crossAnchorFaults act_2018_99_lookupCross act_2018_99 = [("paragraf-2.odsek-3.pismeno-a", "2018/87", "prilohy.priloha-priloha_c_6_k_zakonu_c_87_2018_z_z.oznacenie"), ("paragraf-4.odsek-5", "2018/87", "paragraf-155.odsek-4.pismeno-e"), ("paragraf-20.odsek-6", "2018/87", "prilohy.priloha-priloha_c_6_k_zakonu_c_87_2018_z_z.oznacenie"), ("paragraf-31.odsek-2", "2018/87", "paragraf-96.odsek-1.pismeno-e")] := by decide

private noncomputable def act_2018_101_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2006/387" => act_2006_387.anchorTree.checkMember anchor path
  | "2018/87" => act_2018_87.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_101_cross_anchors : crossAnchorFaults act_2018_101_lookupCross act_2018_101 = [("poznamky.poznamka-3", "2004/578", "paragraf-9a.odsek-5"), ("poznamky.poznamka-3", "2004/578", "paragraf-9a.odsek-6")] := by decide

end SkLaw
