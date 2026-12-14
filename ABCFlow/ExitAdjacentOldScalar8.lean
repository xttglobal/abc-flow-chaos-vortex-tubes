/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ExitScalarAssembly
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 128000000
namespace ABCFlow.ExitAdjacentScalar8
open ScalarPositionStep ExitScalarAssembly QuadraticStepCertificate
def oldP : Fin 2 → RationalInterval := ![⟨(1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(1 : ℚ) / 32, (1 : ℚ) / 16⟩]
def newP : Fin 2 → RationalInterval := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(7 : ℚ) / 64, (9 : ℚ) / 64⟩]
def gamma : Fin 2 → ℚ := ![(1 : ℚ) / 1, (-5 : ℚ) / 64]
def physical : RationalVector := ![(-13604345249813176854111185537811349504 : ℚ) / 48437226459744453810482233697483, (-28260384750547865732233940071566278656 : ℚ) / 48437226459744453810482233697483, (-184221199773173493 : ℚ) / 274877906944]
def tilt : ℚ := (184221199773173493 : ℚ) / 274877906944
def oldRow0 : RationalVector := ![(-2908343943731178791 : ℚ) / 1099511627776, (-3529951677427215807 : ℚ) / 549755813888, (-884282379629503061 : ℚ) / 549755813888]
def oldI0 : RationalInterval := rowBox oldRow0 N0ReturnTrace.Q0.state16.remainderBox
def oldRow1 : RationalVector := ![(-2798529193825013507 : ℚ) / 1099511627776, (-6523412205713691289 : ℚ) / 1099511627776, (-528768717988912003 : ℚ) / 549755813888]
def oldI1 : RationalInterval := ⟨(-933219463 : ℚ) / 549755813888, (466609693 : ℚ) / 274877906944⟩
def oldRow2 : RationalVector := ![(-670902624741833207 : ℚ) / 274877906944, (-2943831078136012341 : ℚ) / 549755813888, (-509678725058207235 : ℚ) / 1099511627776]
def oldI2 : RationalInterval := ⟨(-1895876155 : ℚ) / 1099511627776, (947938005 : ℚ) / 549755813888⟩
def oldRow3 : RationalVector := ![(-1282636154663838255 : ℚ) / 549755813888, (-2606420489838249635 : ℚ) / 549755813888, (-52497196514623005 : ℚ) / 549755813888]
def oldI3 : RationalInterval := ⟨(-1922324285 : ℚ) / 1099511627776, (961162071 : ℚ) / 549755813888⟩
def oldRow4 : RationalVector := ![(-2445109880189933529 : ℚ) / 1099511627776, (-284041164572693085 : ℚ) / 68719476736, (90022291323953993 : ℚ) / 549755813888]
def oldI4 : RationalInterval := ⟨(-1946020385 : ℚ) / 1099511627776, (243252529 : ℚ) / 137438953472⟩
def oldRow5 : RationalVector := ![(-1162241470943712697 : ℚ) / 549755813888, (-3912732570455304763 : ℚ) / 1099511627776, (369424297480054007 : ℚ) / 1099511627776]
def oldI5 : RationalInterval := ⟨(-983597767 : ℚ) / 549755813888, (1967195377 : ℚ) / 1099511627776⟩
def oldRow6 : RationalVector := ![(-1102227576525379883 : ℚ) / 549755813888, (-416689113115594289 : ℚ) / 137438953472, (485289362831667215 : ℚ) / 1099511627776]
def oldI6 : RationalInterval := ⟨(-993036181 : ℚ) / 549755813888, (1986072199 : ℚ) / 1099511627776⟩
def oldRow7 : RationalVector := ![(-2085788687598723177 : ℚ) / 1099511627776, (-2814239324204883103 : ℚ) / 1099511627776, (546658262710765965 : ℚ) / 1099511627776]
def oldI7 : RationalInterval := ⟨(-2002862407 : ℚ) / 1099511627776, (62589445 : ℚ) / 34359738368⟩
def oldRow8 : RationalVector := ![(-246121444270133415 : ℚ) / 137438953472, (-2356328228797522181 : ℚ) / 1099511627776, (284502017350023287 : ℚ) / 549755813888]
def oldI8 : RationalInterval := ⟨(-1008882581 : ℚ) / 549755813888, (1008882495 : ℚ) / 549755813888⟩
def oldRow9 : RationalVector := ![(-231782842557023213 : ℚ) / 137438953472, (-1957794363831840665 : ℚ) / 1099511627776, (564408955640665369 : ℚ) / 1099511627776]
def oldI9 : RationalInterval := ⟨(-1015485419 : ℚ) / 549755813888, (2030970665 : ℚ) / 1099511627776⟩
def oldRow10 : RationalVector := ![(-1741746064591827699 : ℚ) / 1099511627776, (-1614818851093699307 : ℚ) / 1099511627776, (542015621007488421 : ℚ) / 1099511627776]
def oldI10 : RationalInterval := ⟨(-2042654929 : ℚ) / 1099511627776, (510663689 : ℚ) / 274877906944⟩
def oldRow11 : RationalVector := ![(-815693757304702609 : ℚ) / 549755813888, (-661350867531060597 : ℚ) / 549755813888, (31785916753769155 : ℚ) / 68719476736]
def oldI11 : RationalInterval := ⟨(-8019455 : ℚ) / 4294967296, (513245077 : ℚ) / 274877906944⟩
def oldRow12 : RationalVector := ![(-761546522789376991 : ℚ) / 549755813888, (-1076414771660423873 : ℚ) / 1099511627776, (234486062423602261 : ℚ) / 549755813888]
def oldI12 : RationalInterval := ⟨(-2062099563 : ℚ) / 1099511627776, (2062099393 : ℚ) / 1099511627776⟩
def oldRow13 : RationalVector := ![(-708382297464887009 : ℚ) / 549755813888, (-435455800472368107 : ℚ) / 549755813888, (106670534467407593 : ℚ) / 274877906944]
def oldI13 : RationalInterval := ⟨(-1035077195 : ℚ) / 549755813888, (2070154219 : ℚ) / 1099511627776⟩
def oldRow14 : RationalVector := ![(-82021990195001099 : ℚ) / 68719476736, (-350649234569000243 : ℚ) / 549755813888, (384129943346736255 : ℚ) / 1099511627776]
def oldI14 : RationalInterval := ⟨(-2077278603 : ℚ) / 1099511627776, (2077278431 : ℚ) / 1099511627776⟩
def oldRow15 : RationalVector := ![(-302474106738437277 : ℚ) / 274877906944, (-562928850494499531 : ℚ) / 1099511627776, (342970418197834521 : ℚ) / 1099511627776]
def oldI15 : RationalInterval := ⟨(-2083598745 : ℚ) / 1099511627776, (1041799287 : ℚ) / 549755813888⟩
def oldRow16 : RationalVector := ![(-1057935084727159057 : ℚ) / 1099511627776, (-451458568280123861 : ℚ) / 1099511627776, (152147985908701157 : ℚ) / 549755813888]
def oldI16 : RationalInterval := ⟨(-522308959 : ℚ) / 274877906944, (1044617833 : ℚ) / 549755813888⟩
def oldRow17 : RationalVector := ![(-915952863128794749 : ℚ) / 1099511627776, (-90720229654409289 : ℚ) / 274877906944, (134394624316812337 : ℚ) / 549755813888]
def oldI17 : RationalInterval := ⟨(-2094307071 : ℚ) / 1099511627776, (1047153451 : ℚ) / 549755813888⟩
def oldRow18 : RationalVector := ![(-792184493085131303 : ℚ) / 1099511627776, (-293550822281826365 : ℚ) / 1099511627776, (118417311968195581 : ℚ) / 549755813888]
def oldI18 : RationalInterval := ⟨(-1049436913 : ℚ) / 549755813888, (2098873657 : ℚ) / 1099511627776⟩
def oldRow19 : RationalVector := ![(-171083485062599493 : ℚ) / 274877906944, (-938285196631493 : ℚ) / 4294967296, (208599827993037459 : ℚ) / 1099511627776]
def oldI19 : RationalInterval := ⟨(-2102648197 : ℚ) / 1099511627776, (2102648029 : ℚ) / 1099511627776⟩
def oldRow20 : RationalVector := ![(-295215328021621183 : ℚ) / 549755813888, (-199950251337744703 : ℚ) / 1099511627776, (23012034204354807 : ℚ) / 137438953472]
def oldI20 : RationalInterval := ⟨(-1052902145 : ℚ) / 549755813888, (1052902061 : ℚ) / 549755813888⟩
def oldRow21 : RationalVector := ![(-127190812532928203 : ℚ) / 274877906944, (-2660978990698917 : ℚ) / 17179869184, (40806063591102489 : ℚ) / 274877906944]
def oldI21 : RationalInterval := ⟨(-2108467361 : ℚ) / 1099511627776, (2108467193 : ℚ) / 1099511627776⟩
def oldRow22 : RationalVector := ![(-437832786039190397 : ℚ) / 1099511627776, (-37284346460746093 : ℚ) / 274877906944, (72903636954928057 : ℚ) / 549755813888]
def oldI22 : RationalInterval := ⟨(-1055364951 : ℚ) / 549755813888, (1055364867 : ℚ) / 549755813888⟩
def oldRow23 : RationalVector := ![(-376319064381272589 : ℚ) / 1099511627776, (-67344525594317735 : ℚ) / 549755813888, (131618360380226293 : ℚ) / 1099511627776]
def oldI23 : RationalInterval := ⟨(-2112662411 : ℚ) / 1099511627776, (528165561 : ℚ) / 274877906944⟩
def oldRow24 : RationalVector := ![(-323055532995291567 : ℚ) / 1099511627776, (-62760070203198377 : ℚ) / 549755813888, (60200119322386915 : ℚ) / 549755813888]
def oldI24 : RationalInterval := ⟨(-528581305 : ℚ) / 274877906944, (2114325053 : ℚ) / 1099511627776⟩
def oldRow25 : RationalVector := ![(-138504973730682121 : ℚ) / 549755813888, (-60243873543312731 : ℚ) / 549755813888, (111880592086797715 : ℚ) / 1099511627776]
def oldI25 : RationalInterval := ⟨(-2115764287 : ℚ) / 1099511627776, (264470515 : ℚ) / 137438953472⟩
def oldRow26 : RationalVector := ![(-29658610994729395 : ℚ) / 137438953472, (-118707317121944875 : ℚ) / 1099511627776, (52891624951835579 : ℚ) / 549755813888]
def oldI26 : RationalInterval := ⟨(-1058508553 : ℚ) / 549755813888, (529254235 : ℚ) / 274877906944⟩
def oldRow27 : RationalVector := ![(-203024894394166175 : ℚ) / 1099511627776, (-119516220050274505 : ℚ) / 1099511627776, (101835911726172703 : ℚ) / 1099511627776]
def oldI27 : RationalInterval := ⟨(-1059057823 : ℚ) / 549755813888, (264764435 : ℚ) / 137438953472⟩
def oldRow28 : RationalVector := ![(-43391355224873177 : ℚ) / 274877906944, (-15304960110615513 : ℚ) / 137438953472, (24943727116195959 : ℚ) / 274877906944]
def oldI28 : RationalInterval := ⟨(-1059543869 : ℚ) / 549755813888, (529771893 : ℚ) / 274877906944⟩
def oldRow29 : RationalVector := ![(-74131551721494937 : ℚ) / 549755813888, (-126505014143711377 : ℚ) / 1099511627776, (99347458187148543 : ℚ) / 1099511627776]
def oldI29 : RationalInterval := ⟨(-2119958125 : ℚ) / 1099511627776, (2119957959 : ℚ) / 1099511627776⟩
def oldRow30 : RationalVector := ![(-126567027136928353 : ℚ) / 1099511627776, (-130184474277952309 : ℚ) / 1099511627776, (100311891511806555 : ℚ) / 1099511627776]
def oldI30 : RationalInterval := ⟨(-2120749327 : ℚ) / 1099511627776, (2120749161 : ℚ) / 1099511627776⟩
def oldRow31 : RationalVector := ![(-26998701030631409 : ℚ) / 274877906944, (-67509826010934165 : ℚ) / 549755813888, (102436399577531809 : ℚ) / 1099511627776]
def oldI31 : RationalInterval := ⟨(-265186273 : ℚ) / 137438953472, (1060745009 : ℚ) / 549755813888⟩
def oldRow32 : RationalVector := ![(-92125350636099427 : ℚ) / 1099511627776, (-140828666473836435 : ℚ) / 1099511627776, (105497035231504207 : ℚ) / 1099511627776]
def oldI32 : RationalInterval := ⟨(-1061145461 : ℚ) / 549755813888, (530572689 : ℚ) / 274877906944⟩
def oldRow33 : RationalVector := ![(-9824037270173727 : ℚ) / 137438953472, (-73743240223111771 : ℚ) / 549755813888, (109276049375896431 : ℚ) / 1099511627776]
def oldI33 : RationalInterval := ⟨(-530827999 : ℚ) / 274877906944, (1061655915 : ℚ) / 549755813888⟩
def oldRow34 : RationalVector := ![(-33538999623893483 : ℚ) / 549755813888, (-154909417379118711 : ℚ) / 1099511627776, (113562298514520451 : ℚ) / 1099511627776]
def oldI34 : RationalInterval := ⟨(-2124653061 : ℚ) / 1099511627776, (2124652895 : ℚ) / 1099511627776⟩
def oldRow35 : RationalVector := ![(-57308101151709843 : ℚ) / 1099511627776, (-40761589864015669 : ℚ) / 274877906944, (118156620953105789 : ℚ) / 1099511627776]
def oldI35 : RationalInterval := ⟨(-531612131 : ℚ) / 274877906944, (1063224179 : ℚ) / 549755813888⟩
def oldRow36 : RationalVector := ![(-49046665128105449 : ℚ) / 1099511627776, (-171876171670711615 : ℚ) / 1099511627776, (61443522598304473 : ℚ) / 549755813888]
def oldI36 : RationalInterval := ⟨(-2128897673 : ℚ) / 1099511627776, (2128897507 : ℚ) / 1099511627776⟩
def oldRow37 : RationalVector := ![(-42091809402278539 : ℚ) / 1099511627776, (-181411449749209807 : ℚ) / 1099511627776, (127641842951492873 : ℚ) / 1099511627776]
def oldI37 : RationalInterval := ⟨(-1066143789 : ℚ) / 549755813888, (533071853 : ℚ) / 274877906944⟩
def oldRow38 : RationalVector := ![(-36271851707233769 : ℚ) / 1099511627776, (-47927270784113791 : ℚ) / 274877906944, (33108284544368099 : ℚ) / 274877906944]
def oldI38 : RationalInterval := ⟨(-2137013807 : ℚ) / 1099511627776, (2137013641 : ℚ) / 1099511627776⟩
def oldRow39 : RationalVector := ![(-31441923864375679 : ℚ) / 1099511627776, (-202888271334835057 : ℚ) / 1099511627776, (137510189466945735 : ℚ) / 1099511627776]
def oldI39 : RationalInterval := ⟨(-2143673115 : ℚ) / 1099511627776, (2143672949 : ℚ) / 1099511627776⟩
def oldRow40 : RationalVector := ![(-6870256613400991 : ℚ) / 274877906944, (-215156407931652369 : ℚ) / 1099511627776, (135780269233449623 : ℚ) / 1099511627776]
def oldI40 : RationalInterval := ⟨(-538360425 : ℚ) / 274877906944, (2153441535 : ℚ) / 1099511627776⟩
def oldRow41 : RationalVector := ![(-6072371416226327 : ℚ) / 274877906944, (-228842527110776919 : ℚ) / 1099511627776, (65217588201679775 : ℚ) / 549755813888]
def oldI41 : RationalInterval := ⟨(-1084407391 : ℚ) / 549755813888, (2168814617 : ℚ) / 1099511627776⟩
def oldRow42 : RationalVector := ![(-10893382919488145 : ℚ) / 549755813888, (-244436766370810365 : ℚ) / 1099511627776, (125793477741758989 : ℚ) / 1099511627776]
def oldI42 : RationalInterval := ⟨(-1096310567 : ℚ) / 549755813888, (2192620969 : ℚ) / 1099511627776⟩
def oldRow43 : RationalVector := ![(-9954789290850269 : ℚ) / 549755813888, (-262632776576158673 : ℚ) / 1099511627776, (15396856434340775 : ℚ) / 137438953472]
def oldI43 : RationalInterval := ⟨(-2228237695 : ℚ) / 1099511627776, (1114118765 : ℚ) / 549755813888⟩
def oldRow44 : RationalVector := ![(-18610211703358625 : ℚ) / 1099511627776, (-284368836760896687 : ℚ) / 1099511627776, (123595702149421879 : ℚ) / 1099511627776]
def oldI44 : RationalInterval := ⟨(-2279166645 : ℚ) / 1099511627776, (142447905 : ℚ) / 68719476736⟩
def oldRow45 : RationalVector := ![(-17854979218632109 : ℚ) / 1099511627776, (-310863282282945037 : ℚ) / 1099511627776, (127268671935516703 : ℚ) / 1099511627776]
def oldI45 : RationalInterval := ⟨(-1173200013 : ℚ) / 549755813888, (2346399861 : ℚ) / 1099511627776⟩
def oldRow46 : RationalVector := ![(-17622670347267477 : ℚ) / 1099511627776, (-157217586087893751 : ℚ) / 549755813888, (133318787238163989 : ℚ) / 1099511627776]
def oldI46 : RationalInterval := ⟨(-2426826183 : ℚ) / 1099511627776, (1213413009 : ℚ) / 549755813888⟩
def oldRow47 : RationalVector := ![(-4475713894264583 : ℚ) / 274877906944, (-149002384133015799 : ℚ) / 549755813888, (139990890958010865 : ℚ) / 1099511627776]
def oldI47 : RationalInterval := ⟨(-2512915973 : ℚ) / 1099511627776, (78528619 : ℚ) / 34359738368⟩
def oldRow48 : RationalVector := ![(-18693895058192587 : ℚ) / 1099511627776, (-285765026084547409 : ℚ) / 1099511627776, (145327684792268903 : ℚ) / 1099511627776]
def oldI48 : RationalInterval := ⟨(-648741005 : ℚ) / 274877906944, (2594963855 : ℚ) / 1099511627776⟩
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

end ABCFlow.ExitAdjacentScalar8
