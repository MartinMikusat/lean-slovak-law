import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard052
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard064
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard126
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard158
import SkLaw.Acts.Shard159

/-! Generated cross-anchor shard 098 (23 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2015_157_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_157_cross_anchors : crossAnchorFaults act_2015_157_lookupCross act_2015_157 = [("paragraf-1.odsek-1.pismeno-b", "2004/43", "paragraf-33.odsek-2.pismeno-a"), ("paragraf-1.odsek-1.pismeno-b", "2004/43", "paragraf-33a.odsek-2.pismeno-a"), ("paragraf-1.odsek-1.pismeno-c", "2004/43", "paragraf-33.odsek-2.pismeno-a"), ("paragraf-1.odsek-1.pismeno-c", "2004/43", "paragraf-33a.odsek-2.pismeno-a"), ("paragraf-1.odsek-1.pismeno-d", "2004/43", "paragraf-33a.odsek-2.pismeno-a"), ("paragraf-1.odsek-1.pismeno-e", "2004/43", "paragraf-33a.odsek-2.pismeno-a"), ("paragraf-1.odsek-1.pismeno-f", "2004/43", "paragraf-33.odsek-2.pismeno-a"), ("paragraf-1.odsek-1.pismeno-g", "2004/43", "paragraf-33.odsek-2.pismeno-a"), ("paragraf-1.odsek-1.pismeno-g", "2004/43", "paragraf-33a.odsek-2.pismeno-a"), ("paragraf-1.odsek-1.pismeno-h", "2004/43", "paragraf-33.odsek-2.pismeno-b"), ("paragraf-1.odsek-1.pismeno-h", "2004/43", "paragraf-33a.odsek-2.pismeno-b"), ("paragraf-1.odsek-1.pismeno-i", "2004/43", "paragraf-33.odsek-2.pismeno-b"), ("paragraf-1.odsek-1.pismeno-i", "2004/43", "paragraf-33a.odsek-2.pismeno-b"), ("paragraf-1.odsek-1.pismeno-j", "2004/43", "paragraf-33a.odsek-2.pismeno-b"), ("paragraf-1.odsek-1.pismeno-k", "2004/43", "paragraf-33a.odsek-2.pismeno-b"), ("paragraf-1.odsek-1.pismeno-l", "2004/43", "paragraf-33.odsek-2.pismeno-b"), ("paragraf-1.odsek-1.pismeno-m", "2004/43", "paragraf-33.odsek-2.pismeno-b"), ("paragraf-1.odsek-1.pismeno-m", "2004/43", "paragraf-33a.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2015_158_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_158_cross_anchors : crossAnchorFaults act_2015_158_lookupCross act_2015_158 = [] := by decide

private noncomputable def act_2015_162_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_162_cross_anchors : crossAnchorFaults act_2015_162_lookupCross act_2015_162 = [] := by decide

private noncomputable def act_2015_167_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2004/205" => act_2004_205.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2010/418" => act_2010_418.anchorTree.checkMember anchor path
  | "2011/201" => act_2011_201.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | "2013/39" => act_2013_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_167_cross_anchors : crossAnchorFaults act_2015_167_lookupCross act_2015_167 = [] := by decide

private noncomputable def act_2015_170_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/54" => act_2015_54.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_170_cross_anchors : crossAnchorFaults act_2015_170_lookupCross act_2015_170 = [] := by decide

private noncomputable def act_2015_176_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/120" => act_1993_120.anchorTree.checkMember anchor path
  | "2001/564" => act_2001_564.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_176_cross_anchors : crossAnchorFaults act_2015_176_lookupCross act_2015_176 = [("paragraf-4.odsek-3", "2005/301", "paragraf-71.odsek-2.pismeno-b")] := by decide

private noncomputable def act_2015_178_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/78" => act_2015_78.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_178_cross_anchors : crossAnchorFaults act_2015_178_lookupCross act_2015_178 = [] := by decide

private noncomputable def act_2015_179_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2014/321" => act_2014_321.anchorTree.checkMember anchor path
  | "2015/88" => act_2015_88.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_179_cross_anchors : crossAnchorFaults act_2015_179_lookupCross act_2015_179 = [] := by decide

private noncomputable def act_2015_180_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_180_cross_anchors : crossAnchorFaults act_2015_180_lookupCross act_2015_180 = [] := by decide

private noncomputable def act_2015_185_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1993/241" => act_1993_241.anchorTree.checkMember anchor path
  | "1993/300" => act_1993_300.anchorTree.checkMember anchor path
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2004/22" => act_2004_22.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2006/25" => act_2006_25.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/448" => act_2008_448.anchorTree.checkMember anchor path
  | "2009/206" => act_2009_206.anchorTree.checkMember anchor path
  | "2009/317" => act_2009_317.anchorTree.checkMember anchor path
  | "2015/126" => act_2015_126.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/40" => act_2015_40.anchorTree.checkMember anchor path
  | "2018/55" => act_2018_55.anchorTree.checkMember anchor path
  | "2024/292" => act_2024_292.anchorTree.checkMember anchor path
  | "2025/300" => act_2025_300.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_185_cross_anchors : crossAnchorFaults act_2015_185_lookupCross act_2015_185 = [("poznamky.poznamka-26a", "2004/22", "paragraf-6"), ("poznamky.poznamka-30", "2006/25", "paragraf-103")] := by decide

private noncomputable def act_2015_189_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/302" => act_2001_302.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_189_cross_anchors : crossAnchorFaults act_2015_189_lookupCross act_2015_189 = [] := by decide

private noncomputable def act_2015_198_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2006/533" => act_2006_533.anchorTree.checkMember anchor path
  | "2015/128" => act_2015_128.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_198_cross_anchors : crossAnchorFaults act_2015_198_lookupCross act_2015_198 = [] := by decide

private noncomputable def act_2015_200_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1989/21" => act_1989_21.anchorTree.checkMember anchor path
  | "2014/58" => act_2014_58.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_200_cross_anchors : crossAnchorFaults act_2015_200_lookupCross act_2015_200 = [] := by decide

private noncomputable def act_2015_220_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2007/543" => act_2007_543.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_220_cross_anchors : crossAnchorFaults act_2015_220_lookupCross act_2015_220 = [] := by decide

private noncomputable def act_2015_225_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/78" => act_2015_78.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_225_cross_anchors : crossAnchorFaults act_2015_225_lookupCross act_2015_225 = [] := by decide

private noncomputable def act_2015_227_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_227_cross_anchors : crossAnchorFaults act_2015_227_lookupCross act_2015_227 = [] := by decide

private noncomputable def act_2015_234_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | "2023/53" => act_2023_53.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_234_cross_anchors : crossAnchorFaults act_2015_234_lookupCross act_2015_234 = [] := by decide

private noncomputable def act_2015_235_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | "2023/53" => act_2023_53.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_235_cross_anchors : crossAnchorFaults act_2015_235_lookupCross act_2015_235 = [] := by decide

private noncomputable def act_2015_236_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_236_cross_anchors : crossAnchorFaults act_2015_236_lookupCross act_2015_236 = [] := by decide

private noncomputable def act_2015_243_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_243_cross_anchors : crossAnchorFaults act_2015_243_lookupCross act_2015_243 = [] := by decide

private noncomputable def act_2015_246_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_246_cross_anchors : crossAnchorFaults act_2015_246_lookupCross act_2015_246 = [] := by decide

private noncomputable def act_2015_263_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2013/319" => act_2013_319.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_263_cross_anchors : crossAnchorFaults act_2015_263_lookupCross act_2015_263 = [] := by decide

private noncomputable def act_2015_272_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/138" => act_1992_138.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1993/39" => act_1993_39.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1995/301" => act_1995_301.anchorTree.checkMember anchor path
  | "1997/147" => act_1997_147.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/473" => act_2005_473.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2008/90" => act_2008_90.anchorTree.checkMember anchor path
  | "2009/186" => act_2009_186.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2013/97" => act_2013_97.anchorTree.checkMember anchor path
  | "2015/125" => act_2015_125.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2021/368" => act_2021_368.anchorTree.checkMember anchor path
  | "2021/487" => act_2021_487.anchorTree.checkMember anchor path
  | "2022/264" => act_2022_264.anchorTree.checkMember anchor path
  | "2022/265" => act_2022_265.anchorTree.checkMember anchor path
  | "2026/29" => act_2026_29.anchorTree.checkMember anchor path
  | _ => false
theorem act_2015_272_cross_anchors : crossAnchorFaults act_2015_272_lookupCross act_2015_272 = [("poznamky.poznamka-1a", "2008/245", "paragraf-27.odsek-6"), ("poznamky.poznamka-2a", "2008/245", "paragraf-27.odsek-6")] := by decide

end SkLaw
