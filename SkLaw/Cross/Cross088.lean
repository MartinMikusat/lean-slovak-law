import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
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
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard122
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard141

/-! Generated cross-anchor shard 088 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2012_321_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2003/245" => act_2003_245.anchorTree.checkMember anchor path
  | "2003/525" => act_2003_525.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2009/286" => act_2009_286.anchorTree.checkMember anchor path
  | "2009/314" => act_2009_314.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_321_cross_anchors : crossAnchorFaults act_2012_321_lookupCross act_2012_321 = [("poznamky.poznamka-20", "2003/245", "paragraf-5"), ("poznamky.poznamka-23", "2009/314", "prilohy.priloha-1.np-1"), ("poznamky.poznamka-26", "2001/223", "paragraf-76")] := by decide

private noncomputable def act_2012_328_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2003/280" => act_2003_280.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2006/533" => act_2006_533.anchorTree.checkMember anchor path
  | "2006/55" => act_2006_55.anchorTree.checkMember anchor path
  | "2009/206" => act_2009_206.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_328_cross_anchors : crossAnchorFaults act_2012_328_lookupCross act_2012_328 = [] := by decide

private noncomputable def act_2012_329_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_329_cross_anchors : crossAnchorFaults act_2012_329_lookupCross act_2012_329 = [] := by decide

private noncomputable def act_2012_346_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_346_cross_anchors : crossAnchorFaults act_2012_346_lookupCross act_2012_346 = [] := by decide

private noncomputable def act_2012_347_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_347_cross_anchors : crossAnchorFaults act_2012_347_lookupCross act_2012_347 = [] := by decide

private noncomputable def act_2012_351_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2003/525" => act_2003_525.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2010/7" => act_2010_7.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_351_cross_anchors : crossAnchorFaults act_2012_351_lookupCross act_2012_351 = [] := by decide

private noncomputable def act_2012_364_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2005/555" => act_2005_555.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_364_cross_anchors : crossAnchorFaults act_2012_364_lookupCross act_2012_364 = [] := by decide

private noncomputable def act_2012_372_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2010/7" => act_2010_7.anchorTree.checkMember anchor path
  | "2011/179" => act_2011_179.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2013/218" => act_2013_218.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_372_cross_anchors : crossAnchorFaults act_2012_372_lookupCross act_2012_372 = [("poznamky.poznamka-21", "1993/278", "paragraf-6a.odsek-8")] := by decide

private noncomputable def act_2012_377_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_377_cross_anchors : crossAnchorFaults act_2012_377_lookupCross act_2012_377 = [("poznamky.poznamka-7b", "2007/39", "paragraf-37b.odsek-7")] := by decide

private noncomputable def act_2012_394_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | "2002/527" => act_2002_527.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_394_cross_anchors : crossAnchorFaults act_2012_394_lookupCross act_2012_394 = [("poznamky.poznamka-9", "1992/323", "paragraf-70")] := by decide

private noncomputable def act_2012_396_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/39" => act_1993_39.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2005/474" => act_2005_474.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2009/317" => act_2009_317.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2013/417" => act_2013_417.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_396_cross_anchors : crossAnchorFaults act_2012_396_lookupCross act_2012_396 = [] := by decide

private noncomputable def act_2012_401_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2007/462" => act_2007_462.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_401_cross_anchors : crossAnchorFaults act_2012_401_lookupCross act_2012_401 = [] := by decide

private noncomputable def act_2012_414_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/245" => act_2003_245.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/587" => act_2004_587.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2004/98" => act_2004_98.anchorTree.checkMember anchor path
  | "2007/609" => act_2007_609.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2013/417" => act_2013_417.anchorTree.checkMember anchor path
  | "2014/321" => act_2014_321.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_414_cross_anchors : crossAnchorFaults act_2012_414_lookupCross act_2012_414 = [] := by decide

private noncomputable def act_2012_416_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_416_cross_anchors : crossAnchorFaults act_2012_416_lookupCross act_2012_416 = [] := by decide

private noncomputable def act_2012_417_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_417_cross_anchors : crossAnchorFaults act_2012_417_lookupCross act_2012_417 = [] := by decide

private noncomputable def act_2012_418_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_418_cross_anchors : crossAnchorFaults act_2012_418_lookupCross act_2012_418 = [] := by decide

private noncomputable def act_2012_422_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/314" => act_2012_314.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_422_cross_anchors : crossAnchorFaults act_2012_422_lookupCross act_2012_422 = [("frontmatter", "2012/314", "paragraf-6.odsek-8")] := by decide

private noncomputable def act_2012_423_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "2007/205" => act_2007_205.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_423_cross_anchors : crossAnchorFaults act_2012_423_lookupCross act_2012_423 = [] := by decide

private noncomputable def act_2012_424_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_424_cross_anchors : crossAnchorFaults act_2012_424_lookupCross act_2012_424 = [] := by decide

private noncomputable def act_2012_425_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_425_cross_anchors : crossAnchorFaults act_2012_425_lookupCross act_2012_425 = [] := by decide

private noncomputable def act_2012_432_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/308" => act_1991_308.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2003/190" => act_2003_190.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_432_cross_anchors : crossAnchorFaults act_2012_432_lookupCross act_2012_432 = [("poznamky.poznamka-18a", "2003/190", "prilohy.priloha-priloha_c_6_k_zakonu_c_190_2003_z_z.op-druhy_zbrane_hlavne_casti_zbrane_sucasti_zbrane_druhy_streliva_komponenty_streliva_druhy_striel.op-odrazka_d.op-pismeno_a")] := by decide

private noncomputable def act_2012_434_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_434_cross_anchors : crossAnchorFaults act_2012_434_lookupCross act_2012_434 = [("poznamky.poznamka-4", "2009/461", "prilohy.priloha-1.nadpis")] := by decide

private noncomputable def act_2012_436_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2012/377" => act_2012_377.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_436_cross_anchors : crossAnchorFaults act_2012_436_lookupCross act_2012_436 = [] := by decide

private noncomputable def act_2012_437_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_437_cross_anchors : crossAnchorFaults act_2012_437_lookupCross act_2012_437 = [("frontmatter", "2003/461", "paragraf-64.odsek-7")] := by decide

private noncomputable def act_2012_438_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/2" => act_1991_2.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_438_cross_anchors : crossAnchorFaults act_2012_438_lookupCross act_2012_438 = [("poznamky.poznamka-2", "2001/483", "paragraf-84"), ("poznamky.poznamka-3", "2001/483", "paragraf-85a")] := by decide

end SkLaw
