import SkLaw.Basic
import SkLaw.Acts.Shard006
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard050
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard052
import SkLaw.Acts.Shard053
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard102
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard108
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard140
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157

/-! Generated cross-anchor shard 039 (22 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2002_49_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2001/302" => act_2001_302.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2009/206" => act_2009_206.anchorTree.checkMember anchor path
  | "2009/207" => act_2009_207.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_49_cross_anchors : crossAnchorFaults act_2002_49_lookupCross act_2002_49 = [] := by decide

private noncomputable def act_2002_50_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/44" => act_1988_44.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_50_cross_anchors : crossAnchorFaults act_2002_50_lookupCross act_2002_50 = [] := by decide

private noncomputable def act_2002_54_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_54_cross_anchors : crossAnchorFaults act_2002_54_lookupCross act_2002_54 = [("frontmatter", "2000/435", "paragraf-56.odsek-9")] := by decide

private noncomputable def act_2002_55_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1996/221" => act_1996_221.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_55_cross_anchors : crossAnchorFaults act_2002_55_lookupCross act_2002_55 = [] := by decide

private noncomputable def act_2002_93_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_93_cross_anchors : crossAnchorFaults act_2002_93_lookupCross act_2002_93 = [("frontmatter", "2001/566", "paragraf-102.odsek-5")] := by decide

private noncomputable def act_2002_100_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/280" => act_2000_280.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_100_cross_anchors : crossAnchorFaults act_2002_100_lookupCross act_2002_100 = [] := by decide

private noncomputable def act_2002_105_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1946/255" => act_1946_255.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_105_cross_anchors : crossAnchorFaults act_2002_105_lookupCross act_2002_105 = [] := by decide

private noncomputable def act_2002_117_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1989/21" => act_1989_21.anchorTree.checkMember anchor path
  | "1989/29" => act_1989_29.anchorTree.checkMember anchor path
  | "1989/50" => act_1989_50.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_117_cross_anchors : crossAnchorFaults act_2002_117_lookupCross act_2002_117 = [] := by decide

private noncomputable def act_2002_121_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2004/94" => act_2004_94.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2006/453" => act_2006_453.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_121_cross_anchors : crossAnchorFaults act_2002_121_lookupCross act_2002_121 = [("poznamky.poznamka-6c", "2006/453", "paragraf-35.odsek-4.pismeno-f")] := by decide

private noncomputable def act_2002_123_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_123_cross_anchors : crossAnchorFaults act_2002_123_lookupCross act_2002_123 = [] := by decide

private noncomputable def act_2002_128_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2003/190" => act_2003_190.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | "2024/108" => act_2024_108.anchorTree.checkMember anchor path
  | "2025/83" => act_2025_83.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_128_cross_anchors : crossAnchorFaults act_2002_128_lookupCross act_2002_128 = [] := by decide

private noncomputable def act_2002_129_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1996/222" => act_1996_222.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2001/314" => act_2001_314.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2003/525" => act_2003_525.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/579" => act_2004_579.anchorTree.checkMember anchor path
  | "2010/526" => act_2010_526.anchorTree.checkMember anchor path
  | "2010/7" => act_2010_7.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2021/452" => act_2021_452.anchorTree.checkMember anchor path
  | "2025/150" => act_2025_150.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_129_cross_anchors : crossAnchorFaults act_2002_129_lookupCross act_2002_129 = [("poznamky.poznamka-4", "1996/222", "paragraf-5.odsek-3"), ("poznamky.poznamka-4", "1996/222", "paragraf-6"), ("poznamky.poznamka-27a", "2017/55", "paragraf-38.odsek-11.pismeno-b")] := by decide

private noncomputable def act_2002_133_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2000/146" => act_2000_146.anchorTree.checkMember anchor path
  | "2001/435" => act_2001_435.anchorTree.checkMember anchor path
  | "2002/151" => act_2002_151.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/517" => act_2007_517.anchorTree.checkMember anchor path
  | "2007/569" => act_2007_569.anchorTree.checkMember anchor path
  | "2008/528" => act_2008_528.anchorTree.checkMember anchor path
  | "2009/506" => act_2009_506.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | "2017/243" => act_2017_243.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_133_cross_anchors : crossAnchorFaults act_2002_133_lookupCross act_2002_133 = [] := by decide

private noncomputable def act_2002_151_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1992/17" => act_1992_17.anchorTree.checkMember anchor path
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2002/128" => act_2002_128.anchorTree.checkMember anchor path
  | "2002/129" => act_2002_129.anchorTree.checkMember anchor path
  | "2004/364" => act_2004_364.anchorTree.checkMember anchor path
  | "2005/271" => act_2005_271.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2006/125" => act_2006_125.anchorTree.checkMember anchor path
  | "2006/184" => act_2006_184.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_151_cross_anchors : crossAnchorFaults act_2002_151_lookupCross act_2002_151 = [("poznamky.poznamka-8", "1995/152", "paragraf-9.odsek-6")] := by decide

private noncomputable def act_2002_177_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_177_cross_anchors : crossAnchorFaults act_2002_177_lookupCross act_2002_177 = [] := by decide

private noncomputable def act_2002_185_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/120" => act_1993_120.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2003/548" => act_2003_548.anchorTree.checkMember anchor path
  | "2003/586" => act_2003_586.anchorTree.checkMember anchor path
  | "2004/757" => act_2004_757.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2008/583" => act_2008_583.anchorTree.checkMember anchor path
  | "2021/432" => act_2021_432.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_185_cross_anchors : crossAnchorFaults act_2002_185_lookupCross act_2002_185 = [] := by decide

private noncomputable def act_2002_210_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_210_cross_anchors : crossAnchorFaults act_2002_210_lookupCross act_2002_210 = [] := by decide

private noncomputable def act_2002_223_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2001/435" => act_2001_435.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_223_cross_anchors : crossAnchorFaults act_2002_223_lookupCross act_2002_223 = [] := by decide

private noncomputable def act_2002_244_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/429" => act_2002_429.anchorTree.checkMember anchor path
  | "2008/92" => act_2008_92.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_244_cross_anchors : crossAnchorFaults act_2002_244_lookupCross act_2002_244 = [] := by decide

private noncomputable def act_2002_274_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_274_cross_anchors : crossAnchorFaults act_2002_274_lookupCross act_2002_274 = [] := by decide

private noncomputable def act_2002_282_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2008/447" => act_2008_447.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_282_cross_anchors : crossAnchorFaults act_2002_282_lookupCross act_2002_282 = [] := by decide

private noncomputable def act_2002_283_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2000/385" => act_2000_385.anchorTree.checkMember anchor path
  | "2001/154" => act_2001_154.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/577" => act_2004_577.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | "2011/503" => act_2011_503.anchorTree.checkMember anchor path
  | "2018/106" => act_2018_106.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | _ => false
theorem act_2002_283_cross_anchors : crossAnchorFaults act_2002_283_lookupCross act_2002_283 = [("poznamky.poznamka-14e", "2003/553", "paragraf-23"), ("poznamky.poznamka-20", "1991/455", "prilohy.priloha-priloha_c_3_k_zakonu_c_455_1991_zb_v_zneni_neskorsich_predpisov.oznacenie"), ("poznamky.poznamka-21", "2001/154", "paragraf-9.odsek-6")] := by decide

end SkLaw
