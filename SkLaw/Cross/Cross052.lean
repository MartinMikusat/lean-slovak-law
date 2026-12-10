import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard049
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard139
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157
import SkLaw.Acts.Shard159
import SkLaw.Acts.Shard160

/-! Generated cross-anchor shard 052 (2 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2004_576_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1986/73" => act_1986_73.anchorTree.checkMember anchor path
  | "1991/308" => act_1991_308.anchorTree.checkMember anchor path
  | "1994/154" => act_1994_154.anchorTree.checkMember anchor path
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "1999/184" => act_1999_184.anchorTree.checkMember anchor path
  | "2001/153" => act_2001_153.anchorTree.checkMember anchor path
  | "2001/564" => act_2001_564.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2002/477" => act_2002_477.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/600" => act_2003_600.anchorTree.checkMember anchor path
  | "2004/365" => act_2004_365.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/579" => act_2004_579.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2010/131" => act_2010_131.anchorTree.checkMember anchor path
  | "2010/296" => act_2010_296.anchorTree.checkMember anchor path
  | "2011/179" => act_2011_179.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2011/406" => act_2011_406.anchorTree.checkMember anchor path
  | "2013/153" => act_2013_153.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/176" => act_2015_176.anchorTree.checkMember anchor path
  | "2015/378" => act_2015_378.anchorTree.checkMember anchor path
  | "2015/422" => act_2015_422.anchorTree.checkMember anchor path
  | "2016/317" => act_2016_317.anchorTree.checkMember anchor path
  | "2018/112" => act_2018_112.anchorTree.checkMember anchor path
  | "2018/87" => act_2018_87.anchorTree.checkMember anchor path
  | "2018/92" => act_2018_92.anchorTree.checkMember anchor path
  | "2019/138" => act_2019_138.anchorTree.checkMember anchor path
  | "2019/231" => act_2019_231.anchorTree.checkMember anchor path
  | "2021/540" => act_2021_540.anchorTree.checkMember anchor path
  | "2025/150" => act_2025_150.anchorTree.checkMember anchor path
  | "2026/300" => act_2026_300.anchorTree.checkMember anchor path
  | "2026/69" => act_2026_69.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_576_cross_anchors : crossAnchorFaults act_2004_576_lookupCross act_2004_576 = [("frontmatter", "2018/92", "prilohy.priloha-prilohak_vyhlaske_c_92_2018_z_z"), ("poznamky.poznamka-2aa", "2004/578", "paragraf-5.odsek-6"), ("poznamky.poznamka-6ab", "2013/153", "paragraf-10.odsek-1.pismeno-n"), ("poznamky.poznamka-9", "2011/362", "paragraf-29"), ("poznamky.poznamka-37a", "2004/581", "paragraf-43.odsek-13"), ("poznamky.poznamka-39aab", "2011/362", "predpis.clanok-1.cast-tretia.oddiel-prvy.skupinaParagrafov-klinicke_skusanie_humannych_produktov_a_humannych_liekov"), ("poznamky.poznamka-40d", "2004/578", "paragraf-9a.odsek-6"), ("poznamky.poznamka-40d", "2004/578", "paragraf-9a.odsek-7"), ("poznamky.poznamka-52a", "2002/477", "paragraf-12a"), ("poznamky.poznamka-52aam", "2013/153", "paragraf-4.odsek-3"), ("poznamky.poznamka-52aam", "2013/153", "paragraf-10.odsek-5"), ("poznamky.poznamka-52aam", "2004/578", "paragraf-6e.odsek-31")] := by decide

private noncomputable def act_2004_577_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2013/153" => act_2013_153.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2021/540" => act_2021_540.anchorTree.checkMember anchor path
  | "2024/208" => act_2024_208.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_577_cross_anchors : crossAnchorFaults act_2004_577_lookupCross act_2004_577 = [] := by decide

end SkLaw
