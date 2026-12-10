import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard062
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
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard116
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 069 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2007_669_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2004/492" => act_2004_492.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2006/25" => act_2006_25.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2015/282" => act_2015_282.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2007_669_cross_anchors : crossAnchorFaults act_2007_669_lookupCross act_2007_669 = [("poznamky.poznamka-9", "1995/162", "paragraf-18.odsek-2.pismeno-e"), ("poznamky.poznamka-11", "1967/71", "paragraf-69.odsek-2"), ("poznamky.poznamka-15", "2006/25", "paragraf-14")] := by decide

private noncomputable def act_2008_1_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2007/517" => act_2007_517.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_1_cross_anchors : crossAnchorFaults act_2008_1_lookupCross act_2008_1 = [] := by decide

private noncomputable def act_2008_8_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1995/301" => act_1995_301.anchorTree.checkMember anchor path
  | "1997/147" => act_1997_147.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2001/381" => act_2001_381.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/586" => act_2003_586.anchorTree.checkMember anchor path
  | "2003/594" => act_2003_594.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | "2009/186" => act_2009_186.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2011/203" => act_2011_203.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_8_cross_anchors : crossAnchorFaults act_2008_8_lookupCross act_2008_8 = [("poznamky.poznamka-17", "2003/594", "paragraf-3"), ("poznamky.poznamka-32", "2003/594", "paragraf-4.odsek-7"), ("poznamky.poznamka-46", "2002/34", "paragraf-10"), ("poznamky.poznamka-70", "1991/513", "paragraf-68.odsek-7"), ("poznamky.poznamka-71a", "2003/594", "paragraf-41.odsek-8"), ("poznamky.poznamka-72", "1992/566", "paragraf-28.odsek-1.pismeno-a")] := by decide

private noncomputable def act_2008_17_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/508" => act_2004_508.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_17_cross_anchors : crossAnchorFaults act_2008_17_lookupCross act_2008_17 = [] := by decide

private noncomputable def act_2008_18_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_18_cross_anchors : crossAnchorFaults act_2008_18_lookupCross act_2008_18 = [] := by decide

private noncomputable def act_2008_19_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_19_cross_anchors : crossAnchorFaults act_2008_19_lookupCross act_2008_19 = [] := by decide

private noncomputable def act_2008_20_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_20_cross_anchors : crossAnchorFaults act_2008_20_lookupCross act_2008_20 = [] := by decide

private noncomputable def act_2008_21_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_21_cross_anchors : crossAnchorFaults act_2008_21_lookupCross act_2008_21 = [] := by decide

private noncomputable def act_2008_22_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_22_cross_anchors : crossAnchorFaults act_2008_22_lookupCross act_2008_22 = [] := by decide

private noncomputable def act_2008_23_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_23_cross_anchors : crossAnchorFaults act_2008_23_lookupCross act_2008_23 = [] := by decide

private noncomputable def act_2008_24_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_24_cross_anchors : crossAnchorFaults act_2008_24_lookupCross act_2008_24 = [] := by decide

private noncomputable def act_2008_25_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/508" => act_2004_508.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_25_cross_anchors : crossAnchorFaults act_2008_25_lookupCross act_2008_25 = [] := by decide

private noncomputable def act_2008_26_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_26_cross_anchors : crossAnchorFaults act_2008_26_lookupCross act_2008_26 = [] := by decide

private noncomputable def act_2008_27_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_27_cross_anchors : crossAnchorFaults act_2008_27_lookupCross act_2008_27 = [] := by decide

private noncomputable def act_2008_30_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_30_cross_anchors : crossAnchorFaults act_2008_30_lookupCross act_2008_30 = [] := by decide

private noncomputable def act_2008_31_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_31_cross_anchors : crossAnchorFaults act_2008_31_lookupCross act_2008_31 = [] := by decide

private noncomputable def act_2008_32_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_32_cross_anchors : crossAnchorFaults act_2008_32_lookupCross act_2008_32 = [] := by decide

private noncomputable def act_2008_51_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/245" => act_2003_245.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2007/359" => act_2007_359.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_51_cross_anchors : crossAnchorFaults act_2008_51_lookupCross act_2008_51 = [("poznamky.poznamka-3~1", "2003/245", "paragraf-6")] := by decide

private noncomputable def act_2008_55_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2007/669" => act_2007_669.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_55_cross_anchors : crossAnchorFaults act_2008_55_lookupCross act_2008_55 = [] := by decide

private noncomputable def act_2008_64_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_64_cross_anchors : crossAnchorFaults act_2008_64_lookupCross act_2008_64 = [("paragraf-6.odsek-1", "2002/429", "paragraf-36.odsek-3"), ("paragraf-7.odsek-1", "2002/429", "paragraf-37c.odsek-2.pismeno-a"), ("poznamky.poznamka-1", "2002/429", "paragraf-3.odsek-4.pismeno-p")] := by decide

private noncomputable def act_2008_75_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2004/582" => act_2004_582.anchorTree.checkMember anchor path
  | "2004/98" => act_2004_98.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_75_cross_anchors : crossAnchorFaults act_2008_75_lookupCross act_2008_75 = [] := by decide

private noncomputable def act_2008_83_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/254" => act_1998_254.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_83_cross_anchors : crossAnchorFaults act_2008_83_lookupCross act_2008_83 = [] := by decide

private noncomputable def act_2008_90_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1991/138" => act_1991_138.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/302" => act_2001_302.anchorTree.checkMember anchor path
  | "2001/446" => act_2001_446.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2006/25" => act_2006_25.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_90_cross_anchors : crossAnchorFaults act_2008_90_lookupCross act_2008_90 = [("poznamky.poznamka-2", "2006/25", "paragraf-6.odsek-2"), ("poznamky.poznamka-2", "2006/25", "paragraf-8.odsek-1.pismeno-a")] := by decide

private noncomputable def act_2008_92_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_92_cross_anchors : crossAnchorFaults act_2008_92_lookupCross act_2008_92 = [] := by decide

private noncomputable def act_2008_97_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | _ => false
theorem act_2008_97_cross_anchors : crossAnchorFaults act_2008_97_lookupCross act_2008_97 = [] := by decide

end SkLaw
