import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard084
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard116
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard147
import SkLaw.Acts.Shard148

/-! Generated cross-anchor shard 055 (1 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2004_581_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1993/39" => act_1993_39.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1996/18" => act_1996_18.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/453" => act_2003_453.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/594" => act_2003_594.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/579" => act_2004_579.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2008/8" => act_2008_8.anchorTree.checkMember anchor path
  | "2009/186" => act_2009_186.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2010/131" => act_2010_131.anchorTree.checkMember anchor path
  | "2011/203" => act_2011_203.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2011/363" => act_2011_363.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2013/153" => act_2013_153.anchorTree.checkMember anchor path
  | "2014/374" => act_2014_374.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2015/423" => act_2015_423.anchorTree.checkMember anchor path
  | "2016/315" => act_2016_315.anchorTree.checkMember anchor path
  | "2019/395" => act_2019_395.anchorTree.checkMember anchor path
  | "2021/358" => act_2021_358.anchorTree.checkMember anchor path
  | "2021/540" => act_2021_540.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_581_cross_anchors : crossAnchorFaults act_2004_581_lookupCross act_2004_581 = [("paragraf-86e.odsek-8", "1991/513", "paragraf-69.odsek-4"), ("paragraf-86e.odsek-8", "1991/513", "paragraf-218a"), ("poznamky.poznamka-16m", "2004/578", "paragraf-79.odsek-15.pismeno-g"), ("poznamky.poznamka-35aakc", "2013/153", "paragraf-12.odsek-7.pismeno-c"), ("poznamky.poznamka-35e", "2004/580", "paragraf-12.odsek-1.pismeno-a.bod-2"), ("poznamky.poznamka-35e", "2004/580", "paragraf-12.odsek-1.pismeno-d.bod-2"), ("poznamky.poznamka-39a", "2004/580", "paragraf-10.odsek-11"), ("poznamky.poznamka-50a", "2008/8", "paragraf-3.pismeno-a"), ("poznamky.poznamka-53", "2003/594", "paragraf-3.odsek-1"), ("poznamky.poznamka-54", "2008/8", "paragraf-4"), ("poznamky.poznamka-54", "2008/8", "paragraf-6"), ("poznamky.poznamka-59", "1991/513", "paragraf-68.odsek-3.pismeno-c"), ("poznamky.poznamka-61", "1991/513", "paragraf-68.odsek-3.pismeno-e"), ("poznamky.poznamka-68", "2004/576", "paragraf-37.odsek-2"), ("poznamky.poznamka-81", "2001/566", "paragraf-99.odsek-3.pismeno-a"), ("poznamky.poznamka-90", "2015/161", "paragraf-286"), ("poznamky.poznamka-90a", "2011/362", "paragraf-29.odsek-16"), ("poznamky.poznamka-90a", "2011/362", "paragraf-40.odsek-6"), ("poznamky.poznamka-90a", "2011/362", "paragraf-41.odsek-5"), ("poznamky.poznamka-90a", "2011/362", "paragraf-41.odsek-7"), ("poznamky.poznamka-90a", "2011/362", "paragraf-43.pismeno-r"), ("poznamky.poznamka-90a", "2011/362", "paragraf-44.pismeno-m"), ("poznamky.poznamka-90a", "2011/362", "paragraf-44.pismeno-o")] := by decide

end SkLaw
