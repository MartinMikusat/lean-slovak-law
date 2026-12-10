import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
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
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 080 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2010_482_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_482_cross_anchors : crossAnchorFaults act_2010_482_lookupCross act_2010_482 = [] := by decide

private noncomputable def act_2010_497_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_497_cross_anchors : crossAnchorFaults act_2010_497_lookupCross act_2010_497 = [("frontmatter", "2003/461", "paragraf-64.odsek-7")] := by decide

private noncomputable def act_2010_498_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_498_cross_anchors : crossAnchorFaults act_2010_498_lookupCross act_2010_498 = [("poznamky.poznamka-2", "2001/483", "paragraf-84"), ("poznamky.poznamka-3", "2001/483", "paragraf-85a")] := by decide

private noncomputable def act_2010_501_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2006/453" => act_2006_453.anchorTree.checkMember anchor path
  | "2010/138" => act_2010_138.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_501_cross_anchors : crossAnchorFaults act_2010_501_lookupCross act_2010_501 = [] := by decide

private noncomputable def act_2010_524_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2010/443" => act_2010_443.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_524_cross_anchors : crossAnchorFaults act_2010_524_lookupCross act_2010_524 = [("poznamky.poznamka-2a", "2010/443", "paragraf-2.odsek-1.pismeno-o")] := by decide

private noncomputable def act_2010_525_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2016/91" => act_2016_91.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_525_cross_anchors : crossAnchorFaults act_2010_525_lookupCross act_2010_525 = [] := by decide

private noncomputable def act_2010_526_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2008/282" => act_2008_282.anchorTree.checkMember anchor path
  | "2008/583" => act_2008_583.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2011/406" => act_2011_406.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_526_cross_anchors : crossAnchorFaults act_2010_526_lookupCross act_2010_526 = [] := by decide

private noncomputable def act_2010_529_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/223" => act_2001_223.anchorTree.checkMember anchor path
  | "2002/469" => act_2002_469.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_529_cross_anchors : crossAnchorFaults act_2010_529_lookupCross act_2010_529 = [("poznamky.poznamka-4", "2001/223", "prilohy.priloha-priloha_c_2_k_zakonu_c_223_2001_z_z.oznacenie"), ("poznamky.poznamka-21", "2001/223", "paragraf-2.odsek-6"), ("poznamky.poznamka-23", "2001/223", "paragraf-2.odsek-13")] := by decide

private noncomputable def act_2010_544_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1991/308" => act_1991_308.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_544_cross_anchors : crossAnchorFaults act_2010_544_lookupCross act_2010_544 = [("poznamky.poznamka-37", "2008/447", "paragraf-2.odsek-3"), ("poznamky.poznamka-41", "2008/447", "paragraf-14.odsek-10")] := by decide

private noncomputable def act_2010_545_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_545_cross_anchors : crossAnchorFaults act_2010_545_lookupCross act_2010_545 = [] := by decide

private noncomputable def act_2011_2_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/656" => act_2004_656.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_2_cross_anchors : crossAnchorFaults act_2011_2_lookupCross act_2011_2 = [("poznamky.poznamka-3", "2004/656", "paragraf-36.odsek-6")] := by decide

private noncomputable def act_2011_3_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_3_cross_anchors : crossAnchorFaults act_2011_3_lookupCross act_2011_3 = [] := by decide

private noncomputable def act_2011_4_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/656" => act_2004_656.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_4_cross_anchors : crossAnchorFaults act_2011_4_lookupCross act_2011_4 = [("poznamky.poznamka-3", "2004/656", "paragraf-36.odsek-6"), ("poznamky.poznamka-3", "2004/656", "paragraf-56.odsek-4")] := by decide

private noncomputable def act_2011_21_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2010/524" => act_2010_524.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_21_cross_anchors : crossAnchorFaults act_2011_21_lookupCross act_2011_21 = [] := by decide

private noncomputable def act_2011_22_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2010/544" => act_2010_544.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_22_cross_anchors : crossAnchorFaults act_2011_22_lookupCross act_2011_22 = [] := by decide

private noncomputable def act_2011_26_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/656" => act_2004_656.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_26_cross_anchors : crossAnchorFaults act_2011_26_lookupCross act_2011_26 = [("poznamky.poznamka-3", "2004/656", "paragraf-36.odsek-6")] := by decide

private noncomputable def act_2011_27_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_27_cross_anchors : crossAnchorFaults act_2011_27_lookupCross act_2011_27 = [] := by decide

private noncomputable def act_2011_28_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/656" => act_2004_656.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_28_cross_anchors : crossAnchorFaults act_2011_28_lookupCross act_2011_28 = [("poznamky.poznamka-3", "2004/656", "paragraf-36.odsek-6")] := by decide

private noncomputable def act_2011_39_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1998/129" => act_1998_129.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2007/218" => act_2007_218.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_39_cross_anchors : crossAnchorFaults act_2011_39_lookupCross act_2011_39 = [] := by decide

private noncomputable def act_2011_50_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_50_cross_anchors : crossAnchorFaults act_2011_50_lookupCross act_2011_50 = [] := by decide

private noncomputable def act_2011_73_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_73_cross_anchors : crossAnchorFaults act_2011_73_lookupCross act_2011_73 = [] := by decide

private noncomputable def act_2011_121_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_121_cross_anchors : crossAnchorFaults act_2011_121_lookupCross act_2011_121 = [] := by decide

private noncomputable def act_2011_131_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_131_cross_anchors : crossAnchorFaults act_2011_131_lookupCross act_2011_131 = [("frontmatter", "2003/461", "paragraf-11.odsek-4")] := by decide

private noncomputable def act_2011_149_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2004/371" => act_2004_371.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_149_cross_anchors : crossAnchorFaults act_2011_149_lookupCross act_2011_149 = [] := by decide

private noncomputable def act_2011_161_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "2001/147" => act_2001_147.anchorTree.checkMember anchor path
  | "2024/108" => act_2024_108.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_161_cross_anchors : crossAnchorFaults act_2011_161_lookupCross act_2011_161 = [] := by decide

end SkLaw
