import SkLaw.Basic
import SkLaw.Acts.Shard003
import SkLaw.Acts.Shard016
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard029
import SkLaw.Acts.Shard032
import SkLaw.Acts.Shard033
import SkLaw.Acts.Shard036
import SkLaw.Acts.Shard038
import SkLaw.Acts.Shard039
import SkLaw.Acts.Shard040
import SkLaw.Acts.Shard042
import SkLaw.Acts.Shard044
import SkLaw.Acts.Shard049
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard052
import SkLaw.Acts.Shard053
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 014 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1987_43_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | _ => false
theorem act_1987_43_cross_anchors : crossAnchorFaults act_1987_43_lookupCross act_1987_43 = [] := by decide

private noncomputable def act_1987_44_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1973/14" => act_1973_14.anchorTree.checkMember anchor path
  | _ => false
theorem act_1987_44_cross_anchors : crossAnchorFaults act_1987_44_lookupCross act_1987_44 = [] := by decide

private noncomputable def act_1987_66_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1969/77" => act_1969_77.anchorTree.checkMember anchor path
  | "1974/130" => act_1974_130.anchorTree.checkMember anchor path
  | "1977/6" => act_1977_6.anchorTree.checkMember anchor path
  | _ => false
theorem act_1987_66_cross_anchors : crossAnchorFaults act_1987_66_lookupCross act_1987_66 = [] := by decide

private noncomputable def act_1988_8_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1953/41" => act_1953_41.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_8_cross_anchors : crossAnchorFaults act_1988_8_lookupCross act_1988_8 = [("frontmatter", "1953/41", "paragraf-3.odsek-2")] := by decide

private noncomputable def act_1988_14_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1980/42" => act_1980_42.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_14_cross_anchors : crossAnchorFaults act_1988_14_lookupCross act_1988_14 = [("frontmatter", "1980/42", "paragraf-48")] := by decide

private noncomputable def act_1988_20_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1977/96" => act_1977_96.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_20_cross_anchors : crossAnchorFaults act_1988_20_lookupCross act_1988_20 = [] := by decide

private noncomputable def act_1988_44_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1988/61" => act_1988_61.anchorTree.checkMember anchor path
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1995/180" => act_1995_180.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/245" => act_2003_245.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/656" => act_2004_656.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_44_cross_anchors : crossAnchorFaults act_1988_44_lookupCross act_1988_44 = [("poznamky.poznamka-1b", "2004/656", "paragraf-14"), ("poznamky.poznamka-15d", "2003/245", "paragraf-5"), ("poznamky.poznamka-16k", "1995/180", "paragraf-17.odsek-2")] := by decide

private noncomputable def act_1988_47_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1978/133" => act_1978_133.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_47_cross_anchors : crossAnchorFaults act_1988_47_lookupCross act_1988_47 = [] := by decide

private noncomputable def act_1988_51_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1989/21" => act_1989_21.anchorTree.checkMember anchor path
  | "1989/29" => act_1989_29.anchorTree.checkMember anchor path
  | "1990/387" => act_1990_387.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/477" => act_2002_477.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2006/124" => act_2006_124.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2006/392" => act_2006_392.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_51_cross_anchors : crossAnchorFaults act_1988_51_lookupCross act_1988_51 = [("poznamky.poznamka-3f", "2002/477", "paragraf-11.odsek-1"), ("poznamky.poznamka-21a", "2002/477", "paragraf-10"), ("poznamky.poznamka-21b", "2002/477", "paragraf-11")] := by decide

private noncomputable def act_1988_61_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_61_cross_anchors : crossAnchorFaults act_1988_61_lookupCross act_1988_61 = [] := by decide

private noncomputable def act_1988_62_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_62_cross_anchors : crossAnchorFaults act_1988_62_lookupCross act_1988_62 = [] := by decide

private noncomputable def act_1988_66_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1971/60" => act_1971_60.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_66_cross_anchors : crossAnchorFaults act_1988_66_lookupCross act_1988_66 = [] := by decide

private noncomputable def act_1988_67_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/61" => act_1988_61.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_67_cross_anchors : crossAnchorFaults act_1988_67_lookupCross act_1988_67 = [] := by decide

private noncomputable def act_1988_68_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/61" => act_1988_61.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_68_cross_anchors : crossAnchorFaults act_1988_68_lookupCross act_1988_68 = [] := by decide

private noncomputable def act_1988_69_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_69_cross_anchors : crossAnchorFaults act_1988_69_lookupCross act_1988_69 = [] := by decide

private noncomputable def act_1988_78_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1973/60" => act_1973_60.anchorTree.checkMember anchor path
  | "1979/120" => act_1979_120.anchorTree.checkMember anchor path
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1988/61" => act_1988_61.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_78_cross_anchors : crossAnchorFaults act_1988_78_lookupCross act_1988_78 = [("poznamky.poznamka-3", "1988/44", "paragraf-9")] := by decide

private noncomputable def act_1988_79_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1979/120" => act_1979_120.anchorTree.checkMember anchor path
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_79_cross_anchors : crossAnchorFaults act_1988_79_lookupCross act_1988_79 = [("poznamky.poznamka-3", "1988/44", "paragraf-9")] := by decide

private noncomputable def act_1988_89_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1979/120" => act_1979_120.anchorTree.checkMember anchor path
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_89_cross_anchors : crossAnchorFaults act_1988_89_lookupCross act_1988_89 = [] := by decide

private noncomputable def act_1988_104_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1979/120" => act_1979_120.anchorTree.checkMember anchor path
  | "1988/61" => act_1988_61.anchorTree.checkMember anchor path
  | "1988/62" => act_1988_62.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_104_cross_anchors : crossAnchorFaults act_1988_104_lookupCross act_1988_104 = [] := by decide

private noncomputable def act_1988_114_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_114_cross_anchors : crossAnchorFaults act_1988_114_lookupCross act_1988_114 = [] := by decide

private noncomputable def act_1988_122_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1953/41" => act_1953_41.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_122_cross_anchors : crossAnchorFaults act_1988_122_lookupCross act_1988_122 = [("frontmatter", "1953/41", "paragraf-3.odsek-2")] := by decide

private noncomputable def act_1988_192_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1980/42" => act_1980_42.anchorTree.checkMember anchor path
  | "1981/77" => act_1981_77.anchorTree.checkMember anchor path
  | "1987/108" => act_1987_108.anchorTree.checkMember anchor path
  | "1988/61" => act_1988_61.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_192_cross_anchors : crossAnchorFaults act_1988_192_lookupCross act_1988_192 = [("poznamky.poznamka-6", "1980/42", "paragraf-7")] := by decide

private noncomputable def act_1988_216_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1974/130" => act_1974_130.anchorTree.checkMember anchor path
  | "1977/96" => act_1977_96.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_216_cross_anchors : crossAnchorFaults act_1988_216_lookupCross act_1988_216 = [] := by decide

private noncomputable def act_1988_222_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/54" => act_1946_54.anchorTree.checkMember anchor path
  | _ => false
theorem act_1988_222_cross_anchors : crossAnchorFaults act_1988_222_lookupCross act_1988_222 = [] := by decide

private noncomputable def act_1989_8_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1979/120" => act_1979_120.anchorTree.checkMember anchor path
  | "1988/194" => act_1988_194.anchorTree.checkMember anchor path
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1988/62" => act_1988_62.anchorTree.checkMember anchor path
  | _ => false
theorem act_1989_8_cross_anchors : crossAnchorFaults act_1989_8_lookupCross act_1989_8 = [] := by decide

end SkLaw
