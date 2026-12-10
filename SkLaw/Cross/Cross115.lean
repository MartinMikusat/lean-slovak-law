import SkLaw.Basic
import SkLaw.Acts.Shard015
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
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
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard149

/-! Generated cross-anchor shard 115 (11 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2019_35_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1950/98" => act_1950_98.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "1991/2" => act_1991_2.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/39" => act_1993_39.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "1996/118" => act_1996_118.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2001/154" => act_2001_154.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/166" => act_2003_166.anchorTree.checkMember anchor path
  | "2003/190" => act_2003_190.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2003/586" => act_2003_586.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2003/600" => act_2003_600.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/15" => act_2005_15.anchorTree.checkMember anchor path
  | "2005/331" => act_2005_331.anchorTree.checkMember anchor path
  | "2006/221" => act_2006_221.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/583" => act_2008_583.anchorTree.checkMember anchor path
  | "2009/207" => act_2009_207.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2013/486" => act_2013_486.anchorTree.checkMember anchor path
  | "2014/180" => act_2014_180.anchorTree.checkMember anchor path
  | "2015/185" => act_2015_185.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2015/39" => act_2015_39.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2022/123" => act_2022_123.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_35_cross_anchors : crossAnchorFaults act_2019_35_lookupCross act_2019_35 = [] := by decide

private noncomputable def act_2019_41_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_41_cross_anchors : crossAnchorFaults act_2019_41_lookupCross act_2019_41 = [("frontmatter", "2015/343", "paragraf-186.odsek-6")] := by decide

private noncomputable def act_2019_48_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2002/628" => act_2002_628.anchorTree.checkMember anchor path
  | "2003/166" => act_2003_166.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/216" => act_2004_216.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2015/410" => act_2015_410.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_48_cross_anchors : crossAnchorFaults act_2019_48_lookupCross act_2019_48 = [] := by decide

private noncomputable def act_2019_54_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1992/124" => act_1992_124.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1996/350" => act_1996_350.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/583" => act_2004_583.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/327" => act_2005_327.anchorTree.checkMember anchor path
  | "2006/125" => act_2006_125.anchorTree.checkMember anchor path
  | "2008/583" => act_2008_583.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_54_cross_anchors : crossAnchorFaults act_2019_54_lookupCross act_2019_54 = [] := by decide

private noncomputable def act_2019_60_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2019/30" => act_2019_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_60_cross_anchors : crossAnchorFaults act_2019_60_lookupCross act_2019_60 = [] := by decide

private noncomputable def act_2019_64_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/128" => act_2002_128.anchorTree.checkMember anchor path
  | "2003/190" => act_2003_190.anchorTree.checkMember anchor path
  | "2008/436" => act_2008_436.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | "2018/60" => act_2018_60.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_64_cross_anchors : crossAnchorFaults act_2019_64_lookupCross act_2019_64 = [("poznamky.poznamka-8", "2003/190", "prilohy.priloha-priloha_c_6_k_zakonu_c_190_2003_z_z.op-druhy_zbrane_hlavne_casti_zbrane_sucasti_zbrane_druhy_streliva_komponenty_streliva_druhy_striel.op-odrazka_d.op-pismeno_d"), ("poznamky.poznamka-11", "2003/190", "prilohy.priloha-priloha_c_6_k_zakonu_c_190_2003_z_z.op-druhy_zbrane_hlavne_casti_zbrane_sucasti_zbrane_druhy_streliva_komponenty_streliva_druhy_striel.op-odrazka_d.op-pismeno_c"), ("poznamky.poznamka-23", "2003/190", "prilohy.priloha-priloha_c_6_k_zakonu_c_190_2003_z_z.op-druhy_zbrane_hlavne_casti_zbrane_sucasti_zbrane_druhy_streliva_komponenty_streliva_druhy_striel.op-odrazka_a.op-pismeno_d")] := by decide

private noncomputable def act_2019_72_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2019/64" => act_2019_64.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_72_cross_anchors : crossAnchorFaults act_2019_72_lookupCross act_2019_72 = [] := by decide

private noncomputable def act_2019_74_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2010/296" => act_2010_296.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_74_cross_anchors : crossAnchorFaults act_2019_74_lookupCross act_2019_74 = [] := by decide

private noncomputable def act_2019_76_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2018/60" => act_2018_60.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_76_cross_anchors : crossAnchorFaults act_2019_76_lookupCross act_2019_76 = [] := by decide

private noncomputable def act_2019_78_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2008/436" => act_2008_436.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_78_cross_anchors : crossAnchorFaults act_2019_78_lookupCross act_2019_78 = [] := by decide

private noncomputable def act_2019_91_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "1996/18" => act_1996_18.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | _ => false
theorem act_2019_91_cross_anchors : crossAnchorFaults act_2019_91_lookupCross act_2019_91 = [] := by decide

end SkLaw
