import SkLaw.Basic
import SkLaw.Acts.Shard003
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard084
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard146
import SkLaw.Acts.Shard147
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard149

/-! Generated cross-anchor shard 123 (21 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2021_522_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/54" => act_1946_54.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_522_cross_anchors : crossAnchorFaults act_2021_522_lookupCross act_2021_522 = [] := by decide

private noncomputable def act_2021_527_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_527_cross_anchors : crossAnchorFaults act_2021_527_lookupCross act_2021_527 = [] := by decide

private noncomputable def act_2021_534_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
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
theorem act_2021_534_cross_anchors : crossAnchorFaults act_2021_534_lookupCross act_2021_534 = [] := by decide

private noncomputable def act_2021_538_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_538_cross_anchors : crossAnchorFaults act_2021_538_lookupCross act_2021_538 = [] := by decide

private noncomputable def act_2021_540_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/579" => act_2004_579.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2008/640" => act_2008_640.anchorTree.checkMember anchor path
  | "2013/153" => act_2013_153.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_540_cross_anchors : crossAnchorFaults act_2021_540_lookupCross act_2021_540 = [("poznamky.poznamka-13", "2004/578", "paragraf-7.odsek-3.pismeno-a.bod-3.bod-3b")] := by decide

private noncomputable def act_2021_541_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_541_cross_anchors : crossAnchorFaults act_2021_541_lookupCross act_2021_541 = [] := by decide

private noncomputable def act_2021_544_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2012/235" => act_2012_235.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_544_cross_anchors : crossAnchorFaults act_2021_544_lookupCross act_2021_544 = [] := by decide

private noncomputable def act_2021_547_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1996/350" => act_1996_350.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2020/78" => act_2020_78.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_547_cross_anchors : crossAnchorFaults act_2021_547_lookupCross act_2021_547 = [] := by decide

private noncomputable def act_2021_552_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2020/67" => act_2020_67.anchorTree.checkMember anchor path
  | _ => false
theorem act_2021_552_cross_anchors : crossAnchorFaults act_2021_552_lookupCross act_2021_552 = [] := by decide

private noncomputable def act_2022_9_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_9_cross_anchors : crossAnchorFaults act_2022_9_lookupCross act_2022_9 = [] := by decide

private noncomputable def act_2022_19_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2021/170" => act_2021_170.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_19_cross_anchors : crossAnchorFaults act_2022_19_lookupCross act_2022_19 = [] := by decide

private noncomputable def act_2022_22_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/341" => act_2004_341.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/282" => act_2008_282.anchorTree.checkMember anchor path
  | "2019/201" => act_2019_201.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_22_cross_anchors : crossAnchorFaults act_2022_22_lookupCross act_2022_22 = [] := by decide

private noncomputable def act_2022_24_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2010/296" => act_2010_296.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_24_cross_anchors : crossAnchorFaults act_2022_24_lookupCross act_2022_24 = [] := by decide

private noncomputable def act_2022_59_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2011/179" => act_2011_179.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_59_cross_anchors : crossAnchorFaults act_2022_59_lookupCross act_2022_59 = [] := by decide

private noncomputable def act_2022_60_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | "2004/136" => act_2004_136.anchorTree.checkMember anchor path
  | "2019/213" => act_2019_213.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_60_cross_anchors : crossAnchorFaults act_2022_60_lookupCross act_2022_60 = [] := by decide

private noncomputable def act_2022_61_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_61_cross_anchors : crossAnchorFaults act_2022_61_lookupCross act_2022_61 = [] := by decide

private noncomputable def act_2022_73_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2019/41" => act_2019_41.anchorTree.checkMember anchor path
  | "2020/78" => act_2020_78.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_73_cross_anchors : crossAnchorFaults act_2022_73_lookupCross act_2022_73 = [("poznamky.poznamka-3", "2020/78", "prilohy.priloha-priloha_c_4_k_vyhlaske_c_78_2020_z_z")] := by decide

private noncomputable def act_2022_79_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_79_cross_anchors : crossAnchorFaults act_2022_79_lookupCross act_2022_79 = [] := by decide

private noncomputable def act_2022_93_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2003/453" => act_2003_453.anchorTree.checkMember anchor path
  | "2003/600" => act_2003_600.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2005/627" => act_2005_627.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2013/417" => act_2013_417.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_93_cross_anchors : crossAnchorFaults act_2022_93_lookupCross act_2022_93 = [] := by decide

private noncomputable def act_2022_109_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_109_cross_anchors : crossAnchorFaults act_2022_109_lookupCross act_2022_109 = [("paragraf-4.odsek-1.pismeno-a", "2008/448", "paragraf-50"), ("paragraf-4.odsek-1.pismeno-b", "2008/448", "paragraf-51.pismeno-b"), ("paragraf-4.odsek-2", "2008/448", "paragraf-49.odsek-3"), ("paragraf-4.odsek-2", "2008/448", "paragraf-49.odsek-5"), ("paragraf-4.odsek-2", "2008/448", "paragraf-49.odsek-1"), ("paragraf-5.odsek-1", "2008/448", "paragraf-72a"), ("paragraf-5a.odsek-1", "2008/448", "paragraf-71.odsek-6"), ("paragraf-5a.odsek-1", "2008/448", "paragraf-71.odsek-7"), ("paragraf-6.odsek-1", "2008/448", "paragraf-80.pismeno-c.bod-4")] := by decide

private noncomputable def act_2022_111_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2005/8" => act_2005_8.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2020/421" => act_2020_421.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_111_cross_anchors : crossAnchorFaults act_2022_111_lookupCross act_2022_111 = [("paragraf-71.odsek-1", "2020/421", "predpis.clanok-1")] := by decide

end SkLaw
