import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard158

/-! Generated cross-anchor shard 036 (5 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2001_435_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2025/300" => act_2025_300.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_435_cross_anchors : crossAnchorFaults act_2001_435_lookupCross act_2001_435 = [] := by decide

private noncomputable def act_2001_438_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2001/302" => act_2001_302.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_438_cross_anchors : crossAnchorFaults act_2001_438_lookupCross act_2001_438 = [] := by decide

private noncomputable def act_2001_446_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/555" => act_2005_555.anchorTree.checkMember anchor path
  | "2006/25" => act_2006_25.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2014/321" => act_2014_321.anchorTree.checkMember anchor path
  | "2016/315" => act_2016_315.anchorTree.checkMember anchor path
  | "2018/112" => act_2018_112.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_446_cross_anchors : crossAnchorFaults act_2001_446_lookupCross act_2001_446 = [("poznamky.poznamka-19aa", "2006/25", "paragraf-8.odsek-1.pismeno-b"), ("poznamky.poznamka-19l", "2014/321", "paragraf-9.odsek-2")] := by decide

private noncomputable def act_2001_464_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_464_cross_anchors : crossAnchorFaults act_2001_464_lookupCross act_2001_464 = [] := by decide

private noncomputable def act_2001_465_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | "2008/607" => act_2008_607.anchorTree.checkMember anchor path
  | _ => false
theorem act_2001_465_cross_anchors : crossAnchorFaults act_2001_465_lookupCross act_2001_465 = [] := by decide

end SkLaw
