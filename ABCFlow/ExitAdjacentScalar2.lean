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
namespace ABCFlow.ExitAdjacentScalar2
open ScalarPositionStep ExitScalarAssembly QuadraticStepCertificate
def newRow0 : RationalVector := ![(-18772135609601515 : ℚ) / 1099511627776, (-286051046471196523 : ℚ) / 1099511627776, (2301361583105343 : ℚ) / 17179869184]
def newI0 : RationalInterval := oldI48
def newRow1 : RationalVector := ![(-5020895884411951 : ℚ) / 274877906944, (-138768277112831705 : ℚ) / 549755813888, (74988371319639861 : ℚ) / 549755813888]
def newI1 : RationalInterval := ⟨(-569274513 : ℚ) / 274877906944, (2277097879 : ℚ) / 1099511627776⟩
def newRow2 : RationalVector := ![(-21920871100998061 : ℚ) / 1099511627776, (-272450964233846793 : ℚ) / 1099511627776, (18185255510421275 : ℚ) / 137438953472]
def newI2 : RationalInterval := ⟨(-1142712617 : ℚ) / 549755813888, (2285425061 : ℚ) / 1099511627776⟩
def newRow3 : RationalVector := ![(-1518226471116183 : ℚ) / 68719476736, (-67686362530114389 : ℚ) / 274877906944, (127194629525631409 : ℚ) / 1099511627776]
def newI3 : RationalInterval := ⟨(-2292444279 : ℚ) / 1099511627776, (2292444105 : ℚ) / 1099511627776⟩
def newRow4 : RationalVector := ![(-27198623008707181 : ℚ) / 1099511627776, (-249024605805856365 : ℚ) / 1099511627776, (111389252788358325 : ℚ) / 1099511627776]
def newI4 : RationalInterval := ⟨(-574515475 : ℚ) / 274877906944, (1149030863 : ℚ) / 549755813888⟩
def newRow5 : RationalVector := ![(-15317508454953607 : ℚ) / 549755813888, (-54402901874093499 : ℚ) / 274877906944, (98139912370469765 : ℚ) / 1099511627776]
def newI5 : RationalInterval := ⟨(-575593705 : ℚ) / 274877906944, (1151187323 : ℚ) / 549755813888⟩
def newRow6 : RationalVector := ![(-8644945894394791 : ℚ) / 274877906944, (-192472363313004179 : ℚ) / 1099511627776, (21848168192648679 : ℚ) / 274877906944]
def newI6 : RationalInterval := ⟨(-72050803 : ℚ) / 34359738368, (1152812761 : ℚ) / 549755813888⟩
def newRow7 : RationalVector := ![(-38994510014259333 : ℚ) / 1099511627776, (-86010004172414819 : ℚ) / 549755813888, (78928146391107647 : ℚ) / 1099511627776]
def newI7 : RationalInterval := ⟨(-1154001365 : ℚ) / 549755813888, (577000639 : ℚ) / 274877906944⟩
def newRow8 : RationalVector := ![(-21911434992792655 : ℚ) / 549755813888, (-155557711915788801 : ℚ) / 1099511627776, (72381530550612853 : ℚ) / 1099511627776]
def newI8 : RationalInterval := ⟨(-2309778359 : ℚ) / 1099511627776, (2309778185 : ℚ) / 1099511627776⟩
def newRow9 : RationalVector := ![(-3018067514371863 : ℚ) / 68719476736, (-142987779264261813 : ℚ) / 1099511627776, (33627231638103977 : ℚ) / 549755813888]
def newI9 : RationalInterval := ⟨(-2311138823 : ℚ) / 1099511627776, (2311138649 : ℚ) / 1099511627776⟩
def newRow10 : RationalVector := ![(-52231122353742569 : ℚ) / 1099511627776, (-134646885962897003 : ℚ) / 1099511627776, (444928363191109 : ℚ) / 8589934592]
def newI10 : RationalInterval := ⟨(-2312222943 : ℚ) / 1099511627776, (144513923 : ℚ) / 68719476736⟩
def newRow11 : RationalVector := ![(-55437045476104111 : ℚ) / 1099511627776, (-131180191565420277 : ℚ) / 1099511627776, (23165344134032581 : ℚ) / 549755813888]
def newI11 : RationalInterval := ⟨(-289142401 : ℚ) / 137438953472, (2313139033 : ℚ) / 1099511627776⟩
def newRow12 : RationalVector := ![(-57591601042388027 : ℚ) / 1099511627776, (-33349963693350337 : ℚ) / 274877906944, (35717676527269979 : ℚ) / 1099511627776]
def newI12 : RationalInterval := ⟨(-2313952865 : ℚ) / 1099511627776, (2313952691 : ℚ) / 1099511627776⟩
def newRow13 : RationalVector := ![(-913592252413467 : ℚ) / 17179869184, (-71044886964778513 : ℚ) / 549755813888, (24045890218342149 : ℚ) / 1099511627776]
def newI13 : RationalInterval := ⟨(-289338987 : ℚ) / 137438953472, (1157355861 : ℚ) / 549755813888⟩
def newRow14 : RationalVector := ![(-14497015240932827 : ℚ) / 274877906944, (-78869304068793533 : ℚ) / 549755813888, (1284629276936697 : ℚ) / 137438953472]
def newI14 : RationalInterval := ⟨(-289431887 : ℚ) / 137438953472, (1157727461 : ℚ) / 549755813888⟩
def newRow15 : RationalVector := ![(-878429033697423 : ℚ) / 17179869184, (-90112115512902027 : ℚ) / 549755813888, (-6642683724382143 : ℚ) / 1099511627776]
def newI15 : RationalInterval := ⟨(-1158109315 : ℚ) / 549755813888, (289527307 : ℚ) / 137438953472⟩
def newRow16 : RationalVector := ![(-53370390458991977 : ℚ) / 1099511627776, (-204322613114085827 : ℚ) / 1099511627776, (-27796773584883721 : ℚ) / 1099511627776]
def newI16 : RationalInterval := ⟨(-2317067983 : ℚ) / 1099511627776, (2317067809 : ℚ) / 1099511627776⟩
def newRow17 : RationalVector := ![(-2957109416042225 : ℚ) / 68719476736, (-213650633824642385 : ℚ) / 1099511627776, (-54282802436792975 : ℚ) / 1099511627776]
def newI17 : RationalInterval := ⟨(-1159094405 : ℚ) / 549755813888, (2318188635 : ℚ) / 1099511627776⟩
def newRow18 : RationalVector := ![(-10398711882278909 : ℚ) / 274877906944, (-227865152752952595 : ℚ) / 1099511627776, (-87163461056550181 : ℚ) / 1099511627776]
def newI18 : RationalInterval := ⟨(-1159872521 : ℚ) / 549755813888, (2319744867 : ℚ) / 1099511627776⟩
def newRow19 : RationalVector := ![(-4602106670142631 : ℚ) / 137438953472, (-61505698854062807 : ℚ) / 274877906944, (-31844884848377753 : ℚ) / 274877906944]
def newI19 : RationalInterval := ⟨(-2322017833 : ℚ) / 1099511627776, (1161008829 : ℚ) / 549755813888⟩
def newRow20 : RationalVector := ![(-32719566832683307 : ℚ) / 1099511627776, (-133779785120957695 : ℚ) / 549755813888, (-21952342984623565 : ℚ) / 137438953472]
def newI20 : RationalInterval := ⟨(-1162675855 : ℚ) / 549755813888, (2325351535 : ℚ) / 1099511627776⟩
def newRow21 : RationalVector := ![(-29139522117942347 : ℚ) / 1099511627776, (-292133863825829369 : ℚ) / 1099511627776, (-232133387658710063 : ℚ) / 1099511627776]
def newI21 : RationalInterval := ⟨(-2330295811 : ℚ) / 1099511627776, (582573909 : ℚ) / 274877906944⟩
def newRow22 : RationalVector := ![(-25972354006984359 : ℚ) / 1099511627776, (-319489989319689055 : ℚ) / 1099511627776, (-74125399518983043 : ℚ) / 274877906944]
def newI22 : RationalInterval := ⟨(-584344055 : ℚ) / 274877906944, (2337376045 : ℚ) / 1099511627776⟩
def newRow23 : RationalVector := ![(-23151594528911205 : ℚ) / 1099511627776, (-349331802313562289 : ℚ) / 1099511627776, (-91834063454078179 : ℚ) / 274877906944]
def newI23 : RationalInterval := ⟨(-1173769453 : ℚ) / 549755813888, (2347538731 : ℚ) / 1099511627776⟩
def newRow24 : RationalVector := ![(-10317953129177299 : ℚ) / 549755813888, (-190604303166693443 : ℚ) / 549755813888, (-441972948808148621 : ℚ) / 1099511627776]
def newI24 : RationalInterval := ⟨(-1181100101 : ℚ) / 549755813888, (2362200027 : ℚ) / 1099511627776⟩
def newRow25 : RationalVector := ![(-1150053784356257 : ℚ) / 68719476736, (-51803519490550259 : ℚ) / 137438953472, (-258112711394929071 : ℚ) / 549755813888]
def newI25 : RationalInterval := ⟨(-2383243099 : ℚ) / 1099511627776, (595810731 : ℚ) / 274877906944⟩
def newRow26 : RationalVector := ![(-16433284039157255 : ℚ) / 1099511627776, (-447971185246596631 : ℚ) / 1099511627776, (-292196182986582229 : ℚ) / 549755813888]
def newI26 : RationalInterval := ⟨(-603257383 : ℚ) / 274877906944, (2413029357 : ℚ) / 1099511627776⟩
def newRow27 : RationalVector := ![(-14727165706366653 : ℚ) / 1099511627776, (-117244049300610567 : ℚ) / 274877906944, (-159953979198686723 : ℚ) / 274877906944]
def newI27 : RationalInterval := ⟨(-2454256295 : ℚ) / 1099511627776, (306782015 : ℚ) / 137438953472⟩
def newRow28 : RationalVector := ![(-13280634994484181 : ℚ) / 1099511627776, (-493962348659095789 : ℚ) / 1099511627776, (-676344578967474809 : ℚ) / 1099511627776]
def newI28 : RationalInterval := ⟨(-2509512171 : ℚ) / 1099511627776, (627377999 : ℚ) / 274877906944⟩
def newRow29 : RationalVector := ![(-1511724401619975 : ℚ) / 137438953472, (-523775213845548349 : ℚ) / 1099511627776, (-86356060812875095 : ℚ) / 137438953472]
def newI29 : RationalInterval := ⟨(-161275427 : ℚ) / 68719476736, (1290203329 : ℚ) / 549755813888⟩
def newRow30 : RationalVector := ![(-697957380046995 : ℚ) / 68719476736, (-559039031862420981 : ℚ) / 1099511627776, (-343117330237779137 : ℚ) / 549755813888]
def newI30 : RationalInterval := ⟨(-333289877 : ℚ) / 137438953472, (1333159421 : ℚ) / 549755813888⟩
def newRow31 : RationalVector := ![(-10501727554403835 : ℚ) / 1099511627776, (-580481607159205389 : ℚ) / 1099511627776, (-336636257941798231 : ℚ) / 549755813888]
def newI31 : RationalInterval := ⟨(-43175365 : ℚ) / 17179869184, (1381611593 : ℚ) / 549755813888⟩
def newRow32 : RationalVector := ![(-10097267617136777 : ℚ) / 1099511627776, (-594935270395176223 : ℚ) / 1099511627776, (-668865674866387967 : ℚ) / 1099511627776]
def newI32 : RationalInterval := ⟨(-2864233615 : ℚ) / 1099511627776, (1432116721 : ℚ) / 549755813888⟩
def newRow33 : RationalVector := ![(-4977100158353819 : ℚ) / 549755813888, (-606214336233201749 : ℚ) / 1099511627776, (-43110663830990707 : ℚ) / 68719476736]
def newI33 : RationalInterval := ⟨(-1480085507 : ℚ) / 549755813888, (370021355 : ℚ) / 137438953472⟩
def newRow34 : RationalVector := ![(-5036674022146513 : ℚ) / 549755813888, (-307956337356233663 : ℚ) / 549755813888, (-744413246205922295 : ℚ) / 1099511627776]
def newI34 : RationalInterval := ⟨(-3050738193 : ℚ) / 1099511627776, (3050738019 : ℚ) / 1099511627776⟩
def newRow35 : RationalVector := ![(-10456689811976213 : ℚ) / 1099511627776, (-626094781112639057 : ℚ) / 1099511627776, (-828254510768136689 : ℚ) / 1099511627776]
def newI35 : RationalInterval := ⟨(-3139563193 : ℚ) / 1099511627776, (3139563019 : ℚ) / 1099511627776⟩
def newRow36 : RationalVector := ![(-2776959422555335 : ℚ) / 274877906944, (-8705926998149883 : ℚ) / 17179869184, (-463104343777639559 : ℚ) / 549755813888]
def newI36 : RationalInterval := ⟨(-201976651 : ℚ) / 68719476736, (1615813121 : ℚ) / 549755813888⟩
def newRow37 : RationalVector := ![(-12032240674201113 : ℚ) / 1099511627776, (-488866071729146043 : ℚ) / 1099511627776, (-63758692818704425 : ℚ) / 68719476736]
def newI37 : RationalInterval := ⟨(-1660277847 : ℚ) / 549755813888, (1621365 : ℚ) / 536870912⟩
def newRow38 : RationalVector := ![(-13236976605766679 : ℚ) / 1099511627776, (-111153704813896355 : ℚ) / 274877906944, (-1082301930127145819 : ℚ) / 1099511627776]
def newI38 : RationalInterval := ⟨(-1699637465 : ℚ) / 549755813888, (849818689 : ℚ) / 274877906944⟩
def newRow39 : RationalVector := ![(-7364996195700287 : ℚ) / 549755813888, (-415477099248535699 : ℚ) / 1099511627776, (-1011473745794897527 : ℚ) / 1099511627776]
def newI39 : RationalInterval := ⟨(-27065683 : ℚ) / 8589934592, (3464407251 : ℚ) / 1099511627776⟩
def newRow40 : RationalVector := ![(-8259318174075557 : ℚ) / 549755813888, (-99114873174052491 : ℚ) / 274877906944, (-929633719249142419 : ℚ) / 1099511627776]
def newI40 : RationalInterval := ⟨(-1757846565 : ℚ) / 549755813888, (3515692957 : ℚ) / 1099511627776⟩
def newRow41 : RationalVector := ![(-18607296713026787 : ℚ) / 1099511627776, (-192276087737216093 : ℚ) / 549755813888, (-209605005211753715 : ℚ) / 274877906944]
def newI41 : RationalInterval := ⟨(-3554791979 : ℚ) / 1099511627776, (3554791807 : ℚ) / 1099511627776⟩
def newRow42 : RationalVector := ![(-20993931934820839 : ℚ) / 1099511627776, (-188908871381436819 : ℚ) / 549755813888, (-720856653308244009 : ℚ) / 1099511627776]
def newI42 : RationalInterval := ⟨(-3584253439 : ℚ) / 1099511627776, (896063317 : ℚ) / 274877906944⟩
def newRow43 : RationalVector := ![(-11832643697009575 : ℚ) / 549755813888, (-374929390686334853 : ℚ) / 1099511627776, (-597865269620882049 : ℚ) / 1099511627776]
def newI43 : RationalInterval := ⟨(-3605835071 : ℚ) / 1099511627776, (3605834901 : ℚ) / 1099511627776⟩
def newRow44 : RationalVector := ![(-26590705253785379 : ℚ) / 1099511627776, (-187464422229826525 : ℚ) / 549755813888, (-240080815606021501 : ℚ) / 549755813888]
def newI44 : RationalInterval := ⟨(-113175495 : ℚ) / 34359738368, (3621615671 : ℚ) / 1099511627776⟩
def newRow45 : RationalVector := ![(-14857373721484001 : ℚ) / 549755813888, (-377117767517673501 : ℚ) / 1099511627776, (-92128611361297469 : ℚ) / 274877906944]
def newI45 : RationalInterval := ⟨(-3633305731 : ℚ) / 1099511627776, (3633305561 : ℚ) / 1099511627776⟩
def newRow46 : RationalVector := ![(-32949480030025465 : ℚ) / 1099511627776, (-190531141185687845 : ℚ) / 549755813888, (-32871267155895669 : ℚ) / 137438953472]
def newI46 : RationalInterval := ⟨(-910531837 : ℚ) / 274877906944, (1821063589 : ℚ) / 549755813888⟩
def newRow47 : RationalVector := ![(-36168271136642747 : ℚ) / 1099511627776, (-193363681204942837 : ℚ) / 549755813888, (-5091683662639227 : ℚ) / 34359738368]
def newI47 : RationalInterval := ⟨(-3648948703 : ℚ) / 1099511627776, (3648948533 : ℚ) / 1099511627776⟩
def newRow48 : RationalVector := ![(-9801047040008449 : ℚ) / 274877906944, (-394777976285493263 : ℚ) / 1099511627776, (-8402705152641939 : ℚ) / 137438953472]
def newI48 : RationalInterval := ⟨(-3654382907 : ℚ) / 1099511627776, (3654382737 : ℚ) / 1099511627776⟩
def newRow49 : RationalVector := ![(-20928487407363985 : ℚ) / 549755813888, (-203542080664287855 : ℚ) / 549755813888, (25954247402705891 : ℚ) / 1099511627776]
def newI49 : RationalInterval := ⟨(-1829781161 : ℚ) / 549755813888, (457445269 : ℚ) / 137438953472⟩
def newRow50 : RationalVector := ![(-43912061337993209 : ℚ) / 1099511627776, (-106862435859816225 : ℚ) / 274877906944, (59543190988713481 : ℚ) / 549755813888]
def newI50 : RationalInterval := ⟨(-916225387 : ℚ) / 274877906944, (1832450689 : ℚ) / 549755813888⟩
def newRow51 : RationalVector := ![(-45171941671892449 : ℚ) / 1099511627776, (-462593952086501861 : ℚ) / 1099511627776, (26948210248205405 : ℚ) / 137438953472]
def newI51 : RationalInterval := ⟨(-1835371313 : ℚ) / 549755813888, (458842807 : ℚ) / 137438953472⟩
def newRow52 : RationalVector := ![(-45494498067037705 : ℚ) / 1099511627776, (-495763623998610291 : ℚ) / 1099511627776, (320161461668954657 : ℚ) / 1099511627776]
def newI52 : RationalInterval := ⟨(-3677593527 : ℚ) / 1099511627776, (3677593357 : ℚ) / 1099511627776⟩
def newRow53 : RationalVector := ![(-22413444569310031 : ℚ) / 549755813888, (-447431766620227491 : ℚ) / 1099511627776, (364975941061071381 : ℚ) / 1099511627776]
def newI53 : RationalInterval := ⟨(-3686370835 : ℚ) / 1099511627776, (3686370665 : ℚ) / 1099511627776⟩
def newRow54 : RationalVector := ![(-43221874666319919 : ℚ) / 1099511627776, (-107496426890764475 : ℚ) / 274877906944, (401496106634678017 : ℚ) / 1099511627776]
def newI54 : RationalInterval := ⟨(-3698242519 : ℚ) / 1099511627776, (924560587 : ℚ) / 274877906944⟩
def newRow55 : RationalVector := ![(-10207238392673335 : ℚ) / 274877906944, (-434075452885345579 : ℚ) / 1099511627776, (441414651531278641 : ℚ) / 1099511627776]
def newI55 : RationalInterval := ⟨(-1857356653 : ℚ) / 549755813888, (3714713135 : ℚ) / 1099511627776⟩
def newRow56 : RationalVector := ![(-37863268221236663 : ℚ) / 1099511627776, (-453142040899475949 : ℚ) / 1099511627776, (243925132678466277 : ℚ) / 549755813888]
def newI56 : RationalInterval := ⟨(-3737692727 : ℚ) / 1099511627776, (934423139 : ℚ) / 274877906944⟩
def newRow57 : RationalVector := ![(-34564241078908605 : ℚ) / 1099511627776, (-482267941826148481 : ℚ) / 1099511627776, (543353655431110991 : ℚ) / 1099511627776]
def newI57 : RationalInterval := ⟨(-3769684629 : ℚ) / 1099511627776, (1884842229 : ℚ) / 549755813888⟩
def newRow58 : RationalVector := ![(-31157898741947625 : ℚ) / 1099511627776, (-517800990454296717 : ℚ) / 1099511627776, (152573595822698553 : ℚ) / 274877906944]
def newI58 : RationalInterval := ⟨(-1907052867 : ℚ) / 549755813888, (3814105563 : ℚ) / 1099511627776⟩
def newRow59 : RationalVector := ![(-27832002334079185 : ℚ) / 1099511627776, (-557229474651309467 : ℚ) / 1099511627776, (86382231469814099 : ℚ) / 137438953472]
def newI59 : RationalInterval := ⟨(-3875673215 : ℚ) / 1099511627776, (968918261 : ℚ) / 274877906944⟩
def newRow60 : RationalVector := ![(-6181490593673155 : ℚ) / 274877906944, (-599116710432233445 : ℚ) / 1099511627776, (788162026284119685 : ℚ) / 1099511627776]
def newI60 : RationalInterval := ⟨(-495099875 : ℚ) / 137438953472, (1980399415 : ℚ) / 549755813888⟩
def newRow61 : RationalVector := ![(-1370772132423195 : ℚ) / 68719476736, (-80381778821754057 : ℚ) / 137438953472, (452196220481530669 : ℚ) / 549755813888]
def newI61 : RationalInterval := ⟨(-1019420013 : ℚ) / 274877906944, (2038839941 : ℚ) / 549755813888⟩
def newRow62 : RationalVector := ![(-19505059591489765 : ℚ) / 1099511627776, (-344826256621868825 : ℚ) / 549755813888, (1043138047050039755 : ℚ) / 1099511627776]
def newI62 : RationalInterval := ⟨(-4235763673 : ℚ) / 1099511627776, (264735219 : ℚ) / 68719476736⟩
def newRow63 : RationalVector := ![(-881812387162520027817181490636819616694275334989 : ℚ) / 53257293709708362146151366584247972484087808, (-40226816560435088505331594166807784293452434424979729602609933883885 : ℚ) / 61401479195085731924597842784271341995223463003523126403268608, (63759757199127424296199735447337570927114244850721436984974385687355 : ℚ) / 61401479195085731924597842784271341995223463003523126403268608]
def newI63 : RationalInterval := ⟨(-541848187 : ℚ) / 137438953472, (4334785327 : ℚ) / 1099511627776⟩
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


def W : JetChecker.Box := ![⟨(-3337352851169 : ℚ) / 549755813888, (-6674623749359 : ℚ) / 1099511627776⟩, ⟨(10224867696999 : ℚ) / 1099511627776, (5112467207955 : ℚ) / 549755813888⟩, ⟨(10362337096463 : ℚ) / 1099511627776, (5181214750573 : ℚ) / 549755813888⟩]
def C : RationalInterval := ⟨(2132766265655 : ℚ) / 549755813888, (2178384693973 : ℚ) / 549755813888⟩
def J : RationalInterval := ⟨(-67028838185337 : ℚ) / 1099511627776, (67028838021227 : ℚ) / 1099511627776⟩
def A : RationalInterval := ⟨(49699601164633715 : ℚ) / 274877906944, (203242185523947815 : ℚ) / 1099511627776⟩
def d : ℚ := (287990613 : ℚ) / 1099511627776
def height : ℚ := (30122815123611471966241 : ℚ) / 104857600000000000000000000
def S0 : JetChecker.Box := ![⟨(3891834428066750397 : ℚ) / 18446744073709551616, (486655070603331043 : ℚ) / 2305843009213693952⟩, ⟨(576122036152236057 : ℚ) / 4611686018427387904, (1152808149268967957 : ℚ) / 9223372036854775808⟩, ⟨(3748968279370787 : ℚ) / 18446744073709551616, (1324815413138447 : ℚ) / 4611686018427387904⟩]
def C0 : JetChecker.Box := ![⟨(9015614335394432299 : ℚ) / 9223372036854775808, (4507880802267665831 : ℚ) / 4611686018427387904⟩, ⟨(-18302231400899294411 : ℚ) / 18446744073709551616, (-18302090795448910255 : ℚ) / 18446744073709551616⟩, ⟨(-18446743692754423249 : ℚ) / 18446744073709551616, (-18446743312540692353 : ℚ) / 18446744073709551616⟩]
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
def S1 : JetChecker.Box := ![⟨(3881951219075534669 : ℚ) / 18446744073709551616, (3903122553637775475 : ℚ) / 18446744073709551616⟩, ⟨(2294748491271368327 : ℚ) / 18446744073709551616, (2315355246049230471 : ℚ) / 18446744073709551616⟩, ⟨(-5914394729000765 : ℚ) / 18446744073709551616, (3740655941861347 : ℚ) / 4611686018427387904⟩]
def C1 : JetChecker.Box := ![⟨(563411117910130757 : ℚ) / 576460752303423488, (18033590454503114211 : ℚ) / 18446744073709551616⟩, ⟨(-1143965152442417375 : ℚ) / 1152921504606846976, (-2287609269124328337 : ℚ) / 2305843009213693952⟩, ⟨(-9223373236183593379 : ℚ) / 9223372036854775808, (-9223369002713702513 : ℚ) / 9223372036854775808⟩]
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

end ABCFlow.ExitAdjacentScalar2
