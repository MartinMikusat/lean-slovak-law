import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard028
import SkLaw.Acts.Shard031
import SkLaw.Acts.Shard039
import SkLaw.Acts.Shard040
import SkLaw.Acts.Shard049
import SkLaw.Acts.Shard053
import SkLaw.Acts.Shard054
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard059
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
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard114
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 020 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1991_259_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/185" => act_1991_185.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_259_cross_anchors : crossAnchorFaults act_1991_259_lookupCross act_1991_259 = [] := by decide

private noncomputable def act_1991_260_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/425" => act_1990_425.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_260_cross_anchors : crossAnchorFaults act_1991_260_lookupCross act_1991_260 = [] := by decide

private noncomputable def act_1991_276_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1970/100" => act_1970_100.anchorTree.checkMember anchor path
  | "1990/576" => act_1990_576.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_276_cross_anchors : crossAnchorFaults act_1991_276_lookupCross act_1991_276 = [] := by decide

private noncomputable def act_1991_282_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1977/96" => act_1977_96.anchorTree.checkMember anchor path
  | "1990/200" => act_1990_200.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_282_cross_anchors : crossAnchorFaults act_1991_282_lookupCross act_1991_282 = [] := by decide

private noncomputable def act_1991_283_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1989/187" => act_1989_187.anchorTree.checkMember anchor path
  | "1989/37" => act_1989_37.anchorTree.checkMember anchor path
  | "1990/200" => act_1990_200.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_283_cross_anchors : crossAnchorFaults act_1991_283_lookupCross act_1991_283 = [] := by decide

private noncomputable def act_1991_284_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_284_cross_anchors : crossAnchorFaults act_1991_284_lookupCross act_1991_284 = [] := by decide

private noncomputable def act_1991_291_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/435" => act_1990_435.anchorTree.checkMember anchor path
  | "1990/564" => act_1990_564.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_291_cross_anchors : crossAnchorFaults act_1991_291_lookupCross act_1991_291 = [] := by decide

private noncomputable def act_1991_292_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/564" => act_1990_564.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_292_cross_anchors : crossAnchorFaults act_1991_292_lookupCross act_1991_292 = [] := by decide

private noncomputable def act_1991_308_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/84" => act_1990_84.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_308_cross_anchors : crossAnchorFaults act_1991_308_lookupCross act_1991_308 = [] := by decide

private noncomputable def act_1991_319_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1968/143" => act_1968_143.anchorTree.checkMember anchor path
  | "1991/87" => act_1991_87.anchorTree.checkMember anchor path
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "2003/514" => act_2003_514.anchorTree.checkMember anchor path
  | "2015/375" => act_2015_375.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_319_cross_anchors : crossAnchorFaults act_1991_319_lookupCross act_1991_319 = [] := by decide

private noncomputable def act_1991_320_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1968/143" => act_1968_143.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_320_cross_anchors : crossAnchorFaults act_1991_320_lookupCross act_1991_320 = [] := by decide

private noncomputable def act_1991_324_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_324_cross_anchors : crossAnchorFaults act_1991_324_lookupCross act_1991_324 = [] := by decide

private noncomputable def act_1991_330_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1995/180" => act_1995_180.anchorTree.checkMember anchor path
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1997/64" => act_1997_64.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/503" => act_2003_503.anchorTree.checkMember anchor path
  | "2003/504" => act_2003_504.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2007/103" => act_2007_103.anchorTree.checkMember anchor path
  | "2009/313" => act_2009_313.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2009/66" => act_2009_66.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2010/443" => act_2010_443.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2013/58" => act_2013_58.anchorTree.checkMember anchor path
  | "2013/97" => act_2013_97.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_330_cross_anchors : crossAnchorFaults act_1991_330_lookupCross act_1991_330 = [("poznamky.poznamka-5bc", "2004/220", "paragraf-9.odsek-4.pismeno-a"), ("poznamky.poznamka-6am", "2013/58", "prilohy.priloha-priloha_c_2_k_nariadeniu_vlady_c_58_2013_z_z"), ("poznamky.poznamka-13aa", "1990/111", "paragraf-15.odsek-1.pismeno-b"), ("poznamky.poznamka-14", "1964/40", "paragraf-406"), ("poznamky.poznamka-23f", "2022/200", "paragraf-5.odsek-1.pismeno-w")] := by decide

private noncomputable def act_1991_331_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/527" => act_1990_527.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_331_cross_anchors : crossAnchorFaults act_1991_331_lookupCross act_1991_331 = [] := by decide

private noncomputable def act_1991_347_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1969/2" => act_1969_2.anchorTree.checkMember anchor path
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1990/367" => act_1990_367.anchorTree.checkMember anchor path
  | "1990/425" => act_1990_425.anchorTree.checkMember anchor path
  | "1991/20" => act_1991_20.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_347_cross_anchors : crossAnchorFaults act_1991_347_lookupCross act_1991_347 = [] := by decide

private noncomputable def act_1991_353_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/564" => act_1990_564.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_353_cross_anchors : crossAnchorFaults act_1991_353_lookupCross act_1991_353 = [] := by decide

private noncomputable def act_1991_354_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/564" => act_1990_564.anchorTree.checkMember anchor path
  | "1991/291" => act_1991_291.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_354_cross_anchors : crossAnchorFaults act_1991_354_lookupCross act_1991_354 = [] := by decide

private noncomputable def act_1991_367_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1968/143" => act_1968_143.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_367_cross_anchors : crossAnchorFaults act_1991_367_lookupCross act_1991_367 = [] := by decide

private noncomputable def act_1991_376_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1987/10" => act_1987_10.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_376_cross_anchors : crossAnchorFaults act_1991_376_lookupCross act_1991_376 = [] := by decide

private noncomputable def act_1991_385_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/564" => act_1990_564.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_385_cross_anchors : crossAnchorFaults act_1991_385_lookupCross act_1991_385 = [] := by decide

private noncomputable def act_1991_391_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/87" => act_1991_87.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_391_cross_anchors : crossAnchorFaults act_1991_391_lookupCross act_1991_391 = [] := by decide

private noncomputable def act_1991_392_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/319" => act_1991_319.anchorTree.checkMember anchor path
  | "1991/87" => act_1991_87.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_392_cross_anchors : crossAnchorFaults act_1991_392_lookupCross act_1991_392 = [] := by decide

private noncomputable def act_1991_393_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/367" => act_1990_367.anchorTree.checkMember anchor path
  | "1991/265" => act_1991_265.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_393_cross_anchors : crossAnchorFaults act_1991_393_lookupCross act_1991_393 = [] := by decide

private noncomputable def act_1991_394_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/242" => act_1991_242.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_394_cross_anchors : crossAnchorFaults act_1991_394_lookupCross act_1991_394 = [] := by decide

private noncomputable def act_1991_399_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1978/76" => act_1978_76.anchorTree.checkMember anchor path
  | "1990/564" => act_1990_564.anchorTree.checkMember anchor path
  | "1991/291" => act_1991_291.anchorTree.checkMember anchor path
  | "1991/354" => act_1991_354.anchorTree.checkMember anchor path
  | _ => false
theorem act_1991_399_cross_anchors : crossAnchorFaults act_1991_399_lookupCross act_1991_399 = [] := by decide

end SkLaw
