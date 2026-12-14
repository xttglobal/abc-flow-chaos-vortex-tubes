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
namespace ABCFlow.ExitAdjacentScalar8
open ScalarPositionStep ExitScalarAssembly QuadraticStepCertificate
def newRow0 : RationalVector := ![(-18693895058192587 : ℚ) / 1099511627776, (-285765026084547409 : ℚ) / 1099511627776, (145327684792268903 : ℚ) / 1099511627776]
def newI0 : RationalInterval := oldI48
def newRow1 : RationalVector := ![(-19999876990724655 : ℚ) / 1099511627776, (-138629728879383077 : ℚ) / 549755813888, (147940878700901875 : ℚ) / 1099511627776]
def newI1 : RationalInterval := ⟨(-2626503061 : ℚ) / 1099511627776, (164156431 : ℚ) / 68719476736⟩
def newRow2 : RationalVector := ![(-5457376726713875 : ℚ) / 274877906944, (-272179990052551625 : ℚ) / 1099511627776, (2241192707564731 : ℚ) / 17179869184]
def newI2 : RationalInterval := ⟨(-2654805715 : ℚ) / 1099511627776, (1327402775 : ℚ) / 549755813888⟩
def newRow3 : RationalVector := ![(-24190378263493445 : ℚ) / 1099511627776, (-270478255292222013 : ℚ) / 1099511627776, (31331192555403537 : ℚ) / 274877906944]
def newI3 : RationalInterval := ⟨(-1339194555 : ℚ) / 549755813888, (2678388945 : ℚ) / 1099511627776⟩
def newRow4 : RationalVector := ![(-27085261625323803 : ℚ) / 1099511627776, (-31097791584502017 : ℚ) / 137438953472, (13709014461576419 : ℚ) / 137438953472]
def newI4 : RationalInterval := ⟨(-2696956673 : ℚ) / 1099511627776, (674239127 : ℚ) / 274877906944⟩
def newRow5 : RationalVector := ![(-30507332949738771 : ℚ) / 1099511627776, (-217405158873941043 : ℚ) / 1099511627776, (48278568891389283 : ℚ) / 549755813888]
def newI5 : RationalInterval := ⟨(-2710994843 : ℚ) / 1099511627776, (1355497339 : ℚ) / 549755813888⟩
def newRow6 : RationalVector := ![(-2152228636827427 : ℚ) / 68719476736, (-96148766448380895 : ℚ) / 549755813888, (2685222391839061 : ℚ) / 34359738368]
def newI6 : RationalInterval := ⟨(-2721380939 : ℚ) / 1099511627776, (1360690387 : ℚ) / 549755813888⟩
def newRow7 : RationalVector := ![(-4853998056029371 : ℚ) / 137438953472, (-85937496200853961 : ℚ) / 549755813888, (4847640727407873 : ℚ) / 68719476736]
def newI7 : RationalInterval := ⟨(-2728948345 : ℚ) / 1099511627776, (682237045 : ℚ) / 274877906944⟩
def newRow8 : RationalVector := ![(-43640220254979259 : ℚ) / 1099511627776, (-155442459732645119 : ℚ) / 1099511627776, (71096413651356127 : ℚ) / 1099511627776]
def newI8 : RationalInterval := ⟨(-2734514285 : ℚ) / 1099511627776, (341814265 : ℚ) / 137438953472⟩
def newRow9 : RationalVector := ![(-24043907870919283 : ℚ) / 549755813888, (-142903645954722365 : ℚ) / 1099511627776, (16507247869497533 : ℚ) / 274877906944]
def newI9 : RationalInterval := ⟨(-2738688263 : ℚ) / 1099511627776, (1369344049 : ℚ) / 549755813888⟩
def newRow10 : RationalVector := ![(-52013427793110169 : ℚ) / 1099511627776, (-134596417348834385 : ℚ) / 1099511627776, (13968121289918083 : ℚ) / 274877906944]
def newI10 : RationalInterval := ⟨(-2741946185 : ℚ) / 1099511627776, (685486505 : ℚ) / 274877906944⟩
def newRow11 : RationalVector := ![(-13801497229975251 : ℚ) / 274877906944, (-65583462864514513 : ℚ) / 549755813888, (45387804182661561 : ℚ) / 1099511627776]
def newI11 : RationalInterval := ⟨(-686149413 : ℚ) / 274877906944, (2744597487 : ℚ) / 1099511627776⟩
def newRow12 : RationalVector := ![(-7168945561853353 : ℚ) / 137438953472, (-133428041737485067 : ℚ) / 1099511627776, (17438809630283301 : ℚ) / 549755813888]
def newI12 : RationalInterval := ⟨(-343357635 : ℚ) / 137438953472, (686715229 : ℚ) / 274877906944⟩
def newRow13 : RationalVector := ![(-58226206919527551 : ℚ) / 1099511627776, (-142163923635130057 : ℚ) / 1099511627776, (23279894805646493 : ℚ) / 1099511627776]
def newI13 : RationalInterval := ⟨(-2748894241 : ℚ) / 1099511627776, (2748894077 : ℚ) / 1099511627776⟩
def newRow14 : RationalVector := ![(-57746372007328483 : ℚ) / 1099511627776, (-78931402456517221 : ℚ) / 549755813888, (9558558069420201 : ℚ) / 1099511627776]
def newI14 : RationalInterval := ⟨(-85963093 : ℚ) / 34359738368, (687704703 : ℚ) / 274877906944⟩
def newRow15 : RationalVector := ![(-3499071285977723 : ℚ) / 68719476736, (-180401230738199385 : ℚ) / 1099511627776, (-7339130130399627 : ℚ) / 1099511627776]
def newI15 : RationalInterval := ⟨(-2752740667 : ℚ) / 1099511627776, (2752740503 : ℚ) / 1099511627776⟩
def newRow16 : RationalVector := ![(-53147947532664215 : ℚ) / 1099511627776, (-204548224450971725 : ℚ) / 1099511627776, (-28496424342182463 : ℚ) / 1099511627776]
def newI16 : RationalInterval := ⟨(-2754841621 : ℚ) / 1099511627776, (2754841457 : ℚ) / 1099511627776⟩
def newRow17 : RationalVector := ![(-47116551253390369 : ℚ) / 1099511627776, (-213900044862581407 : ℚ) / 1099511627776, (-27505546772917307 : ℚ) / 549755813888]
def newI17 : RationalInterval := ⟨(-2757558429 : ℚ) / 1099511627776, (2757558265 : ℚ) / 1099511627776⟩
def newRow18 : RationalVector := ![(-41421483993174431 : ℚ) / 1099511627776, (-114068150031258311 : ℚ) / 549755813888, (-87946134577463655 : ℚ) / 1099511627776]
def newI18 : RationalInterval := ⟨(-2761182751 : ℚ) / 1099511627776, (2761182587 : ℚ) / 1099511627776⟩
def newRow19 : RationalVector := ![(-4582925508712575 : ℚ) / 137438953472, (-30789381926250985 : ℚ) / 137438953472, (-32060588564544311 : ℚ) / 274877906944]
def newI19 : RationalInterval := ⟨(-2766336115 : ℚ) / 1099511627776, (2766335951 : ℚ) / 1099511627776⟩
def newRow20 : RationalVector := ![(-16291597329151311 : ℚ) / 549755813888, (-133936717977129091 : ℚ) / 549755813888, (-88293367984511879 : ℚ) / 549755813888]
def newI20 : RationalInterval := ⟨(-1386944647 : ℚ) / 549755813888, (1386944565 : ℚ) / 549755813888⟩
def newRow21 : RationalVector := ![(-29018071243853499 : ℚ) / 1099511627776, (-292470700757140511 : ℚ) / 1099511627776, (-7288425391433473 : ℚ) / 34359738368]
def newI21 : RationalInterval := ⟨(-174064287 : ℚ) / 68719476736, (696257107 : ℚ) / 274877906944⟩
def newRow22 : RationalVector := ![(-25864103601108589 : ℚ) / 1099511627776, (-79962948919578733 : ℚ) / 274877906944, (-74436323863559481 : ℚ) / 274877906944]
def newI22 : RationalInterval := ⟨(-1400606735 : ℚ) / 549755813888, (1400606653 : ℚ) / 549755813888⟩
def newRow23 : RationalVector := ![(-2881887598952299 : ℚ) / 137438953472, (-349720925064711693 : ℚ) / 1099511627776, (-92185104216093585 : ℚ) / 274877906944]
def newI23 : RationalInterval := ⟨(-2824739461 : ℚ) / 1099511627776, (2824739297 : ℚ) / 1099511627776⟩
def newRow24 : RationalVector := ![(-10274948840319221 : ℚ) / 549755813888, (-47703423779115313 : ℚ) / 137438953472, (-221770703776376549 : ℚ) / 549755813888]
def newI24 : RationalInterval := ⟨(-2858929735 : ℚ) / 1099511627776, (714732393 : ℚ) / 274877906944⟩
def newRow25 : RationalVector := ![(-9162083719462107 : ℚ) / 549755813888, (-414878532867373011 : ℚ) / 1099511627776, (-517949826445677479 : ℚ) / 1099511627776]
def newI25 : RationalInterval := ⟨(-1454135081 : ℚ) / 549755813888, (2908269999 : ℚ) / 1099511627776⟩
def newRow26 : RationalVector := ![(-16364791608065633 : ℚ) / 1099511627776, (-224227096458864567 : ℚ) / 549755813888, (-586249932632485055 : ℚ) / 1099511627776]
def newI26 : RationalInterval := ⟨(-2978492965 : ℚ) / 1099511627776, (2978492803 : ℚ) / 1099511627776⟩
def newRow27 : RationalVector := ![(-3666446055272171 : ℚ) / 274877906944, (-234739582796047335 : ℚ) / 549755813888, (-641769483008473571 : ℚ) / 1099511627776]
def newI27 : RationalInterval := ⟨(-1538151971 : ℚ) / 549755813888, (769075945 : ℚ) / 274877906944⟩
def newRow28 : RationalVector := ![(-6612641258729897 : ℚ) / 549755813888, (-494490373636725569 : ℚ) / 1099511627776, (-339173519445546613 : ℚ) / 549755813888]
def newI28 : RationalInterval := ⟨(-1604200459 : ℚ) / 549755813888, (3208400757 : ℚ) / 1099511627776⟩
def newRow29 : RationalVector := ![(-12043389376044545 : ℚ) / 1099511627776, (-524334110535608659 : ℚ) / 1099511627776, (-346426708341621767 : ℚ) / 549755813888]
def newI29 : RationalInterval := ⟨(-3379424845 : ℚ) / 1099511627776, (3379424685 : ℚ) / 1099511627776⟩
def newRow30 : RationalVector := ![(-5560386858068955 : ℚ) / 549755813888, (-139908778630430197 : ℚ) / 274877906944, (-688212683497163215 : ℚ) / 1099511627776]
def newI30 : RationalInterval := ⟨(-3588857341 : ℚ) / 1099511627776, (3588857181 : ℚ) / 1099511627776⟩
def newRow31 : RationalVector := ![(-10457957310480035 : ℚ) / 1099511627776, (-581100506504051891 : ℚ) / 1099511627776, (-675228339208445185 : ℚ) / 1099511627776]
def newI31 : RationalInterval := ⟨(-3827861253 : ℚ) / 1099511627776, (3827861093 : ℚ) / 1099511627776⟩
def newRow32 : RationalVector := ![(-10055183125392309 : ℚ) / 1099511627776, (-595569780333021331 : ℚ) / 1099511627776, (-167711498125689061 : ℚ) / 274877906944]
def newI32 : RationalInterval := ⟨(-4079601991 : ℚ) / 1099511627776, (509950229 : ℚ) / 137438953472⟩
def newRow33 : RationalVector := ![(-1239089014555055 : ℚ) / 137438953472, (-606861207180432259 : ℚ) / 1099511627776, (-345926815335827851 : ℚ) / 549755813888]
def newI33 : RationalInterval := ⟨(-1080271043 : ℚ) / 274877906944, (1080271003 : ℚ) / 274877906944⟩
def newRow34 : RationalVector := ![(-5015681623574759 : ℚ) / 549755813888, (-616570266532151839 : ℚ) / 1099511627776, (-373340100310457285 : ℚ) / 549755813888]
def newI34 : RationalInterval := ⟨(-284455545 : ℚ) / 68719476736, (284455535 : ℚ) / 68719476736⟩
def newRow35 : RationalVector := ![(-325409602539397 : ℚ) / 34359738368, (-626763572414015841 : ℚ) / 1099511627776, (-415378506211166245 : ℚ) / 549755813888]
def newI35 : RationalInterval := ⟨(-4778378633 : ℚ) / 1099511627776, (4778378473 : ℚ) / 1099511627776⟩
def newRow36 : RationalVector := ![(-5530770617228721 : ℚ) / 549755813888, (-557774666200194097 : ℚ) / 1099511627776, (-928949714657013921 : ℚ) / 1099511627776]
def newI36 : RationalInterval := ⟨(-627004491 : ℚ) / 137438953472, (627004471 : ℚ) / 137438953472⟩
def newRow37 : RationalVector := ![(-11982091390996865 : ℚ) / 1099511627776, (-30586771936854797 : ℚ) / 68719476736, (-1023076042599024245 : ℚ) / 1099511627776]
def newI37 : RationalInterval := ⟨(-5246464173 : ℚ) / 1099511627776, (5246464013 : ℚ) / 1099511627776⟩
def newRow38 : RationalVector := ![(-411931440404061 : ℚ) / 34359738368, (-111272364940775561 : ℚ) / 274877906944, (-67832948366479339 : ℚ) / 68719476736]
def newI38 : RationalInterval := ⟨(-681333633 : ℚ) / 137438953472, (681333613 : ℚ) / 137438953472⟩
def newRow39 : RationalVector := ![(-14668599124756843 : ℚ) / 1099511627776, (-415919885512579179 : ℚ) / 1099511627776, (-253555409559263279 : ℚ) / 274877906944]
def newI39 : RationalInterval := ⟨(-5619418399 : ℚ) / 1099511627776, (5619418239 : ℚ) / 1099511627776⟩
def newRow40 : RationalVector := ![(-4112447044102425 : ℚ) / 274877906944, (-396880763677484267 : ℚ) / 1099511627776, (-466047908593616799 : ℚ) / 549755813888]
def newI40 : RationalInterval := ⟨(-2875904087 : ℚ) / 549755813888, (2875904007 : ℚ) / 549755813888⟩
def newRow41 : RationalVector := ![(-18529743195124851 : ℚ) / 1099511627776, (-192479455396977891 : ℚ) / 549755813888, (-420297553052505797 : ℚ) / 549755813888]
def newI41 : RationalInterval := ⟨(-5852026617 : ℚ) / 1099511627776, (5852026457 : ℚ) / 1099511627776⟩
def newRow42 : RationalVector := ![(-10453215569347511 : ℚ) / 549755813888, (-378214671426566231 : ℚ) / 1099511627776, (-361350726739788791 : ℚ) / 549755813888]
def newI42 : RationalInterval := ⟨(-5926422105 : ℚ) / 1099511627776, (2963210973 : ℚ) / 549755813888⟩
def newRow43 : RationalVector := ![(-5891663157913241 : ℚ) / 274877906944, (-187659796567652467 : ℚ) / 549755813888, (-299695484679348481 : ℚ) / 549755813888]
def newI43 : RationalInterval := ⟨(-5980590759 : ℚ) / 1099511627776, (747573825 : ℚ) / 137438953472⟩
def newRow44 : RationalVector := ![(-3309984702029235 : ℚ) / 137438953472, (-375314066247721759 : ℚ) / 1099511627776, (-240702471905278151 : ℚ) / 549755813888]
def newI44 : RationalInterval := ⟨(-188122131 : ℚ) / 34359738368, (3009954017 : ℚ) / 549755813888⟩
def newRow45 : RationalVector := ![(-14795449541058685 : ℚ) / 549755813888, (-188749279199557433 : ℚ) / 549755813888, (-369512244595851801 : ℚ) / 1099511627776]
def newI45 : RationalInterval := ⟨(-1512171505 : ℚ) / 274877906944, (6048685861 : ℚ) / 1099511627776⟩
def newRow46 : RationalVector := ![(-32812149598379309 : ℚ) / 1099511627776, (-381438034180380643 : ℚ) / 1099511627776, (-65939559355461671 : ℚ) / 274877906944]
def newI46 : RationalInterval := ⟨(-3035038007 : ℚ) / 549755813888, (6070075855 : ℚ) / 1099511627776⟩
def newRow47 : RationalVector := ![(-36017525076839553 : ℚ) / 1099511627776, (-387096312332009945 : ℚ) / 1099511627776, (-163546163895860823 : ℚ) / 1099511627776]
def newI47 : RationalInterval := ⟨(-6086328993 : ℚ) / 1099511627776, (3043164417 : ℚ) / 549755813888⟩
def newRow48 : RationalVector := ![(-19520394337297917 : ℚ) / 549755813888, (-395137253897080037 : ℚ) / 1099511627776, (-67689482433178687 : ℚ) / 1099511627776]
def newI48 : RationalInterval := ⟨(-3049515903 : ℚ) / 549755813888, (6099031647 : ℚ) / 1099511627776⟩
def newRow49 : RationalVector := ![(-1302578711129235 : ℚ) / 34359738368, (-203714985650813583 : ℚ) / 549755813888, (25602391813866219 : ℚ) / 1099511627776]
def newI49 : RationalInterval := ⟨(-763860071 : ℚ) / 137438953472, (6110880409 : ℚ) / 1099511627776⟩
def newRow50 : RationalVector := ![(-21864519932977041 : ℚ) / 549755813888, (-427777764657537107 : ℚ) / 1099511627776, (59412601521031581 : ℚ) / 549755813888]
def newI50 : RationalInterval := ⟨(-1530701081 : ℚ) / 274877906944, (6122804165 : ℚ) / 1099511627776⟩
def newRow51 : RationalVector := ![(-44983669133374603 : ℚ) / 1099511627776, (-231449985133499791 : ℚ) / 549755813888, (215393124956370863 : ℚ) / 1099511627776]
def newI51 : RationalInterval := ⟨(-766941279 : ℚ) / 137438953472, (766941259 : ℚ) / 137438953472⟩
def newRow52 : RationalVector := ![(-45304881142844117 : ℚ) / 1099511627776, (-248014690586579171 : ℚ) / 549755813888, (160009335100830607 : ℚ) / 549755813888]
def newI52 : RationalInterval := ⟨(-1537519021 : ℚ) / 274877906944, (1537518981 : ℚ) / 274877906944⟩
def newRow53 : RationalVector := ![(-44640054747632669 : ℚ) / 1099511627776, (-27975764888567047 : ℚ) / 68719476736, (45610685169710995 : ℚ) / 137438953472]
def newI53 : RationalInterval := ⟨(-6168198823 : ℚ) / 1099511627776, (6168198663 : ℚ) / 1099511627776⟩
def newRow54 : RationalVector := ![(-43041729829464441 : ℚ) / 1099511627776, (-430106049855612337 : ℚ) / 1099511627776, (401435222007468355 : ℚ) / 1099511627776]
def newI54 : RationalInterval := ⟨(-6192125653 : ℚ) / 1099511627776, (1548031373 : ℚ) / 274877906944⟩
def newRow55 : RationalVector := ![(-40658782211011345 : ℚ) / 1099511627776, (-434152858286855215 : ℚ) / 1099511627776, (110342207221769117 : ℚ) / 274877906944]
def newI55 : RationalInterval := ⟨(-3112362829 : ℚ) / 549755813888, (6224725497 : ℚ) / 1099511627776⟩
def newRow56 : RationalVector := ![(-18852728783984675 : ℚ) / 549755813888, (-226594357998565055 : ℚ) / 549755813888, (60976377466321609 : ℚ) / 137438953472]
def newI56 : RationalInterval := ⟨(-6269657757 : ℚ) / 1099511627776, (1567414399 : ℚ) / 274877906944⟩
def newRow57 : RationalVector := ![(-34420180470287079 : ℚ) / 1099511627776, (-241146338465204783 : ℚ) / 549755813888, (16978618709800369 : ℚ) / 34359738368]
def newI57 : RationalInterval := ⟨(-3165873975 : ℚ) / 549755813888, (6331747789 : ℚ) / 1099511627776⟩
def newRow58 : RationalVector := ![(-31028035457928585 : ℚ) / 1099511627776, (-129452526936349793 : ℚ) / 274877906944, (610254547700077155 : ℚ) / 1099511627776]
def newI58 : RationalInterval := ⟨(-6417613485 : ℚ) / 1099511627776, (1604403331 : ℚ) / 274877906944⟩
def newRow59 : RationalVector := ![(-27716001083357385 : ℚ) / 1099511627776, (-557227476008939935 : ℚ) / 1099511627776, (345506823257465787 : ℚ) / 549755813888]
def newI59 : RationalInterval := ⟨(-6536429729 : ℚ) / 1099511627776, (49869 : ℚ) / 8388608⟩
def newRow60 : RationalVector := ![(-12311453407807925 : ℚ) / 549755813888, (-599106753163802587 : ℚ) / 1099511627776, (788111531502313405 : ℚ) / 1099511627776]
def newI60 : RationalInterval := ⟨(-6700726291 : ℚ) / 1099511627776, (6700726131 : ℚ) / 1099511627776⟩
def newRow61 : RationalVector := ![(-10920471032228189 : ℚ) / 549755813888, (-321519241303641235 : ℚ) / 549755813888, (904333884249064285 : ℚ) / 1099511627776]
def newI61 : RationalInterval := ⟨(-6926637257 : ℚ) / 1099511627776, (6926637097 : ℚ) / 1099511627776⟩
def newRow62 : RationalVector := ![(-19423764279680827 : ℚ) / 1099511627776, (-344816206297654039 : ℚ) / 549755813888, (521534784193338391 : ℚ) / 549755813888]
def newI62 : RationalInterval := ⟨(-3616488509 : ℚ) / 549755813888, (7232976859 : ℚ) / 1099511627776⟩
def newRow63 : RationalVector := ![(-219534268362612298989454777033329804474684979271 : ℚ) / 13314323427427090536537841646061993121021952, (-10056392692942210633517863502548979962196862416282794391651781052455 : ℚ) / 15350369798771432981149460696067835498805865750880781600817152, (15938883345384969673254796443863685480109119211052450063440448479825 : ℚ) / 15350369798771432981149460696067835498805865750880781600817152]
def newI63 : RationalInterval := ⟨(-3712544147 : ℚ) / 549755813888, (7425088135 : ℚ) / 1099511627776⟩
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


def W : JetChecker.Box := ![⟨(-6674232040925 : ℚ) / 1099511627776, (-3337074994465 : ℚ) / 549755813888⟩, ⟨(5112626515365 : ℚ) / 549755813888, (5112659909709 : ℚ) / 549755813888⟩, ⟨(10361802373487 : ℚ) / 1099511627776, (2590473723461 : ℚ) / 274877906944⟩]
def C : RationalInterval := ⟨(4681281533039 : ℚ) / 1099511627776, (2390774998407 : ℚ) / 549755813888⟩
def J : RationalInterval := ⟨(-33563383452353 : ℚ) / 549755813888, (33563383616551 : ℚ) / 549755813888⟩
def A : RationalInterval := ⟨(97689886074085235 : ℚ) / 549755813888, (206842735061406873 : ℚ) / 1099511627776⟩
def d : ℚ := (387766123 : ℚ) / 549755813888
def height : ℚ := (81117971983963034466241 : ℚ) / 104857600000000000000000000
def S0 : JetChecker.Box := ![⟨(3899601747754270641 : ℚ) / 18446744073709551616, (1950504855298896975 : ℚ) / 9223372036854775808⟩, ⟨(2298072700279202715 : ℚ) / 18446744073709551616, (2299201984808447571 : ℚ) / 18446744073709551616⟩, ⟨(397443409678525 : ℚ) / 576460752303423488, (14270423539282735 : ℚ) / 18446744073709551616⟩]
def C0 : JetChecker.Box := ![⟨(18029549464683011855 : ℚ) / 18446744073709551616, (18029844965403326447 : ℚ) / 18446744073709551616⟩, ⟨(-18303038051738433265 : ℚ) / 18446744073709551616, (-18302897695050263633 : ℚ) / 18446744073709551616⟩, ⟨(-9223369844701520557 : ℚ) / 9223372036854775808, (-18446738553900485935 : ℚ) / 18446744073709551616⟩]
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
def S1 : JetChecker.Box := ![⟨(1936491159509570245 : ℚ) / 9223372036854775808, (3927620967002058131 : ℚ) / 18446744073709551616⟩, ⟨(1135922205052517415 : ℚ) / 9223372036854775808, (2325425503650005219 : ℚ) / 18446744073709551616⟩, ⟨(-13304385519465661 : ℚ) / 18446744073709551616, (10073244784627967 : ℚ) / 4611686018427387904⟩]
def C1 : JetChecker.Box := ![⟨(18023944595386287193 : ℚ) / 18446744073709551616, (18035412056981768055 : ℚ) / 18446744073709551616⟩, ⟨(-18306278625027686815 : ℚ) / 18446744073709551616, (-18299619129883882653 : ℚ) / 18446744073709551616⟩, ⟨(-4611689650996228993 : ℚ) / 4611686018427387904, (-18446700068016136163 : ℚ) / 18446744073709551616⟩]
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

end ABCFlow.ExitAdjacentScalar8
