import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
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
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard136

/-! Generated cross-anchor shard 075 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2009_309_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2004/98" => act_2004_98.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2007/609" => act_2007_609.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2012/414" => act_2012_414.anchorTree.checkMember anchor path
  | "2014/321" => act_2014_321.anchorTree.checkMember anchor path
  | "2015/358" => act_2015_358.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2016/315" => act_2016_315.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_309_cross_anchors : crossAnchorFaults act_2009_309_lookupCross act_2009_309 = [("poznamky.poznamka-17d", "2007/609", "paragraf-33.odsek-1.pismeno-c"), ("poznamky.poznamka-17d", "2007/609", "paragraf-39a.odsek-3.pismeno-a"), ("poznamky.poznamka-17d", "2007/609", "paragraf-39a.odsek-3.pismeno-c")] := by decide

private noncomputable def act_2009_313_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_313_cross_anchors : crossAnchorFaults act_2009_313_lookupCross act_2009_313 = [] := by decide

private noncomputable def act_2009_314_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/286" => act_2009_286.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_314_cross_anchors : crossAnchorFaults act_2009_314_lookupCross act_2009_314 = [] := by decide

private noncomputable def act_2009_317_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2009/422" => act_2009_422.anchorTree.checkMember anchor path
  | "2015/61" => act_2015_61.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_317_cross_anchors : crossAnchorFaults act_2009_317_lookupCross act_2009_317 = [("poznamky.poznamka-46", "2008/245", "paragraf-134")] := by decide

private noncomputable def act_2009_330_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_330_cross_anchors : crossAnchorFaults act_2009_330_lookupCross act_2009_330 = [] := by decide

private noncomputable def act_2009_334_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2002/544" => act_2002_544.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_334_cross_anchors : crossAnchorFaults act_2009_334_lookupCross act_2009_334 = [] := by decide

private noncomputable def act_2009_344_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/190" => act_2003_190.anchorTree.checkMember anchor path
  | "2003/555" => act_2003_555.anchorTree.checkMember anchor path
  | "2009/274" => act_2009_274.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_344_cross_anchors : crossAnchorFaults act_2009_344_lookupCross act_2009_344 = [] := by decide

private noncomputable def act_2009_346_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_346_cross_anchors : crossAnchorFaults act_2009_346_lookupCross act_2009_346 = [] := by decide

private noncomputable def act_2009_347_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2007/543" => act_2007_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_347_cross_anchors : crossAnchorFaults act_2009_347_lookupCross act_2009_347 = [] := by decide

private noncomputable def act_2009_350_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/313" => act_2009_313.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_350_cross_anchors : crossAnchorFaults act_2009_350_lookupCross act_2009_350 = [] := by decide

private noncomputable def act_2009_360_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_360_cross_anchors : crossAnchorFaults act_2009_360_lookupCross act_2009_360 = [] := by decide

private noncomputable def act_2009_364_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_364_cross_anchors : crossAnchorFaults act_2009_364_lookupCross act_2009_364 = [] := by decide

private noncomputable def act_2009_365_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/139" => act_1998_139.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_365_cross_anchors : crossAnchorFaults act_2009_365_lookupCross act_2009_365 = [("frontmatter", "2004/581", "paragraf-6.odsek-12.pismeno-b"), ("poznamky.poznamka-3", "2004/577", "paragraf-4.odsek-3"), ("poznamky.poznamka-6", "2004/577", "paragraf-5.odsek-3")] := by decide

private noncomputable def act_2009_367_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_367_cross_anchors : crossAnchorFaults act_2009_367_lookupCross act_2009_367 = [] := by decide

private noncomputable def act_2009_380_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2005/271" => act_2005_271.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_380_cross_anchors : crossAnchorFaults act_2009_380_lookupCross act_2009_380 = [] := by decide

private noncomputable def act_2009_413_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_413_cross_anchors : crossAnchorFaults act_2009_413_lookupCross act_2009_413 = [] := by decide

private noncomputable def act_2009_417_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/154" => act_1994_154.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_417_cross_anchors : crossAnchorFaults act_2009_417_lookupCross act_2009_417 = [("paragraf-2", "2004/576", "prilohy.priloha-priloha_c_2_k_zakonu_c_576_2004_z_z_v_zneni_zakona_c_662_2007_z_z.op-narodne_registre_a_zistovania_s_uvedenim_zoznamu_osobnych_udajov_ucelu_ich_spracovavania_a_okruhu_dotknutych_osob.op-bod_5a")] := by decide

private noncomputable def act_2009_418_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_418_cross_anchors : crossAnchorFaults act_2009_418_lookupCross act_2009_418 = [] := by decide

private noncomputable def act_2009_422_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/322" => act_2008_322.anchorTree.checkMember anchor path
  | "2009/317" => act_2009_317.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_422_cross_anchors : crossAnchorFaults act_2009_422_lookupCross act_2009_422 = [("poznamky.poznamka-1", "2008/245", "paragraf-43.odsek-8")] := by decide

private noncomputable def act_2009_434_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_434_cross_anchors : crossAnchorFaults act_2009_434_lookupCross act_2009_434 = [] := by decide

private noncomputable def act_2009_435_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_435_cross_anchors : crossAnchorFaults act_2009_435_lookupCross act_2009_435 = [] := by decide

private noncomputable def act_2009_436_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/124" => act_1992_124.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2009/274" => act_2009_274.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_436_cross_anchors : crossAnchorFaults act_2009_436_lookupCross act_2009_436 = [] := by decide

private noncomputable def act_2009_437_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2009/317" => act_2009_317.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_437_cross_anchors : crossAnchorFaults act_2009_437_lookupCross act_2009_437 = [("frontmatter", "2009/317", "paragraf-8.odsek-1.pismeno-c"), ("frontmatter", "2009/317", "paragraf-8.odsek-4.pismeno-a"), ("frontmatter", "2009/317", "paragraf-8.odsek-4.pismeno-c")] := by decide

private noncomputable def act_2009_438_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_438_cross_anchors : crossAnchorFaults act_2009_438_lookupCross act_2009_438 = [] := by decide

private noncomputable def act_2009_439_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_439_cross_anchors : crossAnchorFaults act_2009_439_lookupCross act_2009_439 = [] := by decide

end SkLaw
