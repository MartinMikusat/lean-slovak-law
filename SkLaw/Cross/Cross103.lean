import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard158

/-! Generated cross-anchor shard 103 (18 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2016_45_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/93" => act_2005_93.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2009/9" => act_2009_9.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_45_cross_anchors : crossAnchorFaults act_2016_45_lookupCross act_2016_45 = [] := by decide

private noncomputable def act_2016_50_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2010/151" => act_2010_151.anchorTree.checkMember anchor path
  | "2015/392" => act_2015_392.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_50_cross_anchors : crossAnchorFaults act_2016_50_lookupCross act_2016_50 = [("poznamky.poznamka-1", "2010/151", "paragraf-10a.odsek-1.pismeno-j")] := by decide

private noncomputable def act_2016_51_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_51_cross_anchors : crossAnchorFaults act_2016_51_lookupCross act_2016_51 = [] := by decide

private noncomputable def act_2016_69_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/83" => act_1993_83.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_69_cross_anchors : crossAnchorFaults act_2016_69_lookupCross act_2016_69 = [] := by decide

private noncomputable def act_2016_74_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2015/411" => act_2015_411.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_74_cross_anchors : crossAnchorFaults act_2016_74_lookupCross act_2016_74 = [] := by decide

private noncomputable def act_2016_77_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_77_cross_anchors : crossAnchorFaults act_2016_77_lookupCross act_2016_77 = [("poznamky.poznamka-35", "2000/338", "paragraf-22.odsek-17")] := by decide

private noncomputable def act_2016_83_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_83_cross_anchors : crossAnchorFaults act_2016_83_lookupCross act_2016_83 = [] := by decide

private noncomputable def act_2016_84_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_84_cross_anchors : crossAnchorFaults act_2016_84_lookupCross act_2016_84 = [] := by decide

private noncomputable def act_2016_89_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/106" => act_2004_106.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2015/40" => act_2015_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_89_cross_anchors : crossAnchorFaults act_2016_89_lookupCross act_2016_89 = [("poznamky.poznamka-7", "2015/40", "paragraf-18.odsek-6.pismeno-b"), ("poznamky.poznamka-7", "2015/40", "paragraf-18.odsek-6.pismeno-c")] := by decide

private noncomputable def act_2016_90_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1963/97" => act_1963_97.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "1995/87" => act_1995_87.anchorTree.checkMember anchor path
  | "2001/147" => act_2001_147.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2009/186" => act_2009_186.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/400" => act_2015_400.anchorTree.checkMember anchor path
  | "2024/106" => act_2024_106.anchorTree.checkMember anchor path
  | "2024/108" => act_2024_108.anchorTree.checkMember anchor path
  | "2025/312" => act_2025_312.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_90_cross_anchors : crossAnchorFaults act_2016_90_lookupCross act_2016_90 = [("poznamky.poznamka-23", "2001/483", "paragraf-84.odsek-1"), ("poznamky.poznamka-25", "2001/483", "paragraf-85a.odsek-2")] := by decide

private noncomputable def act_2016_91_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2008/92" => act_2008_92.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/39" => act_2015_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_91_cross_anchors : crossAnchorFaults act_2016_91_lookupCross act_2016_91 = [] := by decide

private noncomputable def act_2016_97_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/544" => act_2002_544.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_97_cross_anchors : crossAnchorFaults act_2016_97_lookupCross act_2016_97 = [] := by decide

private noncomputable def act_2016_99_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/117" => act_2002_117.anchorTree.checkMember anchor path
  | "2006/391" => act_2006_391.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2009/201" => act_2009_201.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_99_cross_anchors : crossAnchorFaults act_2016_99_lookupCross act_2016_99 = [("frontmatter", "2007/355", "paragraf-62.text.pismeno-r"), ("paragraf-9.odsek-1", "2007/355", "paragraf-37.odsek-4")] := by decide

private noncomputable def act_2016_110_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_110_cross_anchors : crossAnchorFaults act_2016_110_lookupCross act_2016_110 = [("frontmatter", "2015/440", "paragraf-100.odsek-1.pismeno-f")] := by decide

private noncomputable def act_2016_116_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2009/274" => act_2009_274.anchorTree.checkMember anchor path
  | "2018/113" => act_2018_113.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_116_cross_anchors : crossAnchorFaults act_2016_116_lookupCross act_2016_116 = [] := by decide

private noncomputable def act_2016_119_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_119_cross_anchors : crossAnchorFaults act_2016_119_lookupCross act_2016_119 = [] := by decide

private noncomputable def act_2016_125_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_125_cross_anchors : crossAnchorFaults act_2016_125_lookupCross act_2016_125 = [] := by decide

private noncomputable def act_2016_126_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2013/94" => act_2013_94.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | _ => false
theorem act_2016_126_cross_anchors : crossAnchorFaults act_2016_126_lookupCross act_2016_126 = [("poznamky.poznamka-9", "1961/135", "paragraf-8.odsek-9")] := by decide

end SkLaw
