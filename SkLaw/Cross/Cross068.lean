import SkLaw.Basic
import SkLaw.Acts.Shard016
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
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
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard158

/-! Generated cross-anchor shard 068 (24 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2007_517_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2001/435" => act_2001_435.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2025/300" => act_2025_300.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_517_cross_anchors : crossAnchorFaults act_2007_517_lookupCross act_2007_517 = [] := by decide

private noncomputable def act_2007_521_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_521_cross_anchors : crossAnchorFaults act_2007_521_lookupCross act_2007_521 = [("frontmatter", "2007/355", "paragraf-62.pismeno-j")] := by decide

private noncomputable def act_2007_525_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2006/391" => act_2006_391.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_525_cross_anchors : crossAnchorFaults act_2007_525_lookupCross act_2007_525 = [("frontmatter", "2007/355", "paragraf-62.pismeno-g")] := by decide

private noncomputable def act_2007_526_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_526_cross_anchors : crossAnchorFaults act_2007_526_lookupCross act_2007_526 = [("frontmatter", "2007/355", "paragraf-62.text.pismeno-k"), ("poznamky.poznamka-2", "2001/223", "paragraf-39.odsek-4")] := by decide

private noncomputable def act_2007_533_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_533_cross_anchors : crossAnchorFaults act_2007_533_lookupCross act_2007_533 = [("frontmatter", "2007/355", "paragraf-62.text.pismeno-k")] := by decide

private noncomputable def act_2007_534_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_534_cross_anchors : crossAnchorFaults act_2007_534_lookupCross act_2007_534 = [("frontmatter", "2007/355", "paragraf-62.pismeno-n")] := by decide

private noncomputable def act_2007_539_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_539_cross_anchors : crossAnchorFaults act_2007_539_lookupCross act_2007_539 = [("frontmatter", "2007/355", "paragraf-62.pismeno-o")] := by decide

private noncomputable def act_2007_541_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2006/391" => act_2006_391.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_541_cross_anchors : crossAnchorFaults act_2007_541_lookupCross act_2007_541 = [("frontmatter", "2007/355", "paragraf-62.pismeno-q")] := by decide

private noncomputable def act_2007_542_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2006/115" => act_2006_115.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/448" => act_2007_448.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_542_cross_anchors : crossAnchorFaults act_2007_542_lookupCross act_2007_542 = [("frontmatter", "2007/355", "paragraf-62.pismeno-s"), ("poznamky.poznamka-2", "2007/355", "paragraf-38.odsek-2.pismeno-a"), ("poznamky.poznamka-3", "2006/124", "paragraf-26"), ("poznamky.poznamka-6", "2007/448", "prilohy.priloha-priloha_c_1_k_vyhlaske_c_448_2007_z_z.op-podrobnosti_o_faktoroch_prace_a_pracovneho_prostredia_podla_zaradenia_prac_do_kategorii.text"), ("poznamky.poznamka-7", "2007/355", "paragraf-38.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2007_543_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "1998/144" => act_1998_144.anchorTree.checkMember anchor path
  | "2001/491" => act_2001_491.anchorTree.checkMember anchor path
  | "2003/504" => act_2003_504.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/587" => act_2004_587.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2008/528" => act_2008_528.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_543_cross_anchors : crossAnchorFaults act_2007_543_lookupCross act_2007_543 = [] := by decide

private noncomputable def act_2007_549_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_549_cross_anchors : crossAnchorFaults act_2007_549_lookupCross act_2007_549 = [("frontmatter", "2007/355", "paragraf-62.pismeno-m")] := by decide

private noncomputable def act_2007_553_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_553_cross_anchors : crossAnchorFaults act_2007_553_lookupCross act_2007_553 = [("frontmatter", "2007/355", "paragraf-62.pismeno-b"), ("poznamky.poznamka-5", "2001/223", "paragraf-2.odsek-13")] := by decide

private noncomputable def act_2007_554_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/410" => act_2007_410.anchorTree.checkMember anchor path
  | "2008/259" => act_2008_259.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_554_cross_anchors : crossAnchorFaults act_2007_554_lookupCross act_2007_554 = [("frontmatter", "2007/355", "paragraf-62.pismeno-h")] := by decide

private noncomputable def act_2007_569_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2001/446" => act_2001_446.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2004/587" => act_2004_587.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2011/258" => act_2011_258.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_569_cross_anchors : crossAnchorFaults act_2007_569_lookupCross act_2007_569 = [("poznamky.poznamka-49b", "2004/587", "paragraf-4c.odsek-6.pismeno-b")] := by decide

private noncomputable def act_2007_570_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/544" => act_2002_544.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_570_cross_anchors : crossAnchorFaults act_2007_570_lookupCross act_2007_570 = [] := by decide

private noncomputable def act_2007_588_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_588_cross_anchors : crossAnchorFaults act_2007_588_lookupCross act_2007_588 = [] := by decide

private noncomputable def act_2007_596_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_596_cross_anchors : crossAnchorFaults act_2007_596_lookupCross act_2007_596 = [("frontmatter", "2003/461", "paragraf-64.odsek-7")] := by decide

private noncomputable def act_2007_608_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/312" => act_2001_312.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_608_cross_anchors : crossAnchorFaults act_2007_608_lookupCross act_2007_608 = [("poznamky.poznamka-2", "2001/483", "paragraf-84"), ("poznamky.poznamka-3", "2001/483", "paragraf-85"), ("poznamky.poznamka-4", "2001/312", "paragraf-105")] := by decide

private noncomputable def act_2007_609_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2004/98" => act_2004_98.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_609_cross_anchors : crossAnchorFaults act_2007_609_lookupCross act_2007_609 = [("poznamky.poznamka-15", "2009/309", "paragraf-2.odsek-1.pismeno-a.bod-5")] := by decide

private noncomputable def act_2007_625_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_625_cross_anchors : crossAnchorFaults act_2007_625_lookupCross act_2007_625 = [] := by decide

private noncomputable def act_2007_647_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1994/154" => act_1994_154.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2010/151" => act_2010_151.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2011/503" => act_2011_503.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_647_cross_anchors : crossAnchorFaults act_2007_647_lookupCross act_2007_647 = [] := by decide

private noncomputable def act_2007_655_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/128" => act_2002_128.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_655_cross_anchors : crossAnchorFaults act_2007_655_lookupCross act_2007_655 = [] := by decide

private noncomputable def act_2007_659_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1950/191" => act_1950_191.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/42" => act_1992_42.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/175" => act_1993_175.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "1996/18" => act_1996_18.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/312" => act_2001_312.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2002/510" => act_2002_510.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2003/594" => act_2003_594.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/106" => act_2004_106.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/8" => act_2008_8.anchorTree.checkMember anchor path
  | "2008/92" => act_2008_92.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_659_cross_anchors : crossAnchorFaults act_2007_659_lookupCross act_2007_659 = [("poznamky.poznamka-9", "2001/312", "paragraf-78"), ("poznamky.poznamka-9", "2001/312", "paragraf-105a"), ("poznamky.poznamka-32", "2002/510", "paragraf-7.odsek-1"), ("poznamky.poznamka-32", "2002/510", "paragraf-7.odsek-4"), ("poznamky.poznamka-32", "2002/510", "paragraf-11"), ("poznamky.poznamka-32", "2002/510", "paragraf-16.odsek-1"), ("poznamky.poznamka-32", "2002/510", "paragraf-20"), ("poznamky.poznamka-33", "2001/566", "paragraf-3.odsek-2.pismeno-c.bod-1"), ("poznamky.poznamka-33", "1990/530", "paragraf-3.odsek-1.pismeno-c.bod-1"), ("poznamky.poznamka-37", "2001/566", "paragraf-61.odsek-5.pismeno-a"), ("poznamky.poznamka-37", "2001/566", "paragraf-100.odsek-2.pismeno-a"), ("poznamky.poznamka-37", "2008/8", "paragraf-4.odsek-9"), ("poznamky.poznamka-37", "2008/8", "paragraf-6.odsek-8"), ("poznamky.poznamka-38", "2001/566", "paragraf-12.odsek-7"), ("poznamky.poznamka-38", "2001/566", "paragraf-99.odsek-3.pismeno-a"), ("poznamky.poznamka-38", "2001/566", "paragraf-99.odsek-3.pismeno-l"), ("poznamky.poznamka-38", "2001/566", "paragraf-103.odsek-2.pismeno-a"), ("poznamky.poznamka-39", "2001/566", "paragraf-102.odsek-1"), ("poznamky.poznamka-43", "2003/594", "paragraf-5"), ("poznamky.poznamka-43", "2003/594", "paragraf-44"), ("poznamky.poznamka-44", "2001/566", "paragraf-12.odsek-7"), ("poznamky.poznamka-44", "2001/566", "paragraf-125"), ("poznamky.poznamka-55", "2002/510", "paragraf-74")] := by decide

private noncomputable def act_2007_663_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2007/103" => act_2007_103.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_663_cross_anchors : crossAnchorFaults act_2007_663_lookupCross act_2007_663 = [] := by decide

end SkLaw
