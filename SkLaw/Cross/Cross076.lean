import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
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
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard154
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 076 (13 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2009_445_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/317" => act_2009_317.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_445_cross_anchors : crossAnchorFaults act_2009_445_lookupCross act_2009_445 = [("paragraf-1.odsek-3", "2009/317", "paragraf-8.odsek-4.pismeno-b"), ("paragraf-1.odsek-4", "2009/317", "paragraf-8.odsek-4.pismeno-b"), ("paragraf-1.odsek-5.pismeno-f", "2009/317", "paragraf-8.odsek-4.pismeno-a"), ("paragraf-1.odsek-6.pismeno-f", "2009/317", "paragraf-8.odsek-4.pismeno-c"), ("paragraf-12.odsek-2.pismeno-d", "2009/317", "paragraf-8.odsek-1.pismeno-c"), ("paragraf-13.odsek-1", "2009/317", "paragraf-8.odsek-1.pismeno-c"), ("paragraf-13.odsek-3", "2009/317", "paragraf-8.odsek-1.pismeno-c"), ("paragraf-13.odsek-5.pismeno-a", "2009/317", "paragraf-47.odsek-2.pismeno-a.bod-1"), ("paragraf-13.odsek-5.pismeno-b", "2009/317", "paragraf-47.odsek-2.pismeno-a.bod-2"), ("paragraf-13.odsek-8", "2009/317", "paragraf-46.odsek-5"), ("frontmatter", "2009/317", "paragraf-47.odsek-2.pismeno-a.bod-2")] := by decide

private noncomputable def act_2009_459_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2008/522" => act_2008_522.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_459_cross_anchors : crossAnchorFaults act_2009_459_lookupCross act_2009_459 = [] := by decide

private noncomputable def act_2009_461_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2004/656" => act_2004_656.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2009/300" => act_2009_300.anchorTree.checkMember anchor path
  | "2009/66" => act_2009_66.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_461_cross_anchors : crossAnchorFaults act_2009_461_lookupCross act_2009_461 = [("poznamky.poznamka-6", "2004/656", "paragraf-10"), ("poznamky.poznamka-10", "2009/300", "paragraf-35"), ("poznamky.poznamka-12", "2009/300", "prilohy.priloha-priloha_c_1_k_vyhlaske_c_300_2009_z_z.op-vyhotovenie_a_obsah_vysledneho_operatu_podrobnych_geodetickych_bodov.op-bod_2_1"), ("poznamky.poznamka-12", "2009/300", "prilohy.priloha-priloha_c_1_k_vyhlaske_c_300_2009_z_z.op-vyhotovenie_a_obsah_vysledneho_operatu_podrobnych_geodetickych_bodov.op-bod_2_4.op-pismeno_b"), ("poznamky.poznamka-12", "2009/300", "prilohy.priloha-priloha_c_1_k_vyhlaske_c_300_2009_z_z.op-vyhotovenie_a_obsah_vysledneho_operatu_podrobnych_geodetickych_bodov.op-bod_2_5")] := by decide

private noncomputable def act_2009_466_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2007/543" => act_2007_543.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_466_cross_anchors : crossAnchorFaults act_2009_466_lookupCross act_2009_466 = [] := by decide

private noncomputable def act_2009_490_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_490_cross_anchors : crossAnchorFaults act_2009_490_lookupCross act_2009_490 = [("paragraf-6.odsek-4", "2009/309", "paragraf-2.odsek-7.pismeno-f")] := by decide

private noncomputable def act_2009_492_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1995/301" => act_1995_301.anchorTree.checkMember anchor path
  | "1996/118" => act_1996_118.anchorTree.checkMember anchor path
  | "1997/147" => act_1997_147.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/244" => act_2002_244.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/594" => act_2003_594.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2007/647" => act_2007_647.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2008/8" => act_2008_8.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2014/335" => act_2014_335.anchorTree.checkMember anchor path
  | "2014/371" => act_2014_371.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_492_cross_anchors : crossAnchorFaults act_2009_492_lookupCross act_2009_492 = [("poznamky.poznamka-4", "2002/429", "paragraf-3.odsek-4.pismeno-o"), ("poznamky.poznamka-6", "2003/594", "paragraf-4"), ("poznamky.poznamka-14", "2003/594", "paragraf-6.odsek-11"), ("poznamky.poznamka-14", "2008/8", "paragraf-3.pismeno-a"), ("poznamky.poznamka-51", "1991/513", "paragraf-68.odsek-7"), ("poznamky.poznamka-68", "2002/34", "paragraf-10")] := by decide

private noncomputable def act_2009_493_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_493_cross_anchors : crossAnchorFaults act_2009_493_lookupCross act_2009_493 = [] := by decide

private noncomputable def act_2009_497_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_497_cross_anchors : crossAnchorFaults act_2009_497_lookupCross act_2009_497 = [("poznamky.poznamka-2", "2001/483", "paragraf-84"), ("poznamky.poznamka-3", "2001/483", "paragraf-85a")] := by decide

private noncomputable def act_2009_506_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2001/147" => act_2001_147.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_506_cross_anchors : crossAnchorFaults act_2009_506_lookupCross act_2009_506 = [] := by decide

private noncomputable def act_2009_508_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2006/125" => act_2006_125.anchorTree.checkMember anchor path
  | "2006/392" => act_2006_392.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_508_cross_anchors : crossAnchorFaults act_2009_508_lookupCross act_2009_508 = [] := by decide

private noncomputable def act_2009_513_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1996/18" => act_1996_18.anchorTree.checkMember anchor path
  | "1996/219" => act_1996_219.anchorTree.checkMember anchor path
  | "1999/184" => act_1999_184.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2009/514" => act_2009_514.anchorTree.checkMember anchor path
  | "2012/414" => act_2012_414.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/282" => act_2015_282.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2016/289" => act_2016_289.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | "2018/60" => act_2018_60.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | "2023/332" => act_2023_332.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_513_cross_anchors : crossAnchorFaults act_2009_513_lookupCross act_2009_513 = [] := by decide

private noncomputable def act_2009_514_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1996/219" => act_1996_219.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2007/462" => act_2007_462.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | "2023/332" => act_2023_332.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_514_cross_anchors : crossAnchorFaults act_2009_514_lookupCross act_2009_514 = [("poznamky.poznamka-20", "2009/513", "paragraf-103.odsek-3.pismeno-r")] := by decide

private noncomputable def act_2009_517_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_517_cross_anchors : crossAnchorFaults act_2009_517_lookupCross act_2009_517 = [] := by decide

end SkLaw
