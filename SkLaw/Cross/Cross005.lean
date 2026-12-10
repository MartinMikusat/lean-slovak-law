import SkLaw.Basic
import SkLaw.Acts.Shard001
import SkLaw.Acts.Shard006
import SkLaw.Acts.Shard010
import SkLaw.Acts.Shard015
import SkLaw.Acts.Shard016
import SkLaw.Acts.Shard017
import SkLaw.Acts.Shard018
import SkLaw.Acts.Shard020
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard022
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard064
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 005 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1960_48_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1953/41" => act_1953_41.anchorTree.checkMember anchor path
  | _ => false
theorem act_1960_48_cross_anchors : crossAnchorFaults act_1960_48_lookupCross act_1960_48 = [("frontmatter", "1953/41", "paragraf-3.odsek-2")] := by decide

private noncomputable def act_1960_76_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1955/3" => act_1955_3.anchorTree.checkMember anchor path
  | _ => false
theorem act_1960_76_cross_anchors : crossAnchorFaults act_1960_76_lookupCross act_1960_76 = [] := by decide

private noncomputable def act_1960_77_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/109" => act_1945_109.anchorTree.checkMember anchor path
  | _ => false
theorem act_1960_77_cross_anchors : crossAnchorFaults act_1960_77_lookupCross act_1960_77 = [] := by decide

private noncomputable def act_1960_90_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1950/18" => act_1950_18.anchorTree.checkMember anchor path
  | "1950/182" => act_1950_182.anchorTree.checkMember anchor path
  | _ => false
theorem act_1960_90_cross_anchors : crossAnchorFaults act_1960_90_lookupCross act_1960_90 = [] := by decide

private noncomputable def act_1960_95_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1948/119" => act_1948_119.anchorTree.checkMember anchor path
  | _ => false
theorem act_1960_95_cross_anchors : crossAnchorFaults act_1960_95_lookupCross act_1960_95 = [("frontmatter", "1948/119", "paragraf-2"), ("frontmatter", "1948/119", "paragraf-20")] := by decide

private noncomputable def act_1960_104_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1948/119" => act_1948_119.anchorTree.checkMember anchor path
  | _ => false
theorem act_1960_104_cross_anchors : crossAnchorFaults act_1960_104_lookupCross act_1960_104 = [("frontmatter", "1948/119", "paragraf-2"), ("frontmatter", "1948/119", "paragraf-20")] := by decide

private noncomputable def act_1960_105_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1948/119" => act_1948_119.anchorTree.checkMember anchor path
  | _ => false
theorem act_1960_105_cross_anchors : crossAnchorFaults act_1960_105_lookupCross act_1960_105 = [("frontmatter", "1948/119", "paragraf-2"), ("frontmatter", "1948/119", "paragraf-20")] := by decide

private noncomputable def act_1960_147_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1950/98" => act_1950_98.anchorTree.checkMember anchor path
  | _ => false
theorem act_1960_147_cross_anchors : crossAnchorFaults act_1960_147_lookupCross act_1960_147 = [] := by decide

private noncomputable def act_1961_7_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1958/26" => act_1958_26.anchorTree.checkMember anchor path
  | _ => false
theorem act_1961_7_cross_anchors : crossAnchorFaults act_1961_7_lookupCross act_1961_7 = [] := by decide

private noncomputable def act_1961_32_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1948/119" => act_1948_119.anchorTree.checkMember anchor path
  | _ => false
theorem act_1961_32_cross_anchors : crossAnchorFaults act_1961_32_lookupCross act_1961_32 = [("frontmatter", "1948/119", "paragraf-2"), ("frontmatter", "1948/119", "paragraf-20")] := by decide

private noncomputable def act_1961_58_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/109" => act_1945_109.anchorTree.checkMember anchor path
  | _ => false
theorem act_1961_58_cross_anchors : crossAnchorFaults act_1961_58_lookupCross act_1961_58 = [] := by decide

private noncomputable def act_1961_126_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/100" => act_1961_100.anchorTree.checkMember anchor path
  | _ => false
theorem act_1961_126_cross_anchors : crossAnchorFaults act_1961_126_lookupCross act_1961_126 = [] := by decide

private noncomputable def act_1961_127_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/100" => act_1961_100.anchorTree.checkMember anchor path
  | _ => false
theorem act_1961_127_cross_anchors : crossAnchorFaults act_1961_127_lookupCross act_1961_127 = [] := by decide

private noncomputable def act_1961_128_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/100" => act_1961_100.anchorTree.checkMember anchor path
  | _ => false
theorem act_1961_128_cross_anchors : crossAnchorFaults act_1961_128_lookupCross act_1961_128 = [] := by decide

private noncomputable def act_1961_134_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1958/14" => act_1958_14.anchorTree.checkMember anchor path
  | _ => false
theorem act_1961_134_cross_anchors : crossAnchorFaults act_1961_134_lookupCross act_1961_134 = [] := by decide

private noncomputable def act_1961_135_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1990/377" => act_1990_377.anchorTree.checkMember anchor path
  | "1991/138" => act_1991_138.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/582" => act_2004_582.anchorTree.checkMember anchor path
  | "2006/25" => act_2006_25.anchorTree.checkMember anchor path
  | "2006/344" => act_2006_344.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2010/3" => act_2010_3.anchorTree.checkMember anchor path
  | "2013/474" => act_2013_474.anchorTree.checkMember anchor path
  | "2013/488" => act_2013_488.anchorTree.checkMember anchor path
  | "2015/282" => act_2015_282.anchorTree.checkMember anchor path
  | "2015/447" => act_2015_447.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_1961_135_cross_anchors : crossAnchorFaults act_1961_135_lookupCross act_1961_135 = [("poznamky.poznamka-2cba", "2006/25", "paragraf-14"), ("poznamky.poznamka-2cba", "2006/25", "paragraf-66")] := by decide

private noncomputable def act_1962_43_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1953/41" => act_1953_41.anchorTree.checkMember anchor path
  | _ => false
theorem act_1962_43_cross_anchors : crossAnchorFaults act_1962_43_lookupCross act_1962_43 = [("frontmatter", "1953/41", "paragraf-3.odsek-2")] := by decide

private noncomputable def act_1962_76_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/30" => act_1947_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_1962_76_cross_anchors : crossAnchorFaults act_1962_76_lookupCross act_1962_76 = [] := by decide

private noncomputable def act_1962_77_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1960/100" => act_1960_100.anchorTree.checkMember anchor path
  | _ => false
theorem act_1962_77_cross_anchors : crossAnchorFaults act_1962_77_lookupCross act_1962_77 = [("frontmatter", "1960/100", "ustavnyclanok-60.odsek-2")] := by decide

private noncomputable def act_1963_5_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1960/115" => act_1960_115.anchorTree.checkMember anchor path
  | _ => false
theorem act_1963_5_cross_anchors : crossAnchorFaults act_1963_5_lookupCross act_1963_5 = [("frontmatter", "1960/115", "prilohy.priloha-2.op-odsek_1~6.op-clanok_2"), ("frontmatter", "1960/115", "prilohy.priloha-2.op-odsek_1~6.op-clanok_5.op-bod_2"), ("frontmatter", "1960/115", "prilohy.priloha-2.op-odsek_1~6.op-clanok_5.op-bod_4")] := by decide

private noncomputable def act_1963_27_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1953/41" => act_1953_41.anchorTree.checkMember anchor path
  | _ => false
theorem act_1963_27_cross_anchors : crossAnchorFaults act_1963_27_lookupCross act_1963_27 = [("frontmatter", "1953/41", "paragraf-9.pismeno-b")] := by decide

private noncomputable def act_1963_28_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1953/41" => act_1953_41.anchorTree.checkMember anchor path
  | _ => false
theorem act_1963_28_cross_anchors : crossAnchorFaults act_1963_28_lookupCross act_1963_28 = [("frontmatter", "1953/41", "paragraf-3.odsek-2")] := by decide

private noncomputable def act_1963_90_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/30" => act_1947_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_1963_90_cross_anchors : crossAnchorFaults act_1963_90_lookupCross act_1963_90 = [] := by decide

private noncomputable def act_1964_40_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/138" => act_1991_138.anchorTree.checkMember anchor path
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/189" => act_1992_189.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/446" => act_2001_446.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | _ => false
theorem act_1964_40_cross_anchors : crossAnchorFaults act_1964_40_lookupCross act_1964_40 = [("paragraf-20a.odsek-4", "1991/513", "predpis.cast-druha.hlava-1.diel-1.skupinaParagrafov-likvidacia_spolocnosti")] := by decide

private noncomputable def act_1964_47_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_1964_47_cross_anchors : crossAnchorFaults act_1964_47_lookupCross act_1964_47 = [("frontmatter", "1964/40", "paragraf-325")] := by decide

end SkLaw
