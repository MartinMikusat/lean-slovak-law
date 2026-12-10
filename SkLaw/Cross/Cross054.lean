import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard147
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard158
import SkLaw.Acts.Shard159

/-! Generated cross-anchor shard 054 (1 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2004_580_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/308" => act_1991_308.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/365" => act_2004_365.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/663" => act_2007_663.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2011/363" => act_2011_363.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2011/493" => act_2011_493.anchorTree.checkMember anchor path
  | "2013/153" => act_2013_153.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2014/292" => act_2014_292.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/323" => act_2015_323.anchorTree.checkMember anchor path
  | "2015/378" => act_2015_378.anchorTree.checkMember anchor path
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | "2017/280" => act_2017_280.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2019/395" => act_2019_395.anchorTree.checkMember anchor path
  | "2021/215" => act_2021_215.anchorTree.checkMember anchor path
  | "2021/368" => act_2021_368.anchorTree.checkMember anchor path
  | "2021/540" => act_2021_540.anchorTree.checkMember anchor path
  | "2022/121" => act_2022_121.anchorTree.checkMember anchor path
  | "2022/222" => act_2022_222.anchorTree.checkMember anchor path
  | "2024/376" => act_2024_376.anchorTree.checkMember anchor path
  | "2025/260" => act_2025_260.anchorTree.checkMember anchor path
  | "2026/69" => act_2026_69.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_580_cross_anchors : crossAnchorFaults act_2004_580_lookupCross act_2004_580 = [("poznamky.poznamka-50d", "2008/447", "paragraf-15"), ("poznamky.poznamka-53aaa", "2004/581", "predpis.clanok-1.cast-siesta.skupinaElementov-nutena_sprava_nad_zdravotnou_poistovnou.skupinaParagrafov-prevod_poistneho_kmena"), ("poznamky.poznamka-53ag", "2004/523", "paragraf-30aa.odsek-21"), ("poznamky.poznamka-55a", "2001/575", "paragraf-24.odsek-6"), ("poznamky.poznamka-55b", "2001/575", "paragraf-24.odsek-6"), ("poznamky.poznamka-55d", "2001/575", "paragraf-24.odsek-6"), ("poznamky.poznamka-55da", "2001/575", "paragraf-24.odsek-6"), ("poznamky.poznamka-55db", "2001/575", "paragraf-24.odsek-6"), ("poznamky.poznamka-60", "1995/233", "paragraf-57.odsek-1.pismeno-d")] := by decide

end SkLaw
