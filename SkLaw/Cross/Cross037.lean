import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard116
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard155

/-! Generated cross-anchor shard 037 (3 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2001_483_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1993/39" => act_1993_39.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "1995/301" => act_1995_301.anchorTree.checkMember anchor path
  | "1996/118" => act_1996_118.anchorTree.checkMember anchor path
  | "1997/147" => act_1997_147.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2001/147" => act_2001_147.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2001/65" => act_2001_65.anchorTree.checkMember anchor path
  | "2002/185" => act_2002_185.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2008/8" => act_2008_8.anchorTree.checkMember anchor path
  | "2009/186" => act_2009_186.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2010/101" => act_2010_101.anchorTree.checkMember anchor path
  | "2011/203" => act_2011_203.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2012/442" => act_2012_442.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2014/181" => act_2014_181.anchorTree.checkMember anchor path
  | "2014/371" => act_2014_371.anchorTree.checkMember anchor path
  | "2014/374" => act_2014_374.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2015/39" => act_2015_39.anchorTree.checkMember anchor path
  | "2015/392" => act_2015_392.anchorTree.checkMember anchor path
  | "2015/423" => act_2015_423.anchorTree.checkMember anchor path
  | "2016/90" => act_2016_90.anchorTree.checkMember anchor path
  | "2019/30" => act_2019_30.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | "2019/54" => act_2019_54.anchorTree.checkMember anchor path
  | "2022/123" => act_2022_123.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | "2023/309" => act_2023_309.anchorTree.checkMember anchor path
  | "2024/106" => act_2024_106.anchorTree.checkMember anchor path
  | "2024/108" => act_2024_108.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_483_cross_anchors : crossAnchorFaults act_2001_483_lookupCross act_2001_483 = [("poznamky.poznamka-4", "1992/566", "paragraf-31.odsek-2"), ("poznamky.poznamka-7", "1991/513", "paragraf-28.odsek-3"), ("poznamky.poznamka-13m", "2008/8", "paragraf-49.odsek-5.pismeno-c"), ("poznamky.poznamka-26g~1", "2002/431", "paragraf-19a"), ("poznamky.poznamka-33c", "2009/492", "paragraf-34.text.pismeno-d"), ("poznamky.poznamka-45a", "2008/8", "paragraf-2"), ("poznamky.poznamka-45ae", "2008/8", "paragraf-49.odsek-5.pismeno-c"), ("poznamky.poznamka-72c", "2015/160", "paragraf-20.pismeno-e"), ("poznamky.poznamka-82a", "1995/233", "paragraf-16b"), ("poznamky.poznamka-88b", "2002/34", "paragraf-10")] := by decide

private noncomputable def act_2001_491_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/30" => act_1992_30.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2007/543" => act_2007_543.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_491_cross_anchors : crossAnchorFaults act_2001_491_lookupCross act_2001_491 = [] := by decide

private noncomputable def act_2001_529_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/154" => act_1994_154.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_529_cross_anchors : crossAnchorFaults act_2001_529_lookupCross act_2001_529 = [] := by decide

end SkLaw
