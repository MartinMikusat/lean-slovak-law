import SkLaw.Basic
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard084
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard119

/-! Generated cross-anchor shard 044 (19 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2003_293_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/280" => act_2003_280.anchorTree.checkMember anchor path
  | "2003/294" => act_2003_294.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_293_cross_anchors : crossAnchorFaults act_2003_293_lookupCross act_2003_293 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("poznamky.poznamka-3", "2002/488", "paragraf-48.odsek-8"), ("poznamky.poznamka-4", "2002/488", "paragraf-2"), ("poznamky.poznamka-6", "2002/488", "paragraf-19"), ("poznamky.poznamka-8", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-11", "2002/488", "paragraf-18"), ("poznamky.poznamka-12", "2002/488", "paragraf-3"), ("poznamky.poznamka-13", "2002/488", "paragraf-32"), ("poznamky.poznamka-15", "2002/488", "paragraf-2"), ("poznamky.poznamka-17", "2002/488", "paragraf-41"), ("poznamky.poznamka-18", "2002/488", "paragraf-2"), ("poznamky.poznamka-19", "2002/488", "paragraf-11"), ("poznamky.poznamka-20", "2002/488", "paragraf-30.odsek-4.pismeno-c"), ("poznamky.poznamka-21", "2002/488", "paragraf-30.odsek-4.pismeno-d"), ("poznamky.poznamka-22", "2002/488", "paragraf-30.odsek-6"), ("poznamky.poznamka-23", "2002/488", "paragraf-6.odsek-2.pismeno-g"), ("poznamky.poznamka-23", "2002/488", "paragraf-8.odsek-3.pismeno-e"), ("poznamky.poznamka-23", "2002/488", "paragraf-33"), ("poznamky.poznamka-23", "2002/488", "paragraf-38"), ("poznamky.poznamka-24", "2002/488", "paragraf-43"), ("poznamky.poznamka-27", "2002/488", "paragraf-30.odsek-3.pismeno-a"), ("poznamky.poznamka-29", "2002/488", "paragraf-30.odsek-9"), ("poznamky.poznamka-33", "2002/488", "paragraf-32.odsek-1.pismeno-a.bod-1"), ("poznamky.poznamka-34", "2002/488", "paragraf-32.odsek-1.pismeno-a.bod-2"), ("poznamky.poznamka-35", "2002/488", "paragraf-6"), ("poznamky.poznamka-36", "2002/488", "paragraf-46"), ("poznamky.poznamka-37", "2002/488", "paragraf-17"), ("poznamky.poznamka-39", "2002/488", "paragraf-16")] := by decide

private noncomputable def act_2003_294_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/309" => act_2003_309.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_294_cross_anchors : crossAnchorFaults act_2003_294_lookupCross act_2003_294 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("frontmatter", "2002/488", "paragraf-25"), ("poznamky.poznamka-1", "2002/488", "paragraf-2"), ("poznamky.poznamka-2", "2002/488", "paragraf-2"), ("poznamky.poznamka-3", "2002/488", "paragraf-2"), ("poznamky.poznamka-5", "2002/488", "prilohy.priloha-priloha_c_2.text"), ("poznamky.poznamka-6", "2002/488", "paragraf-4.odsek-1.pismeno-b"), ("poznamky.poznamka-12", "2002/488", "paragraf-32"), ("poznamky.poznamka-13", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-15", "2002/488", "paragraf-20.odsek-2.pismeno-a")] := by decide

private noncomputable def act_2003_295_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_295_cross_anchors : crossAnchorFaults act_2003_295_lookupCross act_2003_295 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("poznamky.poznamka-2", "2002/488", "paragraf-6")] := by decide

private noncomputable def act_2003_296_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2003/280" => act_2003_280.anchorTree.checkMember anchor path
  | "2003/290" => act_2003_290.anchorTree.checkMember anchor path
  | "2003/293" => act_2003_293.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_296_cross_anchors : crossAnchorFaults act_2003_296_lookupCross act_2003_296 = [] := by decide

private noncomputable def act_2003_297_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_297_cross_anchors : crossAnchorFaults act_2003_297_lookupCross act_2003_297 = [] := by decide

private noncomputable def act_2003_301_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/293" => act_2003_293.anchorTree.checkMember anchor path
  | "2003/294" => act_2003_294.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_301_cross_anchors : crossAnchorFaults act_2003_301_lookupCross act_2003_301 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("poznamky.poznamka-1", "2002/488", "paragraf-2"), ("poznamky.poznamka-3", "2002/488", "paragraf-35.odsek-4.pismeno-b"), ("poznamky.poznamka-3", "2002/488", "paragraf-35.odsek-4.pismeno-c"), ("poznamky.poznamka-4", "2002/488", "paragraf-6.odsek-2.pismeno-r"), ("poznamky.poznamka-5", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-6", "2002/488", "paragraf-33.odsek-4"), ("poznamky.poznamka-7", "2002/488", "paragraf-33.odsek-1"), ("poznamky.poznamka-8", "2002/488", "paragraf-3.odsek-1"), ("poznamky.poznamka-11", "2002/488", "paragraf-10.odsek-9"), ("poznamky.poznamka-14", "2002/488", "paragraf-20.odsek-2.pismeno-a"), ("poznamky.poznamka-15", "2002/488", "paragraf-33.odsek-9"), ("poznamky.poznamka-23", "2002/488", "paragraf-5"), ("poznamky.poznamka-24", "2002/488", "paragraf-43"), ("poznamky.poznamka-28", "2002/488", "paragraf-3.odsek-1")] := by decide

private noncomputable def act_2003_305_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/278" => act_2003_278.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_305_cross_anchors : crossAnchorFaults act_2003_305_lookupCross act_2003_305 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("frontmatter", "2002/488", "paragraf-18.odsek-1")] := by decide

private noncomputable def act_2003_307_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/292" => act_2003_292.anchorTree.checkMember anchor path
  | "2003/293" => act_2003_293.anchorTree.checkMember anchor path
  | "2003/313" => act_2003_313.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_307_cross_anchors : crossAnchorFaults act_2003_307_lookupCross act_2003_307 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("poznamky.poznamka-2", "2002/488", "paragraf-2"), ("poznamky.poznamka-3", "2002/488", "prilohy.priloha-priloha_c_3.text"), ("poznamky.poznamka-7", "2002/488", "paragraf-6"), ("poznamky.poznamka-8", "2002/488", "paragraf-6.odsek-2.pismeno-o"), ("poznamky.poznamka-9", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-10", "2002/488", "paragraf-8"), ("poznamky.poznamka-11", "2002/488", "paragraf-37.odsek-10"), ("poznamky.poznamka-14", "2002/488", "paragraf-43"), ("poznamky.poznamka-14", "2002/488", "paragraf-44"), ("poznamky.poznamka-15", "2002/488", "paragraf-8.odsek-3.pismeno-f"), ("poznamky.poznamka-16", "2002/488", "paragraf-24"), ("poznamky.poznamka-17", "2002/488", "paragraf-31"), ("poznamky.poznamka-3~2", "2002/488", "paragraf-20.odsek-2"), ("poznamky.poznamka-12~1", "2002/488", "paragraf-24")] := by decide

private noncomputable def act_2003_308_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2005/41" => act_2005_41.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_308_cross_anchors : crossAnchorFaults act_2003_308_lookupCross act_2003_308 = [] := by decide

private noncomputable def act_2003_309_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2003/294" => act_2003_294.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_309_cross_anchors : crossAnchorFaults act_2003_309_lookupCross act_2003_309 = [] := by decide

private noncomputable def act_2003_313_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/237" => act_2002_237.anchorTree.checkMember anchor path
  | "2003/280" => act_2003_280.anchorTree.checkMember anchor path
  | "2003/293" => act_2003_293.anchorTree.checkMember anchor path
  | "2003/297" => act_2003_297.anchorTree.checkMember anchor path
  | "2003/301" => act_2003_301.anchorTree.checkMember anchor path
  | "2005/47" => act_2005_47.anchorTree.checkMember anchor path
  | "2005/505" => act_2005_505.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_313_cross_anchors : crossAnchorFaults act_2003_313_lookupCross act_2003_313 = [("poznamky.poznamka-13", "2002/237", "paragraf-22")] := by decide

private noncomputable def act_2003_314_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2003/297" => act_2003_297.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_314_cross_anchors : crossAnchorFaults act_2003_314_lookupCross act_2003_314 = [] := by decide

private noncomputable def act_2003_322_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2008/609" => act_2008_609.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_322_cross_anchors : crossAnchorFaults act_2003_322_lookupCross act_2003_322 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("poznamky.poznamka-2", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-2~1", "2002/488", "paragraf-21.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2003_393_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_393_cross_anchors : crossAnchorFaults act_2003_393_lookupCross act_2003_393 = [("paragraf-2", "1993/278", "paragraf-8.odsek-5.pismeno-h")] := by decide

private noncomputable def act_2003_396_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_396_cross_anchors : crossAnchorFaults act_2003_396_lookupCross act_2003_396 = [] := by decide

private noncomputable def act_2003_397_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2009/201" => act_2009_201.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_397_cross_anchors : crossAnchorFaults act_2003_397_lookupCross act_2003_397 = [] := by decide

private noncomputable def act_2003_420_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/17" => act_2003_17.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_420_cross_anchors : crossAnchorFaults act_2003_420_lookupCross act_2003_420 = [] := by decide

private noncomputable def act_2003_452_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_452_cross_anchors : crossAnchorFaults act_2003_452_lookupCross act_2003_452 = [("paragraf-1.odsek-3", "1991/513", "paragraf-71.odsek-5")] := by decide

private noncomputable def act_2003_453_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/5" => act_2004_5.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2011/493" => act_2011_493.anchorTree.checkMember anchor path
  | _ => false
theorem act_2003_453_cross_anchors : crossAnchorFaults act_2003_453_lookupCross act_2003_453 = [] := by decide

end SkLaw
