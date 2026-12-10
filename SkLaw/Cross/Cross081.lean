import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard047
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard064
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard116
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard138

/-! Generated cross-anchor shard 081 (19 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2011_179_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1990/377" => act_1990_377.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/319" => act_2002_319.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/579" => act_2004_579.anchorTree.checkMember anchor path
  | "2004/583" => act_2004_583.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2006/25" => act_2006_25.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2009/206" => act_2009_206.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2013/180" => act_2013_180.anchorTree.checkMember anchor path
  | "2013/218" => act_2013_218.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_179_cross_anchors : crossAnchorFaults act_2011_179_lookupCross act_2011_179 = [("poznamky.poznamka-27", "2006/25", "paragraf-1.odsek-2")] := by decide

private noncomputable def act_2011_183_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_183_cross_anchors : crossAnchorFaults act_2011_183_lookupCross act_2011_183 = [] := by decide

private noncomputable def act_2011_188_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_188_cross_anchors : crossAnchorFaults act_2011_188_lookupCross act_2011_188 = [] := by decide

private noncomputable def act_2011_194_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_194_cross_anchors : crossAnchorFaults act_2011_194_lookupCross act_2011_194 = [("paragraf-1", "2003/601", "paragraf-5.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2011_200_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_200_cross_anchors : crossAnchorFaults act_2011_200_lookupCross act_2011_200 = [] := by decide

private noncomputable def act_2011_201_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2010/418" => act_2010_418.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_201_cross_anchors : crossAnchorFaults act_2011_201_lookupCross act_2011_201 = [] := by decide

private noncomputable def act_2011_203_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1996/118" => act_1996_118.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2008/8" => act_2008_8.anchorTree.checkMember anchor path
  | "2009/186" => act_2009_186.anchorTree.checkMember anchor path
  | "2015/39" => act_2015_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_203_cross_anchors : crossAnchorFaults act_2011_203_lookupCross act_2011_203 = [("paragraf-209.odsek-6", "1991/513", "paragraf-68.odsek-7"), ("paragraf-209.odsek-7", "1991/513", "paragraf-68.odsek-7"), ("paragraf-209a.odsek-1", "1991/513", "paragraf-68.odsek-7"), ("poznamky.poznamka-21", "2008/8", "paragraf-67.odsek-6"), ("poznamky.poznamka-29", "2001/566", "paragraf-132.odsek-9.pismeno-b"), ("poznamky.poznamka-68", "2001/566", "paragraf-130"), ("poznamky.poznamka-80", "2008/8", "paragraf-49")] := by decide

private noncomputable def act_2011_213_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_213_cross_anchors : crossAnchorFaults act_2011_213_lookupCross act_2011_213 = [] := by decide

private noncomputable def act_2011_216_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/656" => act_2004_656.anchorTree.checkMember anchor path
  | "2007/409" => act_2007_409.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_216_cross_anchors : crossAnchorFaults act_2011_216_lookupCross act_2011_216 = [("poznamky.poznamka-1", "2004/656", "paragraf-2.pismeno-c"), ("poznamky.poznamka-23", "2004/656", "paragraf-2.pismeno-a"), ("poznamky.poznamka-28", "2004/656", "paragraf-14.odsek-12"), ("poznamky.poznamka-28", "2004/656", "paragraf-14.odsek-14"), ("poznamky.poznamka-35", "2004/656", "paragraf-20a"), ("poznamky.poznamka-35", "2004/656", "paragraf-69a.odsek-8.pismeno-b")] := by decide

private noncomputable def act_2011_217_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_217_cross_anchors : crossAnchorFaults act_2011_217_lookupCross act_2011_217 = [] := by decide

private noncomputable def act_2011_218_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_218_cross_anchors : crossAnchorFaults act_2011_218_lookupCross act_2011_218 = [] := by decide

private noncomputable def act_2011_219_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_219_cross_anchors : crossAnchorFaults act_2011_219_lookupCross act_2011_219 = [] := by decide

private noncomputable def act_2011_225_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/656" => act_2004_656.anchorTree.checkMember anchor path
  | "2009/309" => act_2009_309.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_225_cross_anchors : crossAnchorFaults act_2011_225_lookupCross act_2011_225 = [("poznamky.poznamka-3", "2004/656", "paragraf-2.pismeno-b"), ("poznamky.poznamka-5", "2004/656", "paragraf-15"), ("poznamky.poznamka-23", "2004/656", "paragraf-2.pismeno-a"), ("poznamky.poznamka-27", "2004/656", "paragraf-11"), ("poznamky.poznamka-28", "2009/309", "paragraf-5.odsek-14"), ("poznamky.poznamka-43", "2004/656", "paragraf-3.odsek-2.pismeno-f"), ("poznamky.poznamka-43", "2004/656", "paragraf-3.odsek-2.pismeno-h"), ("poznamky.poznamka-44", "2004/656", "paragraf-39")] := by decide

private noncomputable def act_2011_226_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/583" => act_2004_583.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_226_cross_anchors : crossAnchorFaults act_2011_226_lookupCross act_2011_226 = [] := by decide

private noncomputable def act_2011_229_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/190" => act_2003_190.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_229_cross_anchors : crossAnchorFaults act_2011_229_lookupCross act_2011_229 = [] := by decide

private noncomputable def act_2011_249_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1984/35" => act_1984_35.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/138" => act_1992_138.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2006/344" => act_2006_344.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_249_cross_anchors : crossAnchorFaults act_2011_249_lookupCross act_2011_249 = [] := by decide

private noncomputable def act_2011_251_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/249" => act_2011_249.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_251_cross_anchors : crossAnchorFaults act_2011_251_lookupCross act_2011_251 = [] := by decide

private noncomputable def act_2011_254_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_254_cross_anchors : crossAnchorFaults act_2011_254_lookupCross act_2011_254 = [] := by decide

private noncomputable def act_2011_258_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2003/245" => act_2003_245.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2007/359" => act_2007_359.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | _ => false
theorem act_2011_258_cross_anchors : crossAnchorFaults act_2011_258_lookupCross act_2011_258 = [("poznamky.poznamka-14", "2003/245", "paragraf-5"), ("poznamky.poznamka-18", "1991/513", "paragraf-68.odsek-3.pismeno-d")] := by decide

end SkLaw
