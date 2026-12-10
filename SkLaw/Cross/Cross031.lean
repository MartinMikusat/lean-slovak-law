import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard055
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard057
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard059
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard063
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard072
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard088
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard097
import SkLaw.Acts.Shard098
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard106
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard110
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard112
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard117
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard123
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard125
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard129
import SkLaw.Acts.Shard130
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard137
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard141
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard144
import SkLaw.Acts.Shard146
import SkLaw.Acts.Shard147
import SkLaw.Acts.Shard148
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard150
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 031 (19 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_1995_162_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1995/180" => act_1995_180.anchorTree.checkMember anchor path
  | "2002/49" => act_2002_49.anchorTree.checkMember anchor path
  | "2002/527" => act_2002_527.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2005/8" => act_2005_8.anchorTree.checkMember anchor path
  | "2010/3" => act_2010_3.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_1995_162_cross_anchors : crossAnchorFaults act_1995_162_lookupCross act_1995_162 = [("poznamky.poznamka-3", "1992/323", "paragraf-63"), ("poznamky.poznamka-20", "1991/455", "prilohy.priloha-priloha_c_2_zakona_c_455_1991_zb.oznacenie")] := by decide

private noncomputable def act_1995_180_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/138" => act_1991_138.anchorTree.checkMember anchor path
  | "1991/229" => act_1991_229.anchorTree.checkMember anchor path
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "1992/293" => act_1992_293.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2000/136" => act_2000_136.anchorTree.checkMember anchor path
  | "2002/543" => act_2002_543.anchorTree.checkMember anchor path
  | "2003/503" => act_2003_503.anchorTree.checkMember anchor path
  | "2003/504" => act_2003_504.anchorTree.checkMember anchor path
  | "2005/271" => act_2005_271.anchorTree.checkMember anchor path
  | "2005/326" => act_2005_326.anchorTree.checkMember anchor path
  | "2006/184" => act_2006_184.anchorTree.checkMember anchor path
  | "2006/597" => act_2006_597.anchorTree.checkMember anchor path
  | "2009/202" => act_2009_202.anchorTree.checkMember anchor path
  | "2009/313" => act_2009_313.anchorTree.checkMember anchor path
  | "2011/405" => act_2011_405.anchorTree.checkMember anchor path
  | "2013/387" => act_2013_387.anchorTree.checkMember anchor path
  | "2013/97" => act_2013_97.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2020/282" => act_2020_282.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_1995_180_cross_anchors : crossAnchorFaults act_1995_180_lookupCross act_1995_180 = [("poznamky.poznamka-22", "1991/330", "paragraf-16.odsek-3"), ("poznamky.poznamka-26", "1992/323", "paragraf-63"), ("poznamky.poznamka-27", "1992/293", "paragraf-2"), ("poznamky.poznamka-47", "1991/330", "paragraf-34.odsek-3.pismeno-a")] := by decide

private noncomputable def act_1995_198_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1995/141" => act_1995_141.anchorTree.checkMember anchor path
  | _ => false
theorem act_1995_198_cross_anchors : crossAnchorFaults act_1995_198_lookupCross act_1995_198 = [] := by decide

private noncomputable def act_1995_215_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1999/298" => act_1999_298.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2022/200" => act_2022_200.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_1995_215_cross_anchors : crossAnchorFaults act_1995_215_lookupCross act_1995_215 = [] := by decide

private noncomputable def act_1995_219_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1995/141" => act_1995_141.anchorTree.checkMember anchor path
  | _ => false
theorem act_1995_219_cross_anchors : crossAnchorFaults act_1995_219_lookupCross act_1995_219 = [] := by decide

private noncomputable def act_1995_220_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1995/141" => act_1995_141.anchorTree.checkMember anchor path
  | _ => false
theorem act_1995_220_cross_anchors : crossAnchorFaults act_1995_220_lookupCross act_1995_220 = [] := by decide

private noncomputable def act_1995_221_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1995/141" => act_1995_141.anchorTree.checkMember anchor path
  | _ => false
theorem act_1995_221_cross_anchors : crossAnchorFaults act_1995_221_lookupCross act_1995_221 = [] := by decide

private noncomputable def act_1995_233_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1963/97" => act_1963_97.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1990/105" => act_1990_105.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1992/71" => act_1992_71.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "2001/153" => act_2001_153.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/65" => act_2001_65.anchorTree.checkMember anchor path
  | "2002/244" => act_2002_244.anchorTree.checkMember anchor path
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2004/541" => act_2004_541.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/655" => act_2004_655.anchorTree.checkMember anchor path
  | "2004/657" => act_2004_657.anchorTree.checkMember anchor path
  | "2004/757" => act_2004_757.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | "2005/305" => act_2005_305.anchorTree.checkMember anchor path
  | "2005/36" => act_2005_36.anchorTree.checkMember anchor path
  | "2005/7" => act_2005_7.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | "2008/201" => act_2008_201.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2009/466" => act_2009_466.anchorTree.checkMember anchor path
  | "2009/563" => act_2009_563.anchorTree.checkMember anchor path
  | "2009/8" => act_2009_8.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2014/374" => act_2014_374.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2015/79" => act_2015_79.anchorTree.checkMember anchor path
  | "2019/233" => act_2019_233.anchorTree.checkMember anchor path
  | "2021/432" => act_2021_432.anchorTree.checkMember anchor path
  | _ => false
theorem act_1995_233_cross_anchors : crossAnchorFaults act_1995_233_lookupCross act_1995_233 = [("poznamky.poznamka-3f", "2001/65", "paragraf-7.odsek-2"), ("poznamky.poznamka-7dc", "2004/757", "paragraf-82k")] := by decide

private noncomputable def act_1995_270_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/369" => act_1990_369.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1993/300" => act_1993_300.anchorTree.checkMember anchor path
  | "1995/152" => act_1995_152.anchorTree.checkMember anchor path
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1995/215" => act_1995_215.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1999/184" => act_1999_184.anchorTree.checkMember anchor path
  | "2001/147" => act_2001_147.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2005/301" => act_2005_301.anchorTree.checkMember anchor path
  | "2007/343" => act_2007_343.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2022/264" => act_2022_264.anchorTree.checkMember anchor path
  | _ => false
theorem act_1995_270_cross_anchors : crossAnchorFaults act_1995_270_lookupCross act_1995_270 = [("poznamky.poznamka-11a", "2007/343", "paragraf-17.odsek-5")] := by decide

private noncomputable def act_1995_301_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1994/154" => act_1994_154.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2013/153" => act_2013_153.anchorTree.checkMember anchor path
  | "2018/177" => act_2018_177.anchorTree.checkMember anchor path
  | _ => false
theorem act_1995_301_cross_anchors : crossAnchorFaults act_1995_301_lookupCross act_1995_301 = [] := by decide

private noncomputable def act_1995_304_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/530" => act_1990_530.anchorTree.checkMember anchor path
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | _ => false
theorem act_1995_304_cross_anchors : crossAnchorFaults act_1995_304_lookupCross act_1995_304 = [("poznamky.poznamka-3", "1991/92", "paragraf-23")] := by decide

private noncomputable def act_1996_10_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/575" => act_2001_575.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2008/528" => act_2008_528.anchorTree.checkMember anchor path
  | "2014/292" => act_2014_292.anchorTree.checkMember anchor path
  | "2015/323" => act_2015_323.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | _ => false
theorem act_1996_10_cross_anchors : crossAnchorFaults act_1996_10_lookupCross act_1996_10 = [] := by decide

private noncomputable def act_1996_18_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "2001/491" => act_2001_491.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2007/659" => act_2007_659.anchorTree.checkMember anchor path
  | "2011/260" => act_2011_260.anchorTree.checkMember anchor path
  | "2011/324" => act_2011_324.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2021/187" => act_2021_187.anchorTree.checkMember anchor path
  | _ => false
theorem act_1996_18_cross_anchors : crossAnchorFaults act_1996_18_lookupCross act_1996_18 = [("poznamky.poznamka-9", "2001/491", "paragraf-6.odsek-2"), ("poznamky.poznamka-19aaaa", "2004/222", "prilohy.priloha-priloha_c_7_k_zakonu_c_222_2004_z_z_v_zneni_zakona_c_656_2006_z_z"), ("poznamky.poznamka-25", "2004/222", "prilohy.priloha-priloha_c_7_k_zakonu_c_222_2004_z_z_v_zneni_zakona_c_656_2006_z_z")] := by decide

private noncomputable def act_1996_47_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | _ => false
theorem act_1996_47_cross_anchors : crossAnchorFaults act_1996_47_lookupCross act_1996_47 = [] := by decide

private noncomputable def act_1996_85_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1995/162" => act_1995_162.anchorTree.checkMember anchor path
  | "1995/180" => act_1995_180.anchorTree.checkMember anchor path
  | _ => false
theorem act_1996_85_cross_anchors : crossAnchorFaults act_1996_85_lookupCross act_1996_85 = [] := by decide

private noncomputable def act_1996_87_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1996/18" => act_1996_18.anchorTree.checkMember anchor path
  | _ => false
theorem act_1996_87_cross_anchors : crossAnchorFaults act_1996_87_lookupCross act_1996_87 = [] := by decide

private noncomputable def act_1996_88_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1996/18" => act_1996_18.anchorTree.checkMember anchor path
  | _ => false
theorem act_1996_88_cross_anchors : crossAnchorFaults act_1996_88_lookupCross act_1996_88 = [] := by decide

private noncomputable def act_1996_118_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1964/47" => act_1964_47.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/83" => act_1990_83.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/310" => act_1992_310.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "1992/566" => act_1992_566.anchorTree.checkMember anchor path
  | "1993/182" => act_1993_182.anchorTree.checkMember anchor path
  | "1995/301" => act_1995_301.anchorTree.checkMember anchor path
  | "1995/87" => act_1995_87.anchorTree.checkMember anchor path
  | "1996/222" => act_1996_222.anchorTree.checkMember anchor path
  | "1997/147" => act_1997_147.anchorTree.checkMember anchor path
  | "1997/213" => act_1997_213.anchorTree.checkMember anchor path
  | "2001/483" => act_2001_483.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2002/34" => act_2002_34.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2002/510" => act_2002_510.anchorTree.checkMember anchor path
  | "2004/43" => act_2004_43.anchorTree.checkMember anchor path
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2004/650" => act_2004_650.anchorTree.checkMember anchor path
  | "2008/297" => act_2008_297.anchorTree.checkMember anchor path
  | "2009/492" => act_2009_492.anchorTree.checkMember anchor path
  | "2015/160" => act_2015_160.anchorTree.checkMember anchor path
  | "2015/161" => act_2015_161.anchorTree.checkMember anchor path
  | "2015/162" => act_2015_162.anchorTree.checkMember anchor path
  | "2017/55" => act_2017_55.anchorTree.checkMember anchor path
  | _ => false
theorem act_1996_118_cross_anchors : crossAnchorFaults act_1996_118_lookupCross act_1996_118 = [("poznamky.poznamka-3", "1992/323", "paragraf-70.odsek-2"), ("poznamky.poznamka-7aa", "2002/34", "paragraf-10"), ("poznamky.poznamka-7aa", "1996/222", "paragraf-5"), ("poznamky.poznamka-7c", "2001/566", "paragraf-99.odsek-3.pismeno-h"), ("poznamky.poznamka-9a", "2002/510", "paragraf-77.odsek-2"), ("poznamky.poznamka-17a", "1991/513", "paragraf-28")] := by decide

private noncomputable def act_1996_125_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1990/119" => act_1990_119.anchorTree.checkMember anchor path
  | "1991/319" => act_1991_319.anchorTree.checkMember anchor path
  | "2002/553" => act_2002_553.anchorTree.checkMember anchor path
  | "2005/300" => act_2005_300.anchorTree.checkMember anchor path
  | _ => false
theorem act_1996_125_cross_anchors : crossAnchorFaults act_1996_125_lookupCross act_1996_125 = [] := by decide

end SkLaw
