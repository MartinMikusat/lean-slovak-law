import SkLaw.Basic
import SkLaw.Acts.Shard018
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard031
import SkLaw.Acts.Shard032
import SkLaw.Acts.Shard040
import SkLaw.Acts.Shard042
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard159

/-! Generated cross-anchor shard 022 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1991_500_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/116" => act_1990_116.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1990/377" => act_1990_377.anchorTree.checkMember anchor path
  | "1990/427" => act_1990_427.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_500_cross_anchors : crossAnchorFaults act_1991_500_lookupCross act_1991_500 = [] := by decide

private noncomputable def act_1991_513_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1980/42" => act_1980_42.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_513_cross_anchors : crossAnchorFaults act_1991_513_lookupCross act_1991_513 = [("paragraf-772.bod-10", "1980/42", "paragraf-17.odsek-2.pismeno-c"), ("paragraf-772.bod-10", "1980/42", "paragraf-18.odsek-1"), ("paragraf-772.bod-10", "1980/42", "paragraf-19.odsek-1.pismeno-i"), ("paragraf-772.bod-10", "1980/42", "paragraf-22.pismeno-j"), ("paragraf-772.bod-10", "1980/42", "paragraf-43")] := by decide

private noncomputable def act_1991_520_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_520_cross_anchors : crossAnchorFaults act_1991_520_lookupCross act_1991_520 = [] := by decide

private noncomputable def act_1991_550_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/482" => act_1991_482.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_550_cross_anchors : crossAnchorFaults act_1991_550_lookupCross act_1991_550 = [] := by decide

private noncomputable def act_1991_551_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/550" => act_1991_550.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_551_cross_anchors : crossAnchorFaults act_1991_551_lookupCross act_1991_551 = [] := by decide

private noncomputable def act_1991_553_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/200" => act_1990_200.anchorTree.checkMember anchor path
  | "1990/367" => act_1990_367.anchorTree.checkMember anchor path
  | "1991/283" => act_1991_283.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_553_cross_anchors : crossAnchorFaults act_1991_553_lookupCross act_1991_553 = [] := by decide

private noncomputable def act_1991_564_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/138" => act_1990_138.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "1992/124" => act_1992_124.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1999/184" => act_1999_184.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2012/56" => act_2012_56.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_564_cross_anchors : crossAnchorFaults act_1991_564_lookupCross act_1991_564 = [("poznamky.poznamka-8", "1990/369", "paragraf-19.odsek-2")] := by decide

private noncomputable def act_1991_568_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1970/100" => act_1970_100.anchorTree.checkMember anchor path
  | "1988/67" => act_1988_67.anchorTree.checkMember anchor path
  | "1988/69" => act_1988_69.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_568_cross_anchors : crossAnchorFaults act_1991_568_lookupCross act_1991_568 = [("poznamky.poznamka-22", "1964/40", "paragraf-97.odsek-1")] := by decide

private noncomputable def act_1991_569_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/171" => act_1991_171.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_569_cross_anchors : crossAnchorFaults act_1991_569_lookupCross act_1991_569 = [] := by decide

private noncomputable def act_1991_570_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/367" => act_1990_367.anchorTree.checkMember anchor path
  | "1990/418" => act_1990_418.anchorTree.checkMember anchor path
  | "1990/425" => act_1990_425.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_570_cross_anchors : crossAnchorFaults act_1991_570_lookupCross act_1991_570 = [("poznamky.poznamka-5", "1991/455", "paragraf-56.odsek-2")] := by decide

private noncomputable def act_1991_578_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1970/100" => act_1970_100.anchorTree.checkMember anchor path
  | "1990/563" => act_1990_563.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_578_cross_anchors : crossAnchorFaults act_1991_578_lookupCross act_1991_578 = [] := by decide

private noncomputable def act_1991_582_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_582_cross_anchors : crossAnchorFaults act_1991_582_lookupCross act_1991_582 = [] := by decide

private noncomputable def act_1992_9_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_9_cross_anchors : crossAnchorFaults act_1992_9_lookupCross act_1992_9 = [] := by decide

private noncomputable def act_1992_17_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_17_cross_anchors : crossAnchorFaults act_1992_17_lookupCross act_1992_17 = [] := by decide

private noncomputable def act_1992_20_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_20_cross_anchors : crossAnchorFaults act_1992_20_lookupCross act_1992_20 = [] := by decide

private noncomputable def act_1992_34_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/564" => act_1990_564.anchorTree.checkMember anchor path
  | "1991/205" => act_1991_205.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_34_cross_anchors : crossAnchorFaults act_1992_34_lookupCross act_1992_34 = [] := by decide

private noncomputable def act_1992_35_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1978/76" => act_1978_76.anchorTree.checkMember anchor path
  | "1990/564" => act_1990_564.anchorTree.checkMember anchor path
  | "1991/399" => act_1991_399.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_35_cross_anchors : crossAnchorFaults act_1992_35_lookupCross act_1992_35 = [] := by decide

private noncomputable def act_1992_37_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/283" => act_1991_283.anchorTree.checkMember anchor path
  | "1991/476" => act_1991_476.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_37_cross_anchors : crossAnchorFaults act_1992_37_lookupCross act_1992_37 = [] := by decide

private noncomputable def act_1992_41_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1956/40" => act_1956_40.anchorTree.checkMember anchor path
  | "1972/26" => act_1972_26.anchorTree.checkMember anchor path
  | "1991/389" => act_1991_389.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_41_cross_anchors : crossAnchorFaults act_1992_41_lookupCross act_1992_41 = [] := by decide

private noncomputable def act_1992_42_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/496" => act_1990_496.anchorTree.checkMember anchor path
  | "1990/497" => act_1990_497.anchorTree.checkMember anchor path
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/565" => act_1992_565.anchorTree.checkMember anchor path
  | "1992/600" => act_1992_600.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_42_cross_anchors : crossAnchorFaults act_1992_42_lookupCross act_1992_42 = [("poznamky.poznamka-12e", "1992/600", "paragraf-5.odsek-5"), ("poznamky.poznamka-12j", "1992/600", "paragraf-50.odsek-4"), ("poznamky.poznamka-17", "2001/566", "paragraf-99.odsek-3.pismeno-b")] := by decide

private noncomputable def act_1992_62_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1991/282" => act_1991_282.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_62_cross_anchors : crossAnchorFaults act_1992_62_lookupCross act_1992_62 = [] := by decide

private noncomputable def act_1992_64_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1978/76" => act_1978_76.anchorTree.checkMember anchor path
  | "1990/564" => act_1990_564.anchorTree.checkMember anchor path
  | "1991/315" => act_1991_315.anchorTree.checkMember anchor path
  | "1991/399" => act_1991_399.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_64_cross_anchors : crossAnchorFaults act_1992_64_lookupCross act_1992_64 = [] := by decide

private noncomputable def act_1992_71_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/757" => act_2004_757.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2014/374" => act_2014_374.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2026/29" => act_2026_29.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_71_cross_anchors : crossAnchorFaults act_1992_71_lookupCross act_1992_71 = [] := by decide

private noncomputable def act_1992_78_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2019/35" => act_2019_35.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_78_cross_anchors : crossAnchorFaults act_1992_78_lookupCross act_1992_78 = [] := by decide

private noncomputable def act_1992_85_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1970/100" => act_1970_100.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_85_cross_anchors : crossAnchorFaults act_1992_85_lookupCross act_1992_85 = [] := by decide

end SkLaw
