import SkLaw.Basic
import SkLaw.Acts.Shard007
import SkLaw.Acts.Shard016
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard050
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
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard066
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard157
import SkLaw.Acts.Shard159

/-! Generated cross-anchor shard 027 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1992_597_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/1" => act_1967_1.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_597_cross_anchors : crossAnchorFaults act_1992_597_lookupCross act_1992_597 = [("predpis.clanok-3", "1967/1", "paragraf-4.odsek-2")] := by decide

private noncomputable def act_1992_600_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1950/191" => act_1950_191.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_600_cross_anchors : crossAnchorFaults act_1992_600_lookupCross act_1992_600 = [("poznamky.poznamka-10", "1991/92", "paragraf-22.odsek-1"), ("poznamky.poznamka-11", "1991/92", "paragraf-23"), ("poznamky.poznamka-22", "1991/513", "paragraf-297"), ("poznamky.poznamka-24b", "1991/513", "paragraf-28.odsek-3"), ("poznamky.poznamka-32a", "1991/92", "paragraf-24.odsek-4"), ("poznamky.poznamka-33a", "1991/513", "paragraf-158"), ("poznamky.poznamka-38", "1991/92", "paragraf-22.odsek-1")] := by decide

private noncomputable def act_1992_612_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/270" => act_1990_270.anchorTree.checkMember anchor path
  | "1992/358" => act_1992_358.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_612_cross_anchors : crossAnchorFaults act_1992_612_lookupCross act_1992_612 = [] := by decide

private noncomputable def act_1992_614_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/389" => act_1991_389.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_614_cross_anchors : crossAnchorFaults act_1992_614_lookupCross act_1992_614 = [] := by decide

private noncomputable def act_1992_617_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1992/435" => act_1992_435.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_617_cross_anchors : crossAnchorFaults act_1992_617_lookupCross act_1992_617 = [] := by decide

private noncomputable def act_1992_624_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/304" => act_1990_304.anchorTree.checkMember anchor path
  | "1991/491" => act_1991_491.anchorTree.checkMember anchor path
  | _ => false
theorem act_1992_624_cross_anchors : crossAnchorFaults act_1992_624_lookupCross act_1992_624 = [] := by decide

private noncomputable def act_1993_10_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1993/325" => act_1993_325.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_10_cross_anchors : crossAnchorFaults act_1993_10_lookupCross act_1993_10 = [] := by decide

private noncomputable def act_1993_13_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_13_cross_anchors : crossAnchorFaults act_1993_13_lookupCross act_1993_13 = [("poznamky.poznamka-2", "1991/513", "paragraf-29")] := by decide

private noncomputable def act_1993_14_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_14_cross_anchors : crossAnchorFaults act_1993_14_lookupCross act_1993_14 = [] := by decide

private noncomputable def act_1993_16_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_16_cross_anchors : crossAnchorFaults act_1993_16_lookupCross act_1993_16 = [] := by decide

private noncomputable def act_1993_26_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_26_cross_anchors : crossAnchorFaults act_1993_26_lookupCross act_1993_26 = [] := by decide

private noncomputable def act_1993_31_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/293" => act_1992_293.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_31_cross_anchors : crossAnchorFaults act_1993_31_lookupCross act_1993_31 = [("poznamky.poznamka-7", "1992/293", "paragraf-2")] := by decide

private noncomputable def act_1993_39_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1996/350" => act_1996_350.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_39_cross_anchors : crossAnchorFaults act_1993_39_lookupCross act_1993_39 = [] := by decide

private noncomputable def act_1993_40_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/102" => act_1947_102.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/154" => act_2001_154.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2005/474" => act_2005_474.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | "2026/69" => act_2026_69.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_40_cross_anchors : crossAnchorFaults act_1993_40_lookupCross act_1993_40 = [] := by decide

private noncomputable def act_1993_46_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2003/166" => act_2003_166.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_46_cross_anchors : crossAnchorFaults act_1993_46_lookupCross act_1993_46 = [] := by decide

private noncomputable def act_1993_63_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/138" => act_1992_138.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2009/506" => act_2009_506.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_63_cross_anchors : crossAnchorFaults act_1993_63_lookupCross act_1993_63 = [] := by decide

private noncomputable def act_1993_70_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/14" => act_1993_14.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_70_cross_anchors : crossAnchorFaults act_1993_70_lookupCross act_1993_70 = [] := by decide

private noncomputable def act_1993_75_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "1992/600" => act_1992_600.anchorTree.checkMember anchor path
  | "1992/97" => act_1992_97.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_75_cross_anchors : crossAnchorFaults act_1993_75_lookupCross act_1993_75 = [("poznamky.poznamka-5", "1992/600", "paragraf-13.odsek-3")] := by decide

private noncomputable def act_1993_83_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_83_cross_anchors : crossAnchorFaults act_1993_83_lookupCross act_1993_83 = [] := by decide

private noncomputable def act_1993_90_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/527" => act_1990_527.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_90_cross_anchors : crossAnchorFaults act_1993_90_lookupCross act_1993_90 = [("poznamky.poznamka-1", "1990/527", "paragraf-77"), ("poznamky.poznamka-2", "1990/527", "paragraf-24"), ("poznamky.poznamka-2", "1990/527", "paragraf-42"), ("poznamky.poznamka-8", "1990/527", "paragraf-23"), ("poznamky.poznamka-8", "1990/527", "paragraf-62")] := by decide

private noncomputable def act_1993_118_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_118_cross_anchors : crossAnchorFaults act_1993_118_lookupCross act_1993_118 = [] := by decide

private noncomputable def act_1993_120_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1996/350" => act_1996_350.anchorTree.checkMember anchor path
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2001/312" => act_2001_312.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2009/514" => act_2009_514.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_120_cross_anchors : crossAnchorFaults act_1993_120_lookupCross act_1993_120 = [("poznamky.poznamka-1c", "2009/514", "paragraf-21"), ("poznamky.poznamka-11", "2001/312", "paragraf-78.odsek-5")] := by decide

private noncomputable def act_1993_163_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_163_cross_anchors : crossAnchorFaults act_1993_163_lookupCross act_1993_163 = [] := by decide

private noncomputable def act_1993_171_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1991/564" => act_1991_564.anchorTree.checkMember anchor path
  | "1992/189" => act_1992_189.anchorTree.checkMember anchor path
  | "1993/258" => act_1993_258.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1996/219" => act_1996_219.anchorTree.checkMember anchor path
  | "1996/350" => act_1996_350.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2001/153" => act_2001_153.anchorTree.checkMember anchor path
  | "2001/154" => act_2001_154.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2005/15" => act_2005_15.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2008/583" => act_2008_583.anchorTree.checkMember anchor path
  | "2009/514" => act_2009_514.anchorTree.checkMember anchor path
  | "2010/154" => act_2010_154.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2017/274" => act_2017_274.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2025/150" => act_2025_150.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_171_cross_anchors : crossAnchorFaults act_1993_171_lookupCross act_1993_171 = [("poznamky.poznamka-1aa", "2001/153", "paragraf-55j.odsek-1"), ("poznamky.poznamka-1aa", "2001/153", "paragraf-55j.odsek-3"), ("poznamky.poznamka-6a", "2005/301", "paragraf-10.odsek-8.pismeno-a"), ("poznamky.poznamka-12b", "1993/258", "prilohy.priloha-priloha_zakona_narodnej_rady_slovenskej_republiky_c_258_1993_z_z.op-pismeno_g")] := by decide

private noncomputable def act_1993_173_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "1993/75" => act_1993_75.anchorTree.checkMember anchor path
  | "2015/375" => act_2015_375.anchorTree.checkMember anchor path
  | _ => false
theorem act_1993_173_cross_anchors : crossAnchorFaults act_1993_173_lookupCross act_1993_173 = [] := by decide

end SkLaw
