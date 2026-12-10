import SkLaw.Basic
import SkLaw.Acts.Shard023
import SkLaw.Acts.Shard024
import SkLaw.Acts.Shard026
import SkLaw.Acts.Shard056
import SkLaw.Acts.Shard058
import SkLaw.Acts.Shard060
import SkLaw.Acts.Shard061
import SkLaw.Acts.Shard062
import SkLaw.Acts.Shard065
import SkLaw.Acts.Shard067
import SkLaw.Acts.Shard068
import SkLaw.Acts.Shard069
import SkLaw.Acts.Shard070
import SkLaw.Acts.Shard071
import SkLaw.Acts.Shard073
import SkLaw.Acts.Shard074
import SkLaw.Acts.Shard075
import SkLaw.Acts.Shard076
import SkLaw.Acts.Shard078
import SkLaw.Acts.Shard079
import SkLaw.Acts.Shard080
import SkLaw.Acts.Shard081
import SkLaw.Acts.Shard082
import SkLaw.Acts.Shard083
import SkLaw.Acts.Shard085
import SkLaw.Acts.Shard086
import SkLaw.Acts.Shard087
import SkLaw.Acts.Shard089
import SkLaw.Acts.Shard090
import SkLaw.Acts.Shard091
import SkLaw.Acts.Shard092
import SkLaw.Acts.Shard093
import SkLaw.Acts.Shard094
import SkLaw.Acts.Shard095
import SkLaw.Acts.Shard096
import SkLaw.Acts.Shard099
import SkLaw.Acts.Shard101
import SkLaw.Acts.Shard103
import SkLaw.Acts.Shard104
import SkLaw.Acts.Shard105
import SkLaw.Acts.Shard107
import SkLaw.Acts.Shard109
import SkLaw.Acts.Shard111
import SkLaw.Acts.Shard113
import SkLaw.Acts.Shard118
import SkLaw.Acts.Shard119
import SkLaw.Acts.Shard122
import SkLaw.Acts.Shard124
import SkLaw.Acts.Shard127
import SkLaw.Acts.Shard128
import SkLaw.Acts.Shard132
import SkLaw.Acts.Shard133
import SkLaw.Acts.Shard134
import SkLaw.Acts.Shard135
import SkLaw.Acts.Shard136
import SkLaw.Acts.Shard138
import SkLaw.Acts.Shard139
import SkLaw.Acts.Shard143
import SkLaw.Acts.Shard145
import SkLaw.Acts.Shard149
import SkLaw.Acts.Shard152
import SkLaw.Acts.Shard153
import SkLaw.Acts.Shard156

/-! Generated cross-anchor shard 051 (22 instruments). Do not edit by hand. -/

set_option maxRecDepth 16384
set_option maxHeartbeats 1000000

namespace SkLaw

private noncomputable def act_2004_410_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/328" => act_2002_328.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_410_cross_anchors : crossAnchorFaults act_2004_410_lookupCross act_2004_410 = [] := by decide

private noncomputable def act_2004_417_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_417_cross_anchors : crossAnchorFaults act_2004_417_lookupCross act_2004_417 = [] := by decide

private noncomputable def act_2004_420_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1963/97" => act_1963_97.anchorTree.checkMember anchor path
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1992/323" => act_1992_323.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2003/586" => act_2003_586.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_420_cross_anchors : crossAnchorFaults act_2004_420_lookupCross act_2004_420 = [] := by decide

private noncomputable def act_2004_437_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_437_cross_anchors : crossAnchorFaults act_2004_437_lookupCross act_2004_437 = [] := by decide

private noncomputable def act_2004_438_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_438_cross_anchors : crossAnchorFaults act_2004_438_lookupCross act_2004_438 = [] := by decide

private noncomputable def act_2004_442_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/455" => act_1991_455.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2007/39" => act_2007_39.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | "2015/422" => act_2015_422.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_442_cross_anchors : crossAnchorFaults act_2004_442_lookupCross act_2004_442 = [("poznamky.poznamka-6", "2002/488", "paragraf-12"), ("poznamky.poznamka-8", "2002/488", "paragraf-4.odsek-1")] := by decide

private noncomputable def act_2004_448_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_448_cross_anchors : crossAnchorFaults act_2004_448_lookupCross act_2004_448 = [] := by decide

private noncomputable def act_2004_455_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/321" => act_2002_321.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_455_cross_anchors : crossAnchorFaults act_2004_455_lookupCross act_2004_455 = [] := by decide

private noncomputable def act_2004_462_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/525" => act_2003_525.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_462_cross_anchors : crossAnchorFaults act_2004_462_lookupCross act_2004_462 = [] := by decide

private noncomputable def act_2004_466_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_466_cross_anchors : crossAnchorFaults act_2004_466_lookupCross act_2004_466 = [] := by decide

private noncomputable def act_2004_485_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2003/600" => act_2003_600.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_485_cross_anchors : crossAnchorFaults act_2004_485_lookupCross act_2004_485 = [] := by decide

private noncomputable def act_2004_488_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_488_cross_anchors : crossAnchorFaults act_2004_488_lookupCross act_2004_488 = [] := by decide

private noncomputable def act_2004_491_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/283" => act_2002_283.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_491_cross_anchors : crossAnchorFaults act_2004_491_lookupCross act_2004_491 = [] := by decide

private noncomputable def act_2004_492_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/330" => act_1991_330.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1991/92" => act_1991_92.anchorTree.checkMember anchor path
  | "1995/233" => act_1995_233.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "2000/338" => act_2000_338.anchorTree.checkMember anchor path
  | "2000/435" => act_2000_435.anchorTree.checkMember anchor path
  | "2001/566" => act_2001_566.anchorTree.checkMember anchor path
  | "2004/382" => act_2004_382.anchorTree.checkMember anchor path
  | "2004/582" => act_2004_582.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_492_cross_anchors : crossAnchorFaults act_2004_492_lookupCross act_2004_492 = [("frontmatter", "1991/513", "paragraf-218ja"), ("frontmatter", "1991/513", "paragraf-218jb"), ("frontmatter", "2004/382", "paragraf-17.odsek-3.pismeno-c"), ("frontmatter", "2004/382", "paragraf-17.odsek-3.pismeno-d")] := by decide

private noncomputable def act_2004_508_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/220" => act_2004_220.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_508_cross_anchors : crossAnchorFaults act_2004_508_lookupCross act_2004_508 = [] := by decide

private noncomputable def act_2004_523_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "1993/171" => act_1993_171.anchorTree.checkMember anchor path
  | "1993/278" => act_1993_278.anchorTree.checkMember anchor path
  | "1993/46" => act_1993_46.anchorTree.checkMember anchor path
  | "1995/180" => act_1995_180.anchorTree.checkMember anchor path
  | "2000/211" => act_2000_211.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2001/540" => act_2001_540.anchorTree.checkMember anchor path
  | "2002/227" => act_2002_227.anchorTree.checkMember anchor path
  | "2002/291" => act_2002_291.anchorTree.checkMember anchor path
  | "2002/319" => act_2002_319.anchorTree.checkMember anchor path
  | "2002/387" => act_2002_387.anchorTree.checkMember anchor path
  | "2002/431" => act_2002_431.anchorTree.checkMember anchor path
  | "2002/544" => act_2002_544.anchorTree.checkMember anchor path
  | "2003/461" => act_2003_461.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2004/199" => act_2004_199.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/222" => act_2004_222.anchorTree.checkMember anchor path
  | "2004/384" => act_2004_384.anchorTree.checkMember anchor path
  | "2004/578" => act_2004_578.anchorTree.checkMember anchor path
  | "2004/580" => act_2004_580.anchorTree.checkMember anchor path
  | "2004/581" => act_2004_581.anchorTree.checkMember anchor path
  | "2004/583" => act_2004_583.anchorTree.checkMember anchor path
  | "2004/587" => act_2004_587.anchorTree.checkMember anchor path
  | "2005/172" => act_2005_172.anchorTree.checkMember anchor path
  | "2005/474" => act_2005_474.anchorTree.checkMember anchor path
  | "2005/475" => act_2005_475.anchorTree.checkMember anchor path
  | "2005/82" => act_2005_82.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2006/25" => act_2006_25.anchorTree.checkMember anchor path
  | "2007/543" => act_2007_543.anchorTree.checkMember anchor path
  | "2008/245" => act_2008_245.anchorTree.checkMember anchor path
  | "2008/528" => act_2008_528.anchorTree.checkMember anchor path
  | "2010/7" => act_2010_7.anchorTree.checkMember anchor path
  | "2011/493" => act_2011_493.anchorTree.checkMember anchor path
  | "2012/396" => act_2012_396.anchorTree.checkMember anchor path
  | "2014/292" => act_2014_292.anchorTree.checkMember anchor path
  | "2015/323" => act_2015_323.anchorTree.checkMember anchor path
  | "2015/343" => act_2015_343.anchorTree.checkMember anchor path
  | "2015/357" => act_2015_357.anchorTree.checkMember anchor path
  | "2015/375" => act_2015_375.anchorTree.checkMember anchor path
  | "2015/400" => act_2015_400.anchorTree.checkMember anchor path
  | "2016/315" => act_2016_315.anchorTree.checkMember anchor path
  | "2016/91" => act_2016_91.anchorTree.checkMember anchor path
  | "2019/95" => act_2019_95.anchorTree.checkMember anchor path
  | "2020/78" => act_2020_78.anchorTree.checkMember anchor path
  | "2022/121" => act_2022_121.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_523_cross_anchors : crossAnchorFaults act_2004_523_lookupCross act_2004_523 = [("poznamky.poznamka-14ca", "2005/82", "paragraf-2.odsek-5"), ("poznamky.poznamka-22aa", "2006/25", "paragraf-36"), ("poznamky.poznamka-48a", "1993/278", "paragraf-6a")] := by decide

private noncomputable def act_2004_530_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/157" => act_1964_157.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_530_cross_anchors : crossAnchorFaults act_2004_530_lookupCross act_2004_530 = [] := by decide

private noncomputable def act_2004_534_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2002/19" => act_2002_19.anchorTree.checkMember anchor path
  | "2002/488" => act_2002_488.anchorTree.checkMember anchor path
  | "2003/292" => act_2003_292.anchorTree.checkMember anchor path
  | "2003/293" => act_2003_293.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_534_cross_anchors : crossAnchorFaults act_2004_534_lookupCross act_2004_534 = [("frontmatter", "2002/488", "paragraf-3.odsek-2"), ("poznamky.poznamka-1", "2002/488", "paragraf-2"), ("poznamky.poznamka-4", "2002/488", "paragraf-3.odsek-1"), ("poznamky.poznamka-7", "2002/488", "paragraf-33"), ("poznamky.poznamka-8", "2002/488", "paragraf-33.odsek-5.pismeno-a"), ("poznamky.poznamka-9", "2002/488", "paragraf-6"), ("poznamky.poznamka-16", "2002/488", "paragraf-10.odsek-9"), ("poznamky.poznamka-18", "2002/488", "paragraf-42"), ("poznamky.poznamka-25", "2002/488", "paragraf-24.odsek-2.pismeno-b"), ("poznamky.poznamka-27", "2002/488", "paragraf-8"), ("poznamky.poznamka-28", "2002/488", "paragraf-43"), ("poznamky.poznamka-28", "2002/488", "paragraf-45"), ("poznamky.poznamka-31", "2002/488", "paragraf-24.odsek-2.pismeno-a"), ("poznamky.poznamka-33", "2002/488", "paragraf-17"), ("poznamky.poznamka-34", "2002/488", "paragraf-4.odsek-3"), ("poznamky.poznamka-1~1", "2002/488", "paragraf-3.odsek-1"), ("poznamky.poznamka-1~2", "2002/488", "paragraf-3.odsek-1")] := by decide

private noncomputable def act_2004_541_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1964/40" => act_1964_40.anchorTree.checkMember anchor path
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1990/372" => act_1990_372.anchorTree.checkMember anchor path
  | "1992/460" => act_1992_460.anchorTree.checkMember anchor path
  | "1994/42" => act_1994_42.anchorTree.checkMember anchor path
  | "1995/270" => act_1995_270.anchorTree.checkMember anchor path
  | "1996/10" => act_1996_10.anchorTree.checkMember anchor path
  | "1998/143" => act_1998_143.anchorTree.checkMember anchor path
  | "1998/253" => act_1998_253.anchorTree.checkMember anchor path
  | "2004/215" => act_2004_215.anchorTree.checkMember anchor path
  | "2004/656" => act_2004_656.anchorTree.checkMember anchor path
  | "2005/473" => act_2005_473.anchorTree.checkMember anchor path
  | "2006/24" => act_2006_24.anchorTree.checkMember anchor path
  | "2006/51" => act_2006_51.anchorTree.checkMember anchor path
  | "2006/533" => act_2006_533.anchorTree.checkMember anchor path
  | "2007/21" => act_2007_21.anchorTree.checkMember anchor path
  | "2007/355" => act_2007_355.anchorTree.checkMember anchor path
  | "2009/461" => act_2009_461.anchorTree.checkMember anchor path
  | "2011/404" => act_2011_404.anchorTree.checkMember anchor path
  | "2013/305" => act_2013_305.anchorTree.checkMember anchor path
  | "2015/422" => act_2015_422.anchorTree.checkMember anchor path
  | "2015/54" => act_2015_54.anchorTree.checkMember anchor path
  | "2018/18" => act_2018_18.anchorTree.checkMember anchor path
  | "2018/69" => act_2018_69.anchorTree.checkMember anchor path
  | "2018/87" => act_2018_87.anchorTree.checkMember anchor path
  | "2023/146" => act_2023_146.anchorTree.checkMember anchor path
  | "2023/192" => act_2023_192.anchorTree.checkMember anchor path
  | "2025/25" => act_2025_25.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_541_cross_anchors : crossAnchorFaults act_2004_541_lookupCross act_2004_541 = [("poznamky.poznamka-1a", "2007/355", "paragraf-2.odsek-2.pismeno-o"), ("poznamky.poznamka-1aaa", "2007/355", "paragraf-2.odsek-2.pismeno-u"), ("poznamky.poznamka-1ac", "2007/355", "paragraf-2.odsek-2.pismeno-l"), ("poznamky.poznamka-1ad", "2007/355", "paragraf-2.odsek-2.pismeno-t"), ("poznamky.poznamka-10", "2004/656", "paragraf-5.odsek-1"), ("poznamky.poznamka-18", "2007/21", "paragraf-9.odsek-6.pismeno-c"), ("poznamky.poznamka-18", "2007/21", "paragraf-13.odsek-4.pismeno-c"), ("poznamky.poznamka-18", "2007/21", "paragraf-20.odsek-3.pismeno-b"), ("poznamky.poznamka-20a", "2007/355", "paragraf-2.odsek-2.pismeno-m"), ("poznamky.poznamka-20f", "2007/355", "paragraf-45.odsek-2.pismeno-i"), ("poznamky.poznamka-20f", "2007/355", "paragraf-45.odsek-3.pismeno-d")] := by decide

private noncomputable def act_2004_562_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2001/311" => act_2001_311.anchorTree.checkMember anchor path
  | "2023/309" => act_2023_309.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_562_cross_anchors : crossAnchorFaults act_2004_562_lookupCross act_2004_562 = [("poznamky.poznamka-19", "1991/513", "paragraf-68.odsek-8")] := by decide

private noncomputable def act_2004_564_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "2004/523" => act_2004_523.anchorTree.checkMember anchor path
  | "2011/493" => act_2011_493.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_564_cross_anchors : crossAnchorFaults act_2004_564_lookupCross act_2004_564 = [] := by decide

private noncomputable def act_2004_572_lookupCross (iri anchor : String) (path : Option (List Bool)) : Bool := match iri with
  | "1967/71" => act_1967_71.anchorTree.checkMember anchor path
  | "1991/513" => act_1991_513.anchorTree.checkMember anchor path
  | "2003/245" => act_2003_245.anchorTree.checkMember anchor path
  | "2003/595" => act_2003_595.anchorTree.checkMember anchor path
  | "2010/136" => act_2010_136.anchorTree.checkMember anchor path
  | _ => false
theorem act_2004_572_cross_anchors : crossAnchorFaults act_2004_572_lookupCross act_2004_572 = [("poznamky.poznamka-4c", "2003/595", "paragraf-51b")] := by decide

end SkLaw
