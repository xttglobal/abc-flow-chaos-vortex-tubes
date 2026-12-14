/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ExitScalarInitial
import ABCFlow.ExitScalarOldPrefixes
import ABCFlow.ExitAdjacentReducedStep62
import ABCFlow.ExitPositionEvent
import ABCFlow.N0EventCells.L1Right0
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 128000000
namespace ABCFlow.ExitAdjacentScalar0
open ScalarPositionStep ExitScalarAssembly QuadraticStepCertificate
def newRow0 : RationalVector := ![(-1174886355909861 : ℚ) / 68719476736, (-8942070685827917 : ℚ) / 34359738368, (147939439522647341 : ℚ) / 1099511627776]
def newI0 : RationalInterval := oldI48
def newRow1 : RationalVector := ![(-2513931154864397 : ℚ) / 137438953472, (-69407199737567827 : ℚ) / 274877906944, (37663619170140003 : ℚ) / 274877906944]
def newI1 : RationalInterval := ⟨(-2395374591 : ℚ) / 1099511627776, (2395374423 : ℚ) / 1099511627776⟩
def newRow2 : RationalVector := ![(-21951286013977905 : ℚ) / 1099511627776, (-34067646358100715 : ℚ) / 137438953472, (18270382015016901 : ℚ) / 137438953472]
def newI2 : RationalInterval := ⟨(-2423745085 : ℚ) / 1099511627776, (605936229 : ℚ) / 274877906944⟩
def newRow3 : RationalVector := ![(-24325327837867767 : ℚ) / 1099511627776, (-270834398614183321 : ℚ) / 1099511627776, (63908550518518247 : ℚ) / 549755813888]
def newI3 : RationalInterval := ⟨(-2447402685 : ℚ) / 1099511627776, (2447402515 : ℚ) / 1099511627776⟩
def newRow4 : RationalVector := ![(-3404545091408959 : ℚ) / 137438953472, (-62276314482043521 : ℚ) / 274877906944, (55980441728248139 : ℚ) / 549755813888]
def newI4 : RationalInterval := ⟨(-1233019769 : ℚ) / 549755813888, (308254921 : ℚ) / 137438953472⟩
def newRow5 : RationalVector := ![(-30677522582658899 : ℚ) / 1099511627776, (-108840166864641075 : ℚ) / 549755813888, (1541668970216811 : ℚ) / 17179869184]
def newI5 : RationalInterval := ⟨(-1240068501 : ℚ) / 549755813888, (19376069 : ℚ) / 8589934592⟩
def newRow6 : RationalVector := ![(-16908087187927 : ℚ) / 536870912, (-192530563923715477 : ℚ) / 1099511627776, (21970138198715895 : ℚ) / 274877906944]
def newI6 : RationalInterval := ⟨(-2490570869 : ℚ) / 1099511627776, (2490570699 : ℚ) / 1099511627776⟩
def newRow7 : RationalVector := ![(-39048614370938907 : ℚ) / 1099511627776, (-43017070947899155 : ℚ) / 274877906944, (79382849356851181 : ℚ) / 1099511627776]
def newI7 : RationalInterval := ⟨(-2498174597 : ℚ) / 1099511627776, (2498174427 : ℚ) / 1099511627776⟩
def newRow8 : RationalVector := ![(-2742729601662455 : ℚ) / 68719476736, (-155596079080890513 : ℚ) / 1099511627776, (72809342769903317 : ℚ) / 1099511627776]
def newI8 : RationalInterval := ⟨(-1251883895 : ℚ) / 549755813888, (625941905 : ℚ) / 274877906944⟩
def newRow9 : RationalVector := ![(-24178040338718379 : ℚ) / 549755813888, (-143015787033742669 : ℚ) / 1099511627776, (33831209894858933 : ℚ) / 549755813888]
def newI9 : RationalInterval := ⟨(-2507962171 : ℚ) / 1099511627776, (2507962001 : ℚ) / 1099511627776⟩
def newRow10 : RationalVector := ![(-52303592331505283 : ℚ) / 1099511627776, (-2104120106859185 : ℚ) / 17179869184, (14327452241561745 : ℚ) / 274877906944]
def newI10 : RationalInterval := ⟨(-1255617829 : ℚ) / 549755813888, (2511235487 : ℚ) / 1099511627776⟩
def newRow11 : RationalVector := ![(-55513963628957013 : ℚ) / 1099511627776, (-16398075966169851 : ℚ) / 137438953472, (46644572034859823 : ℚ) / 1099511627776]
def newI11 : RationalInterval := ⟨(-2513899239 : ℚ) / 1099511627776, (628474767 : ℚ) / 274877906944⟩
def newRow12 : RationalVector := ![(-28835754306014051 : ℚ) / 549755813888, (-66695235701583669 : ℚ) / 549755813888, (35997329501880549 : ℚ) / 1099511627776]
def newI12 : RationalInterval := ⟨(-2516172331 : ℚ) / 1099511627776, (19657595 : ℚ) / 8589934592⟩
def newRow13 : RationalVector := ![(-29275515178911625 : ℚ) / 549755813888, (-142065089677004379 : ℚ) / 1099511627776, (24300888185967647 : ℚ) / 1099511627776]
def newI13 : RationalInterval := ⟨(-629553351 : ℚ) / 274877906944, (2518213233 : ℚ) / 1099511627776⟩
def newRow14 : RationalVector := ![(-29034259308082361 : ℚ) / 549755813888, (-157697263339955357 : ℚ) / 1099511627776, (2629053284363805 : ℚ) / 274877906944]
def newI14 : RationalInterval := ⟨(-1260072389 : ℚ) / 549755813888, (2520144607 : ℚ) / 1099511627776⟩
def newRow15 : RationalVector := ![(-14074365474132221 : ℚ) / 274877906944, (-180165308261799149 : ℚ) / 1099511627776, (-6410838448090517 : ℚ) / 1099511627776]
def newI15 : RationalInterval := ⟨(-2522072161 : ℚ) / 1099511627776, (1261035995 : ℚ) / 549755813888⟩
def newRow16 : RationalVector := ![(-53444441155884065 : ℚ) / 1099511627776, (-25530938457649967 : ℚ) / 137438953472, (-6890965397005187 : ℚ) / 274877906944]
def newI16 : RationalInterval := ⟨(-2524160931 : ℚ) / 1099511627776, (315520095 : ℚ) / 137438953472⟩
def newRow17 : RationalVector := ![(-47379397847535059 : ℚ) / 1099511627776, (-13347975344404545 : ℚ) / 68719476736, (-13510089034517989 : ℚ) / 274877906944]
def newI17 : RationalInterval := ⟨(-2526862973 : ℚ) / 1099511627776, (1263431401 : ℚ) / 549755813888⟩
def newRow18 : RationalVector := ![(-10413139954755809 : ℚ) / 274877906944, (-28471861061002951 : ℚ) / 137438953472, (-21725727747045609 : ℚ) / 274877906944]
def newI18 : RationalInterval := ⟨(-2530468717 : ℚ) / 1099511627776, (1265234273 : ℚ) / 549755813888⟩
def newRow19 : RationalVector := ![(-18433968124293529 : ℚ) / 549755813888, (-245925502791268109 : ℚ) / 1099511627776, (-127092310471143589 : ℚ) / 1099511627776]
def newI19 : RationalInterval := ⟨(-1267798519 : ℚ) / 549755813888, (2535596867 : ℚ) / 1099511627776⟩
def newRow20 : RationalVector := ![(-16382482395168023 : ℚ) / 549755813888, (-267455085126954863 : ℚ) / 1099511627776, (-43824125429309335 : ℚ) / 274877906944]
def newI20 : RationalInterval := ⟨(-317889409 : ℚ) / 137438953472, (2543115101 : ℚ) / 1099511627776⟩
def newRow21 : RationalVector := ![(-7294988202960423 : ℚ) / 274877906944, (-292021731649210607 : ℚ) / 1099511627776, (-231768457127072957 : ℚ) / 1099511627776]
def newI21 : RationalInterval := ⟨(-2554205325 : ℚ) / 1099511627776, (1277102577 : ℚ) / 549755813888⟩
def newRow22 : RationalVector := ![(-26008390297849103 : ℚ) / 1099511627776, (-319369544882823691 : ℚ) / 1099511627776, (-148043787156071737 : ℚ) / 549755813888]
def newI22 : RationalInterval := ⟨(-1285160957 : ℚ) / 549755813888, (2570321743 : ℚ) / 1099511627776⟩
def newRow23 : RationalVector := ![(-23183717054047051 : ℚ) / 1099511627776, (-349202264317569923 : ℚ) / 1099511627776, (-91717202857547163 : ℚ) / 274877906944]
def newI23 : RationalInterval := ⟨(-2593752917 : ℚ) / 1099511627776, (1296876373 : ℚ) / 549755813888⟩
def newRow24 : RationalVector := ![(-10332269149973559 : ℚ) / 549755813888, (-381069194214872943 : ℚ) / 1099511627776, (-441450812793298233 : ℚ) / 1099511627776]
def newI24 : RationalInterval := ⟨(-2627810831 : ℚ) / 1099511627776, (656952665 : ℚ) / 274877906944⟩
def newRow25 : RationalVector := ![(-18426391495518587 : ℚ) / 1099511627776, (-103569556640077477 : ℚ) / 274877906944, (-515651373101946205 : ℚ) / 1099511627776]
def newI25 : RationalInterval := ⟨(-1338484015 : ℚ) / 549755813888, (2676967859 : ℚ) / 1099511627776⟩
def newRow26 : RationalVector := ![(-8228042499553195 : ℚ) / 549755813888, (-447810393194261913 : ℚ) / 1099511627776, (-583773986652603375 : ℚ) / 1099511627776]
def newI26 : RationalInterval := ⟨(-42920951 : ℚ) / 17179869184, (2746940693 : ℚ) / 1099511627776⟩
def newRow27 : RationalVector := ![(-14747599450141483 : ℚ) / 1099511627776, (-58601095034570073 : ℚ) / 137438953472, (-319582789730651889 : ℚ) / 549755813888]
def newI27 : RationalInterval := ⟨(-2844418735 : ℚ) / 1099511627776, (711104641 : ℚ) / 274877906944⟩
def newRow28 : RationalVector := ![(-6649530848203675 : ℚ) / 549755813888, (-493786570457399703 : ℚ) / 1099511627776, (-168919491259905523 : ℚ) / 274877906944]
def newI28 : RationalInterval := ⟨(-2976086771 : ℚ) / 1099511627776, (2976086601 : ℚ) / 1099511627776⟩
def newRow29 : RationalVector := ![(-3027643797673605 : ℚ) / 274877906944, (-261794579263785685 : ℚ) / 549755813888, (-345090525116431033 : ℚ) / 549755813888]
def newI29 : RationalInterval := ⟨(-1573292031 : ℚ) / 549755813888, (786645973 : ℚ) / 274877906944⟩
def newRow30 : RationalVector := ![(-11182812583962097 : ℚ) / 1099511627776, (-558840597427776859 : ℚ) / 1099511627776, (-685576181531603921 : ℚ) / 1099511627776]
def newI30 : RationalInterval := ⟨(-209713133 : ℚ) / 68719476736, (1677704979 : ℚ) / 549755813888⟩
def newRow31 : RationalVector := ![(-10516298559736313 : ℚ) / 1099511627776, (-72534447138336841 : ℚ) / 137438953472, (-336310713581737467 : ℚ) / 549755813888]
def newI31 : RationalInterval := ⟨(-898442957 : ℚ) / 274877906944, (1796885829 : ℚ) / 549755813888⟩
def newRow32 : RationalVector := ![(-157988709996277 : ℚ) / 17179869184, (-148681010903771141 : ℚ) / 274877906944, (-83525804006360787 : ℚ) / 137438953472]
def newI32 : RationalInterval := ⟨(-3844898139 : ℚ) / 1099511627776, (1922448985 : ℚ) / 549755813888⟩
def newRow33 : RationalVector := ![(-4984005817691481 : ℚ) / 549755813888, (-605998994503831237 : ℚ) / 1099511627776, (-689077192655716589 : ℚ) / 1099511627776]
def newI33 : RationalInterval := ⟨(-4085864243 : ℚ) / 1099511627776, (4085864073 : ℚ) / 1099511627776⟩
def newRow34 : RationalVector := ![(-1260915584854161 : ℚ) / 137438953472, (-615693764031322909 : ℚ) / 1099511627776, (-743658582719768539 : ℚ) / 1099511627776]
def newI34 : RationalInterval := ⟨(-4315286333 : ℚ) / 1099511627776, (2157643081 : ℚ) / 549755813888⟩
def newRow35 : RationalVector := ![(-5235599164024275 : ℚ) / 549755813888, (-625872142151895761 : ℚ) / 1099511627776, (-413710717095964439 : ℚ) / 549755813888]
def newI35 : RationalInterval := ⟨(-2270819153 : ℚ) / 549755813888, (4541638135 : ℚ) / 1099511627776⟩
def newRow36 : RationalVector := ![(-5561624832595969 : ℚ) / 549755813888, (-139245285309028857 : ℚ) / 274877906944, (-115662025806358759 : ℚ) / 137438953472]
def newI36 : RationalInterval := ⟨(-2389143175 : ℚ) / 549755813888, (4778286179 : ℚ) / 1099511627776⟩
def newRow37 : RationalVector := ![(-12048935245843463 : ℚ) / 1099511627776, (-488692206262380911 : ℚ) / 1099511627776, (-1019161379252699153 : ℚ) / 1099511627776]
def newI37 : RationalInterval := ⟨(-5007800573 : ℚ) / 1099511627776, (2503900201 : ℚ) / 549755813888⟩
def newRow38 : RationalVector := ![(-6627671366132187 : ℚ) / 549755813888, (-444456812611206709 : ℚ) / 1099511627776, (-1081294834011947799 : ℚ) / 1099511627776]
def newI38 : RationalInterval := ⟨(-5211240313 : ℚ) / 1099511627776, (2605620071 : ℚ) / 549755813888⟩
def newRow39 : RationalVector := ![(-14750430057162761 : ℚ) / 1099511627776, (-51916212100322273 : ℚ) / 137438953472, (-126319872404467321 : ℚ) / 137438953472]
def newI39 : RationalInterval := ⟨(-2689694053 : ℚ) / 549755813888, (5379387935 : ℚ) / 1099511627776⟩
def newRow40 : RationalVector := ![(-8270777866638865 : ℚ) / 549755813888, (-99079813158592833 : ℚ) / 274877906944, (-928814092969529649 : ℚ) / 1099511627776]
def newI40 : RationalInterval := ⟨(-5511326915 : ℚ) / 1099511627776, (5511326743 : ℚ) / 1099511627776⟩
def newRow41 : RationalVector := ![(-4658278521559357 : ℚ) / 274877906944, (-96104193574558951 : ℚ) / 274877906944, (-837695940374718707 : ℚ) / 1099511627776]
def newI41 : RationalInterval := ⟨(-5611218323 : ℚ) / 1099511627776, (701402269 : ℚ) / 137438953472⟩
def newRow42 : RationalVector := ![(-21023060732210339 : ℚ) / 1099511627776, (-377685606198011295 : ℚ) / 1099511627776, (-720242523919779715 : ℚ) / 1099511627776]
def newI42 : RationalInterval := ⟨(-1421345267 : ℚ) / 274877906944, (2842690449 : ℚ) / 549755813888⟩
def newRow43 : RationalVector := ![(-5924530665269137 : ℚ) / 274877906944, (-93699873315405879 : ℚ) / 274877906944, (-149339341993259351 : ℚ) / 274877906944]
def newI43 : RationalInterval := ⟨(-1434846777 : ℚ) / 274877906944, (2869693469 : ℚ) / 549755813888⟩
def newRow44 : RationalVector := ![(-26627599498664621 : ℚ) / 1099511627776, (-187400302542283689 : ℚ) / 549755813888, (-479747735540490151 : ℚ) / 1099511627776]
def newI44 : RationalInterval := ⟨(-5778591357 : ℚ) / 1099511627776, (1444647797 : ℚ) / 274877906944⟩
def newRow45 : RationalVector := ![(-29755976254247071 : ℚ) / 1099511627776, (-376991003180383075 : ℚ) / 1099511627776, (-368182280589760991 : ℚ) / 1099511627776]
def newI45 : RationalInterval := ⟨(-181477809 : ℚ) / 34359738368, (5807289719 : ℚ) / 1099511627776⟩
def newRow46 : RationalVector := ![(-1031099905910575 : ℚ) / 34359738368, (-190468597764382829 : ℚ) / 549755813888, (-32838472582407001 : ℚ) / 137438953472]
def newI46 : RationalInterval := ⟨(-5828623611 : ℚ) / 1099511627776, (2914311721 : ℚ) / 549755813888⟩
def newRow47 : RationalVector := ![(-36218454125000459 : ℚ) / 1099511627776, (-386604539898499883 : ℚ) / 1099511627776, (-162730048487827435 : ℚ) / 1099511627776]
def newI47 : RationalInterval := ⟨(-5844835907 : ℚ) / 1099511627776, (2922417869 : ℚ) / 549755813888⟩
def newRow48 : RationalVector := ![(-39258583442312449 : ℚ) / 1099511627776, (-394658373662227461 : ℚ) / 1099511627776, (-67065898045308087 : ℚ) / 1099511627776]
def newI48 : RationalInterval := ⟨(-5857508593 : ℚ) / 1099511627776, (732188553 : ℚ) / 137438953472⟩
def newRow49 : RationalVector := ![(-20957525401354365 : ℚ) / 549755813888, (-406969042048680249 : ℚ) / 1099511627776, (13035689626529993 : ℚ) / 549755813888]
def newI49 : RationalInterval := ⟨(-2934675403 : ℚ) / 549755813888, (5869350637 : ℚ) / 1099511627776⟩
def newRow50 : RationalVector := ![(-21986494365402805 : ℚ) / 549755813888, (-427340545991589469 : ℚ) / 1099511627776, (59586663897689519 : ℚ) / 549755813888]
def newI50 : RationalInterval := ⟨(-5881269475 : ℚ) / 1099511627776, (2940634653 : ℚ) / 549755813888⟩
def newRow51 : RationalVector := ![(-45234617131674635 : ℚ) / 1099511627776, (-462492079395373387 : ℚ) / 1099511627776, (26956222967717599 : ℚ) / 137438953472]
def newI51 : RationalInterval := ⟨(-2946995647 : ℚ) / 549755813888, (5893991125 : ℚ) / 1099511627776⟩
def newRow52 : RationalVector := ![(-22778810534733727 : ℚ) / 549755813888, (-123918788524055309 : ℚ) / 274877906944, (320208996593251337 : ℚ) / 1099511627776]
def newI52 : RationalInterval := ⟨(-2954266863 : ℚ) / 549755813888, (5908533557 : ℚ) / 1099511627776⟩
def newRow53 : RationalVector := ![(-44889085842666465 : ℚ) / 1099511627776, (-223685844037262411 : ℚ) / 549755813888, (365006054871327245 : ℚ) / 1099511627776]
def newI53 : RationalInterval := ⟨(-5926653459 : ℚ) / 1099511627776, (2963326645 : ℚ) / 549755813888⟩
def newRow54 : RationalVector := ![(-10820461108608685 : ℚ) / 274877906944, (-429945645913193989 : ℚ) / 1099511627776, (401516374975637743 : ℚ) / 1099511627776]
def newI54 : RationalInterval := ⟨(-5950577633 : ℚ) / 1099511627776, (5950577463 : ℚ) / 1099511627776⟩
def newRow55 : RationalVector := ![(-40885603193064145 : ℚ) / 1099511627776, (-217024842409856763 : ℚ) / 549755813888, (220714952887779427 : ℚ) / 549755813888]
def newI55 : RationalInterval := ⟨(-5983175421 : ℚ) / 1099511627776, (5983175251 : ℚ) / 1099511627776⟩
def newRow56 : RationalVector := ![(-37915802995186813 : ℚ) / 1099511627776, (-56640812859445235 : ℚ) / 137438953472, (487863330128332023 : ℚ) / 1099511627776]
def newI56 : RationalInterval := ⟨(-1507026491 : ℚ) / 274877906944, (3014052897 : ℚ) / 549755813888⟩
def newRow57 : RationalVector := ![(-8653049624299167 : ℚ) / 274877906944, (-482259707571463607 : ℚ) / 1099511627776, (543366257838205433 : ℚ) / 1099511627776]
def newI57 : RationalInterval := ⟨(-3045097805 : ℚ) / 549755813888, (380637215 : ℚ) / 68719476736⟩
def newRow58 : RationalVector := ![(-15600564953094267 : ℚ) / 549755813888, (-258898977665383077 : ℚ) / 549755813888, (19072113889370651 : ℚ) / 34359738368]
def newI58 : RationalInterval := ⟨(-6176062099 : ℚ) / 1099511627776, (6176061929 : ℚ) / 1099511627776⟩
def newRow59 : RationalVector := ![(-27870618861914487 : ℚ) / 1099511627776, (-139307534998595765 : ℚ) / 274877906944, (345536283787074625 : ℚ) / 549755813888]
def newI59 : RationalInterval := ⟨(-6294881497 : ℚ) / 1099511627776, (6294881327 : ℚ) / 1099511627776⟩
def newRow60 : RationalVector := ![(-24760269313979119 : ℚ) / 1099511627776, (-299560012591063679 : ℚ) / 549755813888, (394089417935693647 : ℚ) / 549755813888]
def newI60 : RationalInterval := ⟨(-403699025 : ℚ) / 68719476736, (3229592115 : ℚ) / 549755813888⟩
def newRow61 : RationalVector := ![(-5490696241070809 : ℚ) / 274877906944, (-643059473032993599 : ℚ) / 1099511627776, (452205967173751403 : ℚ) / 549755813888]
def newI61 : RationalInterval := ⟨(-6685106239 : ℚ) / 1099511627776, (6685106069 : ℚ) / 1099511627776⟩
def newRow62 : RationalVector := ![(-19532122598585079 : ℚ) / 1099511627776, (-689659204699603499 : ℚ) / 1099511627776, (521580421713373133 : ℚ) / 549755813888]
def newI62 : RationalInterval := ⟨(-3495731555 : ℚ) / 549755813888, (1747865735 : ℚ) / 274877906944⟩
def newRow63 : RationalVector := ![(-883035889955658275484381729790732906999986992073 : ℚ) / 53257293709708362146151366584247972484087808, (-40227231280383430847720911395980530120879819752704768962139923248617 : ℚ) / 61401479195085731924597842784271341995223463003523126403268608, (63761163297496414057113104730415283346229593514505541522602895203359 : ℚ) / 61401479195085731924597842784271341995223463003523126403268608]
def newI63 : RationalInterval := ⟨(-3591792951 : ℚ) / 549755813888, (1795896433 : ℚ) / 274877906944⟩
theorem newGate0 : (newI0.add (defect ExitAdjacentReduced.step0 newP
    newRow1 newRow0)).Included newI1 := by decide +kernel
theorem newGate1 : (newI1.add (defect ExitAdjacentReduced.step1 newP
    newRow2 newRow1)).Included newI2 := by decide +kernel
theorem newGate2 : (newI2.add (defect ExitAdjacentReduced.step2 newP
    newRow3 newRow2)).Included newI3 := by decide +kernel
theorem newGate3 : (newI3.add (defect ExitAdjacentReduced.step3 newP
    newRow4 newRow3)).Included newI4 := by decide +kernel
theorem newGate4 : (newI4.add (defect ExitAdjacentReduced.step4 newP
    newRow5 newRow4)).Included newI5 := by decide +kernel
theorem newGate5 : (newI5.add (defect ExitAdjacentReduced.step5 newP
    newRow6 newRow5)).Included newI6 := by decide +kernel
theorem newGate6 : (newI6.add (defect ExitAdjacentReduced.step6 newP
    newRow7 newRow6)).Included newI7 := by decide +kernel
theorem newGate7 : (newI7.add (defect ExitAdjacentReduced.step7 newP
    newRow8 newRow7)).Included newI8 := by decide +kernel
theorem newGate8 : (newI8.add (defect ExitAdjacentReduced.step8 newP
    newRow9 newRow8)).Included newI9 := by decide +kernel
theorem newGate9 : (newI9.add (defect ExitAdjacentReduced.step9 newP
    newRow10 newRow9)).Included newI10 := by decide +kernel
theorem newGate10 : (newI10.add (defect ExitAdjacentReduced.step10 newP
    newRow11 newRow10)).Included newI11 := by decide +kernel
theorem newGate11 : (newI11.add (defect ExitAdjacentReduced.step11 newP
    newRow12 newRow11)).Included newI12 := by decide +kernel
theorem newGate12 : (newI12.add (defect ExitAdjacentReduced.step12 newP
    newRow13 newRow12)).Included newI13 := by decide +kernel
theorem newGate13 : (newI13.add (defect ExitAdjacentReduced.step13 newP
    newRow14 newRow13)).Included newI14 := by decide +kernel
theorem newGate14 : (newI14.add (defect ExitAdjacentReduced.step14 newP
    newRow15 newRow14)).Included newI15 := by decide +kernel
theorem newGate15 : (newI15.add (defect ExitAdjacentReduced.step15 newP
    newRow16 newRow15)).Included newI16 := by decide +kernel
theorem newGate16 : (newI16.add (defect ExitAdjacentReduced.step16 newP
    newRow17 newRow16)).Included newI17 := by decide +kernel
theorem newGate17 : (newI17.add (defect ExitAdjacentReduced.step17 newP
    newRow18 newRow17)).Included newI18 := by decide +kernel
theorem newGate18 : (newI18.add (defect ExitAdjacentReduced.step18 newP
    newRow19 newRow18)).Included newI19 := by decide +kernel
theorem newGate19 : (newI19.add (defect ExitAdjacentReduced.step19 newP
    newRow20 newRow19)).Included newI20 := by decide +kernel
theorem newGate20 : (newI20.add (defect ExitAdjacentReduced.step20 newP
    newRow21 newRow20)).Included newI21 := by decide +kernel
theorem newGate21 : (newI21.add (defect ExitAdjacentReduced.step21 newP
    newRow22 newRow21)).Included newI22 := by decide +kernel
theorem newGate22 : (newI22.add (defect ExitAdjacentReduced.step22 newP
    newRow23 newRow22)).Included newI23 := by decide +kernel
theorem newGate23 : (newI23.add (defect ExitAdjacentReduced.step23 newP
    newRow24 newRow23)).Included newI24 := by decide +kernel
theorem newGate24 : (newI24.add (defect ExitAdjacentReduced.step24 newP
    newRow25 newRow24)).Included newI25 := by decide +kernel
theorem newGate25 : (newI25.add (defect ExitAdjacentReduced.step25 newP
    newRow26 newRow25)).Included newI26 := by decide +kernel
theorem newGate26 : (newI26.add (defect ExitAdjacentReduced.step26 newP
    newRow27 newRow26)).Included newI27 := by decide +kernel
theorem newGate27 : (newI27.add (defect ExitAdjacentReduced.step27 newP
    newRow28 newRow27)).Included newI28 := by decide +kernel
theorem newGate28 : (newI28.add (defect ExitAdjacentReduced.step28 newP
    newRow29 newRow28)).Included newI29 := by decide +kernel
theorem newGate29 : (newI29.add (defect ExitAdjacentReduced.step29 newP
    newRow30 newRow29)).Included newI30 := by decide +kernel
theorem newGate30 : (newI30.add (defect ExitAdjacentReduced.step30 newP
    newRow31 newRow30)).Included newI31 := by decide +kernel
theorem newGate31 : (newI31.add (defect ExitAdjacentReduced.step31 newP
    newRow32 newRow31)).Included newI32 := by decide +kernel
theorem newGate32 : (newI32.add (defect ExitAdjacentReduced.step32 newP
    newRow33 newRow32)).Included newI33 := by decide +kernel
theorem newGate33 : (newI33.add (defect ExitAdjacentReduced.step33 newP
    newRow34 newRow33)).Included newI34 := by decide +kernel
theorem newGate34 : (newI34.add (defect ExitAdjacentReduced.step34 newP
    newRow35 newRow34)).Included newI35 := by decide +kernel
theorem newGate35 : (newI35.add (defect ExitAdjacentReduced.step35 newP
    newRow36 newRow35)).Included newI36 := by decide +kernel
theorem newGate36 : (newI36.add (defect ExitAdjacentReduced.step36 newP
    newRow37 newRow36)).Included newI37 := by decide +kernel
theorem newGate37 : (newI37.add (defect ExitAdjacentReduced.step37 newP
    newRow38 newRow37)).Included newI38 := by decide +kernel
theorem newGate38 : (newI38.add (defect ExitAdjacentReduced.step38 newP
    newRow39 newRow38)).Included newI39 := by decide +kernel
theorem newGate39 : (newI39.add (defect ExitAdjacentReduced.step39 newP
    newRow40 newRow39)).Included newI40 := by decide +kernel
theorem newGate40 : (newI40.add (defect ExitAdjacentReduced.step40 newP
    newRow41 newRow40)).Included newI41 := by decide +kernel
theorem newGate41 : (newI41.add (defect ExitAdjacentReduced.step41 newP
    newRow42 newRow41)).Included newI42 := by decide +kernel
theorem newGate42 : (newI42.add (defect ExitAdjacentReduced.step42 newP
    newRow43 newRow42)).Included newI43 := by decide +kernel
theorem newGate43 : (newI43.add (defect ExitAdjacentReduced.step43 newP
    newRow44 newRow43)).Included newI44 := by decide +kernel
theorem newGate44 : (newI44.add (defect ExitAdjacentReduced.step44 newP
    newRow45 newRow44)).Included newI45 := by decide +kernel
theorem newGate45 : (newI45.add (defect ExitAdjacentReduced.step45 newP
    newRow46 newRow45)).Included newI46 := by decide +kernel
theorem newGate46 : (newI46.add (defect ExitAdjacentReduced.step46 newP
    newRow47 newRow46)).Included newI47 := by decide +kernel
theorem newGate47 : (newI47.add (defect ExitAdjacentReduced.step47 newP
    newRow48 newRow47)).Included newI48 := by decide +kernel
theorem newGate48 : (newI48.add (defect ExitAdjacentReduced.step48 newP
    newRow49 newRow48)).Included newI49 := by decide +kernel
theorem newGate49 : (newI49.add (defect ExitAdjacentReduced.step49 newP
    newRow50 newRow49)).Included newI50 := by decide +kernel
theorem newGate50 : (newI50.add (defect ExitAdjacentReduced.step50 newP
    newRow51 newRow50)).Included newI51 := by decide +kernel
theorem newGate51 : (newI51.add (defect ExitAdjacentReduced.step51 newP
    newRow52 newRow51)).Included newI52 := by decide +kernel
theorem newGate52 : (newI52.add (defect ExitAdjacentReduced.step52 newP
    newRow53 newRow52)).Included newI53 := by decide +kernel
theorem newGate53 : (newI53.add (defect ExitAdjacentReduced.step53 newP
    newRow54 newRow53)).Included newI54 := by decide +kernel
theorem newGate54 : (newI54.add (defect ExitAdjacentReduced.step54 newP
    newRow55 newRow54)).Included newI55 := by decide +kernel
theorem newGate55 : (newI55.add (defect ExitAdjacentReduced.step55 newP
    newRow56 newRow55)).Included newI56 := by decide +kernel
theorem newGate56 : (newI56.add (defect ExitAdjacentReduced.step56 newP
    newRow57 newRow56)).Included newI57 := by decide +kernel
theorem newGate57 : (newI57.add (defect ExitAdjacentReduced.step57 newP
    newRow58 newRow57)).Included newI58 := by decide +kernel
theorem newGate58 : (newI58.add (defect ExitAdjacentReduced.step58 newP
    newRow59 newRow58)).Included newI59 := by decide +kernel
theorem newGate59 : (newI59.add (defect ExitAdjacentReduced.step59 newP
    newRow60 newRow59)).Included newI60 := by decide +kernel
theorem newGate60 : (newI60.add (defect ExitAdjacentReduced.step60 newP
    newRow61 newRow60)).Included newI61 := by decide +kernel
theorem newGate61 : (newI61.add (defect ExitAdjacentReduced.step61 newP
    newRow62 newRow61)).Included newI62 := by decide +kernel
theorem newGate62 : (newI62.add (defect ExitAdjacentReduced.step62 newP
    newRow63 newRow62)).Included newI63 := by decide +kernel
theorem newClock0 : (0 : ℚ) / 1 + ExitAdjacentReduced.step0.base.position.time =
    (1 : ℚ) / 8 := by decide +kernel
theorem newClock1 : (1 : ℚ) / 8 + ExitAdjacentReduced.step1.base.position.time =
    (1 : ℚ) / 4 := by decide +kernel
theorem newClock2 : (1 : ℚ) / 4 + ExitAdjacentReduced.step2.base.position.time =
    (3 : ℚ) / 8 := by decide +kernel
theorem newClock3 : (3 : ℚ) / 8 + ExitAdjacentReduced.step3.base.position.time =
    (1 : ℚ) / 2 := by decide +kernel
theorem newClock4 : (1 : ℚ) / 2 + ExitAdjacentReduced.step4.base.position.time =
    (5 : ℚ) / 8 := by decide +kernel
theorem newClock5 : (5 : ℚ) / 8 + ExitAdjacentReduced.step5.base.position.time =
    (3 : ℚ) / 4 := by decide +kernel
theorem newClock6 : (3 : ℚ) / 4 + ExitAdjacentReduced.step6.base.position.time =
    (7 : ℚ) / 8 := by decide +kernel
theorem newClock7 : (7 : ℚ) / 8 + ExitAdjacentReduced.step7.base.position.time =
    (1 : ℚ) / 1 := by decide +kernel
theorem newClock8 : (1 : ℚ) / 1 + ExitAdjacentReduced.step8.base.position.time =
    (9 : ℚ) / 8 := by decide +kernel
theorem newClock9 : (9 : ℚ) / 8 + ExitAdjacentReduced.step9.base.position.time =
    (5 : ℚ) / 4 := by decide +kernel
theorem newClock10 : (5 : ℚ) / 4 + ExitAdjacentReduced.step10.base.position.time =
    (11 : ℚ) / 8 := by decide +kernel
theorem newClock11 : (11 : ℚ) / 8 + ExitAdjacentReduced.step11.base.position.time =
    (3 : ℚ) / 2 := by decide +kernel
theorem newClock12 : (3 : ℚ) / 2 + ExitAdjacentReduced.step12.base.position.time =
    (13 : ℚ) / 8 := by decide +kernel
theorem newClock13 : (13 : ℚ) / 8 + ExitAdjacentReduced.step13.base.position.time =
    (7 : ℚ) / 4 := by decide +kernel
theorem newClock14 : (7 : ℚ) / 4 + ExitAdjacentReduced.step14.base.position.time =
    (15 : ℚ) / 8 := by decide +kernel
theorem newClock15 : (15 : ℚ) / 8 + ExitAdjacentReduced.step15.base.position.time =
    (2 : ℚ) / 1 := by decide +kernel
theorem newClock16 : (2 : ℚ) / 1 + ExitAdjacentReduced.step16.base.position.time =
    (17 : ℚ) / 8 := by decide +kernel
theorem newClock17 : (17 : ℚ) / 8 + ExitAdjacentReduced.step17.base.position.time =
    (9 : ℚ) / 4 := by decide +kernel
theorem newClock18 : (9 : ℚ) / 4 + ExitAdjacentReduced.step18.base.position.time =
    (19 : ℚ) / 8 := by decide +kernel
theorem newClock19 : (19 : ℚ) / 8 + ExitAdjacentReduced.step19.base.position.time =
    (5 : ℚ) / 2 := by decide +kernel
theorem newClock20 : (5 : ℚ) / 2 + ExitAdjacentReduced.step20.base.position.time =
    (21 : ℚ) / 8 := by decide +kernel
theorem newClock21 : (21 : ℚ) / 8 + ExitAdjacentReduced.step21.base.position.time =
    (11 : ℚ) / 4 := by decide +kernel
theorem newClock22 : (11 : ℚ) / 4 + ExitAdjacentReduced.step22.base.position.time =
    (23 : ℚ) / 8 := by decide +kernel
theorem newClock23 : (23 : ℚ) / 8 + ExitAdjacentReduced.step23.base.position.time =
    (3 : ℚ) / 1 := by decide +kernel
theorem newClock24 : (3 : ℚ) / 1 + ExitAdjacentReduced.step24.base.position.time =
    (25 : ℚ) / 8 := by decide +kernel
theorem newClock25 : (25 : ℚ) / 8 + ExitAdjacentReduced.step25.base.position.time =
    (13 : ℚ) / 4 := by decide +kernel
theorem newClock26 : (13 : ℚ) / 4 + ExitAdjacentReduced.step26.base.position.time =
    (27 : ℚ) / 8 := by decide +kernel
theorem newClock27 : (27 : ℚ) / 8 + ExitAdjacentReduced.step27.base.position.time =
    (7 : ℚ) / 2 := by decide +kernel
theorem newClock28 : (7 : ℚ) / 2 + ExitAdjacentReduced.step28.base.position.time =
    (29 : ℚ) / 8 := by decide +kernel
theorem newClock29 : (29 : ℚ) / 8 + ExitAdjacentReduced.step29.base.position.time =
    (15 : ℚ) / 4 := by decide +kernel
theorem newClock30 : (15 : ℚ) / 4 + ExitAdjacentReduced.step30.base.position.time =
    (31 : ℚ) / 8 := by decide +kernel
theorem newClock31 : (31 : ℚ) / 8 + ExitAdjacentReduced.step31.base.position.time =
    (4 : ℚ) / 1 := by decide +kernel
theorem newClock32 : (4 : ℚ) / 1 + ExitAdjacentReduced.step32.base.position.time =
    (33 : ℚ) / 8 := by decide +kernel
theorem newClock33 : (33 : ℚ) / 8 + ExitAdjacentReduced.step33.base.position.time =
    (17 : ℚ) / 4 := by decide +kernel
theorem newClock34 : (17 : ℚ) / 4 + ExitAdjacentReduced.step34.base.position.time =
    (35 : ℚ) / 8 := by decide +kernel
theorem newClock35 : (35 : ℚ) / 8 + ExitAdjacentReduced.step35.base.position.time =
    (9 : ℚ) / 2 := by decide +kernel
theorem newClock36 : (9 : ℚ) / 2 + ExitAdjacentReduced.step36.base.position.time =
    (37 : ℚ) / 8 := by decide +kernel
theorem newClock37 : (37 : ℚ) / 8 + ExitAdjacentReduced.step37.base.position.time =
    (19 : ℚ) / 4 := by decide +kernel
theorem newClock38 : (19 : ℚ) / 4 + ExitAdjacentReduced.step38.base.position.time =
    (39 : ℚ) / 8 := by decide +kernel
theorem newClock39 : (39 : ℚ) / 8 + ExitAdjacentReduced.step39.base.position.time =
    (5 : ℚ) / 1 := by decide +kernel
theorem newClock40 : (5 : ℚ) / 1 + ExitAdjacentReduced.step40.base.position.time =
    (41 : ℚ) / 8 := by decide +kernel
theorem newClock41 : (41 : ℚ) / 8 + ExitAdjacentReduced.step41.base.position.time =
    (21 : ℚ) / 4 := by decide +kernel
theorem newClock42 : (21 : ℚ) / 4 + ExitAdjacentReduced.step42.base.position.time =
    (43 : ℚ) / 8 := by decide +kernel
theorem newClock43 : (43 : ℚ) / 8 + ExitAdjacentReduced.step43.base.position.time =
    (11 : ℚ) / 2 := by decide +kernel
theorem newClock44 : (11 : ℚ) / 2 + ExitAdjacentReduced.step44.base.position.time =
    (45 : ℚ) / 8 := by decide +kernel
theorem newClock45 : (45 : ℚ) / 8 + ExitAdjacentReduced.step45.base.position.time =
    (23 : ℚ) / 4 := by decide +kernel
theorem newClock46 : (23 : ℚ) / 4 + ExitAdjacentReduced.step46.base.position.time =
    (47 : ℚ) / 8 := by decide +kernel
theorem newClock47 : (47 : ℚ) / 8 + ExitAdjacentReduced.step47.base.position.time =
    (6 : ℚ) / 1 := by decide +kernel
theorem newClock48 : (6 : ℚ) / 1 + ExitAdjacentReduced.step48.base.position.time =
    (49 : ℚ) / 8 := by decide +kernel
theorem newClock49 : (49 : ℚ) / 8 + ExitAdjacentReduced.step49.base.position.time =
    (25 : ℚ) / 4 := by decide +kernel
theorem newClock50 : (25 : ℚ) / 4 + ExitAdjacentReduced.step50.base.position.time =
    (51 : ℚ) / 8 := by decide +kernel
theorem newClock51 : (51 : ℚ) / 8 + ExitAdjacentReduced.step51.base.position.time =
    (13 : ℚ) / 2 := by decide +kernel
theorem newClock52 : (13 : ℚ) / 2 + ExitAdjacentReduced.step52.base.position.time =
    (53 : ℚ) / 8 := by decide +kernel
theorem newClock53 : (53 : ℚ) / 8 + ExitAdjacentReduced.step53.base.position.time =
    (27 : ℚ) / 4 := by decide +kernel
theorem newClock54 : (27 : ℚ) / 4 + ExitAdjacentReduced.step54.base.position.time =
    (55 : ℚ) / 8 := by decide +kernel
theorem newClock55 : (55 : ℚ) / 8 + ExitAdjacentReduced.step55.base.position.time =
    (7 : ℚ) / 1 := by decide +kernel
theorem newClock56 : (7 : ℚ) / 1 + ExitAdjacentReduced.step56.base.position.time =
    (57 : ℚ) / 8 := by decide +kernel
theorem newClock57 : (57 : ℚ) / 8 + ExitAdjacentReduced.step57.base.position.time =
    (29 : ℚ) / 4 := by decide +kernel
theorem newClock58 : (29 : ℚ) / 4 + ExitAdjacentReduced.step58.base.position.time =
    (59 : ℚ) / 8 := by decide +kernel
theorem newClock59 : (59 : ℚ) / 8 + ExitAdjacentReduced.step59.base.position.time =
    (15 : ℚ) / 2 := by decide +kernel
theorem newClock60 : (15 : ℚ) / 2 + ExitAdjacentReduced.step60.base.position.time =
    (61 : ℚ) / 8 := by decide +kernel
theorem newClock61 : (61 : ℚ) / 8 + ExitAdjacentReduced.step61.base.position.time =
    (31 : ℚ) / 4 := by decide +kernel
theorem newClock62 : (31 : ℚ) / 4 + ExitAdjacentReduced.step62.base.position.time =
    (262628221337193 : ℚ) / 33554432000000 := by decide +kernel
def newDuration : ℚ := (262628221337193 : ℚ) / 33554432000000


theorem newTransport {ξ : Fin 2 → ℝ} {x : Space}
    (hP : ∀ j, ξ j ∈ newP j)
    (hx : Carries ExitAdjacentReduced.state0 newRow0 newI0 ξ x) :
    Carries ExitAdjacentReduced.state63 newRow63 newI63 ξ
      (coverFlow (newDuration : ℝ) x) := by
  have h0 : Carries ExitAdjacentReduced.state0 newRow0 newI0 ξ (coverFlow (((0 : ℚ) / 1 : ℚ) : ℝ) x) := by
    simpa only [Rat.cast_div,Rat.cast_zero,Rat.cast_one,zero_div,Flow.map_zero_apply] using hx
  have h1 : Carries ExitAdjacentReduced.state1 newRow1 newI1 ξ
      (coverFlow (((1 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step0 ExitAdjacentReduced.step0_accepted
      (P := newP) (r := newRow1) (s := newRow0)
      (I := newI0) (J := newI1) (ξ := ξ) (x := x)
      newGate0 hP ((0 : ℚ) / 1) ((1 : ℚ) / 8) newClock0 h0
  have h2 : Carries ExitAdjacentReduced.state2 newRow2 newI2 ξ
      (coverFlow (((1 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step1 ExitAdjacentReduced.step1_accepted
      (P := newP) (r := newRow2) (s := newRow1)
      (I := newI1) (J := newI2) (ξ := ξ) (x := x)
      newGate1 hP ((1 : ℚ) / 8) ((1 : ℚ) / 4) newClock1 h1
  have h3 : Carries ExitAdjacentReduced.state3 newRow3 newI3 ξ
      (coverFlow (((3 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step2 ExitAdjacentReduced.step2_accepted
      (P := newP) (r := newRow3) (s := newRow2)
      (I := newI2) (J := newI3) (ξ := ξ) (x := x)
      newGate2 hP ((1 : ℚ) / 4) ((3 : ℚ) / 8) newClock2 h2
  have h4 : Carries ExitAdjacentReduced.state4 newRow4 newI4 ξ
      (coverFlow (((1 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step3 ExitAdjacentReduced.step3_accepted
      (P := newP) (r := newRow4) (s := newRow3)
      (I := newI3) (J := newI4) (ξ := ξ) (x := x)
      newGate3 hP ((3 : ℚ) / 8) ((1 : ℚ) / 2) newClock3 h3
  have h5 : Carries ExitAdjacentReduced.state5 newRow5 newI5 ξ
      (coverFlow (((5 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step4 ExitAdjacentReduced.step4_accepted
      (P := newP) (r := newRow5) (s := newRow4)
      (I := newI4) (J := newI5) (ξ := ξ) (x := x)
      newGate4 hP ((1 : ℚ) / 2) ((5 : ℚ) / 8) newClock4 h4
  have h6 : Carries ExitAdjacentReduced.state6 newRow6 newI6 ξ
      (coverFlow (((3 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step5 ExitAdjacentReduced.step5_accepted
      (P := newP) (r := newRow6) (s := newRow5)
      (I := newI5) (J := newI6) (ξ := ξ) (x := x)
      newGate5 hP ((5 : ℚ) / 8) ((3 : ℚ) / 4) newClock5 h5
  have h7 : Carries ExitAdjacentReduced.state7 newRow7 newI7 ξ
      (coverFlow (((7 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step6 ExitAdjacentReduced.step6_accepted
      (P := newP) (r := newRow7) (s := newRow6)
      (I := newI6) (J := newI7) (ξ := ξ) (x := x)
      newGate6 hP ((3 : ℚ) / 4) ((7 : ℚ) / 8) newClock6 h6
  have h8 : Carries ExitAdjacentReduced.state8 newRow8 newI8 ξ
      (coverFlow (((1 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step7 ExitAdjacentReduced.step7_accepted
      (P := newP) (r := newRow8) (s := newRow7)
      (I := newI7) (J := newI8) (ξ := ξ) (x := x)
      newGate7 hP ((7 : ℚ) / 8) ((1 : ℚ) / 1) newClock7 h7
  have h9 : Carries ExitAdjacentReduced.state9 newRow9 newI9 ξ
      (coverFlow (((9 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step8 ExitAdjacentReduced.step8_accepted
      (P := newP) (r := newRow9) (s := newRow8)
      (I := newI8) (J := newI9) (ξ := ξ) (x := x)
      newGate8 hP ((1 : ℚ) / 1) ((9 : ℚ) / 8) newClock8 h8
  have h10 : Carries ExitAdjacentReduced.state10 newRow10 newI10 ξ
      (coverFlow (((5 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step9 ExitAdjacentReduced.step9_accepted
      (P := newP) (r := newRow10) (s := newRow9)
      (I := newI9) (J := newI10) (ξ := ξ) (x := x)
      newGate9 hP ((9 : ℚ) / 8) ((5 : ℚ) / 4) newClock9 h9
  have h11 : Carries ExitAdjacentReduced.state11 newRow11 newI11 ξ
      (coverFlow (((11 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step10 ExitAdjacentReduced.step10_accepted
      (P := newP) (r := newRow11) (s := newRow10)
      (I := newI10) (J := newI11) (ξ := ξ) (x := x)
      newGate10 hP ((5 : ℚ) / 4) ((11 : ℚ) / 8) newClock10 h10
  have h12 : Carries ExitAdjacentReduced.state12 newRow12 newI12 ξ
      (coverFlow (((3 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step11 ExitAdjacentReduced.step11_accepted
      (P := newP) (r := newRow12) (s := newRow11)
      (I := newI11) (J := newI12) (ξ := ξ) (x := x)
      newGate11 hP ((11 : ℚ) / 8) ((3 : ℚ) / 2) newClock11 h11
  have h13 : Carries ExitAdjacentReduced.state13 newRow13 newI13 ξ
      (coverFlow (((13 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step12 ExitAdjacentReduced.step12_accepted
      (P := newP) (r := newRow13) (s := newRow12)
      (I := newI12) (J := newI13) (ξ := ξ) (x := x)
      newGate12 hP ((3 : ℚ) / 2) ((13 : ℚ) / 8) newClock12 h12
  have h14 : Carries ExitAdjacentReduced.state14 newRow14 newI14 ξ
      (coverFlow (((7 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step13 ExitAdjacentReduced.step13_accepted
      (P := newP) (r := newRow14) (s := newRow13)
      (I := newI13) (J := newI14) (ξ := ξ) (x := x)
      newGate13 hP ((13 : ℚ) / 8) ((7 : ℚ) / 4) newClock13 h13
  have h15 : Carries ExitAdjacentReduced.state15 newRow15 newI15 ξ
      (coverFlow (((15 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step14 ExitAdjacentReduced.step14_accepted
      (P := newP) (r := newRow15) (s := newRow14)
      (I := newI14) (J := newI15) (ξ := ξ) (x := x)
      newGate14 hP ((7 : ℚ) / 4) ((15 : ℚ) / 8) newClock14 h14
  have h16 : Carries ExitAdjacentReduced.state16 newRow16 newI16 ξ
      (coverFlow (((2 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step15 ExitAdjacentReduced.step15_accepted
      (P := newP) (r := newRow16) (s := newRow15)
      (I := newI15) (J := newI16) (ξ := ξ) (x := x)
      newGate15 hP ((15 : ℚ) / 8) ((2 : ℚ) / 1) newClock15 h15
  have h17 : Carries ExitAdjacentReduced.state17 newRow17 newI17 ξ
      (coverFlow (((17 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step16 ExitAdjacentReduced.step16_accepted
      (P := newP) (r := newRow17) (s := newRow16)
      (I := newI16) (J := newI17) (ξ := ξ) (x := x)
      newGate16 hP ((2 : ℚ) / 1) ((17 : ℚ) / 8) newClock16 h16
  have h18 : Carries ExitAdjacentReduced.state18 newRow18 newI18 ξ
      (coverFlow (((9 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step17 ExitAdjacentReduced.step17_accepted
      (P := newP) (r := newRow18) (s := newRow17)
      (I := newI17) (J := newI18) (ξ := ξ) (x := x)
      newGate17 hP ((17 : ℚ) / 8) ((9 : ℚ) / 4) newClock17 h17
  have h19 : Carries ExitAdjacentReduced.state19 newRow19 newI19 ξ
      (coverFlow (((19 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step18 ExitAdjacentReduced.step18_accepted
      (P := newP) (r := newRow19) (s := newRow18)
      (I := newI18) (J := newI19) (ξ := ξ) (x := x)
      newGate18 hP ((9 : ℚ) / 4) ((19 : ℚ) / 8) newClock18 h18
  have h20 : Carries ExitAdjacentReduced.state20 newRow20 newI20 ξ
      (coverFlow (((5 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step19 ExitAdjacentReduced.step19_accepted
      (P := newP) (r := newRow20) (s := newRow19)
      (I := newI19) (J := newI20) (ξ := ξ) (x := x)
      newGate19 hP ((19 : ℚ) / 8) ((5 : ℚ) / 2) newClock19 h19
  have h21 : Carries ExitAdjacentReduced.state21 newRow21 newI21 ξ
      (coverFlow (((21 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step20 ExitAdjacentReduced.step20_accepted
      (P := newP) (r := newRow21) (s := newRow20)
      (I := newI20) (J := newI21) (ξ := ξ) (x := x)
      newGate20 hP ((5 : ℚ) / 2) ((21 : ℚ) / 8) newClock20 h20
  have h22 : Carries ExitAdjacentReduced.state22 newRow22 newI22 ξ
      (coverFlow (((11 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step21 ExitAdjacentReduced.step21_accepted
      (P := newP) (r := newRow22) (s := newRow21)
      (I := newI21) (J := newI22) (ξ := ξ) (x := x)
      newGate21 hP ((21 : ℚ) / 8) ((11 : ℚ) / 4) newClock21 h21
  have h23 : Carries ExitAdjacentReduced.state23 newRow23 newI23 ξ
      (coverFlow (((23 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step22 ExitAdjacentReduced.step22_accepted
      (P := newP) (r := newRow23) (s := newRow22)
      (I := newI22) (J := newI23) (ξ := ξ) (x := x)
      newGate22 hP ((11 : ℚ) / 4) ((23 : ℚ) / 8) newClock22 h22
  have h24 : Carries ExitAdjacentReduced.state24 newRow24 newI24 ξ
      (coverFlow (((3 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step23 ExitAdjacentReduced.step23_accepted
      (P := newP) (r := newRow24) (s := newRow23)
      (I := newI23) (J := newI24) (ξ := ξ) (x := x)
      newGate23 hP ((23 : ℚ) / 8) ((3 : ℚ) / 1) newClock23 h23
  have h25 : Carries ExitAdjacentReduced.state25 newRow25 newI25 ξ
      (coverFlow (((25 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step24 ExitAdjacentReduced.step24_accepted
      (P := newP) (r := newRow25) (s := newRow24)
      (I := newI24) (J := newI25) (ξ := ξ) (x := x)
      newGate24 hP ((3 : ℚ) / 1) ((25 : ℚ) / 8) newClock24 h24
  have h26 : Carries ExitAdjacentReduced.state26 newRow26 newI26 ξ
      (coverFlow (((13 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step25 ExitAdjacentReduced.step25_accepted
      (P := newP) (r := newRow26) (s := newRow25)
      (I := newI25) (J := newI26) (ξ := ξ) (x := x)
      newGate25 hP ((25 : ℚ) / 8) ((13 : ℚ) / 4) newClock25 h25
  have h27 : Carries ExitAdjacentReduced.state27 newRow27 newI27 ξ
      (coverFlow (((27 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step26 ExitAdjacentReduced.step26_accepted
      (P := newP) (r := newRow27) (s := newRow26)
      (I := newI26) (J := newI27) (ξ := ξ) (x := x)
      newGate26 hP ((13 : ℚ) / 4) ((27 : ℚ) / 8) newClock26 h26
  have h28 : Carries ExitAdjacentReduced.state28 newRow28 newI28 ξ
      (coverFlow (((7 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step27 ExitAdjacentReduced.step27_accepted
      (P := newP) (r := newRow28) (s := newRow27)
      (I := newI27) (J := newI28) (ξ := ξ) (x := x)
      newGate27 hP ((27 : ℚ) / 8) ((7 : ℚ) / 2) newClock27 h27
  have h29 : Carries ExitAdjacentReduced.state29 newRow29 newI29 ξ
      (coverFlow (((29 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step28 ExitAdjacentReduced.step28_accepted
      (P := newP) (r := newRow29) (s := newRow28)
      (I := newI28) (J := newI29) (ξ := ξ) (x := x)
      newGate28 hP ((7 : ℚ) / 2) ((29 : ℚ) / 8) newClock28 h28
  have h30 : Carries ExitAdjacentReduced.state30 newRow30 newI30 ξ
      (coverFlow (((15 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step29 ExitAdjacentReduced.step29_accepted
      (P := newP) (r := newRow30) (s := newRow29)
      (I := newI29) (J := newI30) (ξ := ξ) (x := x)
      newGate29 hP ((29 : ℚ) / 8) ((15 : ℚ) / 4) newClock29 h29
  have h31 : Carries ExitAdjacentReduced.state31 newRow31 newI31 ξ
      (coverFlow (((31 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step30 ExitAdjacentReduced.step30_accepted
      (P := newP) (r := newRow31) (s := newRow30)
      (I := newI30) (J := newI31) (ξ := ξ) (x := x)
      newGate30 hP ((15 : ℚ) / 4) ((31 : ℚ) / 8) newClock30 h30
  have h32 : Carries ExitAdjacentReduced.state32 newRow32 newI32 ξ
      (coverFlow (((4 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step31 ExitAdjacentReduced.step31_accepted
      (P := newP) (r := newRow32) (s := newRow31)
      (I := newI31) (J := newI32) (ξ := ξ) (x := x)
      newGate31 hP ((31 : ℚ) / 8) ((4 : ℚ) / 1) newClock31 h31
  have h33 : Carries ExitAdjacentReduced.state33 newRow33 newI33 ξ
      (coverFlow (((33 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step32 ExitAdjacentReduced.step32_accepted
      (P := newP) (r := newRow33) (s := newRow32)
      (I := newI32) (J := newI33) (ξ := ξ) (x := x)
      newGate32 hP ((4 : ℚ) / 1) ((33 : ℚ) / 8) newClock32 h32
  have h34 : Carries ExitAdjacentReduced.state34 newRow34 newI34 ξ
      (coverFlow (((17 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step33 ExitAdjacentReduced.step33_accepted
      (P := newP) (r := newRow34) (s := newRow33)
      (I := newI33) (J := newI34) (ξ := ξ) (x := x)
      newGate33 hP ((33 : ℚ) / 8) ((17 : ℚ) / 4) newClock33 h33
  have h35 : Carries ExitAdjacentReduced.state35 newRow35 newI35 ξ
      (coverFlow (((35 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step34 ExitAdjacentReduced.step34_accepted
      (P := newP) (r := newRow35) (s := newRow34)
      (I := newI34) (J := newI35) (ξ := ξ) (x := x)
      newGate34 hP ((17 : ℚ) / 4) ((35 : ℚ) / 8) newClock34 h34
  have h36 : Carries ExitAdjacentReduced.state36 newRow36 newI36 ξ
      (coverFlow (((9 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step35 ExitAdjacentReduced.step35_accepted
      (P := newP) (r := newRow36) (s := newRow35)
      (I := newI35) (J := newI36) (ξ := ξ) (x := x)
      newGate35 hP ((35 : ℚ) / 8) ((9 : ℚ) / 2) newClock35 h35
  have h37 : Carries ExitAdjacentReduced.state37 newRow37 newI37 ξ
      (coverFlow (((37 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step36 ExitAdjacentReduced.step36_accepted
      (P := newP) (r := newRow37) (s := newRow36)
      (I := newI36) (J := newI37) (ξ := ξ) (x := x)
      newGate36 hP ((9 : ℚ) / 2) ((37 : ℚ) / 8) newClock36 h36
  have h38 : Carries ExitAdjacentReduced.state38 newRow38 newI38 ξ
      (coverFlow (((19 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step37 ExitAdjacentReduced.step37_accepted
      (P := newP) (r := newRow38) (s := newRow37)
      (I := newI37) (J := newI38) (ξ := ξ) (x := x)
      newGate37 hP ((37 : ℚ) / 8) ((19 : ℚ) / 4) newClock37 h37
  have h39 : Carries ExitAdjacentReduced.state39 newRow39 newI39 ξ
      (coverFlow (((39 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step38 ExitAdjacentReduced.step38_accepted
      (P := newP) (r := newRow39) (s := newRow38)
      (I := newI38) (J := newI39) (ξ := ξ) (x := x)
      newGate38 hP ((19 : ℚ) / 4) ((39 : ℚ) / 8) newClock38 h38
  have h40 : Carries ExitAdjacentReduced.state40 newRow40 newI40 ξ
      (coverFlow (((5 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step39 ExitAdjacentReduced.step39_accepted
      (P := newP) (r := newRow40) (s := newRow39)
      (I := newI39) (J := newI40) (ξ := ξ) (x := x)
      newGate39 hP ((39 : ℚ) / 8) ((5 : ℚ) / 1) newClock39 h39
  have h41 : Carries ExitAdjacentReduced.state41 newRow41 newI41 ξ
      (coverFlow (((41 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step40 ExitAdjacentReduced.step40_accepted
      (P := newP) (r := newRow41) (s := newRow40)
      (I := newI40) (J := newI41) (ξ := ξ) (x := x)
      newGate40 hP ((5 : ℚ) / 1) ((41 : ℚ) / 8) newClock40 h40
  have h42 : Carries ExitAdjacentReduced.state42 newRow42 newI42 ξ
      (coverFlow (((21 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step41 ExitAdjacentReduced.step41_accepted
      (P := newP) (r := newRow42) (s := newRow41)
      (I := newI41) (J := newI42) (ξ := ξ) (x := x)
      newGate41 hP ((41 : ℚ) / 8) ((21 : ℚ) / 4) newClock41 h41
  have h43 : Carries ExitAdjacentReduced.state43 newRow43 newI43 ξ
      (coverFlow (((43 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step42 ExitAdjacentReduced.step42_accepted
      (P := newP) (r := newRow43) (s := newRow42)
      (I := newI42) (J := newI43) (ξ := ξ) (x := x)
      newGate42 hP ((21 : ℚ) / 4) ((43 : ℚ) / 8) newClock42 h42
  have h44 : Carries ExitAdjacentReduced.state44 newRow44 newI44 ξ
      (coverFlow (((11 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step43 ExitAdjacentReduced.step43_accepted
      (P := newP) (r := newRow44) (s := newRow43)
      (I := newI43) (J := newI44) (ξ := ξ) (x := x)
      newGate43 hP ((43 : ℚ) / 8) ((11 : ℚ) / 2) newClock43 h43
  have h45 : Carries ExitAdjacentReduced.state45 newRow45 newI45 ξ
      (coverFlow (((45 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step44 ExitAdjacentReduced.step44_accepted
      (P := newP) (r := newRow45) (s := newRow44)
      (I := newI44) (J := newI45) (ξ := ξ) (x := x)
      newGate44 hP ((11 : ℚ) / 2) ((45 : ℚ) / 8) newClock44 h44
  have h46 : Carries ExitAdjacentReduced.state46 newRow46 newI46 ξ
      (coverFlow (((23 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step45 ExitAdjacentReduced.step45_accepted
      (P := newP) (r := newRow46) (s := newRow45)
      (I := newI45) (J := newI46) (ξ := ξ) (x := x)
      newGate45 hP ((45 : ℚ) / 8) ((23 : ℚ) / 4) newClock45 h45
  have h47 : Carries ExitAdjacentReduced.state47 newRow47 newI47 ξ
      (coverFlow (((47 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step46 ExitAdjacentReduced.step46_accepted
      (P := newP) (r := newRow47) (s := newRow46)
      (I := newI46) (J := newI47) (ξ := ξ) (x := x)
      newGate46 hP ((23 : ℚ) / 4) ((47 : ℚ) / 8) newClock46 h46
  have h48 : Carries ExitAdjacentReduced.state48 newRow48 newI48 ξ
      (coverFlow (((6 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step47 ExitAdjacentReduced.step47_accepted
      (P := newP) (r := newRow48) (s := newRow47)
      (I := newI47) (J := newI48) (ξ := ξ) (x := x)
      newGate47 hP ((47 : ℚ) / 8) ((6 : ℚ) / 1) newClock47 h47
  have h49 : Carries ExitAdjacentReduced.state49 newRow49 newI49 ξ
      (coverFlow (((49 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step48 ExitAdjacentReduced.step48_accepted
      (P := newP) (r := newRow49) (s := newRow48)
      (I := newI48) (J := newI49) (ξ := ξ) (x := x)
      newGate48 hP ((6 : ℚ) / 1) ((49 : ℚ) / 8) newClock48 h48
  have h50 : Carries ExitAdjacentReduced.state50 newRow50 newI50 ξ
      (coverFlow (((25 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step49 ExitAdjacentReduced.step49_accepted
      (P := newP) (r := newRow50) (s := newRow49)
      (I := newI49) (J := newI50) (ξ := ξ) (x := x)
      newGate49 hP ((49 : ℚ) / 8) ((25 : ℚ) / 4) newClock49 h49
  have h51 : Carries ExitAdjacentReduced.state51 newRow51 newI51 ξ
      (coverFlow (((51 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step50 ExitAdjacentReduced.step50_accepted
      (P := newP) (r := newRow51) (s := newRow50)
      (I := newI50) (J := newI51) (ξ := ξ) (x := x)
      newGate50 hP ((25 : ℚ) / 4) ((51 : ℚ) / 8) newClock50 h50
  have h52 : Carries ExitAdjacentReduced.state52 newRow52 newI52 ξ
      (coverFlow (((13 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step51 ExitAdjacentReduced.step51_accepted
      (P := newP) (r := newRow52) (s := newRow51)
      (I := newI51) (J := newI52) (ξ := ξ) (x := x)
      newGate51 hP ((51 : ℚ) / 8) ((13 : ℚ) / 2) newClock51 h51
  have h53 : Carries ExitAdjacentReduced.state53 newRow53 newI53 ξ
      (coverFlow (((53 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step52 ExitAdjacentReduced.step52_accepted
      (P := newP) (r := newRow53) (s := newRow52)
      (I := newI52) (J := newI53) (ξ := ξ) (x := x)
      newGate52 hP ((13 : ℚ) / 2) ((53 : ℚ) / 8) newClock52 h52
  have h54 : Carries ExitAdjacentReduced.state54 newRow54 newI54 ξ
      (coverFlow (((27 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step53 ExitAdjacentReduced.step53_accepted
      (P := newP) (r := newRow54) (s := newRow53)
      (I := newI53) (J := newI54) (ξ := ξ) (x := x)
      newGate53 hP ((53 : ℚ) / 8) ((27 : ℚ) / 4) newClock53 h53
  have h55 : Carries ExitAdjacentReduced.state55 newRow55 newI55 ξ
      (coverFlow (((55 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step54 ExitAdjacentReduced.step54_accepted
      (P := newP) (r := newRow55) (s := newRow54)
      (I := newI54) (J := newI55) (ξ := ξ) (x := x)
      newGate54 hP ((27 : ℚ) / 4) ((55 : ℚ) / 8) newClock54 h54
  have h56 : Carries ExitAdjacentReduced.state56 newRow56 newI56 ξ
      (coverFlow (((7 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step55 ExitAdjacentReduced.step55_accepted
      (P := newP) (r := newRow56) (s := newRow55)
      (I := newI55) (J := newI56) (ξ := ξ) (x := x)
      newGate55 hP ((55 : ℚ) / 8) ((7 : ℚ) / 1) newClock55 h55
  have h57 : Carries ExitAdjacentReduced.state57 newRow57 newI57 ξ
      (coverFlow (((57 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step56 ExitAdjacentReduced.step56_accepted
      (P := newP) (r := newRow57) (s := newRow56)
      (I := newI56) (J := newI57) (ξ := ξ) (x := x)
      newGate56 hP ((7 : ℚ) / 1) ((57 : ℚ) / 8) newClock56 h56
  have h58 : Carries ExitAdjacentReduced.state58 newRow58 newI58 ξ
      (coverFlow (((29 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step57 ExitAdjacentReduced.step57_accepted
      (P := newP) (r := newRow58) (s := newRow57)
      (I := newI57) (J := newI58) (ξ := ξ) (x := x)
      newGate57 hP ((57 : ℚ) / 8) ((29 : ℚ) / 4) newClock57 h57
  have h59 : Carries ExitAdjacentReduced.state59 newRow59 newI59 ξ
      (coverFlow (((59 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step58 ExitAdjacentReduced.step58_accepted
      (P := newP) (r := newRow59) (s := newRow58)
      (I := newI58) (J := newI59) (ξ := ξ) (x := x)
      newGate58 hP ((29 : ℚ) / 4) ((59 : ℚ) / 8) newClock58 h58
  have h60 : Carries ExitAdjacentReduced.state60 newRow60 newI60 ξ
      (coverFlow (((15 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step59 ExitAdjacentReduced.step59_accepted
      (P := newP) (r := newRow60) (s := newRow59)
      (I := newI59) (J := newI60) (ξ := ξ) (x := x)
      newGate59 hP ((59 : ℚ) / 8) ((15 : ℚ) / 2) newClock59 h59
  have h61 : Carries ExitAdjacentReduced.state61 newRow61 newI61 ξ
      (coverFlow (((61 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step60 ExitAdjacentReduced.step60_accepted
      (P := newP) (r := newRow61) (s := newRow60)
      (I := newI60) (J := newI61) (ξ := ξ) (x := x)
      newGate60 hP ((15 : ℚ) / 2) ((61 : ℚ) / 8) newClock60 h60
  have h62 : Carries ExitAdjacentReduced.state62 newRow62 newI62 ξ
      (coverFlow (((31 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step61 ExitAdjacentReduced.step61_accepted
      (P := newP) (r := newRow62) (s := newRow61)
      (I := newI61) (J := newI62) (ξ := ξ) (x := x)
      newGate61 hP ((61 : ℚ) / 8) ((31 : ℚ) / 4) newClock61 h61
  have h63 : Carries ExitAdjacentReduced.state63 newRow63 newI63 ξ
      (coverFlow (((262628221337193 : ℚ) / 33554432000000 : ℚ) : ℝ) x) :=
    carries_step_between ExitAdjacentReduced.step62 ExitAdjacentReduced.step62_accepted
      (P := newP) (r := newRow63) (s := newRow62)
      (I := newI62) (J := newI63) (ξ := ξ) (x := x)
      newGate62 hP ((31 : ℚ) / 4) ((262628221337193 : ℚ) / 33554432000000) newClock62 h62
  exact h63


def W : JetChecker.Box := ![⟨(-1668715897369 : ℚ) / 274877906944, (-6674781537481 : ℚ) / 1099511627776⟩, ⟨(5112369626211 : ℚ) / 549755813888, (10224806041109 : ℚ) / 1099511627776⟩, ⟨(10362515183223 : ℚ) / 1099511627776, (10362607703581 : ℚ) / 1099511627776⟩]
def C : RationalInterval := ⟨(4106672095119 : ℚ) / 1099511627776, (1053667206677 : ℚ) / 274877906944⟩
def J : RationalInterval := ⟨(-67099800034979 : ℚ) / 1099511627776, (4193737497397 : ℚ) / 68719476736⟩
def A : RationalInterval := ⟨(199936105228603643 : ℚ) / 1099511627776, (202043202756934381 : ℚ) / 1099511627776⟩
def d : ℚ := (125617359 : ℚ) / 1099511627776
def height : ℚ := (13139138213211081341241 : ℚ) / 104857600000000000000000000
def S0 : JetChecker.Box := ![⟨(972311277696957003 : ℚ) / 4611686018427387904, (3890652904130925539 : ℚ) / 18446744073709551616⟩, ⟨(1153312501139036889 : ℚ) / 9223372036854775808, (1153877176249692337 : ℚ) / 9223372036854775808⟩, ⟨(379613801244459 : ℚ) / 9223372036854775808, (2311461638886699 : ℚ) / 18446744073709551616⟩]
def C0 : JetChecker.Box := ![⟨(18031787191526978249 : ℚ) / 18446744073709551616, (18032081883576131111 : ℚ) / 18446744073709551616⟩, ⟨(-9150981106627984497 : ℚ) / 9223372036854775808, (-18301821328864016479 : ℚ) / 18446744073709551616⟩, ⟨(-4611686014521369637 : ℚ) / 4611686018427387904, (-9223371964445589563 : ℚ) / 9223372036854775808⟩]
def winding0 : Fin 3 → ℤ := ![-1, 1, 1]
def reflect0 : Fin 3 → Bool := ![false, true, true]
theorem sin0_mem (i : Fin 3) (z : ℝ) (hz : z ∈ W i) : Real.sin z ∈ S0 i := by
  apply RationalInterval.mem_of_included ?_
    (TrigInterval.reducedSin_mem 20 hz (winding0 i) (reflect0 i))
  fin_cases i <;> decide +kernel
theorem cos0_mem (i : Fin 3) (z : ℝ) (hz : z ∈ W i) : Real.cos z ∈ C0 i := by
  apply RationalInterval.mem_of_included ?_
    (TrigInterval.reducedCos_mem 20 hz (winding0 i) (reflect0 i))
  fin_cases i <;> decide +kernel
def S1 : JetChecker.Box := ![⟨(971233614619305585 : ℚ) / 4611686018427387904, (3894963287014039991 : ℚ) / 18446744073709551616⟩, ⟨(2302376721727268819 : ℚ) / 18446744073709551616, (2312002480566854657 : ℚ) / 18446744073709551616⟩, ⟨(-863947914551603 : ℚ) / 4611686018427387904, (6526480841782769 : ℚ) / 18446744073709551616⟩]
def C1 : JetChecker.Box := ![⟨(9015442125243355239 : ℚ) / 9223372036854775808, (4508245893920001345 : ℚ) / 4611686018427387904⟩, ⟨(-4575622891062116449 : ℚ) / 4611686018427387904, (-1143830673018138613 : ℚ) / 1152921504606846976⟩, ⟨(-18446744685041211743 : ℚ) / 18446744073709551616, (-18446742919171078535 : ℚ) / 18446744073709551616⟩]
def winding1 : Fin 3 → ℤ := ![-1, 1, 1]
def reflect1 : Fin 3 → Bool := ![false, true, true]
theorem sin1_mem (i : Fin 3) (z : ℝ) (hz : z ∈ (W i).pad (2*d)) : Real.sin z ∈ S1 i := by
  apply RationalInterval.mem_of_included ?_
    (TrigInterval.reducedSin_mem 20 hz (winding1 i) (reflect1 i))
  fin_cases i <;> decide +kernel
theorem cos1_mem (i : Fin 3) (z : ℝ) (hz : z ∈ (W i).pad (2*d)) : Real.cos z ∈ C1 i := by
  apply RationalInterval.mem_of_included ?_
    (TrigInterval.reducedCos_mem 20 hz (winding1 i) (reflect1 i))
  fin_cases i <;> decide +kernel
theorem physical_eq : physical = RectangleSources.tiltedCoordinateRow (Geometry.target 1) 0 tilt := by
  ext i; fin_cases i <;> decide +kernel
theorem terminal_row : newRow63 = fun k => QuadraticDoubleton.rowValue
    (RectangleSources.tiltedCoordinateRow (Geometry.target 1) 0 tilt) (ExitAdjacentReduced.state63.remainderFrame k) := by
  ext k; fin_cases k <;> decide +kernel
theorem nominal_valid : (((polynomialRowBox ExitAdjacentReduced.state63 newP
    (RectangleSources.tiltedCoordinateRow (Geometry.target 1) 0 tilt)).add newI63).add
      (RectangleSources.tiltedConstantBox (Geometry.target 1) 0 N0Return.legWindow1.offset tilt)).Included C := by
  rw [N0Return.legWindow1_offset]
  decide +kernel
theorem world_valid (i : Fin 3) : (ExitPositionEvent.coordinateBox ExitAdjacentReduced.state63 newP i).Included (W i) := by
  fin_cases i <;> decide +kernel
theorem field_valid : (rowBox (RectangleSources.tiltedCoordinateRow (Geometry.target 1) 0 tilt)
    (LocalEventAcceleration.fieldBox S0 C0)).Included J := by decide +kernel
theorem acceleration_valid : (rowBox (RectangleSources.tiltedCoordinateRow (Geometry.target 1) 0 tilt)
    (LocalEventAcceleration.accelerationBox S1 C1)).Included A := by decide +kernel
theorem height_valid : TrigInterval.magnitude ((W 2).add
    ((sectionLevelBox (N0Return.legWindow1.offset 2)).neg)) ≤ height := by
  rw [N0Return.legWindow1_offset]
  decide +kernel
theorem time_valid : height/N0EventCells.L1Right0.certificate.data.speed ≤ d := by decide +kernel
theorem nominal_clock : newDuration+(oldDuration+ExitScalarAssembly.initialTime) =
    N0EventCells.L1Right0.certificate.data.nominalTime := by decide +kernel
theorem final_gate : (36790333939088202/10000000000000000 : ℚ) ≤
    (ExitPositionEvent.corrected C J A d).lo := by decide +kernel

end ABCFlow.ExitAdjacentScalar0
