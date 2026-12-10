import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard084
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard146
import SkLaw.Acts.Shard147
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard158

/-! Generated cross-anchor shard 125 (19 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2022_264_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/308" => act_1991_308.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1991/96" => act_1991_96.anchorTree.checkMember anchor path
  | "1993/120" => act_1993_120.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "1996/219" => act_1996_219.anchorTree.checkMember anchor path
  | "1999/184" => act_1999_184.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/319" => act_2002_319.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/190" => act_2003_190.anchorTree.checkMember anchor path
  | "2004/22" => act_2004_22.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2014/181" => act_2014_181.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2015/185" => act_2015_185.anchorTree.checkMember anchor path
  | "2015/40" => act_2015_40.anchorTree.checkMember anchor path
  | "2015/70" => act_2015_70.anchorTree.checkMember anchor path
  | "2016/90" => act_2016_90.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2018/55" => act_2018_55.anchorTree.checkMember anchor path
  | "2018/69" => act_2018_69.anchorTree.checkMember anchor path
  | "2019/30" => act_2019_30.anchorTree.checkMember anchor path
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | "2022/265" => act_2022_265.anchorTree.checkMember anchor path
  | "2022/351" => act_2022_351.anchorTree.checkMember anchor path
  | "2025/329" => act_2025_329.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_264_cross_anchors : crossAnchorFaults act_2022_264_lookupCross act_2022_264 = [("poznamky.poznamka-27", "2004/22", "paragraf-6")] := by decide

private noncomputable def act_2022_265_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/147" => act_2001_147.anchorTree.checkMember anchor path
  | "2002/128" => act_2002_128.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | "2004/22" => act_2004_22.anchorTree.checkMember anchor path
  | "2004/357" => act_2004_357.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2015/126" => act_2015_126.anchorTree.checkMember anchor path
  | "2015/40" => act_2015_40.anchorTree.checkMember anchor path
  | "2018/60" => act_2018_60.anchorTree.checkMember anchor path
  | "2018/69" => act_2018_69.anchorTree.checkMember anchor path
  | "2020/397" => act_2020_397.anchorTree.checkMember anchor path
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | "2022/264" => act_2022_264.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_265_cross_anchors : crossAnchorFaults act_2022_265_lookupCross act_2022_265 = [] := by decide

private noncomputable def act_2022_269_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_269_cross_anchors : crossAnchorFaults act_2022_269_lookupCross act_2022_269 = [("paragraf-3.odsek-1", "2011/404", "paragraf-17.odsek-8.pismeno-c"), ("paragraf-5.odsek-1", "2004/5", "paragraf-23a.odsek-1.pismeno-ag.bod-3")] := by decide

private noncomputable def act_2022_275_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_275_cross_anchors : crossAnchorFaults act_2022_275_lookupCross act_2022_275 = [] := by decide

private noncomputable def act_2022_278_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_278_cross_anchors : crossAnchorFaults act_2022_278_lookupCross act_2022_278 = [] := by decide

private noncomputable def act_2022_280_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/363" => act_2011_363.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_280_cross_anchors : crossAnchorFaults act_2022_280_lookupCross act_2022_280 = [] := by decide

private noncomputable def act_2022_283_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_283_cross_anchors : crossAnchorFaults act_2022_283_lookupCross act_2022_283 = [] := by decide

private noncomputable def act_2022_284_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2021/358" => act_2021_358.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_284_cross_anchors : crossAnchorFaults act_2022_284_lookupCross act_2022_284 = [] := by decide

private noncomputable def act_2022_286_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_286_cross_anchors : crossAnchorFaults act_2022_286_lookupCross act_2022_286 = [] := by decide

private noncomputable def act_2022_288_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_288_cross_anchors : crossAnchorFaults act_2022_288_lookupCross act_2022_288 = [] := by decide

private noncomputable def act_2022_291_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | "2022/283" => act_2022_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_291_cross_anchors : crossAnchorFaults act_2022_291_lookupCross act_2022_291 = [] := by decide

private noncomputable def act_2022_295_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_295_cross_anchors : crossAnchorFaults act_2022_295_lookupCross act_2022_295 = [] := by decide

private noncomputable def act_2022_296_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_296_cross_anchors : crossAnchorFaults act_2022_296_lookupCross act_2022_296 = [] := by decide

private noncomputable def act_2022_298_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/363" => act_2011_363.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_298_cross_anchors : crossAnchorFaults act_2022_298_lookupCross act_2022_298 = [] := by decide

private noncomputable def act_2022_303_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_303_cross_anchors : crossAnchorFaults act_2022_303_lookupCross act_2022_303 = [] := by decide

private noncomputable def act_2022_307_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_307_cross_anchors : crossAnchorFaults act_2022_307_lookupCross act_2022_307 = [] := by decide

private noncomputable def act_2022_312_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2005/328" => act_2005_328.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2014/321" => act_2014_321.anchorTree.checkMember anchor path
  | "2024/147" => act_2024_147.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_312_cross_anchors : crossAnchorFaults act_2022_312_lookupCross act_2022_312 = [] := by decide

private noncomputable def act_2022_314_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_314_cross_anchors : crossAnchorFaults act_2022_314_lookupCross act_2022_314 = [] := by decide

private noncomputable def act_2022_323_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2003/397" => act_2003_397.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | _ => false
theorem act_2022_323_cross_anchors : crossAnchorFaults act_2022_323_lookupCross act_2022_323 = [] := by decide

end SkLaw
