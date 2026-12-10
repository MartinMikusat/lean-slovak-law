import SkLaw.Basic
import SkLaw.Acts.Shard010
import SkLaw.Acts.Shard018
import SkLaw.Acts.Shard020
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard027
import SkLaw.Acts.Shard039
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard054
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard149

/-! Generated cross-anchor shard 017 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1990_377_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2009/201" => act_2009_201.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2020/78" => act_2020_78.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_377_cross_anchors : crossAnchorFaults act_1990_377_lookupCross act_1990_377 = [("poznamky.poznamka-2", "1990/369", "paragraf-11.odsek-7")] := by decide

private noncomputable def act_1990_381_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/367" => act_1990_367.anchorTree.checkMember anchor path
  | "1990/368" => act_1990_368.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_381_cross_anchors : crossAnchorFaults act_1990_381_lookupCross act_1990_381 = [] := by decide

private noncomputable def act_1990_387_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_387_cross_anchors : crossAnchorFaults act_1990_387_lookupCross act_1990_387 = [("frontmatter", "1988/51", "paragraf-6.odsek-6.pismeno-c")] := by decide

private noncomputable def act_1990_401_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1991/138" => act_1991_138.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1994/154" => act_1994_154.anchorTree.checkMember anchor path
  | "1994/253" => act_1994_253.anchorTree.checkMember anchor path
  | "2004/357" => act_2004_357.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2009/201" => act_2009_201.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2014/180" => act_2014_180.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2020/78" => act_2020_78.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_401_cross_anchors : crossAnchorFaults act_1990_401_lookupCross act_1990_401 = [] := by decide

private noncomputable def act_1990_402_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/298" => act_1990_298.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_402_cross_anchors : crossAnchorFaults act_1990_402_lookupCross act_1990_402 = [] := by decide

private noncomputable def act_1990_403_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1948/114" => act_1948_114.anchorTree.checkMember anchor path
  | "1948/115" => act_1948_115.anchorTree.checkMember anchor path
  | "1948/120" => act_1948_120.anchorTree.checkMember anchor path
  | "1948/121" => act_1948_121.anchorTree.checkMember anchor path
  | "1948/123" => act_1948_123.anchorTree.checkMember anchor path
  | "1948/124" => act_1948_124.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/116" => act_1990_116.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_403_cross_anchors : crossAnchorFaults act_1990_403_lookupCross act_1990_403 = [("poznamky.poznamka-1", "1948/115", "paragraf-3"), ("poznamky.poznamka-1", "1948/120", "paragraf-3"), ("poznamky.poznamka-1", "1948/121", "paragraf-1.odsek-2"), ("poznamky.poznamka-1", "1948/123", "paragraf-3"), ("poznamky.poznamka-1", "1948/124", "paragraf-6")] := by decide

private noncomputable def act_1990_413_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/8" => act_1988_8.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_413_cross_anchors : crossAnchorFaults act_1990_413_lookupCross act_1990_413 = [] := by decide

private noncomputable def act_1990_418_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1960/36" => act_1960_36.anchorTree.checkMember anchor path
  | "1990/105" => act_1990_105.anchorTree.checkMember anchor path
  | "1990/367" => act_1990_367.anchorTree.checkMember anchor path
  | "1990/368" => act_1990_368.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_418_cross_anchors : crossAnchorFaults act_1990_418_lookupCross act_1990_418 = [("poznamky.poznamka-10", "1990/105", "paragraf-2")] := by decide

private noncomputable def act_1990_425_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/114" => act_1988_114.anchorTree.checkMember anchor path
  | "1990/105" => act_1990_105.anchorTree.checkMember anchor path
  | "1990/367" => act_1990_367.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_425_cross_anchors : crossAnchorFaults act_1990_425_lookupCross act_1990_425 = [("poznamky.poznamka-1", "1990/105", "paragraf-2")] := by decide

private noncomputable def act_1990_427_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1988/1" => act_1988_1.anchorTree.checkMember anchor path
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1990/116" => act_1990_116.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_427_cross_anchors : crossAnchorFaults act_1990_427_lookupCross act_1990_427 = [] := by decide

private noncomputable def act_1990_435_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/68" => act_1990_68.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_435_cross_anchors : crossAnchorFaults act_1990_435_lookupCross act_1990_435 = [] := by decide

private noncomputable def act_1990_445_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_445_cross_anchors : crossAnchorFaults act_1990_445_lookupCross act_1990_445 = [] := by decide

private noncomputable def act_1990_463_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1968/62" => act_1968_62.anchorTree.checkMember anchor path
  | "1988/114" => act_1988_114.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_463_cross_anchors : crossAnchorFaults act_1990_463_lookupCross act_1990_463 = [] := by decide

private noncomputable def act_1990_464_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1956/40" => act_1956_40.anchorTree.checkMember anchor path
  | "1977/96" => act_1977_96.anchorTree.checkMember anchor path
  | "1978/13" => act_1978_13.anchorTree.checkMember anchor path
  | "1990/427" => act_1990_427.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_464_cross_anchors : crossAnchorFaults act_1990_464_lookupCross act_1990_464 = [] := by decide

private noncomputable def act_1990_474_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/427" => act_1990_427.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_474_cross_anchors : crossAnchorFaults act_1990_474_lookupCross act_1990_474 = [] := by decide

private noncomputable def act_1990_481_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/368" => act_1990_368.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_481_cross_anchors : crossAnchorFaults act_1990_481_lookupCross act_1990_481 = [] := by decide

private noncomputable def act_1990_500_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/367" => act_1990_367.anchorTree.checkMember anchor path
  | "1990/427" => act_1990_427.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_500_cross_anchors : crossAnchorFaults act_1990_500_lookupCross act_1990_500 = [] := by decide

private noncomputable def act_1990_518_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_518_cross_anchors : crossAnchorFaults act_1990_518_lookupCross act_1990_518 = [("poznamky.poznamka-3", "1990/111", "paragraf-32")] := by decide

private noncomputable def act_1990_520_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/367" => act_1990_367.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_520_cross_anchors : crossAnchorFaults act_1990_520_lookupCross act_1990_520 = [] := by decide

private noncomputable def act_1990_527_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_527_cross_anchors : crossAnchorFaults act_1990_527_lookupCross act_1990_527 = [] := by decide

private noncomputable def act_1990_530_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_530_cross_anchors : crossAnchorFaults act_1990_530_lookupCross act_1990_530 = [("poznamky.poznamka-2", "2001/566", "paragraf-99.odsek-3.pismeno-j")] := by decide

private noncomputable def act_1990_531_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/563" => act_1990_563.anchorTree.checkMember anchor path
  | "1990/576" => act_1990_576.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_531_cross_anchors : crossAnchorFaults act_1990_531_lookupCross act_1990_531 = [] := by decide

private noncomputable def act_1990_557_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1987/98" => act_1987_98.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_557_cross_anchors : crossAnchorFaults act_1990_557_lookupCross act_1990_557 = [] := by decide

private noncomputable def act_1990_558_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/115" => act_1990_115.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_558_cross_anchors : crossAnchorFaults act_1990_558_lookupCross act_1990_558 = [] := by decide

private noncomputable def act_1990_564_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/367" => act_1990_367.anchorTree.checkMember anchor path
  | _ => false
theorem act_1990_564_cross_anchors : crossAnchorFaults act_1990_564_lookupCross act_1990_564 = [] := by decide

end SkLaw
