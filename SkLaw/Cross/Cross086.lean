import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard084
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard116
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard158

/-! Generated cross-anchor shard 086 (19 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2012_136_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_136_cross_anchors : crossAnchorFaults act_2012_136_lookupCross act_2012_136 = [] := by decide

private noncomputable def act_2012_143_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/322" => act_2003_322.anchorTree.checkMember anchor path
  | "2005/110" => act_2005_110.anchorTree.checkMember anchor path
  | "2005/15" => act_2005_15.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2009/274" => act_2009_274.anchorTree.checkMember anchor path
  | "2019/150" => act_2019_150.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_143_cross_anchors : crossAnchorFaults act_2012_143_lookupCross act_2012_143 = [] := by decide

private noncomputable def act_2012_148_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_148_cross_anchors : crossAnchorFaults act_2012_148_lookupCross act_2012_148 = [("frontmatter", "2007/39", "paragraf-53.pismeno-d")] := by decide

private noncomputable def act_2012_154_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_154_cross_anchors : crossAnchorFaults act_2012_154_lookupCross act_2012_154 = [] := by decide

private noncomputable def act_2012_161_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_161_cross_anchors : crossAnchorFaults act_2012_161_lookupCross act_2012_161 = [] := by decide

private noncomputable def act_2012_163_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_163_cross_anchors : crossAnchorFaults act_2012_163_lookupCross act_2012_163 = [("paragraf-1.pismeno-h.bod-5", "2004/43", "prilohy.priloha-priloha_c_1_k_zakonu_c_43_2004_z_z.oznacenie")] := by decide

private noncomputable def act_2012_178_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/105" => act_1990_105.anchorTree.checkMember anchor path
  | "1998/194" => act_1998_194.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2009/274" => act_2009_274.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_178_cross_anchors : crossAnchorFaults act_2012_178_lookupCross act_2012_178 = [("frontmatter", "2007/39", "paragraf-53.pismeno-g")] := by decide

private noncomputable def act_2012_179_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_179_cross_anchors : crossAnchorFaults act_2012_179_lookupCross act_2012_179 = [("paragraf-14", "2004/650", "paragraf-26.odsek-1.pismeno-n")] := by decide

private noncomputable def act_2012_180_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2011/203" => act_2011_203.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_180_cross_anchors : crossAnchorFaults act_2012_180_lookupCross act_2012_180 = [("poznamky.poznamka-9", "2004/650", "paragraf-53.odsek-1.pismeno-e"), ("poznamky.poznamka-10", "2004/650", "paragraf-53.odsek-1.pismeno-a"), ("poznamky.poznamka-12", "2004/650", "paragraf-53.odsek-1.pismeno-b"), ("poznamky.poznamka-13", "2004/650", "paragraf-53.odsek-1.pismeno-a"), ("poznamky.poznamka-14", "2004/650", "paragraf-53.odsek-1.pismeno-h"), ("poznamky.poznamka-20", "2004/650", "paragraf-53.odsek-1.pismeno-f"), ("poznamky.poznamka-21", "2004/650", "paragraf-53.odsek-1.pismeno-g")] := by decide

private noncomputable def act_2012_181_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_181_cross_anchors : crossAnchorFaults act_2012_181_lookupCross act_2012_181 = [("paragraf-1", "2003/601", "paragraf-5.odsek-2.pismeno-a")] := by decide

private noncomputable def act_2012_186_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_186_cross_anchors : crossAnchorFaults act_2012_186_lookupCross act_2012_186 = [] := by decide

private noncomputable def act_2012_196_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_196_cross_anchors : crossAnchorFaults act_2012_196_lookupCross act_2012_196 = [] := by decide

private noncomputable def act_2012_200_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2008/8" => act_2008_8.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_200_cross_anchors : crossAnchorFaults act_2012_200_lookupCross act_2012_200 = [("poznamky.poznamka-1", "2008/8", "paragraf-29.odsek-4")] := by decide

private noncomputable def act_2012_212_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/106" => act_2004_106.anchorTree.checkMember anchor path
  | "2011/335" => act_2011_335.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_212_cross_anchors : crossAnchorFaults act_2012_212_lookupCross act_2012_212 = [] := by decide

private noncomputable def act_2012_220_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2011/179" => act_2011_179.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_220_cross_anchors : crossAnchorFaults act_2012_220_lookupCross act_2012_220 = [("frontmatter", "2011/179", "paragraf-40.odsek-4")] := by decide

private noncomputable def act_2012_235_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2009/514" => act_2009_514.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_235_cross_anchors : crossAnchorFaults act_2012_235_lookupCross act_2012_235 = [] := by decide

private noncomputable def act_2012_238_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_238_cross_anchors : crossAnchorFaults act_2012_238_lookupCross act_2012_238 = [] := by decide

private noncomputable def act_2012_245_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2006/125" => act_2006_125.anchorTree.checkMember anchor path
  | "2007/462" => act_2007_462.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_245_cross_anchors : crossAnchorFaults act_2012_245_lookupCross act_2012_245 = [] := by decide

private noncomputable def act_2012_250_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2013/71" => act_2013_71.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2024/108" => act_2024_108.anchorTree.checkMember anchor path
  | "2025/260" => act_2025_260.anchorTree.checkMember anchor path
  | _ => false
theorem act_2012_250_cross_anchors : crossAnchorFaults act_2012_250_lookupCross act_2012_250 = [("poznamky.poznamka-6", "1993/182", "paragraf-2.odsek-4"), ("poznamky.poznamka-24", "2012/251", "paragraf-59.odsek-3"), ("poznamky.poznamka-24", "2012/251", "paragraf-59.odsek-11"), ("poznamky.poznamka-29", "2012/251", "paragraf-59.odsek-9")] := by decide

end SkLaw
