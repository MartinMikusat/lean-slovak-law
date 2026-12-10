import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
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
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 079 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2010_269_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2010/418" => act_2010_418.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_269_cross_anchors : crossAnchorFaults act_2010_269_lookupCross act_2010_269 = [] := by decide

private noncomputable def act_2010_275_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_275_cross_anchors : crossAnchorFaults act_2010_275_lookupCross act_2010_275 = [("poznamky.poznamka-4", "2007/39", "paragraf-4.odsek-1.pismeno-d")] := by decide

private noncomputable def act_2010_282_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_282_cross_anchors : crossAnchorFaults act_2010_282_lookupCross act_2010_282 = [("frontmatter", "2004/364", "paragraf-81.odsek-1.pismeno-k")] := by decide

private noncomputable def act_2010_289_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_289_cross_anchors : crossAnchorFaults act_2010_289_lookupCross act_2010_289 = [] := by decide

private noncomputable def act_2010_296_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2021/540" => act_2021_540.anchorTree.checkMember anchor path
  | "2024/292" => act_2024_292.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_296_cross_anchors : crossAnchorFaults act_2010_296_lookupCross act_2010_296 = [] := by decide

private noncomputable def act_2010_299_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2002/544" => act_2002_544.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_299_cross_anchors : crossAnchorFaults act_2010_299_lookupCross act_2010_299 = [] := by decide

private noncomputable def act_2010_300_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_300_cross_anchors : crossAnchorFaults act_2010_300_lookupCross act_2010_300 = [("paragraf-1", "2003/601", "paragraf-5.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2010_320_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2010/67" => act_2010_67.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_320_cross_anchors : crossAnchorFaults act_2010_320_lookupCross act_2010_320 = [] := by decide

private noncomputable def act_2010_323_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_323_cross_anchors : crossAnchorFaults act_2010_323_lookupCross act_2010_323 = [] := by decide

private noncomputable def act_2010_325_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_325_cross_anchors : crossAnchorFaults act_2010_325_lookupCross act_2010_325 = [] := by decide

private noncomputable def act_2010_335_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/571" => act_2009_571.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_335_cross_anchors : crossAnchorFaults act_2010_335_lookupCross act_2010_335 = [] := by decide

private noncomputable def act_2010_337_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/627" => act_2005_627.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_337_cross_anchors : crossAnchorFaults act_2010_337_lookupCross act_2010_337 = [("frontmatter", "2005/627", "paragraf-18.odsek-2")] := by decide

private noncomputable def act_2010_341_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_341_cross_anchors : crossAnchorFaults act_2010_341_lookupCross act_2010_341 = [] := by decide

private noncomputable def act_2010_350_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/94" => act_2004_94.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_350_cross_anchors : crossAnchorFaults act_2010_350_lookupCross act_2010_350 = [] := by decide

private noncomputable def act_2010_351_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2009/514" => act_2009_514.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_351_cross_anchors : crossAnchorFaults act_2010_351_lookupCross act_2010_351 = [] := by decide

private noncomputable def act_2010_375_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_375_cross_anchors : crossAnchorFaults act_2010_375_lookupCross act_2010_375 = [] := by decide

private noncomputable def act_2010_381_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_381_cross_anchors : crossAnchorFaults act_2010_381_lookupCross act_2010_381 = [] := by decide

private noncomputable def act_2010_398_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_398_cross_anchors : crossAnchorFaults act_2010_398_lookupCross act_2010_398 = [] := by decide

private noncomputable def act_2010_404_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_404_cross_anchors : crossAnchorFaults act_2010_404_lookupCross act_2010_404 = [] := by decide

private noncomputable def act_2010_410_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2003/463" => act_2003_463.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_410_cross_anchors : crossAnchorFaults act_2010_410_lookupCross act_2010_410 = [("poznamky.poznamka-5", "2003/463", "paragraf-6.pismeno-a")] := by decide

private noncomputable def act_2010_418_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | "2008/51" => act_2008_51.anchorTree.checkMember anchor path
  | "2009/201" => act_2009_201.anchorTree.checkMember anchor path
  | "2010/269" => act_2010_269.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_418_cross_anchors : crossAnchorFaults act_2010_418_lookupCross act_2010_418 = [] := by decide

private noncomputable def act_2010_419_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2009/300" => act_2009_300.anchorTree.checkMember anchor path
  | "2010/3" => act_2010_3.anchorTree.checkMember anchor path
  | "2010/7" => act_2010_7.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_419_cross_anchors : crossAnchorFaults act_2010_419_lookupCross act_2010_419 = [("poznamky.poznamka-8", "2004/364", "paragraf-63.odsek-4.pismeno-b")] := by decide

private noncomputable def act_2010_435_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1997/147" => act_1997_147.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/319" => act_2002_319.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_435_cross_anchors : crossAnchorFaults act_2010_435_lookupCross act_2010_435 = [] := by decide

private noncomputable def act_2010_443_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1996/18" => act_1996_18.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2002/442" => act_2002_442.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | "2003/608" => act_2003_608.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2013/150" => act_2013_150.anchorTree.checkMember anchor path
  | "2018/112" => act_2018_112.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_443_cross_anchors : crossAnchorFaults act_2010_443_lookupCross act_2010_443 = [("poznamky.poznamka-2", "2007/355", "paragraf-62.text.pismeno-f")] := by decide

private noncomputable def act_2010_448_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/245" => act_2003_245.anchorTree.checkMember anchor path
  | "2004/205" => act_2004_205.anchorTree.checkMember anchor path
  | "2010/269" => act_2010_269.anchorTree.checkMember anchor path
  | _ => false
theorem act_2010_448_cross_anchors : crossAnchorFaults act_2010_448_lookupCross act_2010_448 = [("predpis.clanok-1", "2004/205", "paragraf-6.odsek-14"), ("paragraf-2.odsek-3.pismeno-a", "2004/205", "paragraf-6.odsek-13"), ("paragraf-5.odsek-2", "2004/205", "paragraf-6.odsek-8.pismeno-b"), ("paragraf-5.odsek-3", "2004/205", "paragraf-6.odsek-8.pismeno-a"), ("paragraf-8.odsek-1", "2004/205", "paragraf-6.odsek-11"), ("frontmatter", "2004/205", "paragraf-2.odsek-1.pismeno-f"), ("frontmatter", "2004/205", "paragraf-2.odsek-1.pismeno-e"), ("frontmatter", "2004/205", "paragraf-2.odsek-1.pismeno-e"), ("frontmatter", "2004/205", "paragraf-2.odsek-1.pismeno-e"), ("frontmatter", "2004/205", "paragraf-2.odsek-1.pismeno-e"), ("frontmatter", "2004/205", "paragraf-2.odsek-1.pismeno-e"), ("frontmatter", "2004/205", "paragraf-2.odsek-1.pismeno-e"), ("poznamky.poznamka-5", "2003/245", "paragraf-20.odsek-3.pismeno-g")] := by decide

end SkLaw
