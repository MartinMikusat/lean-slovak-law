import SkLaw.Basic
import SkLaw.Acts.Shard001
import SkLaw.Acts.Shard004
import SkLaw.Acts.Shard006
import SkLaw.Acts.Shard010
import SkLaw.Acts.Shard012
import SkLaw.Acts.Shard013
import SkLaw.Acts.Shard015
import SkLaw.Acts.Shard016
import SkLaw.Acts.Shard017
import SkLaw.Acts.Shard018
import SkLaw.Acts.Shard019
import SkLaw.Acts.Shard023

/-! Generated cross-anchor shard 004 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1950_164_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1950/95" => act_1950_95.anchorTree.checkMember anchor path
  | _ => false
theorem act_1950_164_cross_anchors : crossAnchorFaults act_1950_164_lookupCross act_1950_164 = [] := by decide

private noncomputable def act_1950_182_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/108" => act_1945_108.anchorTree.checkMember anchor path
  | _ => false
theorem act_1950_182_cross_anchors : crossAnchorFaults act_1950_182_lookupCross act_1950_182 = [] := by decide

private noncomputable def act_1950_191_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_1950_191_cross_anchors : crossAnchorFaults act_1950_191_lookupCross act_1950_191 = [] := by decide

private noncomputable def act_1951_22_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1950/98" => act_1950_98.anchorTree.checkMember anchor path
  | _ => false
theorem act_1951_22_cross_anchors : crossAnchorFaults act_1951_22_lookupCross act_1951_22 = [] := by decide

private noncomputable def act_1951_51_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1949/66" => act_1949_66.anchorTree.checkMember anchor path
  | _ => false
theorem act_1951_51_cross_anchors : crossAnchorFaults act_1951_51_lookupCross act_1951_51 = [] := by decide

private noncomputable def act_1951_59_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1945/100" => act_1945_100.anchorTree.checkMember anchor path
  | _ => false
theorem act_1951_59_cross_anchors : crossAnchorFaults act_1951_59_lookupCross act_1951_59 = [] := by decide

private noncomputable def act_1951_62_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1948/121" => act_1948_121.anchorTree.checkMember anchor path
  | _ => false
theorem act_1951_62_cross_anchors : crossAnchorFaults act_1951_62_lookupCross act_1951_62 = [] := by decide

private noncomputable def act_1952_25_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1948/311" => act_1948_311.anchorTree.checkMember anchor path
  | _ => false
theorem act_1952_25_cross_anchors : crossAnchorFaults act_1952_25_lookupCross act_1952_25 = [("frontmatter", "1948/311", "paragraf-7.odsek-2")] := by decide

private noncomputable def act_1953_19_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1950/64" => act_1950_64.anchorTree.checkMember anchor path
  | _ => false
theorem act_1953_19_cross_anchors : crossAnchorFaults act_1953_19_lookupCross act_1953_19 = [("frontmatter", "1950/64", "paragraf-5.odsek-1"), ("frontmatter", "1950/64", "paragraf-6.odsek-2"), ("frontmatter", "1950/64", "paragraf-7.odsek-3"), ("frontmatter", "1950/64", "paragraf-11.odsek-1"), ("frontmatter", "1950/64", "paragraf-17.odsek-1"), ("frontmatter", "1950/64", "paragraf-17.odsek-3"), ("frontmatter", "1950/64", "paragraf-18.odsek-1"), ("frontmatter", "1950/64", "paragraf-20.odsek-2"), ("frontmatter", "1950/64", "paragraf-7.odsek-2"), ("frontmatter", "1950/64", "paragraf-7"), ("frontmatter", "1950/64", "paragraf-7"), ("frontmatter", "1950/64", "paragraf-7.odsek-1"), ("frontmatter", "1950/64", "paragraf-4"), ("frontmatter", "1950/64", "paragraf-17.odsek-1"), ("frontmatter", "1950/64", "paragraf-7.odsek-1"), ("frontmatter", "1950/64", "paragraf-7.odsek-2")] := by decide

private noncomputable def act_1953_45_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1953/41" => act_1953_41.anchorTree.checkMember anchor path
  | _ => false
theorem act_1953_45_cross_anchors : crossAnchorFaults act_1953_45_lookupCross act_1953_45 = [("frontmatter", "1953/41", "paragraf-3.odsek-2")] := by decide

private noncomputable def act_1955_3_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/86" => act_1946_86.anchorTree.checkMember anchor path
  | "1954/40" => act_1954_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_1955_3_cross_anchors : crossAnchorFaults act_1955_3_lookupCross act_1955_3 = [] := by decide

private noncomputable def act_1955_45_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/30" => act_1947_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_1955_45_cross_anchors : crossAnchorFaults act_1955_45_lookupCross act_1955_45 = [] := by decide

private noncomputable def act_1955_62_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1953/101" => act_1953_101.anchorTree.checkMember anchor path
  | _ => false
theorem act_1955_62_cross_anchors : crossAnchorFaults act_1955_62_lookupCross act_1955_62 = [] := by decide

private noncomputable def act_1956_52_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/30" => act_1947_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_1956_52_cross_anchors : crossAnchorFaults act_1956_52_lookupCross act_1956_52 = [] := by decide

private noncomputable def act_1957_9_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1954/16" => act_1954_16.anchorTree.checkMember anchor path
  | _ => false
theorem act_1957_9_cross_anchors : crossAnchorFaults act_1957_9_lookupCross act_1957_9 = [] := by decide

private noncomputable def act_1957_57_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1957/31" => act_1957_31.anchorTree.checkMember anchor path
  | _ => false
theorem act_1957_57_cross_anchors : crossAnchorFaults act_1957_57_lookupCross act_1957_57 = [] := by decide

private noncomputable def act_1958_2_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1958/3" => act_1958_3.anchorTree.checkMember anchor path
  | _ => false
theorem act_1958_2_cross_anchors : crossAnchorFaults act_1958_2_lookupCross act_1958_2 = [] := by decide

private noncomputable def act_1958_22_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1956/40" => act_1956_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_1958_22_cross_anchors : crossAnchorFaults act_1958_22_lookupCross act_1958_22 = [] := by decide

private noncomputable def act_1958_26_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/30" => act_1947_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_1958_26_cross_anchors : crossAnchorFaults act_1958_26_lookupCross act_1958_26 = [] := by decide

private noncomputable def act_1958_34_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/86" => act_1946_86.anchorTree.checkMember anchor path
  | "1949/167" => act_1949_167.anchorTree.checkMember anchor path
  | "1954/40" => act_1954_40.anchorTree.checkMember anchor path
  | "1955/3" => act_1955_3.anchorTree.checkMember anchor path
  | "1956/31" => act_1956_31.anchorTree.checkMember anchor path
  | _ => false
theorem act_1958_34_cross_anchors : crossAnchorFaults act_1958_34_lookupCross act_1958_34 = [] := by decide

private noncomputable def act_1958_42_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/8" => act_1947_8.anchorTree.checkMember anchor path
  | _ => false
theorem act_1958_42_cross_anchors : crossAnchorFaults act_1958_42_lookupCross act_1958_42 = [] := by decide

private noncomputable def act_1958_83_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1951/106" => act_1951_106.anchorTree.checkMember anchor path
  | _ => false
theorem act_1958_83_cross_anchors : crossAnchorFaults act_1958_83_lookupCross act_1958_83 = [] := by decide

private noncomputable def act_1958_94_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1947/30" => act_1947_30.anchorTree.checkMember anchor path
  | _ => false
theorem act_1958_94_cross_anchors : crossAnchorFaults act_1958_94_lookupCross act_1958_94 = [] := by decide

private noncomputable def act_1959_38_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1959/4" => act_1959_4.anchorTree.checkMember anchor path
  | _ => false
theorem act_1959_38_cross_anchors : crossAnchorFaults act_1959_38_lookupCross act_1959_38 = [] := by decide

private noncomputable def act_1960_33_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1959/38" => act_1959_38.anchorTree.checkMember anchor path
  | _ => false
theorem act_1960_33_cross_anchors : crossAnchorFaults act_1960_33_lookupCross act_1960_33 = [] := by decide

end SkLaw
