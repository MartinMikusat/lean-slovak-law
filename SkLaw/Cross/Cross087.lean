import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard084
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard116
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard122
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard158

/-! Generated cross-anchor shard 087 (22 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2012_251_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/453" => act_2003_453.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2004/572" => act_2004_572.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/555" => act_2005_555.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2011/179" => act_2011_179.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2014/321" => act_2014_321.anchorTree.checkMember anchor path
  | "2016/236" => act_2016_236.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2018/308" => act_2018_308.anchorTree.checkMember anchor path
  | "2024/108" => act_2024_108.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | "2025/260" => act_2025_260.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_251_cross_anchors : crossAnchorFaults act_2012_251_lookupCross act_2012_251 = [("poznamky.poznamka-30", "2004/572", "paragraf-2.pismeno-e")] := by decide

private noncomputable def act_2012_262_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_262_cross_anchors : crossAnchorFaults act_2012_262_lookupCross act_2012_262 = [] := by decide

private noncomputable def act_2012_264_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_264_cross_anchors : crossAnchorFaults act_2012_264_lookupCross act_2012_264 = [("frontmatter", "2004/580", "paragraf-28.odsek-14.pismeno-d")] := by decide

private noncomputable def act_2012_265_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_265_cross_anchors : crossAnchorFaults act_2012_265_lookupCross act_2012_265 = [] := by decide

private noncomputable def act_2012_266_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2011/363" => act_2011_363.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_266_cross_anchors : crossAnchorFaults act_2012_266_lookupCross act_2012_266 = [("frontmatter", "2004/580", "paragraf-28.odsek-14.pismeno-b")] := by decide

private noncomputable def act_2012_269_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_269_cross_anchors : crossAnchorFaults act_2012_269_lookupCross act_2012_269 = [] := by decide

private noncomputable def act_2012_270_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_270_cross_anchors : crossAnchorFaults act_2012_270_lookupCross act_2012_270 = [] := by decide

private noncomputable def act_2012_271_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_271_cross_anchors : crossAnchorFaults act_2012_271_lookupCross act_2012_271 = [] := by decide

private noncomputable def act_2012_272_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_272_cross_anchors : crossAnchorFaults act_2012_272_lookupCross act_2012_272 = [] := by decide

private noncomputable def act_2012_276_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2003/397" => act_2003_397.anchorTree.checkMember anchor path
  | "2006/684" => act_2006_684.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2019/161" => act_2019_161.anchorTree.checkMember anchor path
  | "2022/323" => act_2022_323.anchorTree.checkMember anchor path
  | "2023/91" => act_2023_91.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_276_cross_anchors : crossAnchorFaults act_2012_276_lookupCross act_2012_276 = [] := by decide

private noncomputable def act_2012_277_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2005/152" => act_2005_152.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2019/161" => act_2019_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_277_cross_anchors : crossAnchorFaults act_2012_277_lookupCross act_2012_277 = [] := by decide

private noncomputable def act_2012_278_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2019/161" => act_2019_161.anchorTree.checkMember anchor path
  | "2023/208" => act_2023_208.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_278_cross_anchors : crossAnchorFaults act_2012_278_lookupCross act_2012_278 = [("paragraf-12.odsek-1.pismeno-a.bod-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-2"), ("paragraf-12.odsek-1.pismeno-a.bod-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-4"), ("paragraf-12.odsek-1.pismeno-a.bod-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-6"), ("paragraf-12.odsek-1.pismeno-a.bod-1", "2012/250", "paragraf-2.odsek-1.pismeno-k.bod-7")] := by decide

private noncomputable def act_2012_283_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2011/225" => act_2011_225.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_283_cross_anchors : crossAnchorFaults act_2012_283_lookupCross act_2012_283 = [("paragraf-1.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-l.bod-3")] := by decide

private noncomputable def act_2012_284_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_284_cross_anchors : crossAnchorFaults act_2012_284_lookupCross act_2012_284 = [] := by decide

private noncomputable def act_2012_285_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2007/409" => act_2007_409.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_285_cross_anchors : crossAnchorFaults act_2012_285_lookupCross act_2012_285 = [("paragraf-1.odsek-1", "2012/250", "paragraf-2.odsek-1.pismeno-l.bod-3")] := by decide

private noncomputable def act_2012_292_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2006/238" => act_2006_238.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_292_cross_anchors : crossAnchorFaults act_2012_292_lookupCross act_2012_292 = [("poznamky.poznamka-1", "2006/238", "paragraf-7.odsek-1.pismeno-b")] := by decide

private noncomputable def act_2012_298_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2009/292" => act_2009_292.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_298_cross_anchors : crossAnchorFaults act_2012_298_lookupCross act_2012_298 = [("poznamky.poznamka-1", "1988/51", "paragraf-21.odsek-1"), ("poznamky.poznamka-3", "1988/51", "paragraf-23.odsek-1"), ("poznamky.poznamka-4", "2009/292", "paragraf-7.odsek-2"), ("poznamky.poznamka-5", "2009/292", "paragraf-3"), ("poznamky.poznamka-6", "1988/51", "paragraf-25.odsek-1"), ("poznamky.poznamka-7", "1988/51", "paragraf-33.odsek-1")] := by decide

private noncomputable def act_2012_303_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_303_cross_anchors : crossAnchorFaults act_2012_303_lookupCross act_2012_303 = [] := by decide

private noncomputable def act_2012_308_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2012/309" => act_2012_309.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_308_cross_anchors : crossAnchorFaults act_2012_308_lookupCross act_2012_308 = [("frontmatter", "2007/355", "paragraf-62.pismeno-e")] := by decide

private noncomputable def act_2012_309_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_309_cross_anchors : crossAnchorFaults act_2012_309_lookupCross act_2012_309 = [("frontmatter", "2007/355", "paragraf-62.pismeno-z")] := by decide

private noncomputable def act_2012_314_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2005/555" => act_2005_555.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2014/321" => act_2014_321.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_314_cross_anchors : crossAnchorFaults act_2012_314_lookupCross act_2012_314 = [] := by decide

private noncomputable def act_2012_317_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2012/56" => act_2012_56.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_317_cross_anchors : crossAnchorFaults act_2012_317_lookupCross act_2012_317 = [] := by decide

end SkLaw
