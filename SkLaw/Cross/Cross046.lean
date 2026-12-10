import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard143

/-! Generated cross-anchor shard 046 (6 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2003_553_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/2" => act_1991_2.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1996/350" => act_1996_350.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/564" => act_2001_564.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2009/422" => act_2009_422.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2019/138" => act_2019_138.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_553_cross_anchors : crossAnchorFaults act_2003_553_lookupCross act_2003_553 = [] := by decide

private noncomputable def act_2003_554_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_554_cross_anchors : crossAnchorFaults act_2003_554_lookupCross act_2003_554 = [] := by decide

private noncomputable def act_2003_555_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/190" => act_2003_190.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_555_cross_anchors : crossAnchorFaults act_2003_555_lookupCross act_2003_555 = [] := by decide

private noncomputable def act_2003_586_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2001/147" => act_2001_147.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_586_cross_anchors : crossAnchorFaults act_2003_586_lookupCross act_2003_586 = [("paragraf-82b.odsek-1", "1991/513", "paragraf-68.odsek-6.pismeno-b"), ("poznamky.poznamka-20a", "1995/233", "paragraf-41.odsek-2.pismeno-i")] := by decide

private noncomputable def act_2003_590_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/564" => act_1991_564.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_590_cross_anchors : crossAnchorFaults act_2003_590_lookupCross act_2003_590 = [] := by decide

private noncomputable def act_2003_594_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1996/118" => act_1996_118.anchorTree.checkMember anchor path
  | "1997/147" => act_1997_147.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2002/95" => act_2002_95.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | "2009/186" => act_2009_186.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_594_cross_anchors : crossAnchorFaults act_2003_594_lookupCross act_2003_594 = [("poznamky.poznamka-9", "1991/513", "paragraf-28.odsek-3"), ("poznamky.poznamka-12", "2002/95", "paragraf-4"), ("poznamky.poznamka-13", "2002/95", "paragraf-11"), ("poznamky.poznamka-36", "2002/95", "paragraf-43"), ("poznamky.poznamka-39", "2002/429", "paragraf-3.odsek-6"), ("poznamky.poznamka-42", "2002/34", "paragraf-10"), ("poznamky.poznamka-60", "1990/530", "predpis.cast-stvrta.oddiel-1"), ("poznamky.poznamka-62", "2001/566", "paragraf-113"), ("poznamky.poznamka-63", "2001/566", "paragraf-100.odsek-2"), ("poznamky.poznamka-71", "2001/566", "predpis.clanok-1.cast-siedma.skupinaParagrafov-verejna_ponuka_cennych_papierov"), ("poznamky.poznamka-72", "2001/566", "paragraf-130"), ("poznamky.poznamka-93", "1991/513", "paragraf-68.odsek-7")] := by decide

end SkLaw
