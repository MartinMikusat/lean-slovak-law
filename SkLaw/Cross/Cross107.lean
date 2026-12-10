import SkLaw.Basic
import SkLaw.Acts.Shard021
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard051
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard077
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard100
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard115
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard120
import SkLaw.Acts.Shard121
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard131
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard151
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard155
import SkLaw.Acts.Shard156
import SkLaw.Acts.Shard157
import SkLaw.Acts.Shard159
import SkLaw.Acts.Shard160

/-! Generated cross-anchor shard 107 (25 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2017_243_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2000/146" => act_2000_146.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/435" => act_2001_435.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2003/552" => act_2003_552.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/176" => act_2004_176.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2007/517" => act_2007_517.anchorTree.checkMember anchor path
  | "2009/506" => act_2009_506.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2015/126" => act_2015_126.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2015/423" => act_2015_423.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_243_cross_anchors : crossAnchorFaults act_2017_243_lookupCross act_2017_243 = [] := by decide

private noncomputable def act_2017_245_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/440" => act_2015_440.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_245_cross_anchors : crossAnchorFaults act_2017_245_lookupCross act_2017_245 = [] := by decide

private noncomputable def act_2017_251_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_251_cross_anchors : crossAnchorFaults act_2017_251_lookupCross act_2017_251 = [] := by decide

private noncomputable def act_2017_261_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_261_cross_anchors : crossAnchorFaults act_2017_261_lookupCross act_2017_261 = [] := by decide

private noncomputable def act_2017_273_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/491" => act_2001_491.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_273_cross_anchors : crossAnchorFaults act_2017_273_lookupCross act_2017_273 = [] := by decide

private noncomputable def act_2017_274_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "2003/548" => act_2003_548.anchorTree.checkMember anchor path
  | "2004/437" => act_2004_437.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_274_cross_anchors : crossAnchorFaults act_2017_274_lookupCross act_2017_274 = [] := by decide

private noncomputable def act_2017_280_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1998/144" => act_1998_144.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/491" => act_2001_491.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/504" => act_2003_504.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2014/292" => act_2014_292.anchorTree.checkMember anchor path
  | "2014/374" => act_2014_374.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2015/358" => act_2015_358.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2022/435" => act_2022_435.anchorTree.checkMember anchor path
  | "2022/436" => act_2022_436.anchorTree.checkMember anchor path
  | "2023/120" => act_2023_120.anchorTree.checkMember anchor path
  | "2023/165" => act_2023_165.anchorTree.checkMember anchor path
  | "2023/277" => act_2023_277.anchorTree.checkMember anchor path
  | "2023/3" => act_2023_3.anchorTree.checkMember anchor path
  | "2024/247" => act_2024_247.anchorTree.checkMember anchor path
  | "2024/91" => act_2024_91.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_280_cross_anchors : crossAnchorFaults act_2017_280_lookupCross act_2017_280 = [] := by decide

private noncomputable def act_2017_285_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_285_cross_anchors : crossAnchorFaults act_2017_285_lookupCross act_2017_285 = [] := by decide

private noncomputable def act_2017_298_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/85" => act_1990_85.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_298_cross_anchors : crossAnchorFaults act_2017_298_lookupCross act_2017_298 = [] := by decide

private noncomputable def act_2017_301_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2017/274" => act_2017_274.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_301_cross_anchors : crossAnchorFaults act_2017_301_lookupCross act_2017_301 = [] := by decide

private noncomputable def act_2017_325_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2005/538" => act_2005_538.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_325_cross_anchors : crossAnchorFaults act_2017_325_lookupCross act_2017_325 = [] := by decide

private noncomputable def act_2017_333_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/111" => act_1990_111.anchorTree.checkMember anchor path
  | "1991/2" => act_1991_2.anchorTree.checkMember anchor path
  | "1998/73" => act_1998_73.anchorTree.checkMember anchor path
  | "2001/315" => act_2001_315.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2003/553" => act_2003_553.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_333_cross_anchors : crossAnchorFaults act_2017_333_lookupCross act_2017_333 = [("poznamky.poznamka-12", "2015/281", "paragraf-157.odsek-8"), ("poznamky.poznamka-13", "2015/281", "paragraf-157.odsek-8")] := by decide

private noncomputable def act_2017_346_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_346_cross_anchors : crossAnchorFaults act_2017_346_lookupCross act_2017_346 = [] := by decide

private noncomputable def act_2017_347_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_347_cross_anchors : crossAnchorFaults act_2017_347_lookupCross act_2017_347 = [] := by decide

private noncomputable def act_2017_349_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | _ => false
theorem act_2017_349_cross_anchors : crossAnchorFaults act_2017_349_lookupCross act_2017_349 = [] := by decide

private noncomputable def act_2018_11_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_11_cross_anchors : crossAnchorFaults act_2018_11_lookupCross act_2018_11 = [] := by decide

private noncomputable def act_2018_17_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/145" => act_1995_145.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2015/272" => act_2015_272.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_17_cross_anchors : crossAnchorFaults act_2018_17_lookupCross act_2018_17 = [] := by decide

private noncomputable def act_2018_18_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1996/350" => act_1996_350.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/395" => act_2002_395.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2015/281" => act_2015_281.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | "2026/167" => act_2026_167.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_18_cross_anchors : crossAnchorFaults act_2018_18_lookupCross act_2018_18 = [] := by decide

private noncomputable def act_2018_20_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_20_cross_anchors : crossAnchorFaults act_2018_20_lookupCross act_2018_20 = [] := by decide

private noncomputable def act_2018_22_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/576" => act_2004_576.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_22_cross_anchors : crossAnchorFaults act_2018_22_lookupCross act_2018_22 = [] := by decide

private noncomputable def act_2018_30_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2015/422" => act_2015_422.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_30_cross_anchors : crossAnchorFaults act_2018_30_lookupCross act_2018_30 = [] := by decide

private noncomputable def act_2018_39_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2009/186" => act_2009_186.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_39_cross_anchors : crossAnchorFaults act_2018_39_lookupCross act_2018_39 = [] := by decide

private noncomputable def act_2018_55_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1961/135" => act_1961_135.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2015/400" => act_2015_400.anchorTree.checkMember anchor path
  | "2018/56" => act_2018_56.anchorTree.checkMember anchor path
  | "2018/60" => act_2018_60.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_55_cross_anchors : crossAnchorFaults act_2018_55_lookupCross act_2018_55 = [] := by decide

private noncomputable def act_2018_56_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1988/51" => act_1988_51.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | "2002/128" => act_2002_128.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2006/125" => act_2006_125.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2009/513" => act_2009_513.anchorTree.checkMember anchor path
  | "2010/529" => act_2010_529.anchorTree.checkMember anchor path
  | "2011/254" => act_2011_254.anchorTree.checkMember anchor path
  | "2011/362" => act_2011_362.anchorTree.checkMember anchor path
  | "2012/251" => act_2012_251.anchorTree.checkMember anchor path
  | "2012/78" => act_2012_78.anchorTree.checkMember anchor path
  | "2013/153" => act_2013_153.anchorTree.checkMember anchor path
  | "2013/402" => act_2013_402.anchorTree.checkMember anchor path
  | "2014/10" => act_2014_10.anchorTree.checkMember anchor path
  | "2014/321" => act_2014_321.anchorTree.checkMember anchor path
  | "2015/235" => act_2015_235.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2015/70" => act_2015_70.anchorTree.checkMember anchor path
  | "2016/77" => act_2016_77.anchorTree.checkMember anchor path
  | "2018/157" => act_2018_157.anchorTree.checkMember anchor path
  | "2018/55" => act_2018_55.anchorTree.checkMember anchor path
  | "2018/69" => act_2018_69.anchorTree.checkMember anchor path
  | "2022/264" => act_2022_264.anchorTree.checkMember anchor path
  | "2022/351" => act_2022_351.anchorTree.checkMember anchor path
  | "2023/53" => act_2023_53.anchorTree.checkMember anchor path
  | "2025/83" => act_2025_83.anchorTree.checkMember anchor path
  | "2026/89" => act_2026_89.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_56_cross_anchors : crossAnchorFaults act_2018_56_lookupCross act_2018_56 = [] := by decide

private noncomputable def act_2018_57_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2005/82" => act_2005_82.anchorTree.checkMember anchor path
  | "2007/306" => act_2007_306.anchorTree.checkMember anchor path
  | "2015/358" => act_2015_358.anchorTree.checkMember anchor path
  | "2016/91" => act_2016_91.anchorTree.checkMember anchor path
  | _ => false
theorem act_2018_57_cross_anchors : crossAnchorFaults act_2018_57_lookupCross act_2018_57 = [] := by decide

end SkLaw
