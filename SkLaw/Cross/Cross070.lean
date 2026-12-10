import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard084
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
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard116
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard122
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard151
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard154
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard158

/-! Generated cross-anchor shard 070 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2008_107_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_107_cross_anchors : crossAnchorFaults act_2008_107_lookupCross act_2008_107 = [] := by decide

private noncomputable def act_2008_108_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_108_cross_anchors : crossAnchorFaults act_2008_108_lookupCross act_2008_108 = [] := by decide

private noncomputable def act_2008_113_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_113_cross_anchors : crossAnchorFaults act_2008_113_lookupCross act_2008_113 = [] := by decide

private noncomputable def act_2008_135_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_135_cross_anchors : crossAnchorFaults act_2008_135_lookupCross act_2008_135 = [("frontmatter", "2003/461", "paragraf-11.odsek-4")] := by decide

private noncomputable def act_2008_136_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_136_cross_anchors : crossAnchorFaults act_2008_136_lookupCross act_2008_136 = [] := by decide

private noncomputable def act_2008_181_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_181_cross_anchors : crossAnchorFaults act_2008_181_lookupCross act_2008_181 = [] := by decide

private noncomputable def act_2008_191_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/217" => act_2004_217.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_191_cross_anchors : crossAnchorFaults act_2008_191_lookupCross act_2008_191 = [("poznamky.poznamka-1", "2004/217", "paragraf-29")] := by decide

private noncomputable def act_2008_192_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/98" => act_2004_98.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_192_cross_anchors : crossAnchorFaults act_2008_192_lookupCross act_2008_192 = [] := by decide

private noncomputable def act_2008_201_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2003/600" => act_2003_600.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2005/627" => act_2005_627.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2019/30" => act_2019_30.anchorTree.checkMember anchor path
  | "2025/321" => act_2025_321.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_201_cross_anchors : crossAnchorFaults act_2008_201_lookupCross act_2008_201 = [] := by decide

private noncomputable def act_2008_220_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_220_cross_anchors : crossAnchorFaults act_2008_220_lookupCross act_2008_220 = [] := by decide

private noncomputable def act_2008_221_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/510" => act_2002_510.anchorTree.checkMember anchor path
  | "2003/594" => act_2003_594.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2005/8" => act_2005_8.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | "2008/8" => act_2008_8.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_221_cross_anchors : crossAnchorFaults act_2008_221_lookupCross act_2008_221 = [("poznamky.poznamka-2", "2002/510", "paragraf-21.odsek-2.pismeno-d"), ("poznamky.poznamka-2", "2003/594", "paragraf-5"), ("poznamky.poznamka-2", "2008/8", "paragraf-3"), ("poznamky.poznamka-5", "2003/594", "paragraf-41.odsek-8"), ("poznamky.poznamka-7", "2003/594", "paragraf-3.odsek-2.pismeno-b"), ("poznamky.poznamka-7", "2003/594", "paragraf-40"), ("poznamky.poznamka-9", "2008/8", "prilohy.text")] := by decide

private noncomputable def act_2008_225_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_225_cross_anchors : crossAnchorFaults act_2008_225_lookupCross act_2008_225 = [("paragraf-1", "2003/601", "paragraf-5.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2008_240_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_240_cross_anchors : crossAnchorFaults act_2008_240_lookupCross act_2008_240 = [] := by decide

private noncomputable def act_2008_245_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/40" => act_1993_40.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2003/453" => act_2003_453.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2003/600" => act_2003_600.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/327" => act_2005_327.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2010/544" => act_2010_544.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2013/417" => act_2013_417.anchorTree.checkMember anchor path
  | "2014/219" => act_2014_219.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | "2015/61" => act_2015_61.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2019/138" => act_2019_138.anchorTree.checkMember anchor path
  | "2022/351" => act_2022_351.anchorTree.checkMember anchor path
  | "2023/332" => act_2023_332.anchorTree.checkMember anchor path
  | "2024/292" => act_2024_292.anchorTree.checkMember anchor path
  | "2025/300" => act_2025_300.anchorTree.checkMember anchor path
  | "2025/321" => act_2025_321.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_245_cross_anchors : crossAnchorFaults act_2008_245_lookupCross act_2008_245 = [("poznamky.poznamka-76", "2004/576", "paragraf-3.odsek-10"), ("poznamky.poznamka-80c", "2008/448", "prilohy.priloha-priloha_c_4_k_zakonu_c_448_2008_z_z.op-ukony_sebaobsluhy_ukony_starostlivosti_o_domacnost_a_zakladne_socialne_aktivity.op-cast_1")] := by decide

private noncomputable def act_2008_247_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_247_cross_anchors : crossAnchorFaults act_2008_247_lookupCross act_2008_247 = [("poznamky.poznamka-4", "2004/577", "paragraf-4.odsek-2"), ("poznamky.poznamka-5", "2004/577", "paragraf-5.odsek-2"), ("poznamky.poznamka-6", "2004/577", "paragraf-6.odsek-3")] := by decide

private noncomputable def act_2008_251_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_251_cross_anchors : crossAnchorFaults act_2008_251_lookupCross act_2008_251 = [] := by decide

private noncomputable def act_2008_255_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_255_cross_anchors : crossAnchorFaults act_2008_255_lookupCross act_2008_255 = [] := by decide

private noncomputable def act_2008_259_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/475" => act_2005_475.anchorTree.checkMember anchor path
  | "2006/221" => act_2006_221.anchorTree.checkMember anchor path
  | "2006/391" => act_2006_391.anchorTree.checkMember anchor path
  | "2006/437" => act_2006_437.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/541" => act_2007_541.anchorTree.checkMember anchor path
  | "2008/368" => act_2008_368.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_259_cross_anchors : crossAnchorFaults act_2008_259_lookupCross act_2008_259 = [("frontmatter", "2007/355", "paragraf-62.text.pismeno-f")] := by decide

private noncomputable def act_2008_264_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_264_cross_anchors : crossAnchorFaults act_2008_264_lookupCross act_2008_264 = [] := by decide

private noncomputable def act_2008_265_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_265_cross_anchors : crossAnchorFaults act_2008_265_lookupCross act_2008_265 = [] := by decide

private noncomputable def act_2008_282_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1991/308" => act_1991_308.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/365" => act_2004_365.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2007/663" => act_2007_663.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2011/406" => act_2011_406.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_282_cross_anchors : crossAnchorFaults act_2008_282_lookupCross act_2008_282 = [("poznamky.poznamka-26", "2015/357", "paragraf-4.odsek-4.pismeno-b"), ("poznamky.poznamka-26", "2015/357", "paragraf-4.odsek-4.pismeno-c")] := by decide

private noncomputable def act_2008_290_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_290_cross_anchors : crossAnchorFaults act_2008_290_lookupCross act_2008_290 = [] := by decide

private noncomputable def act_2008_293_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_293_cross_anchors : crossAnchorFaults act_2008_293_lookupCross act_2008_293 = [("frontmatter", "1991/330", "paragraf-43.odsek-1.pismeno-e")] := by decide

private noncomputable def act_2008_297_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1997/147" => act_1997_147.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2008/92" => act_2008_92.anchorTree.checkMember anchor path
  | "2009/186" => act_2009_186.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2011/203" => act_2011_203.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2012/394" => act_2012_394.anchorTree.checkMember anchor path
  | "2012/414" => act_2012_414.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | "2015/39" => act_2015_39.anchorTree.checkMember anchor path
  | "2019/30" => act_2019_30.anchorTree.checkMember anchor path
  | "2022/123" => act_2022_123.anchorTree.checkMember anchor path
  | "2022/500" => act_2022_500.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_297_cross_anchors : crossAnchorFaults act_2008_297_lookupCross act_2008_297 = [] := by decide

private noncomputable def act_2008_307_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_307_cross_anchors : crossAnchorFaults act_2008_307_lookupCross act_2008_307 = [] := by decide

end SkLaw
