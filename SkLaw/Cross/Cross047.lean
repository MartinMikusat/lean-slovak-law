import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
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
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard116
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard142
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard146
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157

/-! Generated cross-anchor shard 047 (2 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2003_595_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/105" => act_1990_105.anchorTree.checkMember anchor path
  | "1990/116" => act_1990_116.anchorTree.checkMember anchor path
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1991/308" => act_1991_308.anchorTree.checkMember anchor path
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1993/13" => act_1993_13.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1994/152" => act_1994_152.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1997/147" => act_1997_147.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "1997/80" => act_1997_80.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2001/435" => act_2001_435.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2003/600" => act_2003_600.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/572" => act_2004_572.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2004/582" => act_2004_582.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2005/543" => act_2005_543.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/517" => act_2007_517.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2008/514" => act_2008_514.anchorTree.checkMember anchor path
  | "2009/185" => act_2009_185.anchorTree.checkMember anchor path
  | "2009/186" => act_2009_186.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2009/571" => act_2009_571.anchorTree.checkMember anchor path
  | "2010/544" => act_2010_544.anchorTree.checkMember anchor path
  | "2011/203" => act_2011_203.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2011/406" => act_2011_406.anchorTree.checkMember anchor path
  | "2011/493" => act_2011_493.anchorTree.checkMember anchor path
  | "2011/530" => act_2011_530.anchorTree.checkMember anchor path
  | "2012/250" => act_2012_250.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2013/150" => act_2013_150.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2013/97" => act_2013_97.anchorTree.checkMember anchor path
  | "2014/321" => act_2014_321.anchorTree.checkMember anchor path
  | "2014/371" => act_2014_371.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2015/282" => act_2015_282.anchorTree.checkMember anchor path
  | "2015/358" => act_2015_358.anchorTree.checkMember anchor path
  | "2015/375" => act_2015_375.anchorTree.checkMember anchor path
  | "2015/378" => act_2015_378.anchorTree.checkMember anchor path
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | "2015/61" => act_2015_61.anchorTree.checkMember anchor path
  | "2016/90" => act_2016_90.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2018/112" => act_2018_112.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2018/57" => act_2018_57.anchorTree.checkMember anchor path
  | "2019/228" => act_2019_228.anchorTree.checkMember anchor path
  | "2019/233" => act_2019_233.anchorTree.checkMember anchor path
  | "2019/30" => act_2019_30.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | "2019/54" => act_2019_54.anchorTree.checkMember anchor path
  | "2020/299" => act_2020_299.anchorTree.checkMember anchor path
  | "2023/309" => act_2023_309.anchorTree.checkMember anchor path
  | "2025/150" => act_2025_150.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_595_cross_anchors : crossAnchorFaults act_2003_595_lookupCross act_2003_595 = [("poznamky.poznamka-37aba", "2011/362", "paragraf-20.odsek-1.pismeno-i"), ("poznamky.poznamka-37c", "1992/310", "paragraf-2.odsek-1.pismeno-b"), ("poznamky.poznamka-59f", "2004/572", "paragraf-2.pismeno-g"), ("poznamky.poznamka-59h", "2004/572", "paragraf-9.odsek-8"), ("poznamky.poznamka-63e", "2008/447", "paragraf-2.odsek-3"), ("poznamky.poznamka-66a", "2011/203", "paragraf-4.odsek-2.pismeno-c"), ("poznamky.poznamka-80acb", "1995/145", "prilohy.priloha-priloha_zakona_narodnej_rady_slovenskej_republiky_c_145_1995_z_z.op-prehlad.op-cast_6.op-odsek_1~4.op-odsek_1~1.op-bod_6"), ("poznamky.poznamka-119b", "2002/431", "paragraf-25.odsek-1.pismeno-h.bod-4"), ("poznamky.poznamka-119c", "2002/431", "paragraf-25.odsek-1.pismeno-h.bod-3"), ("poznamky.poznamka-120o", "2018/112", "paragraf-6.odsek-1.pismeno-c.bod-5"), ("poznamky.poznamka-122b", "2004/5", "paragraf-50a"), ("poznamky.poznamka-153", "1990/530", "predpis.cast-stvrta.oddiel-1.skupinaParagrafov-hypotekarne_zalozne_listy")] := by decide

private noncomputable def act_2003_598_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/312" => act_2001_312.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2002/750" => act_2002_750.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_598_cross_anchors : crossAnchorFaults act_2003_598_lookupCross act_2003_598 = [("poznamky.poznamka-3", "2001/312", "paragraf-12.odsek-9"), ("poznamky.poznamka-11", "2001/483", "paragraf-84"), ("poznamky.poznamka-15", "2001/312", "paragraf-105")] := by decide

end SkLaw
