/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ExitScalarInitial
import ABCFlow.ExitScalarOldPrefixes
import ABCFlow.ExitCornerReducedStep62
import ABCFlow.ExitPositionEvent
import ABCFlow.N0EventCells.L1Right0
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 128000000
namespace ABCFlow.ExitCornerScalar0
open ScalarPositionStep ExitScalarAssembly QuadraticStepCertificate
def newRow0 : RationalVector := ![(-18747743118822673 : ℚ) / 1099511627776, (-285851786272846719 : ℚ) / 1099511627776, (37209278458017143 : ℚ) / 274877906944]
def newI0 : RationalInterval := oldI48
def newRow1 : RationalVector := ![(-9794244303985 : ℚ) / 536870912, (-277335491670201161 : ℚ) / 1099511627776, (4736773343767255 : ℚ) / 34359738368]
def newI1 : RationalInterval := ⟨(-2520398619 : ℚ) / 1099511627776, (1260199225 : ℚ) / 549755813888⟩
def newRow2 : RationalVector := ![(-21894534200243333 : ℚ) / 1099511627776, (-136123193932597851 : ℚ) / 549755813888, (1149212038045341 : ℚ) / 8589934592]
def newI2 : RationalInterval := ⟨(-78795861 : ℚ) / 34359738368, (2521467383 : ℚ) / 1099511627776⟩
def newRow3 : RationalVector := ![(-12131542558693063 : ℚ) / 549755813888, (-135267745418046195 : ℚ) / 549755813888, (2010558409868153 : ℚ) / 17179869184]
def newI3 : RationalInterval := ⟨(-2522450261 : ℚ) / 1099511627776, (2522450091 : ℚ) / 1099511627776⟩
def newRow4 : RationalVector := ![(-27166981024685975 : ℚ) / 1099511627776, (-62212679320780047 : ℚ) / 274877906944, (112752173436461787 : ℚ) / 1099511627776]
def newI4 : RationalInterval := ⟨(-1261655147 : ℚ) / 549755813888, (630827531 : ℚ) / 274877906944⟩
def newRow5 : RationalVector := ![(-30599288975685793 : ℚ) / 1099511627776, (-217458463237946421 : ℚ) / 1099511627776, (49698479177948421 : ℚ) / 549755813888]
def newI5 : RationalInterval := ⟨(-1262000805 : ℚ) / 549755813888, (78875045 : ℚ) / 34359738368⟩
def newRow6 : RationalVector := ![(-34538898745292675 : ℚ) / 1099511627776, (-192337180333927015 : ℚ) / 1099511627776, (44277035425344677 : ℚ) / 549755813888]
def newI6 : RationalInterval := ⟨(-1262272785 : ℚ) / 549755813888, (315568175 : ℚ) / 137438953472⟩
def newRow7 : RationalVector := ![(-38947309441921261 : ℚ) / 1099511627776, (-85950922055421585 : ℚ) / 549755813888, (80003734387584243 : ℚ) / 1099511627776]
def newI7 : RationalInterval := ⟨(-631226671 : ℚ) / 274877906944, (1262453257 : ℚ) / 549755813888⟩
def newRow8 : RationalVector := ![(-5471014836980387 : ℚ) / 137438953472, (-155456905195565339 : ℚ) / 1099511627776, (73381574671109755 : ℚ) / 1099511627776]
def newI8 : RationalInterval := ⟨(-2525167445 : ℚ) / 1099511627776, (2525167275 : ℚ) / 1099511627776⟩
def newRow9 : RationalVector := ![(-24120270679566005 : ℚ) / 549755813888, (-71452801337299355 : ℚ) / 549755813888, (1065470221331087 : ℚ) / 17179869184]
def newI9 : RationalInterval := ⟨(-157835421 : ℚ) / 68719476736, (1262683283 : ℚ) / 549755813888⟩
def newRow10 : RationalVector := ![(-52178381054539477 : ℚ) / 1099511627776, (-33646319967664975 : ℚ) / 274877906944, (57755230628773017 : ℚ) / 1099511627776]
def newI10 : RationalInterval := ⟨(-1262763243 : ℚ) / 549755813888, (631381579 : ℚ) / 274877906944⟩
def newRow11 : RationalVector := ![(-13845134242555189 : ℚ) / 274877906944, (-131141500922972713 : ℚ) / 1099511627776, (5875259247462007 : ℚ) / 137438953472]
def newI11 : RationalInterval := ⟨(-631416279 : ℚ) / 274877906944, (1262832473 : ℚ) / 549755813888⟩
def newRow12 : RationalVector := ![(-57532081040452083 : ℚ) / 1099511627776, (-66693252269807745 : ℚ) / 549755813888, (9069511443030503 : ℚ) / 274877906944]
def newI12 : RationalInterval := ⟨(-1262895927 : ℚ) / 549755813888, (631447921 : ℚ) / 274877906944⟩
def newRow13 : RationalVector := ![(-58408411828275293 : ℚ) / 1099511627776, (-142103799092971261 : ℚ) / 1099511627776, (12256507098128897 : ℚ) / 549755813888]
def newI13 : RationalInterval := ⟨(-2525913407 : ℚ) / 1099511627776, (2525913237 : ℚ) / 1099511627776⟩
def newRow14 : RationalVector := ![(-28962914584055009 : ℚ) / 549755813888, (-157780912556988059 : ℚ) / 1099511627776, (5332735939479795 : ℚ) / 549755813888]
def newI14 : RationalInterval := ⟨(-631508849 : ℚ) / 274877906944, (1263017613 : ℚ) / 549755813888⟩
def newRow15 : RationalVector := ![(-56157784967621911 : ℚ) / 1099511627776, (-90146725464361961 : ℚ) / 549755813888, (-1580215990498395 : ℚ) / 274877906944]
def newI15 : RationalInterval := ⟨(-2526163403 : ℚ) / 1099511627776, (2526163233 : ℚ) / 1099511627776⟩
def newRow16 : RationalVector := ![(-26655250709148261 : ℚ) / 549755813888, (-102103259947716397 : ℚ) / 549755813888, (-27531425858565903 : ℚ) / 1099511627776]
def newI16 : RationalInterval := ⟨(-1263154111 : ℚ) / 549755813888, (2526308053 : ℚ) / 1099511627776⟩
def newRow17 : RationalVector := ![(-47236438836805261 : ℚ) / 1099511627776, (-213538071982897101 : ℚ) / 1099511627776, (-27032602383847137 : ℚ) / 549755813888]
def newI17 : RationalInterval := ⟨(-631626099 : ℚ) / 274877906944, (2526504227 : ℚ) / 1099511627776⟩
def newRow18 : RationalVector := ![(-324438333639837 : ℚ) / 8589934592, (-227744181171103267 : ℚ) / 1099511627776, (-86985839115541897 : ℚ) / 1099511627776]
def newI18 : RationalInterval := ⟨(-157924571 : ℚ) / 68719476736, (2526792967 : ℚ) / 1099511627776⟩
def newRow19 : RationalVector := ![(-36758639460601475 : ℚ) / 1099511627776, (-245883761321566701 : ℚ) / 1099511627776, (-63617297327591805 : ℚ) / 549755813888]
def newI19 : RationalInterval := ⟨(-2527224055 : ℚ) / 1099511627776, (1263611943 : ℚ) / 549755813888⟩
def newRow20 : RationalVector := ![(-4083557775316377 : ℚ) / 137438953472, (-133697133142489793 : ℚ) / 549755813888, (-21937398606760135 : ℚ) / 137438953472]
def newI20 : RationalInterval := ⟨(-1263940087 : ℚ) / 549755813888, (2527880005 : ℚ) / 1099511627776⟩
def newRow21 : RationalVector := ![(-29094492816496271 : ℚ) / 1099511627776, (-145967496666966691 : ℚ) / 549755813888, (-232031502318734969 : ℚ) / 1099511627776]
def newI21 : RationalInterval := ⟨(-316114311 : ℚ) / 137438953472, (2528914319 : ℚ) / 1099511627776⟩
def newRow22 : RationalVector := ![(-12966304864530677 : ℚ) / 549755813888, (-159625392568116063 : ℚ) / 549755813888, (-296408827020547315 : ℚ) / 1099511627776]
def newI22 : RationalInterval := ⟨(-316284381 : ℚ) / 137438953472, (1265137439 : ℚ) / 549755813888⟩
def newRow23 : RationalVector := ![(-11558251746978059 : ℚ) / 549755813888, (-174522866404427725 : ℚ) / 549755813888, (-367242875496974481 : ℚ) / 1099511627776]
def newI23 : RationalInterval := ⟨(-2532082217 : ℚ) / 1099511627776, (2532082047 : ℚ) / 1099511627776⟩
def newRow24 : RationalVector := ![(-20604941410519749 : ℚ) / 1099511627776, (-190434580243183343 : ℚ) / 549755813888, (-441867886481333663 : ℚ) / 1099511627776]
def newI24 : RationalInterval := ⟨(-1267299251 : ℚ) / 549755813888, (633649583 : ℚ) / 274877906944⟩
def newRow25 : RationalVector := ![(-4593391143363541 : ℚ) / 274877906944, (-414028736348493535 : ℚ) / 1099511627776, (-258048176152795205 : ℚ) / 549755813888]
def newI25 : RationalInterval := ⟨(-2538157345 : ℚ) / 1099511627776, (2538157175 : ℚ) / 1099511627776⟩
def newRow26 : RationalVector := ![(-8204623115149121 : ℚ) / 549755813888, (-447555547093738777 : ℚ) / 1099511627776, (-584226402532760665 : ℚ) / 1099511627776]
def newI26 : RationalInterval := ⟨(-1271579643 : ℚ) / 549755813888, (635789779 : ℚ) / 274877906944⟩
def newRow27 : RationalVector := ![(-14706006635161203 : ℚ) / 1099511627776, (-468508550118508451 : ℚ) / 1099511627776, (-639601246003307433 : ℚ) / 1099511627776]
def newI27 : RationalInterval := ⟨(-1275022591 : ℚ) / 549755813888, (2550045013 : ℚ) / 1099511627776⟩
def newRow28 : RationalVector := ![(-6630998233772521 : ℚ) / 549755813888, (-30838129618680495 : ℚ) / 68719476736, (-676073195665169681 : ℚ) / 1099511627776]
def newI28 : RationalInterval := ⟨(-2559221683 : ℚ) / 1099511627776, (1279610757 : ℚ) / 549755813888⟩
def newRow29 : RationalVector := ![(-6038666948835135 : ℚ) / 549755813888, (-8173891410130767 : ℚ) / 17179869184, (-690519336807661181 : ℚ) / 1099511627776]
def newI29 : RationalInterval := ⟨(-321364713 : ℚ) / 137438953472, (2570917535 : ℚ) / 1099511627776⟩
def newRow30 : RationalVector := ![(-11152701609996697 : ℚ) / 1099511627776, (-8723212371381751 : ℚ) / 17179869184, (-21432963386540537 : ℚ) / 34359738368]
def newI30 : RationalInterval := ⟨(-2584983641 : ℚ) / 1099511627776, (161561467 : ℚ) / 68719476736⟩
def newRow31 : RationalVector := ![(-5244316078684271 : ℚ) / 549755813888, (-579603527539820469 : ℚ) / 1099511627776, (-336426380902758371 : ℚ) / 549755813888]
def newI31 : RationalInterval := ⟨(-1300357291 : ℚ) / 549755813888, (1300357207 : ℚ) / 549755813888⟩
def newRow32 : RationalVector := ![(-10085376443324103 : ℚ) / 1099511627776, (-4640364768235783 : ℚ) / 8589934592, (-334204202713723935 : ℚ) / 549755813888]
def newI32 : RationalInterval := ⟨(-1308488299 : ℚ) / 549755813888, (1308488215 : ℚ) / 549755813888⟩
def newRow33 : RationalVector := ![(-4971600858801811 : ℚ) / 549755813888, (-302576737823383019 : ℚ) / 549755813888, (-689254944583767123 : ℚ) / 1099511627776]
def newI33 : RationalInterval := ⟨(-164518667 : ℚ) / 68719476736, (329037313 : ℚ) / 137438953472⟩
def newRow34 : RationalVector := ![(-10062933191270755 : ℚ) / 1099511627776, (-614755253979256585 : ℚ) / 1099511627776, (-743788360640716691 : ℚ) / 1099511627776]
def newI34 : RationalInterval := ⟨(-1323370513 : ℚ) / 549755813888, (2646740857 : ℚ) / 1099511627776⟩
def newRow35 : RationalVector := ![(-652909322333843 : ℚ) / 68719476736, (-156207824543933503 : ℚ) / 274877906944, (-206862422258247439 : ℚ) / 274877906944]
def newI35 : RationalInterval := ⟨(-1330537357 : ℚ) / 549755813888, (1330537273 : ℚ) / 549755813888⟩
def newRow36 : RationalVector := ![(-11097655893934123 : ℚ) / 1099511627776, (-278264559672134519 : ℚ) / 549755813888, (-57822173936574291 : ℚ) / 68719476736]
def newI36 : RationalInterval := ⟨(-2675491661 : ℚ) / 1099511627776, (1337745747 : ℚ) / 549755813888⟩
def newRow37 : RationalVector := ![(-6010844850451029 : ℚ) / 549755813888, (-244128094216251545 : ℚ) / 549755813888, (-509393203973111689 : ℚ) / 549755813888]
def newI37 : RationalInterval := ⟨(-2689325857 : ℚ) / 1099511627776, (2689325689 : ℚ) / 1099511627776⟩
def newRow38 : RationalVector := ![(-13225706744110827 : ℚ) / 1099511627776, (-444034276800902317 : ℚ) / 1099511627776, (-1081990093383700855 : ℚ) / 1099511627776]
def newI38 : RationalInterval := ⟨(-337691969 : ℚ) / 137438953472, (84422987 : ℚ) / 34359738368⟩
def newRow39 : RationalVector := ![(-3679405243822837 : ℚ) / 274877906944, (-414916295902881837 : ℚ) / 1099511627776, (-505601289456889225 : ℚ) / 549755813888]
def newI39 : RationalInterval := ⟨(-338953497 : ℚ) / 137438953472, (84738369 : ℚ) / 34359738368⟩
def newRow40 : RationalVector := ![(-16504734004395083 : ℚ) / 1099511627776, (-395910973048764033 : ℚ) / 1099511627776, (-464725996639704723 : ℚ) / 549755813888]
def newI40 : RationalInterval := ⟨(-2719594067 : ℚ) / 1099511627776, (2719593899 : ℚ) / 1099511627776⟩
def newRow41 : RationalVector := ![(-9295685554481433 : ℚ) / 549755813888, (-384010574017653915 : ℚ) / 1099511627776, (-838371242576191165 : ℚ) / 1099511627776]
def newI41 : RationalInterval := ⟨(-681441253 : ℚ) / 274877906944, (2725764845 : ℚ) / 1099511627776⟩
def newRow42 : RationalVector := ![(-10487704712096789 : ℚ) / 549755813888, (-47159958050557675 : ℚ) / 137438953472, (-360419744981666897 : ℚ) / 549755813888]
def newI42 : RationalInterval := ⟨(-682683859 : ℚ) / 274877906944, (1365367635 : ℚ) / 549755813888⟩
def newRow43 : RationalVector := ![(-23643493942178895 : ℚ) / 1099511627776, (-46799175858637201 : ℚ) / 137438953472, (-597972301970695237 : ℚ) / 1099511627776]
def newI43 : RationalInterval := ⟨(-2734289941 : ℚ) / 1099511627776, (2734289775 : ℚ) / 1099511627776⟩
def newRow44 : RationalVector := ![(-26564849950676301 : ℚ) / 1099511627776, (-46799451835646043 : ℚ) / 137438953472, (-480405944351563193 : ℚ) / 1099511627776]
def newI44 : RationalInterval := ⟨(-1368407493 : ℚ) / 549755813888, (684203705 : ℚ) / 274877906944⟩
def newRow45 : RationalVector := ![(-29683915167932965 : ℚ) / 1099511627776, (-376590213289655009 : ℚ) / 1099511627776, (-184455315112337177 : ℚ) / 549755813888]
def newI45 : RationalInterval := ⟨(-342333489 : ℚ) / 137438953472, (1369333873 : ℚ) / 549755813888⟩
def newRow46 : RationalVector := ![(-8228161113295605 : ℚ) / 274877906944, (-190272832265229189 : ℚ) / 549755813888, (-263538791451480659 : ℚ) / 1099511627776]
def newI46 : RationalInterval := ⟨(-2740064113 : ℚ) / 1099511627776, (2740063947 : ℚ) / 1099511627776⟩
def newRow47 : RationalVector := ![(-18062172091946025 : ℚ) / 549755813888, (-96557257039536517 : ℚ) / 274877906944, (-163706436308379411 : ℚ) / 1099511627776]
def newI47 : RationalInterval := ⟨(-342643229 : ℚ) / 137438953472, (1370572833 : ℚ) / 549755813888⟩
def newRow48 : RationalVector := ![(-39152124169289387 : ℚ) / 1099511627776, (-197153216466174563 : ℚ) / 549755813888, (-34122921969416101 : ℚ) / 549755813888]
def newI48 : RationalInterval := ⟨(-2742010705 : ℚ) / 1099511627776, (2742010539 : ℚ) / 1099511627776⟩
def newRow49 : RationalVector := ![(-5224492638251047 : ℚ) / 137438953472, (-203323436279715443 : ℚ) / 549755813888, (24607728991516645 : ℚ) / 1099511627776]
def newI49 : RationalInterval := ⟨(-2742839361 : ℚ) / 1099511627776, (2742839195 : ℚ) / 1099511627776⟩
def newRow50 : RationalVector := ![(-21920832785752869 : ℚ) / 549755813888, (-427048156068736651 : ℚ) / 1099511627776, (14664397559348919 : ℚ) / 137438953472]
def newI50 : RationalInterval := ⟨(-85740525 : ℚ) / 34359738368, (1371848317 : ℚ) / 549755813888⟩
def newRow51 : RationalVector := ![(-45092470143433377 : ℚ) / 1099511627776, (-462211557127731767 : ℚ) / 1099511627776, (213242994095095391 : ℚ) / 1099511627776]
def newI51 : RationalInterval := ⟨(-85769987 : ℚ) / 34359738368, (1372319709 : ℚ) / 549755813888⟩
def newRow52 : RationalVector := ![(-22703541383346575 : ℚ) / 549755813888, (-248940555853975005 : ℚ) / 549755813888, (158517867797448003 : ℚ) / 549755813888]
def newI52 : RationalInterval := ⟨(-2745753271 : ℚ) / 1099511627776, (171609569 : ℚ) / 68719476736⟩
def newRow53 : RationalVector := ![(-44733514072737311 : ℚ) / 1099511627776, (-449399215282045303 : ℚ) / 1099511627776, (182068652242964099 : ℚ) / 549755813888]
def newI53 : RationalInterval := ⟨(-2747185757 : ℚ) / 1099511627776, (2747185591 : ℚ) / 1099511627776⟩
def newRow54 : RationalVector := ![(-43125176533234797 : ℚ) / 1099511627776, (-215982259319166415 : ℚ) / 549755813888, (200260716672949365 : ℚ) / 549755813888]
def newI54 : RationalInterval := ⟨(-171820529 : ℚ) / 68719476736, (1374564149 : ℚ) / 549755813888⟩
def newRow55 : RationalVector := ![(-10182963972616487 : ℚ) / 274877906944, (-436151363137842473 : ℚ) / 1099511627776, (220125287444121285 : ℚ) / 549755813888]
def newI55 : RationalInterval := ⟨(-2751828327 : ℚ) / 1099511627776, (2751828161 : ℚ) / 1099511627776⟩
def newRow56 : RationalVector := ![(-18884280595621525 : ℚ) / 549755813888, (-455355893817806213 : ℚ) / 1099511627776, (121612425144715055 : ℚ) / 274877906944]
def newI56 : RationalInterval := ⟨(-2755598829 : ℚ) / 1099511627776, (1377799331 : ℚ) / 549755813888⟩
def newRow57 : RationalVector := ![(-4309279215605827 : ℚ) / 137438953472, (-484630543485253465 : ℚ) / 1099511627776, (541668338316897789 : ℚ) / 1099511627776]
def newI57 : RationalInterval := ⟨(-1380425409 : ℚ) / 549755813888, (2760850651 : ℚ) / 1099511627776⟩
def newRow58 : RationalVector := ![(-7768555570450815 : ℚ) / 274877906944, (-260151063638117497 : ℚ) / 549755813888, (38016848502214745 : ℚ) / 68719476736]
def newI58 : RationalInterval := ⟨(-2768144375 : ℚ) / 1099511627776, (173009013 : ℚ) / 68719476736⟩
def newRow59 : RationalVector := ![(-27755573260102205 : ℚ) / 1099511627776, (-559844522283651691 : ℚ) / 1099511627776, (688626612484207993 : ℚ) / 1099511627776]
def newI59 : RationalInterval := ⟨(-694562903 : ℚ) / 274877906944, (1389125723 : ℚ) / 549755813888⟩
def newRow60 : RationalVector := ![(-24657062677504455 : ℚ) / 1099511627776, (-601811832884547533 : ℚ) / 1099511627776, (785237032731018965 : ℚ) / 1099511627776]
def newI60 : RationalInterval := ⟨(-2792219099 : ℚ) / 1099511627776, (1396109467 : ℚ) / 549755813888⟩
def newRow61 : RationalVector := ![(-21870769967742941 : ℚ) / 1099511627776, (-322895140511585955 : ℚ) / 549755813888, (900852764049716115 : ℚ) / 1099511627776]
def newI61 : RationalInterval := ⟨(-2811380377 : ℚ) / 1099511627776, (2811380213 : ℚ) / 1099511627776⟩
def newRow62 : RationalVector := ![(-9725114836208615 : ℚ) / 549755813888, (-692387382736367009 : ℚ) / 1099511627776, (519403161996476623 : ℚ) / 549755813888]
def newI62 : RationalInterval := ⟨(-1418631731 : ℚ) / 549755813888, (2837263299 : ℚ) / 1099511627776⟩
def newRow63 : RationalVector := ![(-879339601190478974689230474678391819804685136549 : ℚ) / 53257293709708362146151366584247972484087808, (-40378271848234935514149238103931047268545657174835725508274165774435 : ℚ) / 61401479195085731924597842784271341995223463003523126403268608, (63483483106111778692237051989418743083910818883251892363108794119741 : ℚ) / 61401479195085731924597842784271341995223463003523126403268608]
def newI63 : RationalInterval := ⟨(-89170645 : ℚ) / 34359738368, (2853460477 : ℚ) / 1099511627776⟩
theorem newGate0 : (newI0.add (defect ExitCornerReduced.step0 newP
    newRow1 newRow0)).Included newI1 := by decide +kernel
theorem newGate1 : (newI1.add (defect ExitCornerReduced.step1 newP
    newRow2 newRow1)).Included newI2 := by decide +kernel
theorem newGate2 : (newI2.add (defect ExitCornerReduced.step2 newP
    newRow3 newRow2)).Included newI3 := by decide +kernel
theorem newGate3 : (newI3.add (defect ExitCornerReduced.step3 newP
    newRow4 newRow3)).Included newI4 := by decide +kernel
theorem newGate4 : (newI4.add (defect ExitCornerReduced.step4 newP
    newRow5 newRow4)).Included newI5 := by decide +kernel
theorem newGate5 : (newI5.add (defect ExitCornerReduced.step5 newP
    newRow6 newRow5)).Included newI6 := by decide +kernel
theorem newGate6 : (newI6.add (defect ExitCornerReduced.step6 newP
    newRow7 newRow6)).Included newI7 := by decide +kernel
theorem newGate7 : (newI7.add (defect ExitCornerReduced.step7 newP
    newRow8 newRow7)).Included newI8 := by decide +kernel
theorem newGate8 : (newI8.add (defect ExitCornerReduced.step8 newP
    newRow9 newRow8)).Included newI9 := by decide +kernel
theorem newGate9 : (newI9.add (defect ExitCornerReduced.step9 newP
    newRow10 newRow9)).Included newI10 := by decide +kernel
theorem newGate10 : (newI10.add (defect ExitCornerReduced.step10 newP
    newRow11 newRow10)).Included newI11 := by decide +kernel
theorem newGate11 : (newI11.add (defect ExitCornerReduced.step11 newP
    newRow12 newRow11)).Included newI12 := by decide +kernel
theorem newGate12 : (newI12.add (defect ExitCornerReduced.step12 newP
    newRow13 newRow12)).Included newI13 := by decide +kernel
theorem newGate13 : (newI13.add (defect ExitCornerReduced.step13 newP
    newRow14 newRow13)).Included newI14 := by decide +kernel
theorem newGate14 : (newI14.add (defect ExitCornerReduced.step14 newP
    newRow15 newRow14)).Included newI15 := by decide +kernel
theorem newGate15 : (newI15.add (defect ExitCornerReduced.step15 newP
    newRow16 newRow15)).Included newI16 := by decide +kernel
theorem newGate16 : (newI16.add (defect ExitCornerReduced.step16 newP
    newRow17 newRow16)).Included newI17 := by decide +kernel
theorem newGate17 : (newI17.add (defect ExitCornerReduced.step17 newP
    newRow18 newRow17)).Included newI18 := by decide +kernel
theorem newGate18 : (newI18.add (defect ExitCornerReduced.step18 newP
    newRow19 newRow18)).Included newI19 := by decide +kernel
theorem newGate19 : (newI19.add (defect ExitCornerReduced.step19 newP
    newRow20 newRow19)).Included newI20 := by decide +kernel
theorem newGate20 : (newI20.add (defect ExitCornerReduced.step20 newP
    newRow21 newRow20)).Included newI21 := by decide +kernel
theorem newGate21 : (newI21.add (defect ExitCornerReduced.step21 newP
    newRow22 newRow21)).Included newI22 := by decide +kernel
theorem newGate22 : (newI22.add (defect ExitCornerReduced.step22 newP
    newRow23 newRow22)).Included newI23 := by decide +kernel
theorem newGate23 : (newI23.add (defect ExitCornerReduced.step23 newP
    newRow24 newRow23)).Included newI24 := by decide +kernel
theorem newGate24 : (newI24.add (defect ExitCornerReduced.step24 newP
    newRow25 newRow24)).Included newI25 := by decide +kernel
theorem newGate25 : (newI25.add (defect ExitCornerReduced.step25 newP
    newRow26 newRow25)).Included newI26 := by decide +kernel
theorem newGate26 : (newI26.add (defect ExitCornerReduced.step26 newP
    newRow27 newRow26)).Included newI27 := by decide +kernel
theorem newGate27 : (newI27.add (defect ExitCornerReduced.step27 newP
    newRow28 newRow27)).Included newI28 := by decide +kernel
theorem newGate28 : (newI28.add (defect ExitCornerReduced.step28 newP
    newRow29 newRow28)).Included newI29 := by decide +kernel
theorem newGate29 : (newI29.add (defect ExitCornerReduced.step29 newP
    newRow30 newRow29)).Included newI30 := by decide +kernel
theorem newGate30 : (newI30.add (defect ExitCornerReduced.step30 newP
    newRow31 newRow30)).Included newI31 := by decide +kernel
theorem newGate31 : (newI31.add (defect ExitCornerReduced.step31 newP
    newRow32 newRow31)).Included newI32 := by decide +kernel
theorem newGate32 : (newI32.add (defect ExitCornerReduced.step32 newP
    newRow33 newRow32)).Included newI33 := by decide +kernel
theorem newGate33 : (newI33.add (defect ExitCornerReduced.step33 newP
    newRow34 newRow33)).Included newI34 := by decide +kernel
theorem newGate34 : (newI34.add (defect ExitCornerReduced.step34 newP
    newRow35 newRow34)).Included newI35 := by decide +kernel
theorem newGate35 : (newI35.add (defect ExitCornerReduced.step35 newP
    newRow36 newRow35)).Included newI36 := by decide +kernel
theorem newGate36 : (newI36.add (defect ExitCornerReduced.step36 newP
    newRow37 newRow36)).Included newI37 := by decide +kernel
theorem newGate37 : (newI37.add (defect ExitCornerReduced.step37 newP
    newRow38 newRow37)).Included newI38 := by decide +kernel
theorem newGate38 : (newI38.add (defect ExitCornerReduced.step38 newP
    newRow39 newRow38)).Included newI39 := by decide +kernel
theorem newGate39 : (newI39.add (defect ExitCornerReduced.step39 newP
    newRow40 newRow39)).Included newI40 := by decide +kernel
theorem newGate40 : (newI40.add (defect ExitCornerReduced.step40 newP
    newRow41 newRow40)).Included newI41 := by decide +kernel
theorem newGate41 : (newI41.add (defect ExitCornerReduced.step41 newP
    newRow42 newRow41)).Included newI42 := by decide +kernel
theorem newGate42 : (newI42.add (defect ExitCornerReduced.step42 newP
    newRow43 newRow42)).Included newI43 := by decide +kernel
theorem newGate43 : (newI43.add (defect ExitCornerReduced.step43 newP
    newRow44 newRow43)).Included newI44 := by decide +kernel
theorem newGate44 : (newI44.add (defect ExitCornerReduced.step44 newP
    newRow45 newRow44)).Included newI45 := by decide +kernel
theorem newGate45 : (newI45.add (defect ExitCornerReduced.step45 newP
    newRow46 newRow45)).Included newI46 := by decide +kernel
theorem newGate46 : (newI46.add (defect ExitCornerReduced.step46 newP
    newRow47 newRow46)).Included newI47 := by decide +kernel
theorem newGate47 : (newI47.add (defect ExitCornerReduced.step47 newP
    newRow48 newRow47)).Included newI48 := by decide +kernel
theorem newGate48 : (newI48.add (defect ExitCornerReduced.step48 newP
    newRow49 newRow48)).Included newI49 := by decide +kernel
theorem newGate49 : (newI49.add (defect ExitCornerReduced.step49 newP
    newRow50 newRow49)).Included newI50 := by decide +kernel
theorem newGate50 : (newI50.add (defect ExitCornerReduced.step50 newP
    newRow51 newRow50)).Included newI51 := by decide +kernel
theorem newGate51 : (newI51.add (defect ExitCornerReduced.step51 newP
    newRow52 newRow51)).Included newI52 := by decide +kernel
theorem newGate52 : (newI52.add (defect ExitCornerReduced.step52 newP
    newRow53 newRow52)).Included newI53 := by decide +kernel
theorem newGate53 : (newI53.add (defect ExitCornerReduced.step53 newP
    newRow54 newRow53)).Included newI54 := by decide +kernel
theorem newGate54 : (newI54.add (defect ExitCornerReduced.step54 newP
    newRow55 newRow54)).Included newI55 := by decide +kernel
theorem newGate55 : (newI55.add (defect ExitCornerReduced.step55 newP
    newRow56 newRow55)).Included newI56 := by decide +kernel
theorem newGate56 : (newI56.add (defect ExitCornerReduced.step56 newP
    newRow57 newRow56)).Included newI57 := by decide +kernel
theorem newGate57 : (newI57.add (defect ExitCornerReduced.step57 newP
    newRow58 newRow57)).Included newI58 := by decide +kernel
theorem newGate58 : (newI58.add (defect ExitCornerReduced.step58 newP
    newRow59 newRow58)).Included newI59 := by decide +kernel
theorem newGate59 : (newI59.add (defect ExitCornerReduced.step59 newP
    newRow60 newRow59)).Included newI60 := by decide +kernel
theorem newGate60 : (newI60.add (defect ExitCornerReduced.step60 newP
    newRow61 newRow60)).Included newI61 := by decide +kernel
theorem newGate61 : (newI61.add (defect ExitCornerReduced.step61 newP
    newRow62 newRow61)).Included newI62 := by decide +kernel
theorem newGate62 : (newI62.add (defect ExitCornerReduced.step62 newP
    newRow63 newRow62)).Included newI63 := by decide +kernel
theorem newClock0 : (0 : ℚ) / 1 + ExitCornerReduced.step0.base.position.time =
    (1 : ℚ) / 8 := by decide +kernel
theorem newClock1 : (1 : ℚ) / 8 + ExitCornerReduced.step1.base.position.time =
    (1 : ℚ) / 4 := by decide +kernel
theorem newClock2 : (1 : ℚ) / 4 + ExitCornerReduced.step2.base.position.time =
    (3 : ℚ) / 8 := by decide +kernel
theorem newClock3 : (3 : ℚ) / 8 + ExitCornerReduced.step3.base.position.time =
    (1 : ℚ) / 2 := by decide +kernel
theorem newClock4 : (1 : ℚ) / 2 + ExitCornerReduced.step4.base.position.time =
    (5 : ℚ) / 8 := by decide +kernel
theorem newClock5 : (5 : ℚ) / 8 + ExitCornerReduced.step5.base.position.time =
    (3 : ℚ) / 4 := by decide +kernel
theorem newClock6 : (3 : ℚ) / 4 + ExitCornerReduced.step6.base.position.time =
    (7 : ℚ) / 8 := by decide +kernel
theorem newClock7 : (7 : ℚ) / 8 + ExitCornerReduced.step7.base.position.time =
    (1 : ℚ) / 1 := by decide +kernel
theorem newClock8 : (1 : ℚ) / 1 + ExitCornerReduced.step8.base.position.time =
    (9 : ℚ) / 8 := by decide +kernel
theorem newClock9 : (9 : ℚ) / 8 + ExitCornerReduced.step9.base.position.time =
    (5 : ℚ) / 4 := by decide +kernel
theorem newClock10 : (5 : ℚ) / 4 + ExitCornerReduced.step10.base.position.time =
    (11 : ℚ) / 8 := by decide +kernel
theorem newClock11 : (11 : ℚ) / 8 + ExitCornerReduced.step11.base.position.time =
    (3 : ℚ) / 2 := by decide +kernel
theorem newClock12 : (3 : ℚ) / 2 + ExitCornerReduced.step12.base.position.time =
    (13 : ℚ) / 8 := by decide +kernel
theorem newClock13 : (13 : ℚ) / 8 + ExitCornerReduced.step13.base.position.time =
    (7 : ℚ) / 4 := by decide +kernel
theorem newClock14 : (7 : ℚ) / 4 + ExitCornerReduced.step14.base.position.time =
    (15 : ℚ) / 8 := by decide +kernel
theorem newClock15 : (15 : ℚ) / 8 + ExitCornerReduced.step15.base.position.time =
    (2 : ℚ) / 1 := by decide +kernel
theorem newClock16 : (2 : ℚ) / 1 + ExitCornerReduced.step16.base.position.time =
    (17 : ℚ) / 8 := by decide +kernel
theorem newClock17 : (17 : ℚ) / 8 + ExitCornerReduced.step17.base.position.time =
    (9 : ℚ) / 4 := by decide +kernel
theorem newClock18 : (9 : ℚ) / 4 + ExitCornerReduced.step18.base.position.time =
    (19 : ℚ) / 8 := by decide +kernel
theorem newClock19 : (19 : ℚ) / 8 + ExitCornerReduced.step19.base.position.time =
    (5 : ℚ) / 2 := by decide +kernel
theorem newClock20 : (5 : ℚ) / 2 + ExitCornerReduced.step20.base.position.time =
    (21 : ℚ) / 8 := by decide +kernel
theorem newClock21 : (21 : ℚ) / 8 + ExitCornerReduced.step21.base.position.time =
    (11 : ℚ) / 4 := by decide +kernel
theorem newClock22 : (11 : ℚ) / 4 + ExitCornerReduced.step22.base.position.time =
    (23 : ℚ) / 8 := by decide +kernel
theorem newClock23 : (23 : ℚ) / 8 + ExitCornerReduced.step23.base.position.time =
    (3 : ℚ) / 1 := by decide +kernel
theorem newClock24 : (3 : ℚ) / 1 + ExitCornerReduced.step24.base.position.time =
    (25 : ℚ) / 8 := by decide +kernel
theorem newClock25 : (25 : ℚ) / 8 + ExitCornerReduced.step25.base.position.time =
    (13 : ℚ) / 4 := by decide +kernel
theorem newClock26 : (13 : ℚ) / 4 + ExitCornerReduced.step26.base.position.time =
    (27 : ℚ) / 8 := by decide +kernel
theorem newClock27 : (27 : ℚ) / 8 + ExitCornerReduced.step27.base.position.time =
    (7 : ℚ) / 2 := by decide +kernel
theorem newClock28 : (7 : ℚ) / 2 + ExitCornerReduced.step28.base.position.time =
    (29 : ℚ) / 8 := by decide +kernel
theorem newClock29 : (29 : ℚ) / 8 + ExitCornerReduced.step29.base.position.time =
    (15 : ℚ) / 4 := by decide +kernel
theorem newClock30 : (15 : ℚ) / 4 + ExitCornerReduced.step30.base.position.time =
    (31 : ℚ) / 8 := by decide +kernel
theorem newClock31 : (31 : ℚ) / 8 + ExitCornerReduced.step31.base.position.time =
    (4 : ℚ) / 1 := by decide +kernel
theorem newClock32 : (4 : ℚ) / 1 + ExitCornerReduced.step32.base.position.time =
    (33 : ℚ) / 8 := by decide +kernel
theorem newClock33 : (33 : ℚ) / 8 + ExitCornerReduced.step33.base.position.time =
    (17 : ℚ) / 4 := by decide +kernel
theorem newClock34 : (17 : ℚ) / 4 + ExitCornerReduced.step34.base.position.time =
    (35 : ℚ) / 8 := by decide +kernel
theorem newClock35 : (35 : ℚ) / 8 + ExitCornerReduced.step35.base.position.time =
    (9 : ℚ) / 2 := by decide +kernel
theorem newClock36 : (9 : ℚ) / 2 + ExitCornerReduced.step36.base.position.time =
    (37 : ℚ) / 8 := by decide +kernel
theorem newClock37 : (37 : ℚ) / 8 + ExitCornerReduced.step37.base.position.time =
    (19 : ℚ) / 4 := by decide +kernel
theorem newClock38 : (19 : ℚ) / 4 + ExitCornerReduced.step38.base.position.time =
    (39 : ℚ) / 8 := by decide +kernel
theorem newClock39 : (39 : ℚ) / 8 + ExitCornerReduced.step39.base.position.time =
    (5 : ℚ) / 1 := by decide +kernel
theorem newClock40 : (5 : ℚ) / 1 + ExitCornerReduced.step40.base.position.time =
    (41 : ℚ) / 8 := by decide +kernel
theorem newClock41 : (41 : ℚ) / 8 + ExitCornerReduced.step41.base.position.time =
    (21 : ℚ) / 4 := by decide +kernel
theorem newClock42 : (21 : ℚ) / 4 + ExitCornerReduced.step42.base.position.time =
    (43 : ℚ) / 8 := by decide +kernel
theorem newClock43 : (43 : ℚ) / 8 + ExitCornerReduced.step43.base.position.time =
    (11 : ℚ) / 2 := by decide +kernel
theorem newClock44 : (11 : ℚ) / 2 + ExitCornerReduced.step44.base.position.time =
    (45 : ℚ) / 8 := by decide +kernel
theorem newClock45 : (45 : ℚ) / 8 + ExitCornerReduced.step45.base.position.time =
    (23 : ℚ) / 4 := by decide +kernel
theorem newClock46 : (23 : ℚ) / 4 + ExitCornerReduced.step46.base.position.time =
    (47 : ℚ) / 8 := by decide +kernel
theorem newClock47 : (47 : ℚ) / 8 + ExitCornerReduced.step47.base.position.time =
    (6 : ℚ) / 1 := by decide +kernel
theorem newClock48 : (6 : ℚ) / 1 + ExitCornerReduced.step48.base.position.time =
    (49 : ℚ) / 8 := by decide +kernel
theorem newClock49 : (49 : ℚ) / 8 + ExitCornerReduced.step49.base.position.time =
    (25 : ℚ) / 4 := by decide +kernel
theorem newClock50 : (25 : ℚ) / 4 + ExitCornerReduced.step50.base.position.time =
    (51 : ℚ) / 8 := by decide +kernel
theorem newClock51 : (51 : ℚ) / 8 + ExitCornerReduced.step51.base.position.time =
    (13 : ℚ) / 2 := by decide +kernel
theorem newClock52 : (13 : ℚ) / 2 + ExitCornerReduced.step52.base.position.time =
    (53 : ℚ) / 8 := by decide +kernel
theorem newClock53 : (53 : ℚ) / 8 + ExitCornerReduced.step53.base.position.time =
    (27 : ℚ) / 4 := by decide +kernel
theorem newClock54 : (27 : ℚ) / 4 + ExitCornerReduced.step54.base.position.time =
    (55 : ℚ) / 8 := by decide +kernel
theorem newClock55 : (55 : ℚ) / 8 + ExitCornerReduced.step55.base.position.time =
    (7 : ℚ) / 1 := by decide +kernel
theorem newClock56 : (7 : ℚ) / 1 + ExitCornerReduced.step56.base.position.time =
    (57 : ℚ) / 8 := by decide +kernel
theorem newClock57 : (57 : ℚ) / 8 + ExitCornerReduced.step57.base.position.time =
    (29 : ℚ) / 4 := by decide +kernel
theorem newClock58 : (29 : ℚ) / 4 + ExitCornerReduced.step58.base.position.time =
    (59 : ℚ) / 8 := by decide +kernel
theorem newClock59 : (59 : ℚ) / 8 + ExitCornerReduced.step59.base.position.time =
    (15 : ℚ) / 2 := by decide +kernel
theorem newClock60 : (15 : ℚ) / 2 + ExitCornerReduced.step60.base.position.time =
    (61 : ℚ) / 8 := by decide +kernel
theorem newClock61 : (61 : ℚ) / 8 + ExitCornerReduced.step61.base.position.time =
    (31 : ℚ) / 4 := by decide +kernel
theorem newClock62 : (31 : ℚ) / 4 + ExitCornerReduced.step62.base.position.time =
    (262628221337193 : ℚ) / 33554432000000 := by decide +kernel
def newDuration : ℚ := (262628221337193 : ℚ) / 33554432000000


theorem newTransport {ξ : Fin 2 → ℝ} {x : Space}
    (hP : ∀ j, ξ j ∈ newP j)
    (hx : Carries ExitCornerReduced.state0 newRow0 newI0 ξ x) :
    Carries ExitCornerReduced.state63 newRow63 newI63 ξ
      (coverFlow (newDuration : ℝ) x) := by
  have h0 : Carries ExitCornerReduced.state0 newRow0 newI0 ξ (coverFlow (((0 : ℚ) / 1 : ℚ) : ℝ) x) := by
    simpa only [Rat.cast_div,Rat.cast_zero,Rat.cast_one,zero_div,Flow.map_zero_apply] using hx
  have h1 : Carries ExitCornerReduced.state1 newRow1 newI1 ξ
      (coverFlow (((1 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step0 ExitCornerReduced.step0_accepted
      (P := newP) (r := newRow1) (s := newRow0)
      (I := newI0) (J := newI1) (ξ := ξ) (x := x)
      newGate0 hP ((0 : ℚ) / 1) ((1 : ℚ) / 8) newClock0 h0
  have h2 : Carries ExitCornerReduced.state2 newRow2 newI2 ξ
      (coverFlow (((1 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step1 ExitCornerReduced.step1_accepted
      (P := newP) (r := newRow2) (s := newRow1)
      (I := newI1) (J := newI2) (ξ := ξ) (x := x)
      newGate1 hP ((1 : ℚ) / 8) ((1 : ℚ) / 4) newClock1 h1
  have h3 : Carries ExitCornerReduced.state3 newRow3 newI3 ξ
      (coverFlow (((3 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step2 ExitCornerReduced.step2_accepted
      (P := newP) (r := newRow3) (s := newRow2)
      (I := newI2) (J := newI3) (ξ := ξ) (x := x)
      newGate2 hP ((1 : ℚ) / 4) ((3 : ℚ) / 8) newClock2 h2
  have h4 : Carries ExitCornerReduced.state4 newRow4 newI4 ξ
      (coverFlow (((1 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step3 ExitCornerReduced.step3_accepted
      (P := newP) (r := newRow4) (s := newRow3)
      (I := newI3) (J := newI4) (ξ := ξ) (x := x)
      newGate3 hP ((3 : ℚ) / 8) ((1 : ℚ) / 2) newClock3 h3
  have h5 : Carries ExitCornerReduced.state5 newRow5 newI5 ξ
      (coverFlow (((5 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step4 ExitCornerReduced.step4_accepted
      (P := newP) (r := newRow5) (s := newRow4)
      (I := newI4) (J := newI5) (ξ := ξ) (x := x)
      newGate4 hP ((1 : ℚ) / 2) ((5 : ℚ) / 8) newClock4 h4
  have h6 : Carries ExitCornerReduced.state6 newRow6 newI6 ξ
      (coverFlow (((3 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step5 ExitCornerReduced.step5_accepted
      (P := newP) (r := newRow6) (s := newRow5)
      (I := newI5) (J := newI6) (ξ := ξ) (x := x)
      newGate5 hP ((5 : ℚ) / 8) ((3 : ℚ) / 4) newClock5 h5
  have h7 : Carries ExitCornerReduced.state7 newRow7 newI7 ξ
      (coverFlow (((7 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step6 ExitCornerReduced.step6_accepted
      (P := newP) (r := newRow7) (s := newRow6)
      (I := newI6) (J := newI7) (ξ := ξ) (x := x)
      newGate6 hP ((3 : ℚ) / 4) ((7 : ℚ) / 8) newClock6 h6
  have h8 : Carries ExitCornerReduced.state8 newRow8 newI8 ξ
      (coverFlow (((1 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step7 ExitCornerReduced.step7_accepted
      (P := newP) (r := newRow8) (s := newRow7)
      (I := newI7) (J := newI8) (ξ := ξ) (x := x)
      newGate7 hP ((7 : ℚ) / 8) ((1 : ℚ) / 1) newClock7 h7
  have h9 : Carries ExitCornerReduced.state9 newRow9 newI9 ξ
      (coverFlow (((9 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step8 ExitCornerReduced.step8_accepted
      (P := newP) (r := newRow9) (s := newRow8)
      (I := newI8) (J := newI9) (ξ := ξ) (x := x)
      newGate8 hP ((1 : ℚ) / 1) ((9 : ℚ) / 8) newClock8 h8
  have h10 : Carries ExitCornerReduced.state10 newRow10 newI10 ξ
      (coverFlow (((5 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step9 ExitCornerReduced.step9_accepted
      (P := newP) (r := newRow10) (s := newRow9)
      (I := newI9) (J := newI10) (ξ := ξ) (x := x)
      newGate9 hP ((9 : ℚ) / 8) ((5 : ℚ) / 4) newClock9 h9
  have h11 : Carries ExitCornerReduced.state11 newRow11 newI11 ξ
      (coverFlow (((11 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step10 ExitCornerReduced.step10_accepted
      (P := newP) (r := newRow11) (s := newRow10)
      (I := newI10) (J := newI11) (ξ := ξ) (x := x)
      newGate10 hP ((5 : ℚ) / 4) ((11 : ℚ) / 8) newClock10 h10
  have h12 : Carries ExitCornerReduced.state12 newRow12 newI12 ξ
      (coverFlow (((3 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step11 ExitCornerReduced.step11_accepted
      (P := newP) (r := newRow12) (s := newRow11)
      (I := newI11) (J := newI12) (ξ := ξ) (x := x)
      newGate11 hP ((11 : ℚ) / 8) ((3 : ℚ) / 2) newClock11 h11
  have h13 : Carries ExitCornerReduced.state13 newRow13 newI13 ξ
      (coverFlow (((13 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step12 ExitCornerReduced.step12_accepted
      (P := newP) (r := newRow13) (s := newRow12)
      (I := newI12) (J := newI13) (ξ := ξ) (x := x)
      newGate12 hP ((3 : ℚ) / 2) ((13 : ℚ) / 8) newClock12 h12
  have h14 : Carries ExitCornerReduced.state14 newRow14 newI14 ξ
      (coverFlow (((7 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step13 ExitCornerReduced.step13_accepted
      (P := newP) (r := newRow14) (s := newRow13)
      (I := newI13) (J := newI14) (ξ := ξ) (x := x)
      newGate13 hP ((13 : ℚ) / 8) ((7 : ℚ) / 4) newClock13 h13
  have h15 : Carries ExitCornerReduced.state15 newRow15 newI15 ξ
      (coverFlow (((15 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step14 ExitCornerReduced.step14_accepted
      (P := newP) (r := newRow15) (s := newRow14)
      (I := newI14) (J := newI15) (ξ := ξ) (x := x)
      newGate14 hP ((7 : ℚ) / 4) ((15 : ℚ) / 8) newClock14 h14
  have h16 : Carries ExitCornerReduced.state16 newRow16 newI16 ξ
      (coverFlow (((2 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step15 ExitCornerReduced.step15_accepted
      (P := newP) (r := newRow16) (s := newRow15)
      (I := newI15) (J := newI16) (ξ := ξ) (x := x)
      newGate15 hP ((15 : ℚ) / 8) ((2 : ℚ) / 1) newClock15 h15
  have h17 : Carries ExitCornerReduced.state17 newRow17 newI17 ξ
      (coverFlow (((17 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step16 ExitCornerReduced.step16_accepted
      (P := newP) (r := newRow17) (s := newRow16)
      (I := newI16) (J := newI17) (ξ := ξ) (x := x)
      newGate16 hP ((2 : ℚ) / 1) ((17 : ℚ) / 8) newClock16 h16
  have h18 : Carries ExitCornerReduced.state18 newRow18 newI18 ξ
      (coverFlow (((9 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step17 ExitCornerReduced.step17_accepted
      (P := newP) (r := newRow18) (s := newRow17)
      (I := newI17) (J := newI18) (ξ := ξ) (x := x)
      newGate17 hP ((17 : ℚ) / 8) ((9 : ℚ) / 4) newClock17 h17
  have h19 : Carries ExitCornerReduced.state19 newRow19 newI19 ξ
      (coverFlow (((19 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step18 ExitCornerReduced.step18_accepted
      (P := newP) (r := newRow19) (s := newRow18)
      (I := newI18) (J := newI19) (ξ := ξ) (x := x)
      newGate18 hP ((9 : ℚ) / 4) ((19 : ℚ) / 8) newClock18 h18
  have h20 : Carries ExitCornerReduced.state20 newRow20 newI20 ξ
      (coverFlow (((5 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step19 ExitCornerReduced.step19_accepted
      (P := newP) (r := newRow20) (s := newRow19)
      (I := newI19) (J := newI20) (ξ := ξ) (x := x)
      newGate19 hP ((19 : ℚ) / 8) ((5 : ℚ) / 2) newClock19 h19
  have h21 : Carries ExitCornerReduced.state21 newRow21 newI21 ξ
      (coverFlow (((21 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step20 ExitCornerReduced.step20_accepted
      (P := newP) (r := newRow21) (s := newRow20)
      (I := newI20) (J := newI21) (ξ := ξ) (x := x)
      newGate20 hP ((5 : ℚ) / 2) ((21 : ℚ) / 8) newClock20 h20
  have h22 : Carries ExitCornerReduced.state22 newRow22 newI22 ξ
      (coverFlow (((11 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step21 ExitCornerReduced.step21_accepted
      (P := newP) (r := newRow22) (s := newRow21)
      (I := newI21) (J := newI22) (ξ := ξ) (x := x)
      newGate21 hP ((21 : ℚ) / 8) ((11 : ℚ) / 4) newClock21 h21
  have h23 : Carries ExitCornerReduced.state23 newRow23 newI23 ξ
      (coverFlow (((23 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step22 ExitCornerReduced.step22_accepted
      (P := newP) (r := newRow23) (s := newRow22)
      (I := newI22) (J := newI23) (ξ := ξ) (x := x)
      newGate22 hP ((11 : ℚ) / 4) ((23 : ℚ) / 8) newClock22 h22
  have h24 : Carries ExitCornerReduced.state24 newRow24 newI24 ξ
      (coverFlow (((3 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step23 ExitCornerReduced.step23_accepted
      (P := newP) (r := newRow24) (s := newRow23)
      (I := newI23) (J := newI24) (ξ := ξ) (x := x)
      newGate23 hP ((23 : ℚ) / 8) ((3 : ℚ) / 1) newClock23 h23
  have h25 : Carries ExitCornerReduced.state25 newRow25 newI25 ξ
      (coverFlow (((25 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step24 ExitCornerReduced.step24_accepted
      (P := newP) (r := newRow25) (s := newRow24)
      (I := newI24) (J := newI25) (ξ := ξ) (x := x)
      newGate24 hP ((3 : ℚ) / 1) ((25 : ℚ) / 8) newClock24 h24
  have h26 : Carries ExitCornerReduced.state26 newRow26 newI26 ξ
      (coverFlow (((13 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step25 ExitCornerReduced.step25_accepted
      (P := newP) (r := newRow26) (s := newRow25)
      (I := newI25) (J := newI26) (ξ := ξ) (x := x)
      newGate25 hP ((25 : ℚ) / 8) ((13 : ℚ) / 4) newClock25 h25
  have h27 : Carries ExitCornerReduced.state27 newRow27 newI27 ξ
      (coverFlow (((27 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step26 ExitCornerReduced.step26_accepted
      (P := newP) (r := newRow27) (s := newRow26)
      (I := newI26) (J := newI27) (ξ := ξ) (x := x)
      newGate26 hP ((13 : ℚ) / 4) ((27 : ℚ) / 8) newClock26 h26
  have h28 : Carries ExitCornerReduced.state28 newRow28 newI28 ξ
      (coverFlow (((7 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step27 ExitCornerReduced.step27_accepted
      (P := newP) (r := newRow28) (s := newRow27)
      (I := newI27) (J := newI28) (ξ := ξ) (x := x)
      newGate27 hP ((27 : ℚ) / 8) ((7 : ℚ) / 2) newClock27 h27
  have h29 : Carries ExitCornerReduced.state29 newRow29 newI29 ξ
      (coverFlow (((29 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step28 ExitCornerReduced.step28_accepted
      (P := newP) (r := newRow29) (s := newRow28)
      (I := newI28) (J := newI29) (ξ := ξ) (x := x)
      newGate28 hP ((7 : ℚ) / 2) ((29 : ℚ) / 8) newClock28 h28
  have h30 : Carries ExitCornerReduced.state30 newRow30 newI30 ξ
      (coverFlow (((15 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step29 ExitCornerReduced.step29_accepted
      (P := newP) (r := newRow30) (s := newRow29)
      (I := newI29) (J := newI30) (ξ := ξ) (x := x)
      newGate29 hP ((29 : ℚ) / 8) ((15 : ℚ) / 4) newClock29 h29
  have h31 : Carries ExitCornerReduced.state31 newRow31 newI31 ξ
      (coverFlow (((31 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step30 ExitCornerReduced.step30_accepted
      (P := newP) (r := newRow31) (s := newRow30)
      (I := newI30) (J := newI31) (ξ := ξ) (x := x)
      newGate30 hP ((15 : ℚ) / 4) ((31 : ℚ) / 8) newClock30 h30
  have h32 : Carries ExitCornerReduced.state32 newRow32 newI32 ξ
      (coverFlow (((4 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step31 ExitCornerReduced.step31_accepted
      (P := newP) (r := newRow32) (s := newRow31)
      (I := newI31) (J := newI32) (ξ := ξ) (x := x)
      newGate31 hP ((31 : ℚ) / 8) ((4 : ℚ) / 1) newClock31 h31
  have h33 : Carries ExitCornerReduced.state33 newRow33 newI33 ξ
      (coverFlow (((33 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step32 ExitCornerReduced.step32_accepted
      (P := newP) (r := newRow33) (s := newRow32)
      (I := newI32) (J := newI33) (ξ := ξ) (x := x)
      newGate32 hP ((4 : ℚ) / 1) ((33 : ℚ) / 8) newClock32 h32
  have h34 : Carries ExitCornerReduced.state34 newRow34 newI34 ξ
      (coverFlow (((17 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step33 ExitCornerReduced.step33_accepted
      (P := newP) (r := newRow34) (s := newRow33)
      (I := newI33) (J := newI34) (ξ := ξ) (x := x)
      newGate33 hP ((33 : ℚ) / 8) ((17 : ℚ) / 4) newClock33 h33
  have h35 : Carries ExitCornerReduced.state35 newRow35 newI35 ξ
      (coverFlow (((35 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step34 ExitCornerReduced.step34_accepted
      (P := newP) (r := newRow35) (s := newRow34)
      (I := newI34) (J := newI35) (ξ := ξ) (x := x)
      newGate34 hP ((17 : ℚ) / 4) ((35 : ℚ) / 8) newClock34 h34
  have h36 : Carries ExitCornerReduced.state36 newRow36 newI36 ξ
      (coverFlow (((9 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step35 ExitCornerReduced.step35_accepted
      (P := newP) (r := newRow36) (s := newRow35)
      (I := newI35) (J := newI36) (ξ := ξ) (x := x)
      newGate35 hP ((35 : ℚ) / 8) ((9 : ℚ) / 2) newClock35 h35
  have h37 : Carries ExitCornerReduced.state37 newRow37 newI37 ξ
      (coverFlow (((37 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step36 ExitCornerReduced.step36_accepted
      (P := newP) (r := newRow37) (s := newRow36)
      (I := newI36) (J := newI37) (ξ := ξ) (x := x)
      newGate36 hP ((9 : ℚ) / 2) ((37 : ℚ) / 8) newClock36 h36
  have h38 : Carries ExitCornerReduced.state38 newRow38 newI38 ξ
      (coverFlow (((19 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step37 ExitCornerReduced.step37_accepted
      (P := newP) (r := newRow38) (s := newRow37)
      (I := newI37) (J := newI38) (ξ := ξ) (x := x)
      newGate37 hP ((37 : ℚ) / 8) ((19 : ℚ) / 4) newClock37 h37
  have h39 : Carries ExitCornerReduced.state39 newRow39 newI39 ξ
      (coverFlow (((39 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step38 ExitCornerReduced.step38_accepted
      (P := newP) (r := newRow39) (s := newRow38)
      (I := newI38) (J := newI39) (ξ := ξ) (x := x)
      newGate38 hP ((19 : ℚ) / 4) ((39 : ℚ) / 8) newClock38 h38
  have h40 : Carries ExitCornerReduced.state40 newRow40 newI40 ξ
      (coverFlow (((5 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step39 ExitCornerReduced.step39_accepted
      (P := newP) (r := newRow40) (s := newRow39)
      (I := newI39) (J := newI40) (ξ := ξ) (x := x)
      newGate39 hP ((39 : ℚ) / 8) ((5 : ℚ) / 1) newClock39 h39
  have h41 : Carries ExitCornerReduced.state41 newRow41 newI41 ξ
      (coverFlow (((41 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step40 ExitCornerReduced.step40_accepted
      (P := newP) (r := newRow41) (s := newRow40)
      (I := newI40) (J := newI41) (ξ := ξ) (x := x)
      newGate40 hP ((5 : ℚ) / 1) ((41 : ℚ) / 8) newClock40 h40
  have h42 : Carries ExitCornerReduced.state42 newRow42 newI42 ξ
      (coverFlow (((21 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step41 ExitCornerReduced.step41_accepted
      (P := newP) (r := newRow42) (s := newRow41)
      (I := newI41) (J := newI42) (ξ := ξ) (x := x)
      newGate41 hP ((41 : ℚ) / 8) ((21 : ℚ) / 4) newClock41 h41
  have h43 : Carries ExitCornerReduced.state43 newRow43 newI43 ξ
      (coverFlow (((43 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step42 ExitCornerReduced.step42_accepted
      (P := newP) (r := newRow43) (s := newRow42)
      (I := newI42) (J := newI43) (ξ := ξ) (x := x)
      newGate42 hP ((21 : ℚ) / 4) ((43 : ℚ) / 8) newClock42 h42
  have h44 : Carries ExitCornerReduced.state44 newRow44 newI44 ξ
      (coverFlow (((11 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step43 ExitCornerReduced.step43_accepted
      (P := newP) (r := newRow44) (s := newRow43)
      (I := newI43) (J := newI44) (ξ := ξ) (x := x)
      newGate43 hP ((43 : ℚ) / 8) ((11 : ℚ) / 2) newClock43 h43
  have h45 : Carries ExitCornerReduced.state45 newRow45 newI45 ξ
      (coverFlow (((45 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step44 ExitCornerReduced.step44_accepted
      (P := newP) (r := newRow45) (s := newRow44)
      (I := newI44) (J := newI45) (ξ := ξ) (x := x)
      newGate44 hP ((11 : ℚ) / 2) ((45 : ℚ) / 8) newClock44 h44
  have h46 : Carries ExitCornerReduced.state46 newRow46 newI46 ξ
      (coverFlow (((23 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step45 ExitCornerReduced.step45_accepted
      (P := newP) (r := newRow46) (s := newRow45)
      (I := newI45) (J := newI46) (ξ := ξ) (x := x)
      newGate45 hP ((45 : ℚ) / 8) ((23 : ℚ) / 4) newClock45 h45
  have h47 : Carries ExitCornerReduced.state47 newRow47 newI47 ξ
      (coverFlow (((47 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step46 ExitCornerReduced.step46_accepted
      (P := newP) (r := newRow47) (s := newRow46)
      (I := newI46) (J := newI47) (ξ := ξ) (x := x)
      newGate46 hP ((23 : ℚ) / 4) ((47 : ℚ) / 8) newClock46 h46
  have h48 : Carries ExitCornerReduced.state48 newRow48 newI48 ξ
      (coverFlow (((6 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step47 ExitCornerReduced.step47_accepted
      (P := newP) (r := newRow48) (s := newRow47)
      (I := newI47) (J := newI48) (ξ := ξ) (x := x)
      newGate47 hP ((47 : ℚ) / 8) ((6 : ℚ) / 1) newClock47 h47
  have h49 : Carries ExitCornerReduced.state49 newRow49 newI49 ξ
      (coverFlow (((49 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step48 ExitCornerReduced.step48_accepted
      (P := newP) (r := newRow49) (s := newRow48)
      (I := newI48) (J := newI49) (ξ := ξ) (x := x)
      newGate48 hP ((6 : ℚ) / 1) ((49 : ℚ) / 8) newClock48 h48
  have h50 : Carries ExitCornerReduced.state50 newRow50 newI50 ξ
      (coverFlow (((25 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step49 ExitCornerReduced.step49_accepted
      (P := newP) (r := newRow50) (s := newRow49)
      (I := newI49) (J := newI50) (ξ := ξ) (x := x)
      newGate49 hP ((49 : ℚ) / 8) ((25 : ℚ) / 4) newClock49 h49
  have h51 : Carries ExitCornerReduced.state51 newRow51 newI51 ξ
      (coverFlow (((51 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step50 ExitCornerReduced.step50_accepted
      (P := newP) (r := newRow51) (s := newRow50)
      (I := newI50) (J := newI51) (ξ := ξ) (x := x)
      newGate50 hP ((25 : ℚ) / 4) ((51 : ℚ) / 8) newClock50 h50
  have h52 : Carries ExitCornerReduced.state52 newRow52 newI52 ξ
      (coverFlow (((13 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step51 ExitCornerReduced.step51_accepted
      (P := newP) (r := newRow52) (s := newRow51)
      (I := newI51) (J := newI52) (ξ := ξ) (x := x)
      newGate51 hP ((51 : ℚ) / 8) ((13 : ℚ) / 2) newClock51 h51
  have h53 : Carries ExitCornerReduced.state53 newRow53 newI53 ξ
      (coverFlow (((53 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step52 ExitCornerReduced.step52_accepted
      (P := newP) (r := newRow53) (s := newRow52)
      (I := newI52) (J := newI53) (ξ := ξ) (x := x)
      newGate52 hP ((13 : ℚ) / 2) ((53 : ℚ) / 8) newClock52 h52
  have h54 : Carries ExitCornerReduced.state54 newRow54 newI54 ξ
      (coverFlow (((27 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step53 ExitCornerReduced.step53_accepted
      (P := newP) (r := newRow54) (s := newRow53)
      (I := newI53) (J := newI54) (ξ := ξ) (x := x)
      newGate53 hP ((53 : ℚ) / 8) ((27 : ℚ) / 4) newClock53 h53
  have h55 : Carries ExitCornerReduced.state55 newRow55 newI55 ξ
      (coverFlow (((55 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step54 ExitCornerReduced.step54_accepted
      (P := newP) (r := newRow55) (s := newRow54)
      (I := newI54) (J := newI55) (ξ := ξ) (x := x)
      newGate54 hP ((27 : ℚ) / 4) ((55 : ℚ) / 8) newClock54 h54
  have h56 : Carries ExitCornerReduced.state56 newRow56 newI56 ξ
      (coverFlow (((7 : ℚ) / 1 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step55 ExitCornerReduced.step55_accepted
      (P := newP) (r := newRow56) (s := newRow55)
      (I := newI55) (J := newI56) (ξ := ξ) (x := x)
      newGate55 hP ((55 : ℚ) / 8) ((7 : ℚ) / 1) newClock55 h55
  have h57 : Carries ExitCornerReduced.state57 newRow57 newI57 ξ
      (coverFlow (((57 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step56 ExitCornerReduced.step56_accepted
      (P := newP) (r := newRow57) (s := newRow56)
      (I := newI56) (J := newI57) (ξ := ξ) (x := x)
      newGate56 hP ((7 : ℚ) / 1) ((57 : ℚ) / 8) newClock56 h56
  have h58 : Carries ExitCornerReduced.state58 newRow58 newI58 ξ
      (coverFlow (((29 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step57 ExitCornerReduced.step57_accepted
      (P := newP) (r := newRow58) (s := newRow57)
      (I := newI57) (J := newI58) (ξ := ξ) (x := x)
      newGate57 hP ((57 : ℚ) / 8) ((29 : ℚ) / 4) newClock57 h57
  have h59 : Carries ExitCornerReduced.state59 newRow59 newI59 ξ
      (coverFlow (((59 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step58 ExitCornerReduced.step58_accepted
      (P := newP) (r := newRow59) (s := newRow58)
      (I := newI58) (J := newI59) (ξ := ξ) (x := x)
      newGate58 hP ((29 : ℚ) / 4) ((59 : ℚ) / 8) newClock58 h58
  have h60 : Carries ExitCornerReduced.state60 newRow60 newI60 ξ
      (coverFlow (((15 : ℚ) / 2 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step59 ExitCornerReduced.step59_accepted
      (P := newP) (r := newRow60) (s := newRow59)
      (I := newI59) (J := newI60) (ξ := ξ) (x := x)
      newGate59 hP ((59 : ℚ) / 8) ((15 : ℚ) / 2) newClock59 h59
  have h61 : Carries ExitCornerReduced.state61 newRow61 newI61 ξ
      (coverFlow (((61 : ℚ) / 8 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step60 ExitCornerReduced.step60_accepted
      (P := newP) (r := newRow61) (s := newRow60)
      (I := newI60) (J := newI61) (ξ := ξ) (x := x)
      newGate60 hP ((15 : ℚ) / 2) ((61 : ℚ) / 8) newClock60 h60
  have h62 : Carries ExitCornerReduced.state62 newRow62 newI62 ξ
      (coverFlow (((31 : ℚ) / 4 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step61 ExitCornerReduced.step61_accepted
      (P := newP) (r := newRow62) (s := newRow61)
      (I := newI61) (J := newI62) (ξ := ξ) (x := x)
      newGate61 hP ((61 : ℚ) / 8) ((31 : ℚ) / 4) newClock61 h61
  have h63 : Carries ExitCornerReduced.state63 newRow63 newI63 ξ
      (coverFlow (((262628221337193 : ℚ) / 33554432000000 : ℚ) : ℝ) x) :=
    carries_step_between ExitCornerReduced.step62 ExitCornerReduced.step62_accepted
      (P := newP) (r := newRow63) (s := newRow62)
      (I := newI62) (J := newI63) (ξ := ξ) (x := x)
      newGate62 hP ((31 : ℚ) / 4) ((262628221337193 : ℚ) / 33554432000000) newClock62 h62
  exact h63


def W : JetChecker.Box := ![⟨(-6674942077525 : ℚ) / 1099511627776, (-6674860723859 : ℚ) / 1099511627776⟩, ⟨(5112337692071 : ℚ) / 549755813888, (10224741614971 : ℚ) / 1099511627776⟩, ⟨(10362604548027 : ℚ) / 1099511627776, (5181348146303 : ℚ) / 549755813888⟩]
def C : RationalInterval := ⟨(4049224697011 : ℚ) / 1099511627776, (4130275132187 : ℚ) / 1099511627776⟩
def J : RationalInterval := ⟨(-66531308081873 : ℚ) / 1099511627776, (33265654370767 : ℚ) / 549755813888⟩
def A : RationalInterval := ⟨(100254162725402465 : ℚ) / 549755813888, (50360065215472953 : ℚ) / 274877906944⟩
def d : ℚ := (44137669 : ℚ) / 1099511627776
def height : ℚ := (4616646376663229778741 : ℚ) / 104857600000000000000000000
def S0 : JetChecker.Box := ![⟨(3887958175765242735 : ℚ) / 18446744073709551616, (1944676983349519793 : ℚ) / 9223372036854775808⟩, ⟨(2307697471461415787 : ℚ) / 18446744073709551616, (2308817396844803219 : ℚ) / 18446744073709551616⟩, ⟨(-363524799689535 : ℚ) / 9223372036854775808, (812169019830277 : ℚ) / 18446744073709551616⟩]
def C0 : JetChecker.Box := ![⟨(18032067366694380621 : ℚ) / 18446744073709551616, (18032359450593484929 : ℚ) / 18446744073709551616⟩, ⟨(-18301827021529448299 : ℚ) / 18446744073709551616, (-1143855453034251449 : ℚ) / 1152921504606846976⟩, ⟨(-18446744089714738165 : ℚ) / 18446744073709551616, (-18446744055830555901 : ℚ) / 18446744073709551616⟩]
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
def S1 : JetChecker.Box := ![⟨(3886443605099616589 : ℚ) / 18446744073709551616, (3890868489198798759 : ℚ) / 18446744073709551616⟩, ⟨(2306204773032538383 : ℚ) / 18446744073709551616, (577577517307988173 : ℚ) / 4611686018427387904⟩, ⟨(-1104032009061063 : ℚ) / 9223372036854775808, (2293183438381595 : ℚ) / 18446744073709551616⟩]
def C1 : JetChecker.Box := ![⟨(18031750320253873805 : ℚ) / 18446744073709551616, (18032676273682485117 : ℚ) / 18446744073709551616⟩, ⟨(-9151006606908320393 : ℚ) / 9223372036854775808, (-9150750424890331959 : ℚ) / 9223372036854775808⟩, ⟨(-9223372105477940385 : ℚ) / 9223372036854775808, (-2305842991396558305 : ℚ) / 2305843009213693952⟩]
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
    (RectangleSources.tiltedCoordinateRow (Geometry.target 1) 0 tilt) (ExitCornerReduced.state63.remainderFrame k) := by
  ext k; fin_cases k <;> decide +kernel
theorem nominal_valid : (((polynomialRowBox ExitCornerReduced.state63 newP
    (RectangleSources.tiltedCoordinateRow (Geometry.target 1) 0 tilt)).add newI63).add
      (RectangleSources.tiltedConstantBox (Geometry.target 1) 0 N0Return.legWindow1.offset tilt)).Included C := by
  rw [N0Return.legWindow1_offset]
  decide +kernel
theorem world_valid (i : Fin 3) : (ExitPositionEvent.coordinateBox ExitCornerReduced.state63 newP i).Included (W i) := by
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

end ABCFlow.ExitCornerScalar0
