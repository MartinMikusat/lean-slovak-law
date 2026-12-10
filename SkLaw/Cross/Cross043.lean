import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard042
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard084
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard157

/-! Generated cross-anchor shard 043 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2002_735_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_735_cross_anchors : crossAnchorFaults act_2002_735_lookupCross act_2002_735 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("poznamky.poznamka-2a", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-4", "2002/488", "paragraf-2.pismeno-b")] := by decide

private noncomputable def act_2002_736_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/322" => act_2003_322.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_736_cross_anchors : crossAnchorFaults act_2002_736_lookupCross act_2002_736 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("poznamky.poznamka-2", "2002/488", "paragraf-37")] := by decide

private noncomputable def act_2002_750_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | "1993/120" => act_1993_120.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/312" => act_2001_312.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/586" => act_2001_586.anchorTree.checkMember anchor path
  | "2002/670" => act_2002_670.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_750_cross_anchors : crossAnchorFaults act_2002_750_lookupCross act_2002_750 = [("poznamky.poznamka-6", "2001/483", "paragraf-84"), ("poznamky.poznamka-16", "2001/312", "paragraf-105"), ("poznamky.poznamka-20", "2002/670", "paragraf-18")] := by decide

private noncomputable def act_2003_17_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_17_cross_anchors : crossAnchorFaults act_2003_17_lookupCross act_2003_17 = [] := by decide

private noncomputable def act_2003_31_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "1999/184" => act_1999_184.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2015/125" => act_2015_125.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_31_cross_anchors : crossAnchorFaults act_2003_31_lookupCross act_2003_31 = [("poznamky.poznamka-3", "1995/270", "paragraf-3.odsek-3.pismeno-c")] := by decide

private noncomputable def act_2003_124_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_124_cross_anchors : crossAnchorFaults act_2003_124_lookupCross act_2003_124 = [("frontmatter", "2002/442", "paragraf-6.odsek-13")] := by decide

private noncomputable def act_2003_164_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_164_cross_anchors : crossAnchorFaults act_2003_164_lookupCross act_2003_164 = [] := by decide

private noncomputable def act_2003_166_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "2001/4" => act_2001_4.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_166_cross_anchors : crossAnchorFaults act_2003_166_lookupCross act_2003_166 = [] := by decide

private noncomputable def act_2003_188_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_188_cross_anchors : crossAnchorFaults act_2003_188_lookupCross act_2003_188 = [("poznamky.poznamka-1", "2000/136", "paragraf-2.odsek-3"), ("poznamky.poznamka-5", "2001/223", "paragraf-6"), ("poznamky.poznamka-5", "2001/223", "paragraf-19.odsek-1.pismeno-g")] := by decide

private noncomputable def act_2003_190_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1980/42" => act_1980_42.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1996/219" => act_1996_219.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2009/206" => act_2009_206.anchorTree.checkMember anchor path
  | "2009/274" => act_2009_274.anchorTree.checkMember anchor path
  | "2011/392" => act_2011_392.anchorTree.checkMember anchor path
  | "2014/58" => act_2014_58.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | "2019/64" => act_2019_64.anchorTree.checkMember anchor path
  | "2025/150" => act_2025_150.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_190_cross_anchors : crossAnchorFaults act_2003_190_lookupCross act_2003_190 = [("poznamky.poznamka-29a", "2019/64", "prilohy.priloha-priloha_c_1_k_zakonu_c_64_2019_z_z.op-zakladne_poziadavky_na_strelnu_zbran_a_strelivo.op-odrazka_a.op-bod_3")] := by decide

private noncomputable def act_2003_198_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_198_cross_anchors : crossAnchorFaults act_2003_198_lookupCross act_2003_198 = [] := by decide

private noncomputable def act_2003_245_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2002/151" => act_2002_151.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/572" => act_2004_572.anchorTree.checkMember anchor path
  | "2011/258" => act_2011_258.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_245_cross_anchors : crossAnchorFaults act_2003_245_lookupCross act_2003_245 = [("poznamky.poznamka-8", "2001/223", "paragraf-7.odsek-1.pismeno-a"), ("poznamky.poznamka-8", "2001/223", "paragraf-7.odsek-1.pismeno-k"), ("poznamky.poznamka-8", "2001/223", "paragraf-7.odsek-10"), ("poznamky.poznamka-8", "2001/223", "paragraf-16.odsek-1.pismeno-a"), ("poznamky.poznamka-12", "2002/488", "paragraf-6.odsek-2.pismeno-h.bod-4"), ("poznamky.poznamka-12", "2002/488", "paragraf-39.odsek-1.pismeno-a"), ("poznamky.poznamka-12", "2002/488", "paragraf-39.odsek-2.pismeno-a"), ("poznamky.poznamka-12", "2002/488", "paragraf-39.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2003_258_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/469" => act_2002_469.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_258_cross_anchors : crossAnchorFaults act_2003_258_lookupCross act_2003_258 = [] := by decide

private noncomputable def act_2003_268_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_268_cross_anchors : crossAnchorFaults act_2003_268_lookupCross act_2003_268 = [("frontmatter", "1964/40", "paragraf-447.odsek-3")] := by decide

private noncomputable def act_2003_271_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_271_cross_anchors : crossAnchorFaults act_2003_271_lookupCross act_2003_271 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("poznamky.poznamka-1", "2002/488", "paragraf-2"), ("poznamky.poznamka-2", "2002/488", "paragraf-4.odsek-1.pismeno-c"), ("poznamky.poznamka-2", "2002/488", "paragraf-4.odsek-1.pismeno-d"), ("poznamky.poznamka-3", "2002/488", "paragraf-33.odsek-2")] := by decide

private noncomputable def act_2003_273_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_273_cross_anchors : crossAnchorFaults act_2003_273_lookupCross act_2003_273 = [("frontmatter", "2002/488", "paragraf-3.odsek-2")] := by decide

private noncomputable def act_2003_274_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1998/194" => act_1998_194.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_274_cross_anchors : crossAnchorFaults act_2003_274_lookupCross act_2003_274 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("poznamky.poznamka-1", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-3", "2002/488", "paragraf-2.pismeno-a"), ("poznamky.poznamka-4", "2002/488", "paragraf-3.odsek-2"), ("poznamky.poznamka-6", "2002/488", "paragraf-6.odsek-1"), ("poznamky.poznamka-7", "2002/488", "paragraf-15.odsek-6")] := by decide

private noncomputable def act_2003_276_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/280" => act_2003_280.anchorTree.checkMember anchor path
  | "2003/288" => act_2003_288.anchorTree.checkMember anchor path
  | "2003/293" => act_2003_293.anchorTree.checkMember anchor path
  | "2003/305" => act_2003_305.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_276_cross_anchors : crossAnchorFaults act_2003_276_lookupCross act_2003_276 = [("poznamky.poznamka-10", "2002/488", "paragraf-15.odsek-6")] := by decide

private noncomputable def act_2003_277_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/280" => act_2003_280.anchorTree.checkMember anchor path
  | "2003/288" => act_2003_288.anchorTree.checkMember anchor path
  | "2003/293" => act_2003_293.anchorTree.checkMember anchor path
  | "2003/305" => act_2003_305.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_277_cross_anchors : crossAnchorFaults act_2003_277_lookupCross act_2003_277 = [("poznamky.poznamka-2~1", "2002/488", "paragraf-17.odsek-2")] := by decide

private noncomputable def act_2003_278_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/280" => act_2003_280.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_278_cross_anchors : crossAnchorFaults act_2003_278_lookupCross act_2003_278 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("frontmatter", "2002/488", "paragraf-18.odsek-1"), ("poznamky.poznamka-7", "2002/488", "paragraf-5"), ("poznamky.poznamka-1", "2002/488", "paragraf-5"), ("poznamky.poznamka-2", "2003/280", "paragraf-14.odsek-8.pismeno-c.bod-1.bod-1_1"), ("poznamky.poznamka-6", "2002/488", "paragraf-5"), ("poznamky.poznamka-6", "2002/488", "paragraf-6"), ("poznamky.poznamka-6", "2002/488", "paragraf-13"), ("poznamky.poznamka-8", "2003/280", "paragraf-14.odsek-8.pismeno-c.bod-1.bod-1_1"), ("poznamky.poznamka-9", "2002/488", "paragraf-13"), ("poznamky.poznamka-1~1", "2002/488", "paragraf-13"), ("poznamky.poznamka-2~1", "2002/488", "paragraf-5"), ("poznamky.poznamka-2~1", "2002/488", "paragraf-6"), ("poznamky.poznamka-2~1", "2002/488", "paragraf-13"), ("poznamky.poznamka-3~1", "2002/488", "paragraf-11.odsek-1.pismeno-b"), ("poznamky.poznamka-3~1", "2002/488", "paragraf-11.odsek-1.pismeno-c"), ("poznamky.poznamka-4~1", "2002/488", "paragraf-5"), ("poznamky.poznamka-3~2", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-4~2", "2002/488", "paragraf-6")] := by decide

private noncomputable def act_2003_280_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/276" => act_2003_276.anchorTree.checkMember anchor path
  | "2003/293" => act_2003_293.anchorTree.checkMember anchor path
  | "2003/301" => act_2003_301.anchorTree.checkMember anchor path
  | "2003/305" => act_2003_305.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2008/290" => act_2008_290.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_280_cross_anchors : crossAnchorFaults act_2003_280_lookupCross act_2003_280 = [("poznamky.poznamka-13", "2003/301", "paragraf-7"), ("poznamky.poznamka-19", "2007/39", "paragraf-7.odsek-2.pismeno-d.bod-2"), ("poznamky.poznamka-26a", "2002/488", "paragraf-37")] := by decide

private noncomputable def act_2003_288_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/280" => act_2003_280.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_288_cross_anchors : crossAnchorFaults act_2003_288_lookupCross act_2003_288 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("poznamky.poznamka-1", "2002/488", "prilohy.priloha-priloha_c_2.text"), ("poznamky.poznamka-2", "2002/488", "paragraf-2"), ("poznamky.poznamka-4", "2002/488", "paragraf-17.odsek-1"), ("poznamky.poznamka-4", "2002/488", "paragraf-17.odsek-2"), ("poznamky.poznamka-5", "2002/488", "paragraf-17.odsek-3"), ("poznamky.poznamka-7", "2002/488", "paragraf-17.odsek-2"), ("poznamky.poznamka-1~1", "2002/488", "prilohy.priloha-2.text")] := by decide

private noncomputable def act_2003_290_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/280" => act_2003_280.anchorTree.checkMember anchor path
  | "2005/505" => act_2005_505.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_290_cross_anchors : crossAnchorFaults act_2003_290_lookupCross act_2003_290 = [("poznamky.poznamka-1~1", "2002/488", "paragraf-6.odsek-2.pismeno-j.bod-5"), ("poznamky.poznamka-1~1", "2002/488", "paragraf-8.odsek-3.pismeno-i.bod-2")] := by decide

private noncomputable def act_2003_291_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_291_cross_anchors : crossAnchorFaults act_2003_291_lookupCross act_2003_291 = [] := by decide

private noncomputable def act_2003_292_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2004/534" => act_2004_534.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_292_cross_anchors : crossAnchorFaults act_2003_292_lookupCross act_2003_292 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("poznamky.poznamka-1", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-1", "2002/488", "paragraf-31"), ("poznamky.poznamka-2", "2002/488", "paragraf-23"), ("poznamky.poznamka-4", "2002/488", "paragraf-2"), ("poznamky.poznamka-5", "2002/488", "paragraf-48.odsek-8"), ("poznamky.poznamka-6", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-7", "2002/488", "paragraf-10.odsek-3"), ("poznamky.poznamka-8", "2002/488", "paragraf-3.odsek-1"), ("poznamky.poznamka-10", "2002/488", "paragraf-13"), ("poznamky.poznamka-11", "2002/488", "paragraf-6.odsek-2.pismeno-h"), ("poznamky.poznamka-11", "2002/488", "paragraf-8.odsek-3.pismeno-b"), ("poznamky.poznamka-12", "2002/488", "paragraf-2"), ("poznamky.poznamka-13", "2002/488", "paragraf-6"), ("poznamky.poznamka-13a", "2002/488", "paragraf-23"), ("poznamky.poznamka-14", "2002/488", "paragraf-6.odsek-2.pismeno-g"), ("poznamky.poznamka-14", "2002/488", "paragraf-8.odsek-3.pismeno-e"), ("poznamky.poznamka-14", "2002/488", "paragraf-13.odsek-2"), ("poznamky.poznamka-14", "2002/488", "paragraf-31"), ("poznamky.poznamka-14", "2002/488", "paragraf-32"), ("poznamky.poznamka-14", "2002/488", "paragraf-38"), ("poznamky.poznamka-15", "2002/488", "paragraf-43"), ("poznamky.poznamka-15", "2002/488", "paragraf-44"), ("poznamky.poznamka-18", "2002/488", "paragraf-31.odsek-3.pismeno-a"), ("poznamky.poznamka-21", "2002/488", "paragraf-33.odsek-2"), ("poznamky.poznamka-23", "2002/488", "paragraf-32.odsek-1.pismeno-a.bod-1"), ("poznamky.poznamka-24", "2002/488", "paragraf-6.odsek-1"), ("poznamky.poznamka-24", "2002/488", "paragraf-6.odsek-3"), ("poznamky.poznamka-26", "2002/488", "paragraf-32.odsek-1.pismeno-a.bod-2"), ("poznamky.poznamka-27", "2002/488", "paragraf-3"), ("poznamky.poznamka-27", "2002/488", "paragraf-23"), ("poznamky.poznamka-28", "2002/488", "paragraf-17"), ("poznamky.poznamka-30", "2002/488", "paragraf-32.odsek-1.pismeno-a.bod-1"), ("poznamky.poznamka-30", "2002/488", "paragraf-32.odsek-3.pismeno-b"), ("poznamky.poznamka-32", "2002/488", "paragraf-31.odsek-2")] := by decide

end SkLaw
