import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard144

/-! Generated cross-anchor shard 084 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2011_491_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_491_cross_anchors : crossAnchorFaults act_2011_491_lookupCross act_2011_491 = [] := by decide

private noncomputable def act_2011_492_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_492_cross_anchors : crossAnchorFaults act_2011_492_lookupCross act_2011_492 = [] := by decide

private noncomputable def act_2011_498_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_498_cross_anchors : crossAnchorFaults act_2011_498_lookupCross act_2011_498 = [] := by decide

private noncomputable def act_2011_499_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_499_cross_anchors : crossAnchorFaults act_2011_499_lookupCross act_2011_499 = [] := by decide

private noncomputable def act_2011_503_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_503_cross_anchors : crossAnchorFaults act_2011_503_lookupCross act_2011_503 = [] := by decide

private noncomputable def act_2011_511_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_511_cross_anchors : crossAnchorFaults act_2011_511_lookupCross act_2011_511 = [("poznamky.poznamka-2", "2001/483", "paragraf-84"), ("poznamky.poznamka-3", "2001/483", "paragraf-85a")] := by decide

private noncomputable def act_2011_513_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2010/296" => act_2010_296.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_513_cross_anchors : crossAnchorFaults act_2011_513_lookupCross act_2011_513 = [("poznamky.poznamka-42a", "2010/296", "prilohy.priloha-priloha_c_3_k_nariadeniu_vlady_c_296_2010_z_z.op-sustava_specializacnych_odborov_a_sustava_certifikovanych_pracovnych_cinnosti.op-odrazka_k.op-odsek_1.op-bod_2")] := by decide

private noncomputable def act_2011_515_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_515_cross_anchors : crossAnchorFaults act_2011_515_lookupCross act_2011_515 = [] := by decide

private noncomputable def act_2011_523_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_523_cross_anchors : crossAnchorFaults act_2011_523_lookupCross act_2011_523 = [] := by decide

private noncomputable def act_2011_524_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_524_cross_anchors : crossAnchorFaults act_2011_524_lookupCross act_2011_524 = [] := by decide

private noncomputable def act_2011_526_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_526_cross_anchors : crossAnchorFaults act_2011_526_lookupCross act_2011_526 = [("frontmatter", "2003/461", "paragraf-64.odsek-7")] := by decide

private noncomputable def act_2011_530_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "1998/178" => act_1998_178.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/435" => act_2001_435.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2002/467" => act_2002_467.anchorTree.checkMember anchor path
  | "2002/653" => act_2002_653.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/105" => act_2004_105.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/98" => act_2004_98.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2019/161" => act_2019_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_530_cross_anchors : crossAnchorFaults act_2011_530_lookupCross act_2011_530 = [("paragraf-73.odsek-1", "2004/105", "paragraf-10.odsek-9"), ("paragraf-73.odsek-4", "2004/105", "paragraf-10"), ("paragraf-73.odsek-5", "2004/105", "paragraf-10.odsek-11"), ("paragraf-73.odsek-6", "2004/105", "paragraf-10.odsek-11"), ("paragraf-73.odsek-7", "2004/105", "paragraf-10.odsek-11"), ("paragraf-73.odsek-9", "2004/105", "paragraf-10.odsek-13"), ("paragraf-73.odsek-17", "2004/105", "paragraf-10"), ("paragraf-73.odsek-18", "2004/105", "paragraf-10.odsek-13"), ("paragraf-73.odsek-18", "2004/105", "paragraf-10.odsek-13"), ("paragraf-73.odsek-20", "2004/105", "paragraf-10.odsek-11"), ("paragraf-73.odsek-21", "2004/105", "paragraf-10.odsek-11"), ("paragraf-73.odsek-22", "2004/105", "paragraf-47"), ("paragraf-73.odsek-23", "2004/105", "paragraf-47"), ("paragraf-76.odsek-1", "2004/105", "paragraf-24"), ("paragraf-76.odsek-2", "2004/105", "paragraf-24"), ("paragraf-76.odsek-7", "2004/105", "paragraf-24"), ("paragraf-76.odsek-9", "2004/105", "paragraf-24"), ("paragraf-76.odsek-11", "2004/105", "paragraf-24"), ("paragraf-76.odsek-12", "2004/105", "paragraf-47.odsek-1.pismeno-p"), ("paragraf-76.odsek-12", "2004/105", "paragraf-47.odsek-2.pismeno-o"), ("paragraf-77.bod-2", "2004/105", "paragraf-47.odsek-1.pismeno-p"), ("paragraf-77.bod-2", "2004/105", "paragraf-47.odsek-2.pismeno-o"), ("paragraf-77.bod-5", "2004/105", "paragraf-24"), ("paragraf-77.bod-5", "2004/105", "paragraf-47.odsek-1.pismeno-p"), ("paragraf-77.bod-5", "2004/105", "paragraf-47.odsek-2.pismeno-o"), ("paragraf-77.bod-7", "2004/105", "predpis.clanok-1"), ("poznamky.poznamka-18", "2004/199", "paragraf-68"), ("poznamky.poznamka-18", "2005/300", "paragraf-83b")] := by decide

private noncomputable def act_2011_533_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_533_cross_anchors : crossAnchorFaults act_2011_533_lookupCross act_2011_533 = [] := by decide

private noncomputable def act_2011_535_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1999/184" => act_1999_184.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_535_cross_anchors : crossAnchorFaults act_2011_535_lookupCross act_2011_535 = [] := by decide

private noncomputable def act_2011_537_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/467" => act_2002_467.anchorTree.checkMember anchor path
  | "2002/653" => act_2002_653.anchorTree.checkMember anchor path
  | "2011/530" => act_2011_530.anchorTree.checkMember anchor path
  | "2016/145" => act_2016_145.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2019/161" => act_2019_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_537_cross_anchors : crossAnchorFaults act_2011_537_lookupCross act_2011_537 = [] := by decide

private noncomputable def act_2011_538_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/467" => act_2002_467.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2010/67" => act_2010_67.anchorTree.checkMember anchor path
  | "2011/530" => act_2011_530.anchorTree.checkMember anchor path
  | "2019/161" => act_2019_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_538_cross_anchors : crossAnchorFaults act_2011_538_lookupCross act_2011_538 = [] := by decide

private noncomputable def act_2011_543_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/179" => act_2011_179.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_543_cross_anchors : crossAnchorFaults act_2011_543_lookupCross act_2011_543 = [] := by decide

private noncomputable def act_2011_549_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2010/154" => act_2010_154.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_549_cross_anchors : crossAnchorFaults act_2011_549_lookupCross act_2011_549 = [] := by decide

private noncomputable def act_2011_552_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/319" => act_2002_319.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2011/179" => act_2011_179.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_552_cross_anchors : crossAnchorFaults act_2011_552_lookupCross act_2011_552 = [] := by decide

private noncomputable def act_2012_7_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_7_cross_anchors : crossAnchorFaults act_2012_7_lookupCross act_2012_7 = [] := by decide

private noncomputable def act_2012_13_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2009/274" => act_2009_274.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_13_cross_anchors : crossAnchorFaults act_2012_13_lookupCross act_2012_13 = [("frontmatter", "2007/39", "paragraf-53.pismeno-e")] := by decide

private noncomputable def act_2012_16_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_16_cross_anchors : crossAnchorFaults act_2012_16_lookupCross act_2012_16 = [("frontmatter", "2007/39", "paragraf-53.pismeno-g")] := by decide

private noncomputable def act_2012_17_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2003/305" => act_2003_305.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_17_cross_anchors : crossAnchorFaults act_2012_17_lookupCross act_2012_17 = [("poznamky.poznamka-3", "2001/223", "paragraf-18.odsek-4")] := by decide

private noncomputable def act_2012_18_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_18_cross_anchors : crossAnchorFaults act_2012_18_lookupCross act_2012_18 = [("poznamky.poznamka-4", "2001/223", "paragraf-18.odsek-4")] := by decide

private noncomputable def act_2012_19_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/442" => act_2004_442.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_19_cross_anchors : crossAnchorFaults act_2012_19_lookupCross act_2012_19 = [("frontmatter", "2007/39", "paragraf-53.pismeno-g")] := by decide

end SkLaw
