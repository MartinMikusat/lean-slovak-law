import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard032
import SkLaw.Acts.Shard033
import SkLaw.Acts.Shard036
import SkLaw.Acts.Shard039
import SkLaw.Acts.Shard042
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard052
import SkLaw.Acts.Shard053
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard064
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157

/-! Generated cross-anchor shard 023 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1992_87_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/564" => act_1990_564.anchorTree.checkMember anchor path
  | "1991/362" => act_1991_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_87_cross_anchors : crossAnchorFaults act_1992_87_lookupCross act_1992_87 = [] := by decide

private noncomputable def act_1992_97_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_97_cross_anchors : crossAnchorFaults act_1992_97_lookupCross act_1992_97 = [] := by decide

private noncomputable def act_1992_98_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/576" => act_1990_576.anchorTree.checkMember anchor path
  | "1991/284" => act_1991_284.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_98_cross_anchors : crossAnchorFaults act_1992_98_lookupCross act_1992_98 = [] := by decide

private noncomputable def act_1992_99_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1988/61" => act_1988_61.anchorTree.checkMember anchor path
  | "1991/311" => act_1991_311.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_99_cross_anchors : crossAnchorFaults act_1992_99_lookupCross act_1992_99 = [] := by decide

private noncomputable def act_1992_103_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/483" => act_1991_483.anchorTree.checkMember anchor path
  | "1991/484" => act_1991_484.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_103_cross_anchors : crossAnchorFaults act_1992_103_lookupCross act_1992_103 = [] := by decide

private noncomputable def act_1992_114_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1977/96" => act_1977_96.anchorTree.checkMember anchor path
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1990/200" => act_1990_200.anchorTree.checkMember anchor path
  | "1990/418" => act_1990_418.anchorTree.checkMember anchor path
  | "1990/565" => act_1990_565.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_114_cross_anchors : crossAnchorFaults act_1992_114_lookupCross act_1992_114 = [] := by decide

private noncomputable def act_1992_115_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/9" => act_1991_9.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_115_cross_anchors : crossAnchorFaults act_1992_115_lookupCross act_1992_115 = [] := by decide

private noncomputable def act_1992_124_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1996/219" => act_1996_219.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2025/150" => act_2025_150.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_124_cross_anchors : crossAnchorFaults act_1992_124_lookupCross act_1992_124 = [("poznamky.poznamka-3e", "1988/51", "predpis.cast-tretia")] := by decide

private noncomputable def act_1992_128_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_128_cross_anchors : crossAnchorFaults act_1992_128_lookupCross act_1992_128 = [("frontmatter", "1964/40", "paragraf-447.odsek-3"), ("paragraf-2.odsek-1", "1964/40", "paragraf-447.odsek-2")] := by decide

private noncomputable def act_1992_129_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/21" => act_1991_21.anchorTree.checkMember anchor path
  | "1991/283" => act_1991_283.anchorTree.checkMember anchor path
  | "1991/553" => act_1991_553.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_129_cross_anchors : crossAnchorFaults act_1992_129_lookupCross act_1992_129 = [] := by decide

private noncomputable def act_1992_138_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1993/63" => act_1993_63.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2005/555" => act_2005_555.anchorTree.checkMember anchor path
  | "2006/25" => act_2006_25.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2015/185" => act_2015_185.anchorTree.checkMember anchor path
  | "2015/422" => act_2015_422.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_138_cross_anchors : crossAnchorFaults act_1992_138_lookupCross act_1992_138 = [("poznamky.poznamka-5", "2006/25", "paragraf-104")] := by decide

private noncomputable def act_1992_152_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1972/26" => act_1972_26.anchorTree.checkMember anchor path
  | "1988/61" => act_1988_61.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_152_cross_anchors : crossAnchorFaults act_1992_152_lookupCross act_1992_152 = [] := by decide

private noncomputable def act_1992_160_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/367" => act_1990_367.anchorTree.checkMember anchor path
  | "1990/418" => act_1990_418.anchorTree.checkMember anchor path
  | "1991/172" => act_1991_172.anchorTree.checkMember anchor path
  | "1991/220" => act_1991_220.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_160_cross_anchors : crossAnchorFaults act_1992_160_lookupCross act_1992_160 = [] := by decide

private noncomputable def act_1992_161_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/308" => act_1991_308.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_161_cross_anchors : crossAnchorFaults act_1992_161_lookupCross act_1992_161 = [] := by decide

private noncomputable def act_1992_162_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/403" => act_1990_403.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_162_cross_anchors : crossAnchorFaults act_1992_162_lookupCross act_1992_162 = [] := by decide

private noncomputable def act_1992_172_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1973/60" => act_1973_60.anchorTree.checkMember anchor path
  | "1979/120" => act_1979_120.anchorTree.checkMember anchor path
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1988/61" => act_1988_61.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_172_cross_anchors : crossAnchorFaults act_1992_172_lookupCross act_1992_172 = [] := by decide

private noncomputable def act_1992_174_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/61" => act_1988_61.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_174_cross_anchors : crossAnchorFaults act_1992_174_lookupCross act_1992_174 = [] := by decide

private noncomputable def act_1992_175_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1979/120" => act_1979_120.anchorTree.checkMember anchor path
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1988/61" => act_1988_61.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_175_cross_anchors : crossAnchorFaults act_1992_175_lookupCross act_1992_175 = [] := by decide

private noncomputable def act_1992_186_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1989/37" => act_1989_37.anchorTree.checkMember anchor path
  | "1991/283" => act_1991_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_186_cross_anchors : crossAnchorFaults act_1992_186_lookupCross act_1992_186 = [] := by decide

private noncomputable def act_1992_189_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/138" => act_1991_138.anchorTree.checkMember anchor path
  | "1991/491" => act_1991_491.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_189_cross_anchors : crossAnchorFaults act_1992_189_lookupCross act_1992_189 = [("poznamky.poznamka-7", "1964/40", "paragraf-712.odsek-5")] := by decide

private noncomputable def act_1992_216_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/550" => act_1991_550.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_216_cross_anchors : crossAnchorFaults act_1992_216_lookupCross act_1992_216 = [] := by decide

private noncomputable def act_1992_239_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_239_cross_anchors : crossAnchorFaults act_1992_239_lookupCross act_1992_239 = [] := by decide

private noncomputable def act_1992_241_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_241_cross_anchors : crossAnchorFaults act_1992_241_lookupCross act_1992_241 = [] := by decide

private noncomputable def act_1992_243_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "1992/42" => act_1992_42.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_243_cross_anchors : crossAnchorFaults act_1992_243_lookupCross act_1992_243 = [] := by decide

private noncomputable def act_1992_244_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1974/130" => act_1974_130.anchorTree.checkMember anchor path
  | "1988/194" => act_1988_194.anchorTree.checkMember anchor path
  | "1991/388" => act_1991_388.anchorTree.checkMember anchor path
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_244_cross_anchors : crossAnchorFaults act_1992_244_lookupCross act_1992_244 = [("poznamky.poznamka-4", "1992/17", "paragraf-20.odsek-2"), ("poznamky.poznamka-5", "1992/17", "paragraf-21.odsek-1"), ("poznamky.poznamka-14", "1992/17", "paragraf-26.odsek-1")] := by decide

end SkLaw
