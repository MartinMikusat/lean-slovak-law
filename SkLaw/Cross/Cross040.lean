import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard031
import SkLaw.Acts.Shard042
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157

/-! Generated cross-anchor shard 040 (12 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2002_291_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/179" => act_2011_179.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_291_cross_anchors : crossAnchorFaults act_2002_291_lookupCross act_2002_291 = [("poznamky.poznamka-17", "1991/92", "paragraf-27.odsek-2"), ("poznamky.poznamka-17", "1991/92", "paragraf-28.odsek-3.pismeno-b"), ("poznamky.poznamka-17", "1991/92", "paragraf-32.odsek-3"), ("poznamky.poznamka-22", "2004/523", "paragraf-23")] := by decide

private noncomputable def act_2002_319_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/312" => act_2001_312.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2005/569" => act_2005_569.anchorTree.checkMember anchor path
  | "2011/179" => act_2011_179.anchorTree.checkMember anchor path
  | "2013/180" => act_2013_180.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2018/69" => act_2018_69.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2024/367" => act_2024_367.anchorTree.checkMember anchor path
  | "2025/150" => act_2025_150.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_319_cross_anchors : crossAnchorFaults act_2002_319_lookupCross act_2002_319 = [("poznamky.poznamka-25", "2001/312", "paragraf-40"), ("poznamky.poznamka-25", "2001/312", "paragraf-122"), ("poznamky.poznamka-25", "2001/312", "paragraf-124")] := by decide

private noncomputable def act_2002_321_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/124" => act_1992_124.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1996/350" => act_1996_350.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/319" => act_2002_319.anchorTree.checkMember anchor path
  | "2003/190" => act_2003_190.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/473" => act_2005_473.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2015/378" => act_2015_378.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_321_cross_anchors : crossAnchorFaults act_2002_321_lookupCross act_2002_321 = [("poznamky.poznamka-27", "2003/190", "prilohy.priloha-priloha_c_6_k_zakonu_c_190_2003_z_z.op-druhy_zbrane_hlavne_casti_zbrane_sucasti_zbrane_druhy_streliva_komponenty_streliva_druhy_striel.op-odrazka_a.op-pismeno_a"), ("poznamky.poznamka-27", "2003/190", "prilohy.priloha-priloha_c_6_k_zakonu_c_190_2003_z_z.op-druhy_zbrane_hlavne_casti_zbrane_sucasti_zbrane_druhy_streliva_komponenty_streliva_druhy_striel.op-odrazka_a.op-pismeno_k"), ("poznamky.poznamka-27", "2003/190", "prilohy.priloha-priloha_c_6_k_zakonu_c_190_2003_z_z.op-druhy_zbrane_hlavne_casti_zbrane_sucasti_zbrane_druhy_streliva_komponenty_streliva_druhy_striel.op-odrazka_a.op-pismeno_l"), ("poznamky.poznamka-27", "2003/190", "prilohy.priloha-priloha_c_6_k_zakonu_c_190_2003_z_z.op-druhy_zbrane_hlavne_casti_zbrane_sucasti_zbrane_druhy_streliva_komponenty_streliva_druhy_striel.op-odrazka_a.op-pismeno_q")] := by decide

private noncomputable def act_2002_325_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_325_cross_anchors : crossAnchorFaults act_2002_325_lookupCross act_2002_325 = [] := by decide

private noncomputable def act_2002_328_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1970/100" => act_1970_100.anchorTree.checkMember anchor path
  | "1990/119" => act_1990_119.anchorTree.checkMember anchor path
  | "1991/87" => act_1991_87.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1998/238" => act_1998_238.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2001/154" => act_2001_154.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/463" => act_2003_463.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2006/219" => act_2006_219.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | "2025/150" => act_2025_150.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_328_cross_anchors : crossAnchorFaults act_2002_328_lookupCross act_2002_328 = [("poznamky.poznamka-35aa", "2003/461", "paragraf-69b")] := by decide

private noncomputable def act_2002_339_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_339_cross_anchors : crossAnchorFaults act_2002_339_lookupCross act_2002_339 = [] := by decide

private noncomputable def act_2002_387_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2011/179" => act_2011_179.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_387_cross_anchors : crossAnchorFaults act_2002_387_lookupCross act_2002_387 = [] := by decide

private noncomputable def act_2002_388_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_388_cross_anchors : crossAnchorFaults act_2002_388_lookupCross act_2002_388 = [] := by decide

private noncomputable def act_2002_395_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1980/15" => act_1980_15.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2007/647" => act_2007_647.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2013/180" => act_2013_180.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2015/378" => act_2015_378.anchorTree.checkMember anchor path
  | "2019/395" => act_2019_395.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_395_cross_anchors : crossAnchorFaults act_2002_395_lookupCross act_2002_395 = [] := by decide

private noncomputable def act_2002_416_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2009/206" => act_2009_206.anchorTree.checkMember anchor path
  | "2015/126" => act_2015_126.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_416_cross_anchors : crossAnchorFaults act_2002_416_lookupCross act_2002_416 = [] := by decide

private noncomputable def act_2002_417_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_417_cross_anchors : crossAnchorFaults act_2002_417_lookupCross act_2002_417 = [] := by decide

private noncomputable def act_2002_423_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_423_cross_anchors : crossAnchorFaults act_2002_423_lookupCross act_2002_423 = [] := by decide

end SkLaw
