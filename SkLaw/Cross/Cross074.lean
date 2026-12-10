import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard042
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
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
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard116
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard158

/-! Generated cross-anchor shard 074 (16 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2009_186_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1997/147" => act_1997_147.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2003/594" => act_2003_594.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2004/747" => act_2004_747.anchorTree.checkMember anchor path
  | "2005/340" => act_2005_340.anchorTree.checkMember anchor path
  | "2008/8" => act_2008_8.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2011/203" => act_2011_203.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/39" => act_2015_39.anchorTree.checkMember anchor path
  | "2016/90" => act_2016_90.anchorTree.checkMember anchor path
  | "2025/312" => act_2025_312.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_186_cross_anchors : crossAnchorFaults act_2009_186_lookupCross act_2009_186 = [("paragraf-44.bod-1", "2005/340", "predpis.clanok-1"), ("poznamky.poznamka-18", "2008/8", "paragraf-3.pismeno-s"), ("poznamky.poznamka-27a", "2015/161", "paragraf-279"), ("poznamky.poznamka-30a", "2008/8", "paragraf-3.pismeno-a"), ("poznamky.poznamka-32", "2008/8", "paragraf-40.odsek-3"), ("poznamky.poznamka-34", "1997/147", "paragraf-9.odsek-2"), ("poznamky.poznamka-34", "1997/213", "paragraf-9.odsek-2"), ("poznamky.poznamka-34", "2002/34", "paragraf-10"), ("poznamky.poznamka-37", "2003/594", "paragraf-98.odsek-3"), ("poznamky.poznamka-37", "2008/8", "paragraf-40.odsek-3"), ("poznamky.poznamka-40", "2001/566", "paragraf-78b")] := by decide

private noncomputable def act_2009_201_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2004/205" => act_2004_205.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_201_cross_anchors : crossAnchorFaults act_2009_201_lookupCross act_2009_201 = [] := by decide

private noncomputable def act_2009_202_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "2001/435" => act_2001_435.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2007/50" => act_2007_50.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_202_cross_anchors : crossAnchorFaults act_2009_202_lookupCross act_2009_202 = [] := by decide

private noncomputable def act_2009_206_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2009/207" => act_2009_207.anchorTree.checkMember anchor path
  | "2010/151" => act_2010_151.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_206_cross_anchors : crossAnchorFaults act_2009_206_lookupCross act_2009_206 = [("poznamky.poznamka-14", "1995/233", "paragraf-57.odsek-1.pismeno-d")] := by decide

private noncomputable def act_2009_207_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1980/15" => act_1980_15.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2009/206" => act_2009_206.anchorTree.checkMember anchor path
  | "2015/126" => act_2015_126.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_207_cross_anchors : crossAnchorFaults act_2009_207_lookupCross act_2009_207 = [] := by decide

private noncomputable def act_2009_215_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/215" => act_2001_215.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2007/50" => act_2007_50.anchorTree.checkMember anchor path
  | "2007/51" => act_2007_51.anchorTree.checkMember anchor path
  | "2007/52" => act_2007_52.anchorTree.checkMember anchor path
  | "2007/53" => act_2007_53.anchorTree.checkMember anchor path
  | "2007/55" => act_2007_55.anchorTree.checkMember anchor path
  | "2007/57" => act_2007_57.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_215_cross_anchors : crossAnchorFaults act_2009_215_lookupCross act_2009_215 = [("poznamky.poznamka-14", "2007/53", "prilohy.priloha-priloha_c_3_k_nariadeniu_vlady_c_53_2007_z_z.oznacenie")] := by decide

private noncomputable def act_2009_231_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_231_cross_anchors : crossAnchorFaults act_2009_231_lookupCross act_2009_231 = [] := by decide

private noncomputable def act_2009_244_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1987/98" => act_1987_98.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_244_cross_anchors : crossAnchorFaults act_2009_244_lookupCross act_2009_244 = [] := by decide

private noncomputable def act_2009_246_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2003/594" => act_2003_594.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_246_cross_anchors : crossAnchorFaults act_2009_246_lookupCross act_2009_246 = [("frontmatter", "2004/650", "paragraf-53e.odsek-6"), ("poznamky.poznamka-3", "2004/650", "paragraf-53.odsek-1.pismeno-c"), ("poznamky.poznamka-4", "2004/650", "paragraf-53.odsek-1.pismeno-d"), ("poznamky.poznamka-8", "2004/650", "paragraf-53.odsek-1.pismeno-e"), ("poznamky.poznamka-9", "2004/650", "paragraf-53.odsek-1.pismeno-a"), ("poznamky.poznamka-10", "2003/594", "paragraf-5.pismeno-j"), ("poznamky.poznamka-11", "2002/429", "paragraf-3.odsek-4.pismeno-e"), ("poznamky.poznamka-14", "2001/483", "paragraf-6.odsek-16.pismeno-e"), ("poznamky.poznamka-15", "2004/650", "paragraf-53.odsek-1.pismeno-b"), ("poznamky.poznamka-16", "2003/594", "paragraf-35"), ("poznamky.poznamka-17", "2003/594", "paragraf-95.odsek-1.pismeno-a"), ("poznamky.poznamka-18", "2003/594", "paragraf-43"), ("poznamky.poznamka-20", "2004/650", "paragraf-53.odsek-1.pismeno-f"), ("poznamky.poznamka-21", "2004/650", "paragraf-53.odsek-1.pismeno-g"), ("poznamky.poznamka-22", "2003/594", "paragraf-20.odsek-3")] := by decide

private noncomputable def act_2009_251_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_251_cross_anchors : crossAnchorFaults act_2009_251_lookupCross act_2009_251 = [] := by decide

private noncomputable def act_2009_252_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/601" => act_2003_601.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_252_cross_anchors : crossAnchorFaults act_2009_252_lookupCross act_2009_252 = [("paragraf-1", "2003/601", "paragraf-5.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2009_274_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1993/258" => act_1993_258.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "1998/194" => act_1998_194.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2002/282" => act_2002_282.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/190" => act_2003_190.anchorTree.checkMember anchor path
  | "2003/504" => act_2003_504.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2013/97" => act_2013_97.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_274_cross_anchors : crossAnchorFaults act_2009_274_lookupCross act_2009_274 = [("poznamky.poznamka-8", "2007/39", "paragraf-44.odsek-1.pismeno-a"), ("poznamky.poznamka-19", "2002/282", "paragraf-2.text.pismeno-c"), ("poznamky.poznamka-51", "2001/540", "paragraf-27")] := by decide

private noncomputable def act_2009_276_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2014/371" => act_2014_371.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_276_cross_anchors : crossAnchorFaults act_2009_276_lookupCross act_2009_276 = [("poznamky.poznamka-6a", "2014/371", "paragraf-72")] := by decide

private noncomputable def act_2009_286_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_286_cross_anchors : crossAnchorFaults act_2009_286_lookupCross act_2009_286 = [] := by decide

private noncomputable def act_2009_292_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_292_cross_anchors : crossAnchorFaults act_2009_292_lookupCross act_2009_292 = [] := by decide

private noncomputable def act_2009_300_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "1999/298" => act_1999_298.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2004/582" => act_2004_582.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2021/487" => act_2021_487.anchorTree.checkMember anchor path
  | _ => false
theorem act_2009_300_cross_anchors : crossAnchorFaults act_2009_300_lookupCross act_2009_300 = [] := by decide

end SkLaw
