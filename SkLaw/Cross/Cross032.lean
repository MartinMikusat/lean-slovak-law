import SkLaw.Basic
import SkLaw.Acts.Shard006
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard062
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
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard146
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard151
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 032 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1996_129_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "1991/87" => act_1991_87.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1995/180" => act_1995_180.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/282" => act_2015_282.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_1996_129_cross_anchors : crossAnchorFaults act_1996_129_lookupCross act_1996_129 = [] := by decide

private noncomputable def act_1996_157_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/180" => act_1995_180.anchorTree.checkMember anchor path
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | _ => false
theorem act_1996_157_cross_anchors : crossAnchorFaults act_1996_157_lookupCross act_1996_157 = [] := by decide

private noncomputable def act_1996_219_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/84" => act_1990_84.anchorTree.checkMember anchor path
  | "1991/96" => act_1991_96.anchorTree.checkMember anchor path
  | "1998/139" => act_1998_139.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | _ => false
theorem act_1996_219_cross_anchors : crossAnchorFaults act_1996_219_lookupCross act_1996_219 = [("poznamky.poznamka-3", "1998/139", "prilohy.priloha-priloha_c_1_k_zakonu_c_139_1998_z_z.op-zoznam_omamnych_a_psychotropnych_latok_zaradenych_do_i_ii_a_iii_skupiny.op-odrazka_1")] := by decide

private noncomputable def act_1996_221_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | _ => false
theorem act_1996_221_cross_anchors : crossAnchorFaults act_1996_221_lookupCross act_1996_221 = [("poznamky.poznamka-2", "1992/460", "ustavnyclanok-64.odsek-2"), ("poznamky.poznamka-3", "1992/460", "ustavnyclanok-64.odsek-3"), ("poznamky.poznamka-6", "1995/162", "paragraf-52"), ("poznamky.poznamka-7", "1995/270", "paragraf-3.odsek-3.pismeno-e"), ("poznamky.poznamka-9", "1992/460", "ustavnyclanok-64.odsek-2")] := by decide

private noncomputable def act_1996_222_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1992/295" => act_1992_295.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1996/221" => act_1996_221.anchorTree.checkMember anchor path
  | _ => false
theorem act_1996_222_cross_anchors : crossAnchorFaults act_1996_222_lookupCross act_1996_222 = [("poznamky.poznamka-3", "1992/295", "predpis.clanok-5"), ("poznamky.poznamka-6", "1990/369", "paragraf-27.odsek-1.bod-3"), ("poznamky.poznamka-8", "1995/162", "paragraf-16")] := by decide

private noncomputable def act_1996_258_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1996/221" => act_1996_221.anchorTree.checkMember anchor path
  | _ => false
theorem act_1996_258_cross_anchors : crossAnchorFaults act_1996_258_lookupCross act_1996_258 = [] := by decide

private noncomputable def act_1996_303_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | _ => false
theorem act_1996_303_cross_anchors : crossAnchorFaults act_1996_303_lookupCross act_1996_303 = [] := by decide

private noncomputable def act_1996_350_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/30" => act_1947_30.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/120" => act_1993_120.anchorTree.checkMember anchor path
  | "1993/16" => act_1993_16.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/39" => act_1993_39.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "2001/153" => act_2001_153.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/357" => act_2004_357.anchorTree.checkMember anchor path
  | "2004/397" => act_2004_397.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2013/402" => act_2013_402.anchorTree.checkMember anchor path
  | "2014/180" => act_2014_180.anchorTree.checkMember anchor path
  | "2015/400" => act_2015_400.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2018/314" => act_2018_314.anchorTree.checkMember anchor path
  | "2018/55" => act_2018_55.anchorTree.checkMember anchor path
  | "2020/391" => act_2020_391.anchorTree.checkMember anchor path
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | "2022/500" => act_2022_500.anchorTree.checkMember anchor path
  | _ => false
theorem act_1996_350_cross_anchors : crossAnchorFaults act_1996_350_lookupCross act_1996_350 = [] := by decide

private noncomputable def act_1996_386_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1995/304" => act_1995_304.anchorTree.checkMember anchor path
  | _ => false
theorem act_1996_386_cross_anchors : crossAnchorFaults act_1996_386_lookupCross act_1996_386 = [] := by decide

private noncomputable def act_1997_64_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1995/180" => act_1995_180.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_64_cross_anchors : crossAnchorFaults act_1997_64_lookupCross act_1997_64 = [("poznamky.poznamka-1", "1991/330", "paragraf-29.odsek-1"), ("poznamky.poznamka-4", "1991/330", "paragraf-29"), ("poznamky.poznamka-14", "1991/330", "paragraf-34.odsek-3.pismeno-a")] := by decide

private noncomputable def act_1997_75_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_75_cross_anchors : crossAnchorFaults act_1997_75_lookupCross act_1997_75 = [("paragraf-2", "1993/278", "paragraf-8.odsek-4.pismeno-f")] := by decide

private noncomputable def act_1997_80_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2012/414" => act_2012_414.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2015/392" => act_2015_392.anchorTree.checkMember anchor path
  | "2015/423" => act_2015_423.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_80_cross_anchors : crossAnchorFaults act_1997_80_lookupCross act_1997_80 = [] := by decide

private noncomputable def act_1997_147_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | "2018/346" => act_2018_346.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_147_cross_anchors : crossAnchorFaults act_1997_147_lookupCross act_1997_147 = [("paragraf-31.odsek-7", "1964/40", "paragraf-20b")] := by decide

private noncomputable def act_1997_148_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_148_cross_anchors : crossAnchorFaults act_1997_148_lookupCross act_1997_148 = [("paragraf-2", "1993/278", "paragraf-8.odsek-4.pismeno-f")] := by decide

private noncomputable def act_1997_171_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_171_cross_anchors : crossAnchorFaults act_1997_171_lookupCross act_1997_171 = [("paragraf-2", "1993/278", "paragraf-8.odsek-4.pismeno-f")] := by decide

private noncomputable def act_1997_180_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1996/221" => act_1996_221.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_180_cross_anchors : crossAnchorFaults act_1997_180_lookupCross act_1997_180 = [("frontmatter", "1996/221", "paragraf-3.odsek-1"), ("frontmatter", "1996/221", "paragraf-4.odsek-2")] := by decide

private noncomputable def act_1997_211_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "1994/374" => act_1994_374.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_211_cross_anchors : crossAnchorFaults act_1997_211_lookupCross act_1997_211 = [] := by decide

private noncomputable def act_1997_213_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | "2018/346" => act_2018_346.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_213_cross_anchors : crossAnchorFaults act_1997_213_lookupCross act_1997_213 = [] := by decide

private noncomputable def act_1997_215_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_215_cross_anchors : crossAnchorFaults act_1997_215_lookupCross act_1997_215 = [("paragraf-2", "1993/278", "paragraf-8.odsek-4.pismeno-f")] := by decide

private noncomputable def act_1997_224_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1997/211" => act_1997_211.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_224_cross_anchors : crossAnchorFaults act_1997_224_lookupCross act_1997_224 = [("frontmatter", "1997/211", "paragraf-6.odsek-3")] := by decide

private noncomputable def act_1997_262_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_262_cross_anchors : crossAnchorFaults act_1997_262_lookupCross act_1997_262 = [("paragraf-2", "1993/278", "paragraf-8.odsek-4.pismeno-f"), ("paragraf-9", "1993/278", "paragraf-14.odsek-3")] := by decide

private noncomputable def act_1997_266_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_266_cross_anchors : crossAnchorFaults act_1997_266_lookupCross act_1997_266 = [] := by decide

private noncomputable def act_1997_271_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_271_cross_anchors : crossAnchorFaults act_1997_271_lookupCross act_1997_271 = [("paragraf-2", "1993/278", "paragraf-8.odsek-4.pismeno-f")] := by decide

private noncomputable def act_1997_312_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_312_cross_anchors : crossAnchorFaults act_1997_312_lookupCross act_1997_312 = [("frontmatter", "1964/40", "paragraf-447.odsek-3"), ("poznamky.poznamka-1", "1964/40", "paragraf-447.odsek-2")] := by decide

private noncomputable def act_1997_313_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_1997_313_cross_anchors : crossAnchorFaults act_1997_313_lookupCross act_1997_313 = [("paragraf-2", "1993/278", "paragraf-8.odsek-4.pismeno-f"), ("paragraf-9", "1993/278", "paragraf-14.odsek-3")] := by decide

end SkLaw
