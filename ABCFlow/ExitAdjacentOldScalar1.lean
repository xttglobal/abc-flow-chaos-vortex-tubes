/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ExitScalarAssembly
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 128000000
namespace ABCFlow.ExitAdjacentScalar1
open ScalarPositionStep ExitScalarAssembly QuadraticStepCertificate
def oldP : Fin 2 → RationalInterval := ![⟨(1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(-3 : ℚ) / 16, (-5 : ℚ) / 32⟩]
def newP : Fin 2 → RationalInterval := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(-7 : ℚ) / 64, (-5 : ℚ) / 64⟩]
def gamma : Fin 2 → ℚ := ![(1 : ℚ) / 1, (-5 : ℚ) / 64]
def physical : RationalVector := ![(-13604345249813176854111185537811349504 : ℚ) / 48437226459744453810482233697483, (-28260384750547865732233940071566278656 : ℚ) / 48437226459744453810482233697483, (-736973308667514057 : ℚ) / 1099511627776]
def tilt : ℚ := (736973308667514057 : ℚ) / 1099511627776
def oldRow0 : RationalVector := ![(-2922542787295655785 : ℚ) / 1099511627776, (-7093069202521286429 : ℚ) / 1099511627776, (-444257243918696673 : ℚ) / 274877906944]
def oldI0 : RationalInterval := rowBox oldRow0 N0ReturnTrace.Q0.state16.remainderBox
def oldRow1 : RationalVector := ![(-2812191910134545057 : ℚ) / 1099511627776, (-3277029545771952509 : ℚ) / 549755813888, (-1062619802656935077 : ℚ) / 1099511627776]
def oldI1 : RationalInterval := ⟨(-1876239923 : ℚ) / 1099511627776, (1876239769 : ℚ) / 1099511627776⟩
def oldRow2 : RationalVector := ![(-674178042505347495 : ℚ) / 274877906944, (-1478828181427538505 : ℚ) / 274877906944, (-64019007703159489 : ℚ) / 137438953472]
def oldI2 : RationalInterval := ⟨(-476697343 : ℚ) / 274877906944, (476697307 : ℚ) / 274877906944⟩
def oldRow3 : RationalVector := ![(-2577796240790094703 : ℚ) / 1099511627776, (-5237304719483473657 : ℚ) / 1099511627776, (-52768748874696369 : ℚ) / 549755813888]
def oldI3 : RationalInterval := ⟨(-1934403791 : ℚ) / 1099511627776, (967201825 : ℚ) / 549755813888⟩
def oldRow4 : RationalVector := ![(-2457047165930021685 : ℚ) / 1099511627776, (-4565962970193117549 : ℚ) / 1099511627776, (180863927543079943 : ℚ) / 1099511627776]
def oldI4 : RationalInterval := ⟨(-489830363 : ℚ) / 274877906944, (979660651 : ℚ) / 549755813888⟩
def oldRow5 : RationalVector := ![(-2335831314122179725 : ℚ) / 1099511627776, (-1965523144924036173 : ℚ) / 549755813888, (371151737224866645 : ℚ) / 1099511627776]
def oldI5 : RationalInterval := ⟨(-1981772697 : ℚ) / 1099511627776, (7741299 : ℚ) / 4294967296⟩
def oldRow6 : RationalVector := ![(-276902192111426573 : ℚ) / 137438953472, (-3349083478992554699 : ℚ) / 1099511627776, (121893860978790493 : ℚ) / 274877906944]
def oldI6 : RationalInterval := ⟨(-250251269 : ℚ) / 137438953472, (2002009993 : ℚ) / 1099511627776⟩
def oldRow7 : RationalVector := ![(-1047985864585203599 : ℚ) / 549755813888, (-2827349059745032943 : ℚ) / 1099511627776, (68655469898586391 : ℚ) / 137438953472]
def oldI7 : RationalInterval := ⟨(-2020262793 : ℚ) / 1099511627776, (2020262629 : ℚ) / 1099511627776⟩
def oldRow8 : RationalVector := ![(-1978584282098799241 : ℚ) / 1099511627776, (-2367266524144313559 : ℚ) / 1099511627776, (571703232619935911 : ℚ) / 1099511627776]
def oldI8 : RationalInterval := ⟨(-1018359781 : ℚ) / 549755813888, (2036719393 : ℚ) / 1099511627776⟩
def oldRow9 : RationalVector := ![(-58228607743765287 : ℚ) / 34359738368, (-1966841484858323931 : ℚ) / 1099511627776, (283546814455243357 : ℚ) / 549755813888]
def oldI9 : RationalInterval := ⟨(-512888347 : ℚ) / 274877906944, (2051553217 : ℚ) / 1099511627776⟩
def oldRow10 : RationalVector := ![(-13673823856188417 : ℚ) / 8589934592, (-1622237167310714577 : ℚ) / 1099511627776, (544601117430600197 : ℚ) / 1099511627776]
def oldI10 : RationalInterval := ⟨(-4033051 : ℚ) / 2147483648, (516230485 : ℚ) / 274877906944⟩
def oldRow11 : RationalVector := ![(-204919015183138365 : ℚ) / 137438953472, (-1328731489036784301 : ℚ) / 1099511627776, (255504287586751637 : ℚ) / 549755813888]
def oldI11 : RationalInterval := ⟨(-2076969373 : ℚ) / 1099511627776, (1038484601 : ℚ) / 549755813888⟩
def oldRow12 : RationalVector := ![(-191316118418996371 : ℚ) / 137438953472, (-33789765019154839 : ℚ) / 34359738368, (471225427271930701 : ℚ) / 1099511627776]
def oldI12 : RationalInterval := ⟨(-2087826145 : ℚ) / 1099511627776, (2087825975 : ℚ) / 1099511627776⟩
def oldRow13 : RationalVector := ![(-355920347482685685 : ℚ) / 274877906944, (-874789936463381433 : ℚ) / 1099511627776, (214371258896485729 : ℚ) / 549755813888]
def oldI13 : RationalInterval := ⟨(-524403171 : ℚ) / 274877906944, (2097612513 : ℚ) / 1099511627776⟩
def oldRow14 : RationalVector := ![(-659379441996815927 : ℚ) / 549755813888, (-176091737856488069 : ℚ) / 274877906944, (385996801790892445 : ℚ) / 1099511627776]
def oldI14 : RationalInterval := ⟨(-2106440783 : ℚ) / 1099511627776, (2106440611 : ℚ) / 1099511627776⟩
def oldRow15 : RationalVector := ![(-607901634810098379 : ℚ) / 549755813888, (-282667497385406637 : ℚ) / 549755813888, (172325609282846143 : ℚ) / 549755813888]
def oldI15 : RationalInterval := ⟨(-132151017 : ℚ) / 68719476736, (528604025 : ℚ) / 274877906944⟩
def oldRow16 : RationalVector := ![(-1063100036005287905 : ℚ) / 1099511627776, (-226664647504977665 : ℚ) / 549755813888, (305803571563452641 : ℚ) / 1099511627776]
def oldI16 : RationalInterval := ⟨(-2121641531 : ℚ) / 1099511627776, (2121641361 : ℚ) / 1099511627776⟩
def oldRow17 : RationalVector := ![(-920424642143802017 : ℚ) / 1099511627776, (-91081033010901319 : ℚ) / 274877906944, (270139957788893959 : ℚ) / 1099511627776]
def oldI17 : RationalInterval := ⟨(-2128218031 : ℚ) / 1099511627776, (1064108931 : ℚ) / 549755813888⟩
def oldRow18 : RationalVector := ![(-398026010895947089 : ℚ) / 549755813888, (-4604017261118795 : ℚ) / 17179869184, (59511698827484153 : ℚ) / 274877906944]
def oldI18 : RationalInterval := ⟨(-533548675 : ℚ) / 274877906944, (1067097265 : ℚ) / 549755813888⟩
def oldRow19 : RationalVector := ![(-687674931120622115 : ℚ) / 1099511627776, (-241045393995862337 : ℚ) / 1099511627776, (209692837571341985 : ℚ) / 1099511627776]
def oldI19 : RationalInterval := ⟨(-2139273441 : ℚ) / 1099511627776, (267409159 : ℚ) / 137438953472⟩
def oldRow20 : RationalVector := ![(-593313201121481713 : ℚ) / 1099511627776, (-200594029655853007 : ℚ) / 1099511627776, (185089790396447235 : ℚ) / 1099511627776]
def oldI20 : RationalInterval := ⟨(-2143624203 : ℚ) / 1099511627776, (2143624035 : ℚ) / 1099511627776⟩
def oldRow21 : RationalVector := ![(-255623543136713499 : ℚ) / 549755813888, (-170795191014130629 : ℚ) / 1099511627776, (164137728039615497 : ℚ) / 1099511627776]
def oldI21 : RationalInterval := ⟨(-2147371535 : ℚ) / 1099511627776, (2147371367 : ℚ) / 1099511627776⟩
def oldRow22 : RationalVector := ![(-439970332132997317 : ℚ) / 1099511627776, (-74758934632608525 : ℚ) / 549755813888, (73329794747216855 : ℚ) / 549755813888]
def oldI22 : RationalInterval := ⟨(-2150610281 : ℚ) / 1099511627776, (33603283 : ℚ) / 17179869184⟩
def oldRow23 : RationalVector := ![(-189078146981193873 : ℚ) / 549755813888, (-33747041336856687 : ℚ) / 274877906944, (132427621802811873 : ℚ) / 1099511627776]
def oldI23 : RationalInterval := ⟨(-1076707891 : ℚ) / 549755813888, (2153415613 : ℚ) / 1099511627776⟩
def oldRow24 : RationalVector := ![(-81158181091889735 : ℚ) / 274877906944, (-62880796153463355 : ℚ) / 549755813888, (60591826454096349 : ℚ) / 549755813888]
def oldI24 : RationalInterval := ⟨(-1077925079 : ℚ) / 549755813888, (2155849989 : ℚ) / 1099511627776⟩
def oldRow25 : RationalVector := ![(-69590584850474989 : ℚ) / 274877906944, (-60344819159048065 : ℚ) / 549755813888, (112654431043188089 : ℚ) / 1099511627776]
def oldI25 : RationalInterval := ⟨(-1078983069 : ℚ) / 549755813888, (2157965969 : ℚ) / 1099511627776⟩
def oldRow26 : RationalVector := ![(-238427259831317437 : ℚ) / 1099511627776, (-59441668665183339 : ℚ) / 549755813888, (26640717686059533 : ℚ) / 274877906944]
def oldI26 : RationalInterval := ⟨(-1079904671 : ℚ) / 549755813888, (1079904587 : ℚ) / 549755813888⟩
def oldRow27 : RationalVector := ![(-204016083459479723 : ℚ) / 1099511627776, (-29919165031684627 : ℚ) / 274877906944, (102635820062256805 : ℚ) / 1099511627776]
def oldI27 : RationalInterval := ⟨(-540354913 : ℚ) / 274877906944, (540354871 : ℚ) / 274877906944⟩
def oldRow28 : RationalVector := ![(-87206392845507433 : ℚ) / 549755813888, (-122592273646103069 : ℚ) / 1099511627776, (100608850054182073 : ℚ) / 1099511627776]
def oldI28 : RationalInterval := ⟨(-2162832061 : ℚ) / 1099511627776, (2162831893 : ℚ) / 1099511627776⟩
def oldRow29 : RationalVector := ![(-18623367454670907 : ℚ) / 137438953472, (-126654841632657061 : ℚ) / 1099511627776, (100228527234130635 : ℚ) / 1099511627776]
def oldI29 : RationalInterval := ⟨(-2164077269 : ℚ) / 1099511627776, (2164077101 : ℚ) / 1099511627776⟩
def oldRow30 : RationalVector := ![(-127184940785900907 : ℚ) / 1099511627776, (-65166911994041073 : ℚ) / 549755813888, (25313161318899753 : ℚ) / 274877906944]
def oldI30 : RationalInterval := ⟨(-1082591077 : ℚ) / 549755813888, (1082590993 : ℚ) / 549755813888⟩
def oldRow31 : RationalVector := ![(-27130511552287321 : ℚ) / 274877906944, (-135171825051839701 : ℚ) / 1099511627776, (103448971050842871 : ℚ) / 1099511627776]
def oldI31 : RationalInterval := ⟨(-2166170193 : ℚ) / 1099511627776, (2166170025 : ℚ) / 1099511627776⟩
def oldRow32 : RationalVector := ![(-92575116367839673 : ℚ) / 1099511627776, (-140986108287615569 : ℚ) / 1099511627776, (106593238434757857 : ℚ) / 1099511627776]
def oldI32 : RationalInterval := ⟨(-2167177211 : ℚ) / 1099511627776, (2167177043 : ℚ) / 1099511627776⟩
def oldRow33 : RationalVector := ![(-78975994095762237 : ℚ) / 1099511627776, (-147651048087872181 : ℚ) / 1099511627776, (110467476459129805 : ℚ) / 1099511627776]
def oldI33 : RationalInterval := ⟨(-2168374461 : ℚ) / 1099511627776, (2168374293 : ℚ) / 1099511627776⟩
def oldRow34 : RationalVector := ![(-67405481153766607 : ℚ) / 1099511627776, (-155082568167118551 : ℚ) / 1099511627776, (14357552076411619 : ℚ) / 137438953472]
def oldI34 : RationalInterval := ⟨(-2169798721 : ℚ) / 1099511627776, (2169798553 : ℚ) / 1099511627776⟩
def oldRow35 : RationalVector := ![(-57587885379082355 : ℚ) / 1099511627776, (-81614643159992203 : ℚ) / 549755813888, (29893223503805005 : ℚ) / 274877906944]
def oldI35 : RationalInterval := ⟨(-2171483833 : ℚ) / 1099511627776, (2171483665 : ℚ) / 1099511627776⟩
def oldRow36 : RationalVector := ![(-12321529037170431 : ℚ) / 274877906944, (-172069905049337971 : ℚ) / 1099511627776, (3888535635740961 : ℚ) / 34359738368]
def oldI36 : RationalInterval := ⟨(-2173470341 : ℚ) / 1099511627776, (2173470173 : ℚ) / 1099511627776⟩
def oldRow37 : RationalVector := ![(-21148653039817877 : ℚ) / 549755813888, (-181616942596273017 : ℚ) / 1099511627776, (8083128001415361 : ℚ) / 68719476736]
def oldI37 : RationalInterval := ⟨(-2175804711 : ℚ) / 1099511627776, (2175804543 : ℚ) / 1099511627776⟩
def oldRow38 : RationalVector := ![(-4556116841739331 : ℚ) / 137438953472, (-191927293592173649 : ℚ) / 1099511627776, (134277245796895887 : ℚ) / 1099511627776]
def oldI38 : RationalInterval := ⟨(-544634075 : ℚ) / 274877906944, (544634033 : ℚ) / 274877906944⟩
def oldRow39 : RationalVector := ![(-7898856667777927 : ℚ) / 274877906944, (-25390032061729671 : ℚ) / 137438953472, (4360229481205149 : ℚ) / 34359738368]
def oldI39 : RationalInterval := ⟨(-545427491 : ℚ) / 274877906944, (545427449 : ℚ) / 274877906944⟩
def oldRow40 : RationalVector := ![(-3451898967390707 : ℚ) / 137438953472, (-215403441241103709 : ℚ) / 1099511627776, (34468714819405219 : ℚ) / 274877906944]
def oldI40 : RationalInterval := ⟨(-1092701881 : ℚ) / 549755813888, (2185403595 : ℚ) / 1099511627776⟩
def oldRow41 : RationalVector := ![(-24408069509832239 : ℚ) / 1099511627776, (-57276562627833263 : ℚ) / 274877906944, (33134633037469025 : ℚ) / 274877906944]
def oldI41 : RationalInterval := ⟨(-2190036425 : ℚ) / 1099511627776, (1095018129 : ℚ) / 549755813888⟩
def oldRow42 : RationalVector := ![(-10946565570149237 : ℚ) / 549755813888, (-30589923194379919 : ℚ) / 137438953472, (15986058246097617 : ℚ) / 137438953472]
def oldI42 : RationalInterval := ⟨(-2195782663 : ℚ) / 1099511627776, (68618203 : ℚ) / 34359738368⟩
def oldRow43 : RationalVector := ![(-10003389627878075 : ℚ) / 549755813888, (-262937303124587843 : ℚ) / 1099511627776, (125254957790465689 : ℚ) / 1099511627776]
def oldI43 : RationalInterval := ⟨(-1101372123 : ℚ) / 549755813888, (2202744079 : ℚ) / 1099511627776⟩
def oldRow44 : RationalVector := ![(-9350534365257865 : ℚ) / 549755813888, (-284699374482911591 : ℚ) / 1099511627776, (125668413382756187 : ℚ) / 1099511627776]
def oldI44 : RationalInterval := ⟨(-2210924189 : ℚ) / 1099511627776, (2210924021 : ℚ) / 1099511627776⟩
def oldRow45 : RationalVector := ![(-17942149120706035 : ℚ) / 1099511627776, (-155612673715832633 : ℚ) / 549755813888, (64677490543361735 : ℚ) / 549755813888]
def oldI45 : RationalInterval := ⟨(-1110015163 : ℚ) / 549755813888, (2220030157 : ℚ) / 1099511627776⟩
def oldRow46 : RationalVector := ![(-17708706092794941 : ℚ) / 1099511627776, (-314801960156824397 : ℚ) / 1099511627776, (135447566397388527 : ℚ) / 1099511627776]
def oldI46 : RationalInterval := ⟨(-2229782561 : ℚ) / 1099511627776, (278722799 : ℚ) / 137438953472⟩
def oldRow47 : RationalVector := ![(-17990259216591405 : ℚ) / 1099511627776, (-4661760987494835 : ℚ) / 17179869184, (71094791182546521 : ℚ) / 549755813888]
def oldI47 : RationalInterval := ⟨(-2239584269 : ℚ) / 1099511627776, (559896025 : ℚ) / 274877906944⟩
def oldRow48 : RationalVector := ![(-9392580318181325 : ℚ) / 549755813888, (-286098661462697087 : ℚ) / 1099511627776, (9225833757192633 : ℚ) / 68719476736]
def oldI48 : RationalInterval := ⟨(-2248634881 : ℚ) / 1099511627776, (281079339 : ℚ) / 137438953472⟩
theorem oldGate0 : (oldI0.add (defect N0ReturnTrace.Q0.step16 oldP
    oldRow1 oldRow0)).Included oldI1 := by decide +kernel
theorem oldGate1 : (oldI1.add (defect N0ReturnTrace.Q0.step17 oldP
    oldRow2 oldRow1)).Included oldI2 := by decide +kernel
theorem oldGate2 : (oldI2.add (defect N0ReturnTrace.Q0.step18 oldP
    oldRow3 oldRow2)).Included oldI3 := by decide +kernel
theorem oldGate3 : (oldI3.add (defect N0ReturnTrace.Q0.step19 oldP
    oldRow4 oldRow3)).Included oldI4 := by decide +kernel
theorem oldGate4 : (oldI4.add (defect N0ReturnTrace.Q0.step20 oldP
    oldRow5 oldRow4)).Included oldI5 := by decide +kernel
theorem oldGate5 : (oldI5.add (defect N0ReturnTrace.Q0.step21 oldP
    oldRow6 oldRow5)).Included oldI6 := by decide +kernel
theorem oldGate6 : (oldI6.add (defect N0ReturnTrace.Q0.step22 oldP
    oldRow7 oldRow6)).Included oldI7 := by decide +kernel
theorem oldGate7 : (oldI7.add (defect N0ReturnTrace.Q0.step23 oldP
    oldRow8 oldRow7)).Included oldI8 := by decide +kernel
theorem oldGate8 : (oldI8.add (defect N0ReturnTrace.Q0.step24 oldP
    oldRow9 oldRow8)).Included oldI9 := by decide +kernel
theorem oldGate9 : (oldI9.add (defect N0ReturnTrace.Q0.step25 oldP
    oldRow10 oldRow9)).Included oldI10 := by decide +kernel
theorem oldGate10 : (oldI10.add (defect N0ReturnTrace.Q0.step26 oldP
    oldRow11 oldRow10)).Included oldI11 := by decide +kernel
theorem oldGate11 : (oldI11.add (defect N0ReturnTrace.Q0.step27 oldP
    oldRow12 oldRow11)).Included oldI12 := by decide +kernel
theorem oldGate12 : (oldI12.add (defect N0ReturnTrace.Q0.step28 oldP
    oldRow13 oldRow12)).Included oldI13 := by decide +kernel
theorem oldGate13 : (oldI13.add (defect N0ReturnTrace.Q0.step29 oldP
    oldRow14 oldRow13)).Included oldI14 := by decide +kernel
theorem oldGate14 : (oldI14.add (defect N0ReturnTrace.Q0.step30 oldP
    oldRow15 oldRow14)).Included oldI15 := by decide +kernel
theorem oldGate15 : (oldI15.add (defect N0ReturnTrace.Q0.step31 oldP
    oldRow16 oldRow15)).Included oldI16 := by decide +kernel
theorem oldGate16 : (oldI16.add (defect N0ReturnTrace.Q0.step32 oldP
    oldRow17 oldRow16)).Included oldI17 := by decide +kernel
theorem oldGate17 : (oldI17.add (defect N0ReturnTrace.Q0.step33 oldP
    oldRow18 oldRow17)).Included oldI18 := by decide +kernel
theorem oldGate18 : (oldI18.add (defect N0ReturnTrace.Q0.step34 oldP
    oldRow19 oldRow18)).Included oldI19 := by decide +kernel
theorem oldGate19 : (oldI19.add (defect N0ReturnTrace.Q0.step35 oldP
    oldRow20 oldRow19)).Included oldI20 := by decide +kernel
theorem oldGate20 : (oldI20.add (defect N0ReturnTrace.Q0.step36 oldP
    oldRow21 oldRow20)).Included oldI21 := by decide +kernel
theorem oldGate21 : (oldI21.add (defect N0ReturnTrace.Q0.step37 oldP
    oldRow22 oldRow21)).Included oldI22 := by decide +kernel
theorem oldGate22 : (oldI22.add (defect N0ReturnTrace.Q0.step38 oldP
    oldRow23 oldRow22)).Included oldI23 := by decide +kernel
theorem oldGate23 : (oldI23.add (defect N0ReturnTrace.Q0.step39 oldP
    oldRow24 oldRow23)).Included oldI24 := by decide +kernel
theorem oldGate24 : (oldI24.add (defect N0ReturnTrace.Q0.step40 oldP
    oldRow25 oldRow24)).Included oldI25 := by decide +kernel
theorem oldGate25 : (oldI25.add (defect N0ReturnTrace.Q0.step41 oldP
    oldRow26 oldRow25)).Included oldI26 := by decide +kernel
theorem oldGate26 : (oldI26.add (defect N0ReturnTrace.Q0.step42 oldP
    oldRow27 oldRow26)).Included oldI27 := by decide +kernel
theorem oldGate27 : (oldI27.add (defect N0ReturnTrace.Q0.step43 oldP
    oldRow28 oldRow27)).Included oldI28 := by decide +kernel
theorem oldGate28 : (oldI28.add (defect N0ReturnTrace.Q0.step44 oldP
    oldRow29 oldRow28)).Included oldI29 := by decide +kernel
theorem oldGate29 : (oldI29.add (defect N0ReturnTrace.Q0.step45 oldP
    oldRow30 oldRow29)).Included oldI30 := by decide +kernel
theorem oldGate30 : (oldI30.add (defect N0ReturnTrace.Q0.step46 oldP
    oldRow31 oldRow30)).Included oldI31 := by decide +kernel
theorem oldGate31 : (oldI31.add (defect N0ReturnTrace.Q0.step47 oldP
    oldRow32 oldRow31)).Included oldI32 := by decide +kernel
theorem oldGate32 : (oldI32.add (defect N0ReturnTrace.Q0.step48 oldP
    oldRow33 oldRow32)).Included oldI33 := by decide +kernel
theorem oldGate33 : (oldI33.add (defect N0ReturnTrace.Q0.step49 oldP
    oldRow34 oldRow33)).Included oldI34 := by decide +kernel
theorem oldGate34 : (oldI34.add (defect N0ReturnTrace.Q0.step50 oldP
    oldRow35 oldRow34)).Included oldI35 := by decide +kernel
theorem oldGate35 : (oldI35.add (defect N0ReturnTrace.Q0.step51 oldP
    oldRow36 oldRow35)).Included oldI36 := by decide +kernel
theorem oldGate36 : (oldI36.add (defect N0ReturnTrace.Q0.step52 oldP
    oldRow37 oldRow36)).Included oldI37 := by decide +kernel
theorem oldGate37 : (oldI37.add (defect N0ReturnTrace.Q0.step53 oldP
    oldRow38 oldRow37)).Included oldI38 := by decide +kernel
theorem oldGate38 : (oldI38.add (defect N0ReturnTrace.Q0.step54 oldP
    oldRow39 oldRow38)).Included oldI39 := by decide +kernel
theorem oldGate39 : (oldI39.add (defect N0ReturnTrace.Q0.step55 oldP
    oldRow40 oldRow39)).Included oldI40 := by decide +kernel
theorem oldGate40 : (oldI40.add (defect N0ReturnTrace.Q0.step56 oldP
    oldRow41 oldRow40)).Included oldI41 := by decide +kernel
theorem oldGate41 : (oldI41.add (defect N0ReturnTrace.Q0.step57 oldP
    oldRow42 oldRow41)).Included oldI42 := by decide +kernel
theorem oldGate42 : (oldI42.add (defect N0ReturnTrace.Q0.step58 oldP
    oldRow43 oldRow42)).Included oldI43 := by decide +kernel
theorem oldGate43 : (oldI43.add (defect N0ReturnTrace.Q0.step59 oldP
    oldRow44 oldRow43)).Included oldI44 := by decide +kernel
theorem oldGate44 : (oldI44.add (defect N0ReturnTrace.Q0.step60 oldP
    oldRow45 oldRow44)).Included oldI45 := by decide +kernel
theorem oldGate45 : (oldI45.add (defect N0ReturnTrace.Q0.step61 oldP
    oldRow46 oldRow45)).Included oldI46 := by decide +kernel
theorem oldGate46 : (oldI46.add (defect N0ReturnTrace.Q0.step62 oldP
    oldRow47 oldRow46)).Included oldI47 := by decide +kernel
theorem oldGate47 : (oldI47.add (defect N0ReturnTrace.Q0.step63 oldP
    oldRow48 oldRow47)).Included oldI48 := by decide +kernel
theorem oldClock0 : (0 : ℚ) / 1 + N0ReturnTrace.Q0.step16.base.position.time =
    (1 : ℚ) / 8 := by decide +kernel
theorem oldClock1 : (1 : ℚ) / 8 + N0ReturnTrace.Q0.step17.base.position.time =
    (1 : ℚ) / 4 := by decide +kernel
theorem oldClock2 : (1 : ℚ) / 4 + N0ReturnTrace.Q0.step18.base.position.time =
    (3 : ℚ) / 8 := by decide +kernel
theorem oldClock3 : (3 : ℚ) / 8 + N0ReturnTrace.Q0.step19.base.position.time =
    (1 : ℚ) / 2 := by decide +kernel
theorem oldClock4 : (1 : ℚ) / 2 + N0ReturnTrace.Q0.step20.base.position.time =
    (5 : ℚ) / 8 := by decide +kernel
theorem oldClock5 : (5 : ℚ) / 8 + N0ReturnTrace.Q0.step21.base.position.time =
    (3 : ℚ) / 4 := by decide +kernel
theorem oldClock6 : (3 : ℚ) / 4 + N0ReturnTrace.Q0.step22.base.position.time =
    (7 : ℚ) / 8 := by decide +kernel
theorem oldClock7 : (7 : ℚ) / 8 + N0ReturnTrace.Q0.step23.base.position.time =
    (1 : ℚ) / 1 := by decide +kernel
theorem oldClock8 : (1 : ℚ) / 1 + N0ReturnTrace.Q0.step24.base.position.time =
    (9 : ℚ) / 8 := by decide +kernel
theorem oldClock9 : (9 : ℚ) / 8 + N0ReturnTrace.Q0.step25.base.position.time =
    (5 : ℚ) / 4 := by decide +kernel
theorem oldClock10 : (5 : ℚ) / 4 + N0ReturnTrace.Q0.step26.base.position.time =
    (11 : ℚ) / 8 := by decide +kernel
theorem oldClock11 : (11 : ℚ) / 8 + N0ReturnTrace.Q0.step27.base.position.time =
    (3 : ℚ) / 2 := by decide +kernel
theorem oldClock12 : (3 : ℚ) / 2 + N0ReturnTrace.Q0.step28.base.position.time =
    (13 : ℚ) / 8 := by decide +kernel
theorem oldClock13 : (13 : ℚ) / 8 + N0ReturnTrace.Q0.step29.base.position.time =
    (7 : ℚ) / 4 := by decide +kernel
theorem oldClock14 : (7 : ℚ) / 4 + N0ReturnTrace.Q0.step30.base.position.time =
    (15 : ℚ) / 8 := by decide +kernel
theorem oldClock15 : (15 : ℚ) / 8 + N0ReturnTrace.Q0.step31.base.position.time =
    (2 : ℚ) / 1 := by decide +kernel
theorem oldClock16 : (2 : ℚ) / 1 + N0ReturnTrace.Q0.step32.base.position.time =
    (17 : ℚ) / 8 := by decide +kernel
theorem oldClock17 : (17 : ℚ) / 8 + N0ReturnTrace.Q0.step33.base.position.time =
    (9 : ℚ) / 4 := by decide +kernel
theorem oldClock18 : (9 : ℚ) / 4 + N0ReturnTrace.Q0.step34.base.position.time =
    (19 : ℚ) / 8 := by decide +kernel
theorem oldClock19 : (19 : ℚ) / 8 + N0ReturnTrace.Q0.step35.base.position.time =
    (5 : ℚ) / 2 := by decide +kernel
theorem oldClock20 : (5 : ℚ) / 2 + N0ReturnTrace.Q0.step36.base.position.time =
    (21 : ℚ) / 8 := by decide +kernel
theorem oldClock21 : (21 : ℚ) / 8 + N0ReturnTrace.Q0.step37.base.position.time =
    (11 : ℚ) / 4 := by decide +kernel
theorem oldClock22 : (11 : ℚ) / 4 + N0ReturnTrace.Q0.step38.base.position.time =
    (23 : ℚ) / 8 := by decide +kernel
theorem oldClock23 : (23 : ℚ) / 8 + N0ReturnTrace.Q0.step39.base.position.time =
    (3 : ℚ) / 1 := by decide +kernel
theorem oldClock24 : (3 : ℚ) / 1 + N0ReturnTrace.Q0.step40.base.position.time =
    (25 : ℚ) / 8 := by decide +kernel
theorem oldClock25 : (25 : ℚ) / 8 + N0ReturnTrace.Q0.step41.base.position.time =
    (13 : ℚ) / 4 := by decide +kernel
theorem oldClock26 : (13 : ℚ) / 4 + N0ReturnTrace.Q0.step42.base.position.time =
    (27 : ℚ) / 8 := by decide +kernel
theorem oldClock27 : (27 : ℚ) / 8 + N0ReturnTrace.Q0.step43.base.position.time =
    (7 : ℚ) / 2 := by decide +kernel
theorem oldClock28 : (7 : ℚ) / 2 + N0ReturnTrace.Q0.step44.base.position.time =
    (29 : ℚ) / 8 := by decide +kernel
theorem oldClock29 : (29 : ℚ) / 8 + N0ReturnTrace.Q0.step45.base.position.time =
    (15 : ℚ) / 4 := by decide +kernel
theorem oldClock30 : (15 : ℚ) / 4 + N0ReturnTrace.Q0.step46.base.position.time =
    (31 : ℚ) / 8 := by decide +kernel
theorem oldClock31 : (31 : ℚ) / 8 + N0ReturnTrace.Q0.step47.base.position.time =
    (4 : ℚ) / 1 := by decide +kernel
theorem oldClock32 : (4 : ℚ) / 1 + N0ReturnTrace.Q0.step48.base.position.time =
    (33 : ℚ) / 8 := by decide +kernel
theorem oldClock33 : (33 : ℚ) / 8 + N0ReturnTrace.Q0.step49.base.position.time =
    (17 : ℚ) / 4 := by decide +kernel
theorem oldClock34 : (17 : ℚ) / 4 + N0ReturnTrace.Q0.step50.base.position.time =
    (35 : ℚ) / 8 := by decide +kernel
theorem oldClock35 : (35 : ℚ) / 8 + N0ReturnTrace.Q0.step51.base.position.time =
    (9 : ℚ) / 2 := by decide +kernel
theorem oldClock36 : (9 : ℚ) / 2 + N0ReturnTrace.Q0.step52.base.position.time =
    (37 : ℚ) / 8 := by decide +kernel
theorem oldClock37 : (37 : ℚ) / 8 + N0ReturnTrace.Q0.step53.base.position.time =
    (19 : ℚ) / 4 := by decide +kernel
theorem oldClock38 : (19 : ℚ) / 4 + N0ReturnTrace.Q0.step54.base.position.time =
    (39 : ℚ) / 8 := by decide +kernel
theorem oldClock39 : (39 : ℚ) / 8 + N0ReturnTrace.Q0.step55.base.position.time =
    (5 : ℚ) / 1 := by decide +kernel
theorem oldClock40 : (5 : ℚ) / 1 + N0ReturnTrace.Q0.step56.base.position.time =
    (41 : ℚ) / 8 := by decide +kernel
theorem oldClock41 : (41 : ℚ) / 8 + N0ReturnTrace.Q0.step57.base.position.time =
    (21 : ℚ) / 4 := by decide +kernel
theorem oldClock42 : (21 : ℚ) / 4 + N0ReturnTrace.Q0.step58.base.position.time =
    (43 : ℚ) / 8 := by decide +kernel
theorem oldClock43 : (43 : ℚ) / 8 + N0ReturnTrace.Q0.step59.base.position.time =
    (11 : ℚ) / 2 := by decide +kernel
theorem oldClock44 : (11 : ℚ) / 2 + N0ReturnTrace.Q0.step60.base.position.time =
    (45 : ℚ) / 8 := by decide +kernel
theorem oldClock45 : (45 : ℚ) / 8 + N0ReturnTrace.Q0.step61.base.position.time =
    (23 : ℚ) / 4 := by decide +kernel
theorem oldClock46 : (23 : ℚ) / 4 + N0ReturnTrace.Q0.step62.base.position.time =
    (47 : ℚ) / 8 := by decide +kernel
theorem oldClock47 : (47 : ℚ) / 8 + N0ReturnTrace.Q0.step63.base.position.time =
    (6 : ℚ) / 1 := by decide +kernel
def oldDuration : ℚ := (6 : ℚ) / 1


theorem oldTransport {ξ : Fin 2 → ℝ} {x : Space}
    (hP : ∀ j, ξ j ∈ oldP j)
    (hx : Carries N0ReturnTrace.Q0.state16 oldRow0 oldI0 ξ x) :
    Carries N0ReturnTrace.Q0.state64 oldRow48 oldI48 ξ
      (coverFlow (oldDuration : ℝ) x) := by
  have h0 : Carries N0ReturnTrace.Q0.state16 oldRow0 oldI0 ξ (coverFlow (((0 : ℚ) / 1 : ℚ) : ℝ) x) := by
    simpa only [Rat.cast_div,Rat.cast_zero,Rat.cast_one,zero_div,Flow.map_zero_apply] using hx
  have h1 : Carries N0ReturnTrace.Q0.state17 oldRow1 oldI1 ξ
      (coverFlow (((1 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step16 N0ReturnTrace.Q0.step16_accepted
      (P := oldP) (r := oldRow1) (s := oldRow0)
      (I := oldI0) (J := oldI1) (ξ := ξ) (x := x)
      oldGate0 hP ((0 : ℚ) / 1) ((1 : ℚ) / 8) oldClock0 h0
  have h2 : Carries N0ReturnTrace.Q0.state18 oldRow2 oldI2 ξ
      (coverFlow (((1 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step17 N0ReturnTrace.Q0.step17_accepted
      (P := oldP) (r := oldRow2) (s := oldRow1)
      (I := oldI1) (J := oldI2) (ξ := ξ) (x := x)
      oldGate1 hP ((1 : ℚ) / 8) ((1 : ℚ) / 4) oldClock1 h1
  have h3 : Carries N0ReturnTrace.Q0.state19 oldRow3 oldI3 ξ
      (coverFlow (((3 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step18 N0ReturnTrace.Q0.step18_accepted
      (P := oldP) (r := oldRow3) (s := oldRow2)
      (I := oldI2) (J := oldI3) (ξ := ξ) (x := x)
      oldGate2 hP ((1 : ℚ) / 4) ((3 : ℚ) / 8) oldClock2 h2
  have h4 : Carries N0ReturnTrace.Q0.state20 oldRow4 oldI4 ξ
      (coverFlow (((1 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step19 N0ReturnTrace.Q0.step19_accepted
      (P := oldP) (r := oldRow4) (s := oldRow3)
      (I := oldI3) (J := oldI4) (ξ := ξ) (x := x)
      oldGate3 hP ((3 : ℚ) / 8) ((1 : ℚ) / 2) oldClock3 h3
  have h5 : Carries N0ReturnTrace.Q0.state21 oldRow5 oldI5 ξ
      (coverFlow (((5 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step20 N0ReturnTrace.Q0.step20_accepted
      (P := oldP) (r := oldRow5) (s := oldRow4)
      (I := oldI4) (J := oldI5) (ξ := ξ) (x := x)
      oldGate4 hP ((1 : ℚ) / 2) ((5 : ℚ) / 8) oldClock4 h4
  have h6 : Carries N0ReturnTrace.Q0.state22 oldRow6 oldI6 ξ
      (coverFlow (((3 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step21 N0ReturnTrace.Q0.step21_accepted
      (P := oldP) (r := oldRow6) (s := oldRow5)
      (I := oldI5) (J := oldI6) (ξ := ξ) (x := x)
      oldGate5 hP ((5 : ℚ) / 8) ((3 : ℚ) / 4) oldClock5 h5
  have h7 : Carries N0ReturnTrace.Q0.state23 oldRow7 oldI7 ξ
      (coverFlow (((7 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step22 N0ReturnTrace.Q0.step22_accepted
      (P := oldP) (r := oldRow7) (s := oldRow6)
      (I := oldI6) (J := oldI7) (ξ := ξ) (x := x)
      oldGate6 hP ((3 : ℚ) / 4) ((7 : ℚ) / 8) oldClock6 h6
  have h8 : Carries N0ReturnTrace.Q0.state24 oldRow8 oldI8 ξ
      (coverFlow (((1 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step23 N0ReturnTrace.Q0.step23_accepted
      (P := oldP) (r := oldRow8) (s := oldRow7)
      (I := oldI7) (J := oldI8) (ξ := ξ) (x := x)
      oldGate7 hP ((7 : ℚ) / 8) ((1 : ℚ) / 1) oldClock7 h7
  have h9 : Carries N0ReturnTrace.Q0.state25 oldRow9 oldI9 ξ
      (coverFlow (((9 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step24 N0ReturnTrace.Q0.step24_accepted
      (P := oldP) (r := oldRow9) (s := oldRow8)
      (I := oldI8) (J := oldI9) (ξ := ξ) (x := x)
      oldGate8 hP ((1 : ℚ) / 1) ((9 : ℚ) / 8) oldClock8 h8
  have h10 : Carries N0ReturnTrace.Q0.state26 oldRow10 oldI10 ξ
      (coverFlow (((5 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step25 N0ReturnTrace.Q0.step25_accepted
      (P := oldP) (r := oldRow10) (s := oldRow9)
      (I := oldI9) (J := oldI10) (ξ := ξ) (x := x)
      oldGate9 hP ((9 : ℚ) / 8) ((5 : ℚ) / 4) oldClock9 h9
  have h11 : Carries N0ReturnTrace.Q0.state27 oldRow11 oldI11 ξ
      (coverFlow (((11 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step26 N0ReturnTrace.Q0.step26_accepted
      (P := oldP) (r := oldRow11) (s := oldRow10)
      (I := oldI10) (J := oldI11) (ξ := ξ) (x := x)
      oldGate10 hP ((5 : ℚ) / 4) ((11 : ℚ) / 8) oldClock10 h10
  have h12 : Carries N0ReturnTrace.Q0.state28 oldRow12 oldI12 ξ
      (coverFlow (((3 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step27 N0ReturnTrace.Q0.step27_accepted
      (P := oldP) (r := oldRow12) (s := oldRow11)
      (I := oldI11) (J := oldI12) (ξ := ξ) (x := x)
      oldGate11 hP ((11 : ℚ) / 8) ((3 : ℚ) / 2) oldClock11 h11
  have h13 : Carries N0ReturnTrace.Q0.state29 oldRow13 oldI13 ξ
      (coverFlow (((13 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step28 N0ReturnTrace.Q0.step28_accepted
      (P := oldP) (r := oldRow13) (s := oldRow12)
      (I := oldI12) (J := oldI13) (ξ := ξ) (x := x)
      oldGate12 hP ((3 : ℚ) / 2) ((13 : ℚ) / 8) oldClock12 h12
  have h14 : Carries N0ReturnTrace.Q0.state30 oldRow14 oldI14 ξ
      (coverFlow (((7 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step29 N0ReturnTrace.Q0.step29_accepted
      (P := oldP) (r := oldRow14) (s := oldRow13)
      (I := oldI13) (J := oldI14) (ξ := ξ) (x := x)
      oldGate13 hP ((13 : ℚ) / 8) ((7 : ℚ) / 4) oldClock13 h13
  have h15 : Carries N0ReturnTrace.Q0.state31 oldRow15 oldI15 ξ
      (coverFlow (((15 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step30 N0ReturnTrace.Q0.step30_accepted
      (P := oldP) (r := oldRow15) (s := oldRow14)
      (I := oldI14) (J := oldI15) (ξ := ξ) (x := x)
      oldGate14 hP ((7 : ℚ) / 4) ((15 : ℚ) / 8) oldClock14 h14
  have h16 : Carries N0ReturnTrace.Q0.state32 oldRow16 oldI16 ξ
      (coverFlow (((2 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step31 N0ReturnTrace.Q0.step31_accepted
      (P := oldP) (r := oldRow16) (s := oldRow15)
      (I := oldI15) (J := oldI16) (ξ := ξ) (x := x)
      oldGate15 hP ((15 : ℚ) / 8) ((2 : ℚ) / 1) oldClock15 h15
  have h17 : Carries N0ReturnTrace.Q0.state33 oldRow17 oldI17 ξ
      (coverFlow (((17 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step32 N0ReturnTrace.Q0.step32_accepted
      (P := oldP) (r := oldRow17) (s := oldRow16)
      (I := oldI16) (J := oldI17) (ξ := ξ) (x := x)
      oldGate16 hP ((2 : ℚ) / 1) ((17 : ℚ) / 8) oldClock16 h16
  have h18 : Carries N0ReturnTrace.Q0.state34 oldRow18 oldI18 ξ
      (coverFlow (((9 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step33 N0ReturnTrace.Q0.step33_accepted
      (P := oldP) (r := oldRow18) (s := oldRow17)
      (I := oldI17) (J := oldI18) (ξ := ξ) (x := x)
      oldGate17 hP ((17 : ℚ) / 8) ((9 : ℚ) / 4) oldClock17 h17
  have h19 : Carries N0ReturnTrace.Q0.state35 oldRow19 oldI19 ξ
      (coverFlow (((19 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step34 N0ReturnTrace.Q0.step34_accepted
      (P := oldP) (r := oldRow19) (s := oldRow18)
      (I := oldI18) (J := oldI19) (ξ := ξ) (x := x)
      oldGate18 hP ((9 : ℚ) / 4) ((19 : ℚ) / 8) oldClock18 h18
  have h20 : Carries N0ReturnTrace.Q0.state36 oldRow20 oldI20 ξ
      (coverFlow (((5 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step35 N0ReturnTrace.Q0.step35_accepted
      (P := oldP) (r := oldRow20) (s := oldRow19)
      (I := oldI19) (J := oldI20) (ξ := ξ) (x := x)
      oldGate19 hP ((19 : ℚ) / 8) ((5 : ℚ) / 2) oldClock19 h19
  have h21 : Carries N0ReturnTrace.Q0.state37 oldRow21 oldI21 ξ
      (coverFlow (((21 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step36 N0ReturnTrace.Q0.step36_accepted
      (P := oldP) (r := oldRow21) (s := oldRow20)
      (I := oldI20) (J := oldI21) (ξ := ξ) (x := x)
      oldGate20 hP ((5 : ℚ) / 2) ((21 : ℚ) / 8) oldClock20 h20
  have h22 : Carries N0ReturnTrace.Q0.state38 oldRow22 oldI22 ξ
      (coverFlow (((11 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step37 N0ReturnTrace.Q0.step37_accepted
      (P := oldP) (r := oldRow22) (s := oldRow21)
      (I := oldI21) (J := oldI22) (ξ := ξ) (x := x)
      oldGate21 hP ((21 : ℚ) / 8) ((11 : ℚ) / 4) oldClock21 h21
  have h23 : Carries N0ReturnTrace.Q0.state39 oldRow23 oldI23 ξ
      (coverFlow (((23 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step38 N0ReturnTrace.Q0.step38_accepted
      (P := oldP) (r := oldRow23) (s := oldRow22)
      (I := oldI22) (J := oldI23) (ξ := ξ) (x := x)
      oldGate22 hP ((11 : ℚ) / 4) ((23 : ℚ) / 8) oldClock22 h22
  have h24 : Carries N0ReturnTrace.Q0.state40 oldRow24 oldI24 ξ
      (coverFlow (((3 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step39 N0ReturnTrace.Q0.step39_accepted
      (P := oldP) (r := oldRow24) (s := oldRow23)
      (I := oldI23) (J := oldI24) (ξ := ξ) (x := x)
      oldGate23 hP ((23 : ℚ) / 8) ((3 : ℚ) / 1) oldClock23 h23
  have h25 : Carries N0ReturnTrace.Q0.state41 oldRow25 oldI25 ξ
      (coverFlow (((25 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step40 N0ReturnTrace.Q0.step40_accepted
      (P := oldP) (r := oldRow25) (s := oldRow24)
      (I := oldI24) (J := oldI25) (ξ := ξ) (x := x)
      oldGate24 hP ((3 : ℚ) / 1) ((25 : ℚ) / 8) oldClock24 h24
  have h26 : Carries N0ReturnTrace.Q0.state42 oldRow26 oldI26 ξ
      (coverFlow (((13 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step41 N0ReturnTrace.Q0.step41_accepted
      (P := oldP) (r := oldRow26) (s := oldRow25)
      (I := oldI25) (J := oldI26) (ξ := ξ) (x := x)
      oldGate25 hP ((25 : ℚ) / 8) ((13 : ℚ) / 4) oldClock25 h25
  have h27 : Carries N0ReturnTrace.Q0.state43 oldRow27 oldI27 ξ
      (coverFlow (((27 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step42 N0ReturnTrace.Q0.step42_accepted
      (P := oldP) (r := oldRow27) (s := oldRow26)
      (I := oldI26) (J := oldI27) (ξ := ξ) (x := x)
      oldGate26 hP ((13 : ℚ) / 4) ((27 : ℚ) / 8) oldClock26 h26
  have h28 : Carries N0ReturnTrace.Q0.state44 oldRow28 oldI28 ξ
      (coverFlow (((7 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step43 N0ReturnTrace.Q0.step43_accepted
      (P := oldP) (r := oldRow28) (s := oldRow27)
      (I := oldI27) (J := oldI28) (ξ := ξ) (x := x)
      oldGate27 hP ((27 : ℚ) / 8) ((7 : ℚ) / 2) oldClock27 h27
  have h29 : Carries N0ReturnTrace.Q0.state45 oldRow29 oldI29 ξ
      (coverFlow (((29 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step44 N0ReturnTrace.Q0.step44_accepted
      (P := oldP) (r := oldRow29) (s := oldRow28)
      (I := oldI28) (J := oldI29) (ξ := ξ) (x := x)
      oldGate28 hP ((7 : ℚ) / 2) ((29 : ℚ) / 8) oldClock28 h28
  have h30 : Carries N0ReturnTrace.Q0.state46 oldRow30 oldI30 ξ
      (coverFlow (((15 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step45 N0ReturnTrace.Q0.step45_accepted
      (P := oldP) (r := oldRow30) (s := oldRow29)
      (I := oldI29) (J := oldI30) (ξ := ξ) (x := x)
      oldGate29 hP ((29 : ℚ) / 8) ((15 : ℚ) / 4) oldClock29 h29
  have h31 : Carries N0ReturnTrace.Q0.state47 oldRow31 oldI31 ξ
      (coverFlow (((31 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step46 N0ReturnTrace.Q0.step46_accepted
      (P := oldP) (r := oldRow31) (s := oldRow30)
      (I := oldI30) (J := oldI31) (ξ := ξ) (x := x)
      oldGate30 hP ((15 : ℚ) / 4) ((31 : ℚ) / 8) oldClock30 h30
  have h32 : Carries N0ReturnTrace.Q0.state48 oldRow32 oldI32 ξ
      (coverFlow (((4 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step47 N0ReturnTrace.Q0.step47_accepted
      (P := oldP) (r := oldRow32) (s := oldRow31)
      (I := oldI31) (J := oldI32) (ξ := ξ) (x := x)
      oldGate31 hP ((31 : ℚ) / 8) ((4 : ℚ) / 1) oldClock31 h31
  have h33 : Carries N0ReturnTrace.Q0.state49 oldRow33 oldI33 ξ
      (coverFlow (((33 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step48 N0ReturnTrace.Q0.step48_accepted
      (P := oldP) (r := oldRow33) (s := oldRow32)
      (I := oldI32) (J := oldI33) (ξ := ξ) (x := x)
      oldGate32 hP ((4 : ℚ) / 1) ((33 : ℚ) / 8) oldClock32 h32
  have h34 : Carries N0ReturnTrace.Q0.state50 oldRow34 oldI34 ξ
      (coverFlow (((17 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step49 N0ReturnTrace.Q0.step49_accepted
      (P := oldP) (r := oldRow34) (s := oldRow33)
      (I := oldI33) (J := oldI34) (ξ := ξ) (x := x)
      oldGate33 hP ((33 : ℚ) / 8) ((17 : ℚ) / 4) oldClock33 h33
  have h35 : Carries N0ReturnTrace.Q0.state51 oldRow35 oldI35 ξ
      (coverFlow (((35 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step50 N0ReturnTrace.Q0.step50_accepted
      (P := oldP) (r := oldRow35) (s := oldRow34)
      (I := oldI34) (J := oldI35) (ξ := ξ) (x := x)
      oldGate34 hP ((17 : ℚ) / 4) ((35 : ℚ) / 8) oldClock34 h34
  have h36 : Carries N0ReturnTrace.Q0.state52 oldRow36 oldI36 ξ
      (coverFlow (((9 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step51 N0ReturnTrace.Q0.step51_accepted
      (P := oldP) (r := oldRow36) (s := oldRow35)
      (I := oldI35) (J := oldI36) (ξ := ξ) (x := x)
      oldGate35 hP ((35 : ℚ) / 8) ((9 : ℚ) / 2) oldClock35 h35
  have h37 : Carries N0ReturnTrace.Q0.state53 oldRow37 oldI37 ξ
      (coverFlow (((37 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step52 N0ReturnTrace.Q0.step52_accepted
      (P := oldP) (r := oldRow37) (s := oldRow36)
      (I := oldI36) (J := oldI37) (ξ := ξ) (x := x)
      oldGate36 hP ((9 : ℚ) / 2) ((37 : ℚ) / 8) oldClock36 h36
  have h38 : Carries N0ReturnTrace.Q0.state54 oldRow38 oldI38 ξ
      (coverFlow (((19 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step53 N0ReturnTrace.Q0.step53_accepted
      (P := oldP) (r := oldRow38) (s := oldRow37)
      (I := oldI37) (J := oldI38) (ξ := ξ) (x := x)
      oldGate37 hP ((37 : ℚ) / 8) ((19 : ℚ) / 4) oldClock37 h37
  have h39 : Carries N0ReturnTrace.Q0.state55 oldRow39 oldI39 ξ
      (coverFlow (((39 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step54 N0ReturnTrace.Q0.step54_accepted
      (P := oldP) (r := oldRow39) (s := oldRow38)
      (I := oldI38) (J := oldI39) (ξ := ξ) (x := x)
      oldGate38 hP ((19 : ℚ) / 4) ((39 : ℚ) / 8) oldClock38 h38
  have h40 : Carries N0ReturnTrace.Q0.state56 oldRow40 oldI40 ξ
      (coverFlow (((5 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step55 N0ReturnTrace.Q0.step55_accepted
      (P := oldP) (r := oldRow40) (s := oldRow39)
      (I := oldI39) (J := oldI40) (ξ := ξ) (x := x)
      oldGate39 hP ((39 : ℚ) / 8) ((5 : ℚ) / 1) oldClock39 h39
  have h41 : Carries N0ReturnTrace.Q0.state57 oldRow41 oldI41 ξ
      (coverFlow (((41 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step56 N0ReturnTrace.Q0.step56_accepted
      (P := oldP) (r := oldRow41) (s := oldRow40)
      (I := oldI40) (J := oldI41) (ξ := ξ) (x := x)
      oldGate40 hP ((5 : ℚ) / 1) ((41 : ℚ) / 8) oldClock40 h40
  have h42 : Carries N0ReturnTrace.Q0.state58 oldRow42 oldI42 ξ
      (coverFlow (((21 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step57 N0ReturnTrace.Q0.step57_accepted
      (P := oldP) (r := oldRow42) (s := oldRow41)
      (I := oldI41) (J := oldI42) (ξ := ξ) (x := x)
      oldGate41 hP ((41 : ℚ) / 8) ((21 : ℚ) / 4) oldClock41 h41
  have h43 : Carries N0ReturnTrace.Q0.state59 oldRow43 oldI43 ξ
      (coverFlow (((43 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step58 N0ReturnTrace.Q0.step58_accepted
      (P := oldP) (r := oldRow43) (s := oldRow42)
      (I := oldI42) (J := oldI43) (ξ := ξ) (x := x)
      oldGate42 hP ((21 : ℚ) / 4) ((43 : ℚ) / 8) oldClock42 h42
  have h44 : Carries N0ReturnTrace.Q0.state60 oldRow44 oldI44 ξ
      (coverFlow (((11 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step59 N0ReturnTrace.Q0.step59_accepted
      (P := oldP) (r := oldRow44) (s := oldRow43)
      (I := oldI43) (J := oldI44) (ξ := ξ) (x := x)
      oldGate43 hP ((43 : ℚ) / 8) ((11 : ℚ) / 2) oldClock43 h43
  have h45 : Carries N0ReturnTrace.Q0.state61 oldRow45 oldI45 ξ
      (coverFlow (((45 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step60 N0ReturnTrace.Q0.step60_accepted
      (P := oldP) (r := oldRow45) (s := oldRow44)
      (I := oldI44) (J := oldI45) (ξ := ξ) (x := x)
      oldGate44 hP ((11 : ℚ) / 2) ((45 : ℚ) / 8) oldClock44 h44
  have h46 : Carries N0ReturnTrace.Q0.state62 oldRow46 oldI46 ξ
      (coverFlow (((23 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step61 N0ReturnTrace.Q0.step61_accepted
      (P := oldP) (r := oldRow46) (s := oldRow45)
      (I := oldI45) (J := oldI46) (ξ := ξ) (x := x)
      oldGate45 hP ((45 : ℚ) / 8) ((23 : ℚ) / 4) oldClock45 h45
  have h47 : Carries N0ReturnTrace.Q0.state63 oldRow47 oldI47 ξ
      (coverFlow (((47 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step62 N0ReturnTrace.Q0.step62_accepted
      (P := oldP) (r := oldRow47) (s := oldRow46)
      (I := oldI46) (J := oldI47) (ξ := ξ) (x := x)
      oldGate46 hP ((23 : ℚ) / 4) ((47 : ℚ) / 8) oldClock46 h46
  have h48 : Carries N0ReturnTrace.Q0.state64 oldRow48 oldI48 ξ
      (coverFlow (((6 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between N0ReturnTrace.Q0.step63 N0ReturnTrace.Q0.step63_accepted
      (P := oldP) (r := oldRow48) (s := oldRow47)
      (I := oldI47) (J := oldI48) (ξ := ξ) (x := x)
      oldGate47 hP ((47 : ℚ) / 8) ((6 : ℚ) / 1) oldClock47 h47
  exact h48

end ABCFlow.ExitAdjacentScalar1
