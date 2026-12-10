import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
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
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard148

/-! Generated cross-anchor shard 058 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2005_15_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_15_cross_anchors : crossAnchorFaults act_2005_15_lookupCross act_2005_15 = [] := by decide

private noncomputable def act_2005_21_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_21_cross_anchors : crossAnchorFaults act_2005_21_lookupCross act_2005_21 = [] := by decide

private noncomputable def act_2005_29_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_29_cross_anchors : crossAnchorFaults act_2005_29_lookupCross act_2005_29 = [] := by decide

private noncomputable def act_2005_36_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1994/154" => act_1994_154.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_36_cross_anchors : crossAnchorFaults act_2005_36_lookupCross act_2005_36 = [] := by decide

private noncomputable def act_2005_38_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_38_cross_anchors : crossAnchorFaults act_2005_38_lookupCross act_2005_38 = [] := by decide

private noncomputable def act_2005_41_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/292" => act_2003_292.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_41_cross_anchors : crossAnchorFaults act_2005_41_lookupCross act_2005_41 = [("frontmatter", "2002/488", "paragraf-3.odsek-3"), ("poznamky.poznamka-1", "2002/488", "paragraf-2"), ("poznamky.poznamka-3", "2002/488", "paragraf-2"), ("poznamky.poznamka-5", "2002/488", "paragraf-10.odsek-3"), ("poznamky.poznamka-9", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-10", "1995/152", "paragraf-2.odsek-31"), ("poznamky.poznamka-11", "2002/488", "paragraf-6"), ("poznamky.poznamka-11", "2002/488", "paragraf-8"), ("poznamky.poznamka-12", "2002/488", "paragraf-6.odsek-2.pismeno-j"), ("poznamky.poznamka-12", "2002/488", "paragraf-8.odsek-3.pismeno-j"), ("poznamky.poznamka-13", "2002/488", "paragraf-34")] := by decide

private noncomputable def act_2005_43_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/2" => act_2005_2.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_43_cross_anchors : crossAnchorFaults act_2005_43_lookupCross act_2005_43 = [] := by decide

private noncomputable def act_2005_47_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/293" => act_2003_293.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_47_cross_anchors : crossAnchorFaults act_2005_47_lookupCross act_2005_47 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("poznamky.poznamka-1", "2002/488", "paragraf-2"), ("poznamky.poznamka-2", "2002/488", "paragraf-10.odsek-3"), ("poznamky.poznamka-3", "2002/488", "paragraf-8"), ("poznamky.poznamka-4", "2002/488", "paragraf-7"), ("poznamky.poznamka-8", "2002/488", "paragraf-6"), ("poznamky.poznamka-10", "2002/488", "paragraf-3"), ("poznamky.poznamka-14", "2002/488", "paragraf-7.odsek-2.pismeno-f.bod-2"), ("poznamky.poznamka-15", "2002/488", "paragraf-7.odsek-2.pismeno-f.bod-3"), ("poznamky.poznamka-17", "2002/488", "paragraf-43"), ("poznamky.poznamka-18", "2002/488", "paragraf-4.odsek-3")] := by decide

private noncomputable def act_2005_50_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/491" => act_2001_491.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_50_cross_anchors : crossAnchorFaults act_2005_50_lookupCross act_2005_50 = [] := by decide

private noncomputable def act_2005_82_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2006/125" => act_2006_125.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_82_cross_anchors : crossAnchorFaults act_2005_82_lookupCross act_2005_82 = [("poznamky.poznamka-27", "2015/343", "paragraf-32.odsek-1.pismeno-g")] := by decide

private noncomputable def act_2005_85_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "2001/153" => act_2001_153.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/523" => act_2003_523.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2014/180" => act_2014_180.anchorTree.checkMember anchor path
  | "2014/181" => act_2014_181.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_85_cross_anchors : crossAnchorFaults act_2005_85_lookupCross act_2005_85 = [("poznamky.poznamka-7", "2001/153", "paragraf-14.odsek-2.pismeno-e"), ("poznamky.poznamka-12", "2003/523", "paragraf-4")] := by decide

private noncomputable def act_2005_93_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2000/359" => act_2000_359.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2006/280" => act_2006_280.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2009/9" => act_2009_9.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | "2015/387" => act_2015_387.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_93_cross_anchors : crossAnchorFaults act_2005_93_lookupCross act_2005_93 = [] := by decide

private noncomputable def act_2005_101_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_101_cross_anchors : crossAnchorFaults act_2005_101_lookupCross act_2005_101 = [] := by decide

private noncomputable def act_2005_110_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2005/15" => act_2005_15.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_110_cross_anchors : crossAnchorFaults act_2005_110_lookupCross act_2005_110 = [] := by decide

private noncomputable def act_2005_116_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/276" => act_2003_276.anchorTree.checkMember anchor path
  | "2003/280" => act_2003_280.anchorTree.checkMember anchor path
  | "2003/288" => act_2003_288.anchorTree.checkMember anchor path
  | "2003/290" => act_2003_290.anchorTree.checkMember anchor path
  | "2003/293" => act_2003_293.anchorTree.checkMember anchor path
  | "2003/294" => act_2003_294.anchorTree.checkMember anchor path
  | "2003/307" => act_2003_307.anchorTree.checkMember anchor path
  | "2003/313" => act_2003_313.anchorTree.checkMember anchor path
  | "2005/41" => act_2005_41.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_116_cross_anchors : crossAnchorFaults act_2005_116_lookupCross act_2005_116 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("poznamky.poznamka-1", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-2", "2002/488", "paragraf-10.odsek-3"), ("poznamky.poznamka-10", "2002/488", "paragraf-6"), ("poznamky.poznamka-11", "2002/488", "paragraf-8"), ("poznamky.poznamka-25", "2002/488", "paragraf-4.odsek-2"), ("poznamky.poznamka-26", "2002/488", "paragraf-17"), ("poznamky.poznamka-1~2", "2002/488", "paragraf-8"), ("poznamky.poznamka-1~3", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-1~4", "2002/488", "paragraf-8"), ("poznamky.poznamka-3~1", "2002/488", "paragraf-6"), ("poznamky.poznamka-4~1", "2002/488", "paragraf-8"), ("poznamky.poznamka-8~1", "2003/307", "prilohy.priloha-priloha_c_2_k_nariadeniu_vlady_c_307_2003_z_z.op-vymena_zivocisnych_produktov.op-cast_a"), ("poznamky.poznamka-2~6", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-1~11", "2002/488", "paragraf-4.odsek-3")] := by decide

private noncomputable def act_2005_118_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/757" => act_2004_757.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_118_cross_anchors : crossAnchorFaults act_2005_118_lookupCross act_2005_118 = [] := by decide

private noncomputable def act_2005_119_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/757" => act_2004_757.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_119_cross_anchors : crossAnchorFaults act_2005_119_lookupCross act_2005_119 = [] := by decide

private noncomputable def act_2005_120_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/757" => act_2004_757.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_120_cross_anchors : crossAnchorFaults act_2005_120_lookupCross act_2005_120 = [] := by decide

private noncomputable def act_2005_130_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_130_cross_anchors : crossAnchorFaults act_2005_130_lookupCross act_2005_130 = [] := by decide

private noncomputable def act_2005_151_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_151_cross_anchors : crossAnchorFaults act_2005_151_lookupCross act_2005_151 = [] := by decide

private noncomputable def act_2005_152_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2005/151" => act_2005_151.anchorTree.checkMember anchor path
  | "2016/99" => act_2016_99.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_152_cross_anchors : crossAnchorFaults act_2005_152_lookupCross act_2005_152 = [] := by decide

private noncomputable def act_2005_157_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/587" => act_2004_587.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_157_cross_anchors : crossAnchorFaults act_2005_157_lookupCross act_2005_157 = [] := by decide

private noncomputable def act_2005_159_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_159_cross_anchors : crossAnchorFaults act_2005_159_lookupCross act_2005_159 = [] := by decide

private noncomputable def act_2005_161_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_161_cross_anchors : crossAnchorFaults act_2005_161_lookupCross act_2005_161 = [] := by decide

private noncomputable def act_2005_163_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2005_163_cross_anchors : crossAnchorFaults act_2005_163_lookupCross act_2005_163 = [("frontmatter", "2003/461", "paragraf-11.odsek-4")] := by decide

end SkLaw
