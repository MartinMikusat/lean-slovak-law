import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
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
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard116
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard147
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard153

/-! Generated cross-anchor shard 096 (11 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2014_371_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1996/118" => act_1996_118.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/153" => act_2001_153.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/586" => act_2003_586.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2009/276" => act_2009_276.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2011/200" => act_2011_200.anchorTree.checkMember anchor path
  | "2011/203" => act_2011_203.anchorTree.checkMember anchor path
  | "2014/374" => act_2014_374.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_371_cross_anchors : crossAnchorFaults act_2014_371_lookupCross act_2014_371 = [] := by decide

private noncomputable def act_2014_374_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "2001/65" => act_2001_65.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/475" => act_2005_475.anchorTree.checkMember anchor path
  | "2006/221" => act_2006_221.anchorTree.checkMember anchor path
  | "2006/25" => act_2006_25.anchorTree.checkMember anchor path
  | "2008/528" => act_2008_528.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2014/292" => act_2014_292.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_374_cross_anchors : crossAnchorFaults act_2014_374_lookupCross act_2014_374 = [("poznamky.poznamka-6", "2005/300", "paragraf-83b"), ("poznamky.poznamka-15", "2006/25", "paragraf-14")] := by decide

private noncomputable def act_2014_380_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2014/335" => act_2014_335.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_380_cross_anchors : crossAnchorFaults act_2014_380_lookupCross act_2014_380 = [] := by decide

private noncomputable def act_2014_385_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/2" => act_1991_2.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_385_cross_anchors : crossAnchorFaults act_2014_385_lookupCross act_2014_385 = [("poznamky.poznamka-2", "2001/483", "paragraf-84"), ("poznamky.poznamka-3", "2001/483", "paragraf-85a")] := by decide

private noncomputable def act_2014_393_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_393_cross_anchors : crossAnchorFaults act_2014_393_lookupCross act_2014_393 = [] := by decide

private noncomputable def act_2014_396_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_396_cross_anchors : crossAnchorFaults act_2014_396_lookupCross act_2014_396 = [] := by decide

private noncomputable def act_2014_415_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_415_cross_anchors : crossAnchorFaults act_2014_415_lookupCross act_2014_415 = [("frontmatter", "2004/43", "paragraf-94.odsek-14")] := by decide

private noncomputable def act_2014_419_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2021/214" => act_2021_214.anchorTree.checkMember anchor path
  | _ => false
theorem act_2014_419_cross_anchors : crossAnchorFaults act_2014_419_lookupCross act_2014_419 = [] := by decide

private noncomputable def act_2015_33_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | "2008/51" => act_2008_51.anchorTree.checkMember anchor path
  | "2008/514" => act_2008_514.anchorTree.checkMember anchor path
  | "2011/258" => act_2011_258.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_33_cross_anchors : crossAnchorFaults act_2015_33_lookupCross act_2015_33 = [] := by decide

private noncomputable def act_2015_39_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1995/301" => act_1995_301.anchorTree.checkMember anchor path
  | "1997/147" => act_1997_147.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "1997/80" => act_1997_80.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/381" => act_2001_381.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2003/586" => act_2003_586.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/327" => act_2005_327.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2008/8" => act_2008_8.anchorTree.checkMember anchor path
  | "2009/186" => act_2009_186.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2011/203" => act_2011_203.anchorTree.checkMember anchor path
  | "2023/309" => act_2023_309.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_39_cross_anchors : crossAnchorFaults act_2015_39_lookupCross act_2015_39 = [("paragraf-207.bod-14", "2008/8", "paragraf-45.odsek-1"), ("poznamky.poznamka-50", "2002/34", "paragraf-10"), ("poznamky.poznamka-81", "1991/513", "paragraf-68.odsek-7")] := by decide

private noncomputable def act_2015_40_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "2001/147" => act_2001_147.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2008/516" => act_2008_516.anchorTree.checkMember anchor path
  | "2022/264" => act_2022_264.anchorTree.checkMember anchor path
  | "2022/265" => act_2022_265.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_40_cross_anchors : crossAnchorFaults act_2015_40_lookupCross act_2015_40 = [] := by decide

end SkLaw
