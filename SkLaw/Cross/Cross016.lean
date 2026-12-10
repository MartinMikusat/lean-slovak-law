import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard028
import SkLaw.Acts.Shard042
import SkLaw.Acts.Shard047
import SkLaw.Acts.Shard049
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard053
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard151
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157

/-! Generated cross-anchor shard 016 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1990_85_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1990/84" => act_1990_84.anchorTree.checkMember anchor path
  | "1996/350" => act_1996_350.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2001/302" => act_2001_302.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2014/180" => act_2014_180.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_85_cross_anchors : crossAnchorFaults act_1990_85_lookupCross act_1990_85 = [] := by decide

private noncomputable def act_1990_94_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/84" => act_1990_84.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_94_cross_anchors : crossAnchorFaults act_1990_94_lookupCross act_1990_94 = [] := by decide

private noncomputable def act_1990_105_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1988/192" => act_1988_192.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1988/61" => act_1988_61.anchorTree.checkMember anchor path
  | "1988/62" => act_1988_62.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_105_cross_anchors : crossAnchorFaults act_1990_105_lookupCross act_1990_105 = [("poznamky.poznamka-6", "1988/51", "paragraf-27"), ("poznamky.poznamka-16", "1964/40", "paragraf-268.odsek-1"), ("poznamky.poznamka-16", "1964/40", "paragraf-273.odsek-1"), ("poznamky.poznamka-16", "1964/40", "paragraf-277"), ("poznamky.poznamka-16", "1964/40", "paragraf-281.odsek-1"), ("poznamky.poznamka-17", "1964/40", "paragraf-264"), ("poznamky.poznamka-17", "1964/40", "paragraf-283")] := by decide

private noncomputable def act_1990_111_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "1993/14" => act_1993_14.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_111_cross_anchors : crossAnchorFaults act_1990_111_lookupCross act_1990_111 = [("poznamky.poznamka-6d", "1993/14", "paragraf-8"), ("poznamky.poznamka-6i", "1991/92", "paragraf-24"), ("poznamky.poznamka-15a", "1993/182", "paragraf-2.odsek-5")] := by decide

private noncomputable def act_1990_116_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_116_cross_anchors : crossAnchorFaults act_1990_116_lookupCross act_1990_116 = [] := by decide

private noncomputable def act_1990_124_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/116" => act_1990_116.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_124_cross_anchors : crossAnchorFaults act_1990_124_lookupCross act_1990_124 = [] := by decide

private noncomputable def act_1990_136_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1980/42" => act_1980_42.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_136_cross_anchors : crossAnchorFaults act_1990_136_lookupCross act_1990_136 = [("frontmatter", "1980/42", "paragraf-48")] := by decide

private noncomputable def act_1990_138_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1989/37" => act_1989_37.anchorTree.checkMember anchor path
  | "1990/105" => act_1990_105.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_138_cross_anchors : crossAnchorFaults act_1990_138_lookupCross act_1990_138 = [("poznamky.poznamka-1", "1990/105", "paragraf-22.odsek-1"), ("poznamky.poznamka-1", "1990/105", "paragraf-29"), ("poznamky.poznamka-5", "1990/105", "paragraf-11.odsek-6"), ("poznamky.poznamka-9", "1990/105", "paragraf-11.odsek-4"), ("poznamky.poznamka-9", "1990/105", "paragraf-12"), ("poznamky.poznamka-10", "1990/105", "paragraf-29")] := by decide

private noncomputable def act_1990_185_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1984/91" => act_1984_91.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_185_cross_anchors : crossAnchorFaults act_1990_185_lookupCross act_1990_185 = [] := by decide

private noncomputable def act_1990_200_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1989/37" => act_1989_37.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_200_cross_anchors : crossAnchorFaults act_1990_200_lookupCross act_1990_200 = [] := by decide

private noncomputable def act_1990_202_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/105" => act_1990_105.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_202_cross_anchors : crossAnchorFaults act_1990_202_lookupCross act_1990_202 = [("poznamky.poznamka-1", "1990/105", "paragraf-13")] := by decide

private noncomputable def act_1990_207_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1968/143" => act_1968_143.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_207_cross_anchors : crossAnchorFaults act_1990_207_lookupCross act_1990_207 = [] := by decide

private noncomputable def act_1990_211_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1968/143" => act_1968_143.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_211_cross_anchors : crossAnchorFaults act_1990_211_lookupCross act_1990_211 = [] := by decide

private noncomputable def act_1990_212_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1968/143" => act_1968_143.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_212_cross_anchors : crossAnchorFaults act_1990_212_lookupCross act_1990_212 = [] := by decide

private noncomputable def act_1990_271_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/114" => act_1988_114.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_271_cross_anchors : crossAnchorFaults act_1990_271_lookupCross act_1990_271 = [] := by decide

private noncomputable def act_1990_284_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1987/43" => act_1987_43.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_284_cross_anchors : crossAnchorFaults act_1990_284_lookupCross act_1990_284 = [] := by decide

private noncomputable def act_1990_307_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/298" => act_1990_298.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_307_cross_anchors : crossAnchorFaults act_1990_307_lookupCross act_1990_307 = [] := by decide

private noncomputable def act_1990_308_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/181" => act_1990_181.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_308_cross_anchors : crossAnchorFaults act_1990_308_lookupCross act_1990_308 = [] := by decide

private noncomputable def act_1990_324_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/61" => act_1988_61.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_324_cross_anchors : crossAnchorFaults act_1990_324_lookupCross act_1990_324 = [] := by decide

private noncomputable def act_1990_351_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1980/42" => act_1980_42.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_351_cross_anchors : crossAnchorFaults act_1990_351_lookupCross act_1990_351 = [] := by decide

private noncomputable def act_1990_363_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1968/143" => act_1968_143.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_363_cross_anchors : crossAnchorFaults act_1990_363_lookupCross act_1990_363 = [] := by decide

private noncomputable def act_1990_367_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/105" => act_1990_105.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_367_cross_anchors : crossAnchorFaults act_1990_367_lookupCross act_1990_367 = [("poznamky.poznamka-5", "1990/105", "paragraf-2")] := by decide

private noncomputable def act_1990_368_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/367" => act_1990_367.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_368_cross_anchors : crossAnchorFaults act_1990_368_lookupCross act_1990_368 = [] := by decide

private noncomputable def act_1990_369_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/138" => act_1991_138.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/39" => act_1993_39.anchorTree.checkMember anchor path
  | "1994/253" => act_1994_253.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "1996/125" => act_1996_125.anchorTree.checkMember anchor path
  | "1998/178" => act_1998_178.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "1999/184" => act_1999_184.anchorTree.checkMember anchor path
  | "2001/215" => act_2001_215.anchorTree.checkMember anchor path
  | "2001/302" => act_2001_302.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/553" => act_2002_553.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2004/579" => act_2004_579.anchorTree.checkMember anchor path
  | "2004/582" => act_2004_582.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2010/7" => act_2010_7.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2012/56" => act_2012_56.anchorTree.checkMember anchor path
  | "2013/180" => act_2013_180.anchorTree.checkMember anchor path
  | "2013/487" => act_2013_487.anchorTree.checkMember anchor path
  | "2014/180" => act_2014_180.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_369_cross_anchors : crossAnchorFaults act_1990_369_lookupCross act_1990_369 = [("poznamky.poznamka-1b", "1995/270", "paragraf-3.odsek-3.pismeno-d"), ("poznamky.poznamka-23", "1991/138", "paragraf-9a.odsek-8.pismeno-e"), ("poznamky.poznamka-23", "1991/138", "paragraf-9a.odsek-9.pismeno-c")] := by decide

private noncomputable def act_1990_372_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/564" => act_1991_564.anchorTree.checkMember anchor path
  | "1992/124" => act_1992_124.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1996/125" => act_1996_125.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "1999/298" => act_1999_298.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | "2003/550" => act_2003_550.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2005/93" => act_2005_93.anchorTree.checkMember anchor path
  | "2006/280" => act_2006_280.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2013/487" => act_2013_487.anchorTree.checkMember anchor path
  | "2014/1" => act_2014_1.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | "2022/500" => act_2022_500.anchorTree.checkMember anchor path
  | "2025/150" => act_2025_150.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_372_cross_anchors : crossAnchorFaults act_1990_372_lookupCross act_1990_372 = [] := by decide

end SkLaw
