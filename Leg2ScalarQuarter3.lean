/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg2ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg2ScalarQuarter3
open Set Leg2 Leg2ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-63408486394020321/1099511627776 : ℚ), (-168527927313555851/1099511627776 : ℚ), (12154237843896687/1099511627776 : ℚ)], ![⟨(-1088414859/137438953472 : ℚ), (1088414859/137438953472 : ℚ)⟩, ⟨(-75569293131/1099511627776 : ℚ), (75569293157/1099511627776 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-61522665117739695/1099511627776 : ℚ), (-192281219623565829/1099511627776 : ℚ), (-5790063067507827/1099511627776 : ℚ)], ![⟨(-4363596241/549755813888 : ℚ), (4363596241/549755813888 : ℚ)⟩, ⟨(-75726575747/1099511627776 : ℚ), (75726575773/1099511627776 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-58446260446584925/1099511627776 : ℚ), (-218743810385713871/1099511627776 : ℚ), (-28218901540012681/1099511627776 : ℚ)], ![⟨(-2186949367/274877906944 : ℚ), (2186949367/274877906944 : ℚ)⟩, ⟨(-18972312753/274877906944 : ℚ), (75889251037/1099511627776 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-12981316086882209/274877906944 : ℚ), (-28560577991598967/137438953472 : ℚ), (-14076980185498965/274877906944 : ℚ)], ![⟨(-548354661/68719476736 : ℚ), (548354661/68719476736 : ℚ)⟩, ⟨(-9511682025/137438953472 : ℚ), (76093456225/1099511627776 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-22817757375528061/549755813888 : ℚ), (-121768379904408597/549755813888 : ℚ), (-22799538284489475/274877906944 : ℚ)], ![⟨(-8808380805/1099511627776 : ℚ), (8808380805/1099511627776 : ℚ)⟩, ⟨(-76359237559/1099511627776 : ℚ), (4772452349/68719476736 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-40386197979190713/1099511627776 : ℚ), (-262861956975778049/1099511627776 : ℚ), (-66952349870070649/549755813888 : ℚ)], ![⟨(-4428026501/549755813888 : ℚ), (4428026501/549755813888 : ℚ)⟩, ⟨(-38358866753/549755813888 : ℚ), (76717733531/1099511627776 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-35888279318412687/1099511627776 : ℚ), (-142919087565394959/549755813888 : ℚ), (-185178368451550851/1099511627776 : ℚ)], ![⟨(-4462341181/549755813888 : ℚ), (8924682361/1099511627776 : ℚ)⟩, ⟨(-603489153/8589934592 : ℚ), (77246611609/1099511627776 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-7990082900899871/274877906944 : ℚ), (-19505581249790107/68719476736 : ℚ), (-122656397401688017/549755813888 : ℚ)], ![⟨(-4512954089/549755813888 : ℚ), (9025908177/1099511627776 : ℚ)⟩, ⟨(-39022961165/549755813888 : ℚ), (78045922355/1099511627776 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-28486544244415357/1099511627776 : ℚ), (-170668937967952997/549755813888 : ℚ), (-313891109543859527/1099511627776 : ℚ)], ![⟨(-4587771605/549755813888 : ℚ), (4587771605/549755813888 : ℚ)⟩, ⟨(-4953331679/68719476736 : ℚ), (79253306889/1099511627776 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-12696560948752649/549755813888 : ℚ), (-373268968082777457/1099511627776 : ℚ), (-194737989129257641/549755813888 : ℚ)], ![⟨(-2349817075/274877906944 : ℚ), (2349817075/274877906944 : ℚ)⟩, ⟨(-10132706215/137438953472 : ℚ), (81061649745/1099511627776 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-11317053817099367/549755813888 : ℚ), (-407406919768961245/1099511627776 : ℚ), (-234637444315248851/549755813888 : ℚ)], ![⟨(-9739600953/1099511627776 : ℚ), (9739600953/1099511627776 : ℚ)⟩, ⟨(-41872691795/549755813888 : ℚ), (1308521619/17179869184 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-10091137577334949/549755813888 : ℚ), (-55377541045509069/137438953472 : ℚ), (-548872295706999317/1099511627776 : ℚ)], ![⟨(-10247915601/1099511627776 : ℚ), (10247915601/1099511627776 : ℚ)⟩, ⟨(-10960396491/137438953472 : ℚ), (43841585977/549755813888 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-18022879680717115/1099511627776 : ℚ), (-119770381519837255/274877906944 : ℚ), (-622220987029833649/1099511627776 : ℚ)], ![⟨(-10990670477/1099511627776 : ℚ), (10990670477/1099511627776 : ℚ)⟩, ⟨(-93372292181/1099511627776 : ℚ), (93372292207/1099511627776 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-16149139743719735/1099511627776 : ℚ), (-502211134841327659/1099511627776 : ℚ), (-341104968451062799/549755813888 : ℚ)], ![⟨(-12045366721/1099511627776 : ℚ), (12045366721/1099511627776 : ℚ)⟩, ⟨(-25353575691/274877906944 : ℚ), (50707151395/549755813888 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(-14558900509369059/1099511627776 : ℚ), (-264428930852787769/549755813888 : ℚ), (-361093884395198063/549755813888 : ℚ)], ![⟨(-3376506061/274877906944 : ℚ), (3376506061/274877906944 : ℚ)⟩, ⟨(-56219030477/549755813888 : ℚ), (28109515245/274877906944 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(-13252235660145151/1099511627776 : ℚ), (-560652603819974137/1099511627776 : ℚ), (-738617235442676901/1099511627776 : ℚ)], ![⟨(-15502191793/1099511627776 : ℚ), (15502191793/1099511627776 : ℚ)⟩, ⟨(-127073872967/1099511627776 : ℚ), (127073872993/1099511627776 : ℚ)⟩]⟩
def slice16 : ScalarTangentTrace.Slice :=
  ⟨![(-12229882643593895/1099511627776 : ℚ), (-299138102194862449/549755813888 : ℚ), (-91788638374059385/137438953472 : ℚ)], ![⟨(-1134913193/68719476736 : ℚ), (18158611087/1099511627776 : ℚ)⟩, ⟨(-72875302437/549755813888 : ℚ), (145750604901/1099511627776 : ℚ)⟩]⟩
def slice17 : ScalarTangentTrace.Slice :=
  ⟨![(-11492433577794121/1099511627776 : ℚ), (-621997801017434523/1099511627776 : ℚ), (-45029562931229739/68719476736 : ℚ)], ![⟨(-10739643043/549755813888 : ℚ), (10739643043/549755813888 : ℚ)⟩, ⟨(-168089122363/1099511627776 : ℚ), (84044561195/549755813888 : ℚ)⟩]⟩
def slice18 : ScalarTangentTrace.Slice :=
  ⟨![(-11040168946718905/1099511627776 : ℚ), (-637691040636283441/1099511627776 : ℚ), (-178762862432025761/274877906944 : ℚ)], ![⟨(-25316971843/1099511627776 : ℚ), (6329242961/274877906944 : ℚ)⟩, ⟨(-753156565/4294967296 : ℚ), (192808080667/1099511627776 : ℚ)⟩]⟩
def slice19 : ScalarTangentTrace.Slice :=
  ⟨![(-5436684093808969/549755813888 : ℚ), (-324963148731113419/549755813888 : ℚ), (-368078809665668779/549755813888 : ℚ)], ![⟨(-14664881155/549755813888 : ℚ), (14664881155/549755813888 : ℚ)⟩, ⟨(-108838546395/549755813888 : ℚ), (217677092817/1099511627776 : ℚ)⟩]⟩
def slice20 : ScalarTangentTrace.Slice :=
  ⟨![(-10992894861196719/1099511627776 : ℚ), (-165097831009321073/274877906944 : ℚ), (-793291355798083141/1099511627776 : ℚ)], ![⟨(-16699640661/549755813888 : ℚ), (16699640661/549755813888 : ℚ)⟩, ⟨(-242114663609/1099511627776 : ℚ), (60528665909/274877906944 : ℚ)⟩]⟩
def slice21 : ScalarTangentTrace.Slice :=
  ⟨![(-11400848267826345/1099511627776 : ℚ), (-10488829991463671/17179869184 : ℚ), (-441066137284449595/549755813888 : ℚ)], ![⟨(-37656488551/1099511627776 : ℚ), (37656488551/1099511627776 : ℚ)⟩, ⟨(-133523968331/549755813888 : ℚ), (267047936689/1099511627776 : ℚ)⟩]⟩
def slice22 : ScalarTangentTrace.Slice :=
  ⟨![(-12101090673364719/1099511627776 : ℚ), (-9389372772222899/17179869184 : ℚ), (-493420164803964083/549755813888 : ℚ)], ![⟨(-21149701511/549755813888 : ℚ), (21149701511/549755813888 : ℚ)⟩, ⟨(-293741110417/1099511627776 : ℚ), (73435277611/274877906944 : ℚ)⟩]⟩
def slice23 : ScalarTangentTrace.Slice :=
  ⟨![(-13099482409995697/1099511627776 : ℚ), (-131618137284234399/274877906944 : ℚ), (-543984401936619901/549755813888 : ℚ)], ![⟨(-46963544417/1099511627776 : ℚ), (46963544417/1099511627776 : ℚ)⟩, ⟨(-2501717345/8589934592 : ℚ), (160109910093/549755813888 : ℚ)⟩]⟩
def slice24 : ScalarTangentTrace.Slice :=
  ⟨![(-3600918036734445/274877906944 : ℚ), (-478298921939286557/1099511627776 : ℚ), (-580094528812279821/549755813888 : ℚ)], ![⟨(-25596942097/549755813888 : ℚ), (25596942097/549755813888 : ℚ)⟩, ⟨(-344053129165/1099511627776 : ℚ), (344053129191/1099511627776 : ℚ)⟩]⟩
def slice25 : ScalarTangentTrace.Slice :=
  ⟨![(-8011144912611299/549755813888 : ℚ), (-55823182648279297/137438953472 : ℚ), (-271246233938874343/274877906944 : ℚ)], ![⟨(-27367880745/549755813888 : ℚ), (27367880745/549755813888 : ℚ)⟩, ⟨(-363936403943/1099511627776 : ℚ), (363936403969/1099511627776 : ℚ)⟩]⟩
def slice26 : ScalarTangentTrace.Slice :=
  ⟨![(-17963372524299111/1099511627776 : ℚ), (-425872592681649285/1099511627776 : ℚ), (-997947987686729027/1099511627776 : ℚ)], ![⟨(-28764144255/549755813888 : ℚ), (28764144255/549755813888 : ℚ)⟩, ⟨(-94901708383/274877906944 : ℚ), (189803416779/549755813888 : ℚ)⟩]⟩
def slice27 : ScalarTangentTrace.Slice :=
  ⟨![(-20231821486160703/1099511627776 : ℚ), (-412877422810219969/1099511627776 : ℚ), (-450370331598354607/549755813888 : ℚ)], ![⟨(-29818930589/549755813888 : ℚ), (29818930589/549755813888 : ℚ)⟩, ⟨(-195734748029/549755813888 : ℚ), (97867374021/274877906944 : ℚ)⟩]⟩
def slice28 : ScalarTangentTrace.Slice :=
  ⟨![(-89162723463287/4294967296 : ℚ), (-202745692036434459/549755813888 : ℚ), (-387893539381077457/549755813888 : ℚ)], ![⟨(-61187368481/1099511627776 : ℚ), (61187368481/1099511627776 : ℚ)⟩, ⟨(-200108959483/549755813888 : ℚ), (25013619937/68719476736 : ℚ)⟩]⟩
def slice29 : ScalarTangentTrace.Slice :=
  ⟨![(-12865423695312005/549755813888 : ℚ), (-402273556567519211/1099511627776 : ℚ), (-644007475097944709/1099511627776 : ℚ)], ![⟨(-62307634447/1099511627776 : ℚ), (62307634447/1099511627776 : ℚ)⟩, ⟨(-406578450189/1099511627776 : ℚ), (406578450215/1099511627776 : ℚ)⟩]⟩
def slice30 : ScalarTangentTrace.Slice :=
  ⟨![(-28914600119243043/1099511627776 : ℚ), (-402185091320744877/1099511627776 : ℚ), (-258903324416311545/549755813888 : ℚ)], ![⟨(-31556562121/549755813888 : ℚ), (31556562121/549755813888 : ℚ)⟩, ⟨(-411183804099/1099511627776 : ℚ), (411183804125/1099511627776 : ℚ)⟩]⟩
def slice31 : ScalarTangentTrace.Slice :=
  ⟨![(-32317347908529171/1099511627776 : ℚ), (-25279300556159931/68719476736 : ℚ), (-99511189049298519/274877906944 : ℚ)], ![⟨(-63695029757/1099511627776 : ℚ), (63695029757/1099511627776 : ℚ)⟩, ⟨(-414538477871/1099511627776 : ℚ), (51817309737/137438953472 : ℚ)⟩]⟩
def slice32 : ScalarTangentTrace.Slice :=
  ⟨![(-35844321621477927/1099511627776 : ℚ), (-51081304391508343/137438953472 : ℚ), (-35600667281239941/137438953472 : ℚ)], ![⟨(-64120859959/1099511627776 : ℚ), (32060429979/549755813888 : ℚ)⟩, ⟨(-417016882389/1099511627776 : ℚ), (417016882413/1099511627776 : ℚ)⟩]⟩
def slice33 : ScalarTangentTrace.Slice :=
  ⟨![(-39358696147175895/1099511627776 : ℚ), (-51834810603178223/137438953472 : ℚ), (-177481911562646383/1099511627776 : ℚ)], ![⟨(-64438698007/1099511627776 : ℚ), (64438698005/1099511627776 : ℚ)⟩, ⟨(-3272552849/8589934592 : ℚ), (418886764695/1099511627776 : ℚ)⟩]⟩
def slice34 : ScalarTangentTrace.Slice :=
  ⟨![(-42679633298959873/1099511627776 : ℚ), (-26452620858884005/68719476736 : ℚ), (-18708921202906801/274877906944 : ℚ)], ![⟨(-16171285365/274877906944 : ℚ), (32342570729/549755813888 : ℚ)⟩, ⟨(-420335880633/1099511627776 : ℚ), (26270992541/68719476736 : ℚ)⟩]⟩
def slice35 : ScalarTangentTrace.Slice :=
  ⟨![(-11397387085381711/274877906944 : ℚ), (-436305696454241065/1099511627776 : ℚ), (6254241289645897/274877906944 : ℚ)], ![⟨(-64920555357/1099511627776 : ℚ), (64920555355/1099511627776 : ℚ)⟩, ⟨(-105426031741/274877906944 : ℚ), (210852063493/549755813888 : ℚ)⟩]⟩
def slice36 : ScalarTangentTrace.Slice :=
  ⟨![(-47854418389686469/1099511627776 : ℚ), (-457885083883690077/1099511627776 : ℚ), (124709113985994819/1099511627776 : ℚ)], ![⟨(-4072728791/68719476736 : ℚ), (32581830327/549755813888 : ℚ)⟩, ⟨(-423121428533/1099511627776 : ℚ), (423121428555/1099511627776 : ℚ)⟩]⟩
def slice37 : ScalarTangentTrace.Slice :=
  ⟨![(-24628822738754633/549755813888 : ℚ), (-495087564287793837/1099511627776 : ℚ), (227846342245597031/1099511627776 : ℚ)], ![⟨(-16356816953/274877906944 : ℚ), (65427267809/1099511627776 : ℚ)⟩, ⟨(-212330879225/549755813888 : ℚ), (53082719809/137438953472 : ℚ)⟩]⟩
def slice38 : ScalarTangentTrace.Slice :=
  ⟨![(-24820888857426871/549755813888 : ℚ), (-133782416671704133/274877906944 : ℚ), (339404549687895989/1099511627776 : ℚ)], ![⟨(-65723034073/1099511627776 : ℚ), (32861517035/549755813888 : ℚ)⟩, ⟨(-426392148519/1099511627776 : ℚ), (213196074271/549755813888 : ℚ)⟩]⟩
def slice39 : ScalarTangentTrace.Slice :=
  ⟨![(-24472915244440567/549755813888 : ℚ), (-482226653352890729/1099511627776 : ℚ), (390215747531348391/1099511627776 : ℚ)], ![⟨(-66058869663/1099511627776 : ℚ), (16514717415/274877906944 : ℚ)⟩, ⟨(-214181318325/549755813888 : ℚ), (428362636673/1099511627776 : ℚ)⟩]⟩
def slice40 : ScalarTangentTrace.Slice :=
  ⟨![(-47223842073693377/1099511627776 : ℚ), (-462880749731192415/1099511627776 : ℚ), (429296699802654987/1099511627776 : ℚ)], ![⟨(-66463412993/1099511627776 : ℚ), (33231706495/549755813888 : ℚ)⟩, ⟨(-430954353835/1099511627776 : ℚ), (215477176929/549755813888 : ℚ)⟩]⟩
def slice41 : ScalarTangentTrace.Slice :=
  ⟨![(-22318029765846799/549755813888 : ℚ), (-116729175901923417/274877906944 : ℚ), (117977012324668295/274877906944 : ℚ)], ![⟨(-33505280883/549755813888 : ℚ), (67010561763/1099511627776 : ℚ)⟩, ⟨(-217241131853/549755813888 : ℚ), (217241131865/549755813888 : ℚ)⟩]⟩
def slice42 : ScalarTangentTrace.Slice :=
  ⟨![(-41415608109610467/1099511627776 : ℚ), (-243609099534404849/549755813888 : ℚ), (521420017395167573/1099511627776 : ℚ)], ![⟨(-67758448773/1099511627776 : ℚ), (33879224385/549755813888 : ℚ)⟩, ⟨(-439333200117/1099511627776 : ℚ), (439333200141/1099511627776 : ℚ)⟩]⟩
def slice43 : ScalarTangentTrace.Slice :=
  ⟨![(-18911743822861447/549755813888 : ℚ), (-518452548664946033/1099511627776 : ℚ), (290288486367983455/549755813888 : ℚ)], ![⟨(-34390905653/549755813888 : ℚ), (8597726413/137438953472 : ℚ)⟩, ⟨(-6968895079/17179869184 : ℚ), (55751160635/137438953472 : ℚ)⟩]⟩
def slice44 : ScalarTangentTrace.Slice :=
  ⟨![(-34107173504706381/1099511627776 : ℚ), (-69581636802171097/137438953472 : ℚ), (651920094958562637/1099511627776 : ℚ)], ![⟨(-35094183849/549755813888 : ℚ), (4386772981/68719476736 : ℚ)⟩, ⟨(-28451296633/68719476736 : ℚ), (56902593269/137438953472 : ℚ)⟩]⟩
def slice45 : ScalarTangentTrace.Slice :=
  ⟨![(-15236496928631763/549755813888 : ℚ), (-599081706058271751/1099511627776 : ℚ), (738001645745183969/1099511627776 : ℚ)], ![⟨(-18034171875/274877906944 : ℚ), (36068343749/549755813888 : ℚ)⟩, ⟨(-233995678403/549755813888 : ℚ), (233995678415/549755813888 : ℚ)⟩]⟩
def slice46 : ScalarTangentTrace.Slice :=
  ⟨![(-13537332414094335/549755813888 : ℚ), (-322079023578791649/549755813888 : ℚ), (841509779877383817/1099511627776 : ℚ)], ![⟨(-18707557501/274877906944 : ℚ), (74830230001/1099511627776 : ℚ)⟩, ⟨(-485665091561/1099511627776 : ℚ), (118570579/268435456 : ℚ)⟩]⟩
def slice47 : ScalarTangentTrace.Slice :=
  ⟨![(-6003657558427479/274877906944 : ℚ), (-345704260922523029/549755813888 : ℚ), (965407814844811999/1099511627776 : ℚ)], ![⟨(-78532435935/1099511627776 : ℚ), (19633108983/274877906944 : ℚ)⟩, ⟨(-509979874587/1099511627776 : ℚ), (254989937305/549755813888 : ℚ)⟩]⟩
def slice48 : ScalarTangentTrace.Slice :=
  ⟨![(-21352794512972055/1099511627776 : ℚ), (-741454216428105481/1099511627776 : ℚ), (139159716667277105/137438953472 : ℚ)], ![⟨(-83551795417/1099511627776 : ℚ), (41775897707/549755813888 : ℚ)⟩, ⟨(-542969599843/1099511627776 : ℚ), (542969599865/1099511627776 : ℚ)⟩]⟩
def slice49 : ScalarTangentTrace.Slice :=
  ⟨![(-19921959492454231/1099511627776 : ℚ), (-774463735820393271/1099511627776 : ℚ), (609323656420511445/549755813888 : ℚ)], ![⟨(-86685372781/1099511627776 : ℚ), (86685372779/1099511627776 : ℚ)⟩, ⟨(-563646522873/1099511627776 : ℚ), (35227907681/68719476736 : ℚ)⟩]⟩
def certs49 : List QuadraticTangentStepCertificate := []
def slices49 : List ScalarTangentTrace.Slice := []
theorem scalar_checked49 : ScalarTangentTrace.check slice49 certs49 slices49 = true := rfl
theorem integration_checked49 : QuadraticTangentTrace.check Leg2Tangent.Q3.state127 certs49 = true := rfl
def certs48 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step126 :: certs49
def slices48 : List ScalarTangentTrace.Slice := slice49 :: slices49
theorem inclusion48 (j : Fin 2) :
    ((slice48.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step126 j
      slice49.row slice48.row)).Included (slice49.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked48 : ScalarTangentTrace.check slice48 certs48 slices48 = true := by
  change (decide (∀ j, ((slice48.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step126 j slice49.row slice48.row)).Included
      (slice49.bounds j)) && ScalarTangentTrace.check slice49 certs49 slices49) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion48), scalar_checked49⟩
theorem integration_checked48 : QuadraticTangentTrace.check Leg2Tangent.Q3.state126 certs48 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step126_accepted integration_checked49
def certs47 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step125 :: certs48
def slices47 : List ScalarTangentTrace.Slice := slice48 :: slices48
theorem inclusion47 (j : Fin 2) :
    ((slice47.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step125 j
      slice48.row slice47.row)).Included (slice48.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked47 : ScalarTangentTrace.check slice47 certs47 slices47 = true := by
  change (decide (∀ j, ((slice47.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step125 j slice48.row slice47.row)).Included
      (slice48.bounds j)) && ScalarTangentTrace.check slice48 certs48 slices48) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion47), scalar_checked48⟩
theorem integration_checked47 : QuadraticTangentTrace.check Leg2Tangent.Q3.state125 certs47 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step125_accepted integration_checked48
def certs46 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step124 :: certs47
def slices46 : List ScalarTangentTrace.Slice := slice47 :: slices47
theorem inclusion46 (j : Fin 2) :
    ((slice46.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step124 j
      slice47.row slice46.row)).Included (slice47.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked46 : ScalarTangentTrace.check slice46 certs46 slices46 = true := by
  change (decide (∀ j, ((slice46.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step124 j slice47.row slice46.row)).Included
      (slice47.bounds j)) && ScalarTangentTrace.check slice47 certs47 slices47) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion46), scalar_checked47⟩
theorem integration_checked46 : QuadraticTangentTrace.check Leg2Tangent.Q3.state124 certs46 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step124_accepted integration_checked47
def certs45 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step123 :: certs46
def slices45 : List ScalarTangentTrace.Slice := slice46 :: slices46
theorem inclusion45 (j : Fin 2) :
    ((slice45.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step123 j
      slice46.row slice45.row)).Included (slice46.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked45 : ScalarTangentTrace.check slice45 certs45 slices45 = true := by
  change (decide (∀ j, ((slice45.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step123 j slice46.row slice45.row)).Included
      (slice46.bounds j)) && ScalarTangentTrace.check slice46 certs46 slices46) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion45), scalar_checked46⟩
theorem integration_checked45 : QuadraticTangentTrace.check Leg2Tangent.Q3.state123 certs45 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step123_accepted integration_checked46
def certs44 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step122 :: certs45
def slices44 : List ScalarTangentTrace.Slice := slice45 :: slices45
theorem inclusion44 (j : Fin 2) :
    ((slice44.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step122 j
      slice45.row slice44.row)).Included (slice45.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked44 : ScalarTangentTrace.check slice44 certs44 slices44 = true := by
  change (decide (∀ j, ((slice44.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step122 j slice45.row slice44.row)).Included
      (slice45.bounds j)) && ScalarTangentTrace.check slice45 certs45 slices45) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion44), scalar_checked45⟩
theorem integration_checked44 : QuadraticTangentTrace.check Leg2Tangent.Q3.state122 certs44 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step122_accepted integration_checked45
def certs43 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step121 :: certs44
def slices43 : List ScalarTangentTrace.Slice := slice44 :: slices44
theorem inclusion43 (j : Fin 2) :
    ((slice43.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step121 j
      slice44.row slice43.row)).Included (slice44.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked43 : ScalarTangentTrace.check slice43 certs43 slices43 = true := by
  change (decide (∀ j, ((slice43.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step121 j slice44.row slice43.row)).Included
      (slice44.bounds j)) && ScalarTangentTrace.check slice44 certs44 slices44) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion43), scalar_checked44⟩
theorem integration_checked43 : QuadraticTangentTrace.check Leg2Tangent.Q3.state121 certs43 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step121_accepted integration_checked44
def certs42 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step120 :: certs43
def slices42 : List ScalarTangentTrace.Slice := slice43 :: slices43
theorem inclusion42 (j : Fin 2) :
    ((slice42.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step120 j
      slice43.row slice42.row)).Included (slice43.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked42 : ScalarTangentTrace.check slice42 certs42 slices42 = true := by
  change (decide (∀ j, ((slice42.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step120 j slice43.row slice42.row)).Included
      (slice43.bounds j)) && ScalarTangentTrace.check slice43 certs43 slices43) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion42), scalar_checked43⟩
theorem integration_checked42 : QuadraticTangentTrace.check Leg2Tangent.Q3.state120 certs42 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step120_accepted integration_checked43
def certs41 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step119 :: certs42
def slices41 : List ScalarTangentTrace.Slice := slice42 :: slices42
theorem inclusion41 (j : Fin 2) :
    ((slice41.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step119 j
      slice42.row slice41.row)).Included (slice42.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked41 : ScalarTangentTrace.check slice41 certs41 slices41 = true := by
  change (decide (∀ j, ((slice41.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step119 j slice42.row slice41.row)).Included
      (slice42.bounds j)) && ScalarTangentTrace.check slice42 certs42 slices42) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion41), scalar_checked42⟩
theorem integration_checked41 : QuadraticTangentTrace.check Leg2Tangent.Q3.state119 certs41 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step119_accepted integration_checked42
def certs40 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step118 :: certs41
def slices40 : List ScalarTangentTrace.Slice := slice41 :: slices41
theorem inclusion40 (j : Fin 2) :
    ((slice40.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step118 j
      slice41.row slice40.row)).Included (slice41.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked40 : ScalarTangentTrace.check slice40 certs40 slices40 = true := by
  change (decide (∀ j, ((slice40.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step118 j slice41.row slice40.row)).Included
      (slice41.bounds j)) && ScalarTangentTrace.check slice41 certs41 slices41) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion40), scalar_checked41⟩
theorem integration_checked40 : QuadraticTangentTrace.check Leg2Tangent.Q3.state118 certs40 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step118_accepted integration_checked41
def certs39 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step117 :: certs40
def slices39 : List ScalarTangentTrace.Slice := slice40 :: slices40
theorem inclusion39 (j : Fin 2) :
    ((slice39.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step117 j
      slice40.row slice39.row)).Included (slice40.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked39 : ScalarTangentTrace.check slice39 certs39 slices39 = true := by
  change (decide (∀ j, ((slice39.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step117 j slice40.row slice39.row)).Included
      (slice40.bounds j)) && ScalarTangentTrace.check slice40 certs40 slices40) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion39), scalar_checked40⟩
theorem integration_checked39 : QuadraticTangentTrace.check Leg2Tangent.Q3.state117 certs39 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step117_accepted integration_checked40
def certs38 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step116 :: certs39
def slices38 : List ScalarTangentTrace.Slice := slice39 :: slices39
theorem inclusion38 (j : Fin 2) :
    ((slice38.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step116 j
      slice39.row slice38.row)).Included (slice39.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked38 : ScalarTangentTrace.check slice38 certs38 slices38 = true := by
  change (decide (∀ j, ((slice38.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step116 j slice39.row slice38.row)).Included
      (slice39.bounds j)) && ScalarTangentTrace.check slice39 certs39 slices39) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion38), scalar_checked39⟩
theorem integration_checked38 : QuadraticTangentTrace.check Leg2Tangent.Q3.state116 certs38 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step116_accepted integration_checked39
def certs37 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step115 :: certs38
def slices37 : List ScalarTangentTrace.Slice := slice38 :: slices38
theorem inclusion37 (j : Fin 2) :
    ((slice37.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step115 j
      slice38.row slice37.row)).Included (slice38.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked37 : ScalarTangentTrace.check slice37 certs37 slices37 = true := by
  change (decide (∀ j, ((slice37.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step115 j slice38.row slice37.row)).Included
      (slice38.bounds j)) && ScalarTangentTrace.check slice38 certs38 slices38) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion37), scalar_checked38⟩
theorem integration_checked37 : QuadraticTangentTrace.check Leg2Tangent.Q3.state115 certs37 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step115_accepted integration_checked38
def certs36 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step114 :: certs37
def slices36 : List ScalarTangentTrace.Slice := slice37 :: slices37
theorem inclusion36 (j : Fin 2) :
    ((slice36.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step114 j
      slice37.row slice36.row)).Included (slice37.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked36 : ScalarTangentTrace.check slice36 certs36 slices36 = true := by
  change (decide (∀ j, ((slice36.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step114 j slice37.row slice36.row)).Included
      (slice37.bounds j)) && ScalarTangentTrace.check slice37 certs37 slices37) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion36), scalar_checked37⟩
theorem integration_checked36 : QuadraticTangentTrace.check Leg2Tangent.Q3.state114 certs36 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step114_accepted integration_checked37
def certs35 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step113 :: certs36
def slices35 : List ScalarTangentTrace.Slice := slice36 :: slices36
theorem inclusion35 (j : Fin 2) :
    ((slice35.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step113 j
      slice36.row slice35.row)).Included (slice36.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked35 : ScalarTangentTrace.check slice35 certs35 slices35 = true := by
  change (decide (∀ j, ((slice35.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step113 j slice36.row slice35.row)).Included
      (slice36.bounds j)) && ScalarTangentTrace.check slice36 certs36 slices36) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion35), scalar_checked36⟩
theorem integration_checked35 : QuadraticTangentTrace.check Leg2Tangent.Q3.state113 certs35 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step113_accepted integration_checked36
def certs34 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step112 :: certs35
def slices34 : List ScalarTangentTrace.Slice := slice35 :: slices35
theorem inclusion34 (j : Fin 2) :
    ((slice34.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step112 j
      slice35.row slice34.row)).Included (slice35.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked34 : ScalarTangentTrace.check slice34 certs34 slices34 = true := by
  change (decide (∀ j, ((slice34.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step112 j slice35.row slice34.row)).Included
      (slice35.bounds j)) && ScalarTangentTrace.check slice35 certs35 slices35) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion34), scalar_checked35⟩
theorem integration_checked34 : QuadraticTangentTrace.check Leg2Tangent.Q3.state112 certs34 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step112_accepted integration_checked35
def certs33 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step111 :: certs34
def slices33 : List ScalarTangentTrace.Slice := slice34 :: slices34
theorem inclusion33 (j : Fin 2) :
    ((slice33.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step111 j
      slice34.row slice33.row)).Included (slice34.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked33 : ScalarTangentTrace.check slice33 certs33 slices33 = true := by
  change (decide (∀ j, ((slice33.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step111 j slice34.row slice33.row)).Included
      (slice34.bounds j)) && ScalarTangentTrace.check slice34 certs34 slices34) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion33), scalar_checked34⟩
theorem integration_checked33 : QuadraticTangentTrace.check Leg2Tangent.Q3.state111 certs33 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step111_accepted integration_checked34
def certs32 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step110 :: certs33
def slices32 : List ScalarTangentTrace.Slice := slice33 :: slices33
theorem inclusion32 (j : Fin 2) :
    ((slice32.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step110 j
      slice33.row slice32.row)).Included (slice33.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked32 : ScalarTangentTrace.check slice32 certs32 slices32 = true := by
  change (decide (∀ j, ((slice32.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step110 j slice33.row slice32.row)).Included
      (slice33.bounds j)) && ScalarTangentTrace.check slice33 certs33 slices33) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion32), scalar_checked33⟩
theorem integration_checked32 : QuadraticTangentTrace.check Leg2Tangent.Q3.state110 certs32 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step110_accepted integration_checked33
def certs31 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step109 :: certs32
def slices31 : List ScalarTangentTrace.Slice := slice32 :: slices32
theorem inclusion31 (j : Fin 2) :
    ((slice31.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step109 j
      slice32.row slice31.row)).Included (slice32.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked31 : ScalarTangentTrace.check slice31 certs31 slices31 = true := by
  change (decide (∀ j, ((slice31.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step109 j slice32.row slice31.row)).Included
      (slice32.bounds j)) && ScalarTangentTrace.check slice32 certs32 slices32) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion31), scalar_checked32⟩
theorem integration_checked31 : QuadraticTangentTrace.check Leg2Tangent.Q3.state109 certs31 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step109_accepted integration_checked32
def certs30 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step108 :: certs31
def slices30 : List ScalarTangentTrace.Slice := slice31 :: slices31
theorem inclusion30 (j : Fin 2) :
    ((slice30.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step108 j
      slice31.row slice30.row)).Included (slice31.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked30 : ScalarTangentTrace.check slice30 certs30 slices30 = true := by
  change (decide (∀ j, ((slice30.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step108 j slice31.row slice30.row)).Included
      (slice31.bounds j)) && ScalarTangentTrace.check slice31 certs31 slices31) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion30), scalar_checked31⟩
theorem integration_checked30 : QuadraticTangentTrace.check Leg2Tangent.Q3.state108 certs30 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step108_accepted integration_checked31
def certs29 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step107 :: certs30
def slices29 : List ScalarTangentTrace.Slice := slice30 :: slices30
theorem inclusion29 (j : Fin 2) :
    ((slice29.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step107 j
      slice30.row slice29.row)).Included (slice30.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked29 : ScalarTangentTrace.check slice29 certs29 slices29 = true := by
  change (decide (∀ j, ((slice29.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step107 j slice30.row slice29.row)).Included
      (slice30.bounds j)) && ScalarTangentTrace.check slice30 certs30 slices30) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion29), scalar_checked30⟩
theorem integration_checked29 : QuadraticTangentTrace.check Leg2Tangent.Q3.state107 certs29 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step107_accepted integration_checked30
def certs28 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step106 :: certs29
def slices28 : List ScalarTangentTrace.Slice := slice29 :: slices29
theorem inclusion28 (j : Fin 2) :
    ((slice28.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step106 j
      slice29.row slice28.row)).Included (slice29.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked28 : ScalarTangentTrace.check slice28 certs28 slices28 = true := by
  change (decide (∀ j, ((slice28.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step106 j slice29.row slice28.row)).Included
      (slice29.bounds j)) && ScalarTangentTrace.check slice29 certs29 slices29) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion28), scalar_checked29⟩
theorem integration_checked28 : QuadraticTangentTrace.check Leg2Tangent.Q3.state106 certs28 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step106_accepted integration_checked29
def certs27 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step105 :: certs28
def slices27 : List ScalarTangentTrace.Slice := slice28 :: slices28
theorem inclusion27 (j : Fin 2) :
    ((slice27.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step105 j
      slice28.row slice27.row)).Included (slice28.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked27 : ScalarTangentTrace.check slice27 certs27 slices27 = true := by
  change (decide (∀ j, ((slice27.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step105 j slice28.row slice27.row)).Included
      (slice28.bounds j)) && ScalarTangentTrace.check slice28 certs28 slices28) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion27), scalar_checked28⟩
theorem integration_checked27 : QuadraticTangentTrace.check Leg2Tangent.Q3.state105 certs27 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step105_accepted integration_checked28
def certs26 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step104 :: certs27
def slices26 : List ScalarTangentTrace.Slice := slice27 :: slices27
theorem inclusion26 (j : Fin 2) :
    ((slice26.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step104 j
      slice27.row slice26.row)).Included (slice27.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked26 : ScalarTangentTrace.check slice26 certs26 slices26 = true := by
  change (decide (∀ j, ((slice26.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step104 j slice27.row slice26.row)).Included
      (slice27.bounds j)) && ScalarTangentTrace.check slice27 certs27 slices27) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion26), scalar_checked27⟩
theorem integration_checked26 : QuadraticTangentTrace.check Leg2Tangent.Q3.state104 certs26 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step104_accepted integration_checked27
def certs25 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step103 :: certs26
def slices25 : List ScalarTangentTrace.Slice := slice26 :: slices26
theorem inclusion25 (j : Fin 2) :
    ((slice25.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step103 j
      slice26.row slice25.row)).Included (slice26.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked25 : ScalarTangentTrace.check slice25 certs25 slices25 = true := by
  change (decide (∀ j, ((slice25.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step103 j slice26.row slice25.row)).Included
      (slice26.bounds j)) && ScalarTangentTrace.check slice26 certs26 slices26) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion25), scalar_checked26⟩
theorem integration_checked25 : QuadraticTangentTrace.check Leg2Tangent.Q3.state103 certs25 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step103_accepted integration_checked26
def certs24 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step102 :: certs25
def slices24 : List ScalarTangentTrace.Slice := slice25 :: slices25
theorem inclusion24 (j : Fin 2) :
    ((slice24.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step102 j
      slice25.row slice24.row)).Included (slice25.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked24 : ScalarTangentTrace.check slice24 certs24 slices24 = true := by
  change (decide (∀ j, ((slice24.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step102 j slice25.row slice24.row)).Included
      (slice25.bounds j)) && ScalarTangentTrace.check slice25 certs25 slices25) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion24), scalar_checked25⟩
theorem integration_checked24 : QuadraticTangentTrace.check Leg2Tangent.Q3.state102 certs24 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step102_accepted integration_checked25
def certs23 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step101 :: certs24
def slices23 : List ScalarTangentTrace.Slice := slice24 :: slices24
theorem inclusion23 (j : Fin 2) :
    ((slice23.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step101 j
      slice24.row slice23.row)).Included (slice24.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked23 : ScalarTangentTrace.check slice23 certs23 slices23 = true := by
  change (decide (∀ j, ((slice23.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step101 j slice24.row slice23.row)).Included
      (slice24.bounds j)) && ScalarTangentTrace.check slice24 certs24 slices24) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion23), scalar_checked24⟩
theorem integration_checked23 : QuadraticTangentTrace.check Leg2Tangent.Q3.state101 certs23 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step101_accepted integration_checked24
def certs22 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step100 :: certs23
def slices22 : List ScalarTangentTrace.Slice := slice23 :: slices23
theorem inclusion22 (j : Fin 2) :
    ((slice22.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step100 j
      slice23.row slice22.row)).Included (slice23.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked22 : ScalarTangentTrace.check slice22 certs22 slices22 = true := by
  change (decide (∀ j, ((slice22.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step100 j slice23.row slice22.row)).Included
      (slice23.bounds j)) && ScalarTangentTrace.check slice23 certs23 slices23) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion22), scalar_checked23⟩
theorem integration_checked22 : QuadraticTangentTrace.check Leg2Tangent.Q3.state100 certs22 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step100_accepted integration_checked23
def certs21 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step99 :: certs22
def slices21 : List ScalarTangentTrace.Slice := slice22 :: slices22
theorem inclusion21 (j : Fin 2) :
    ((slice21.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step99 j
      slice22.row slice21.row)).Included (slice22.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked21 : ScalarTangentTrace.check slice21 certs21 slices21 = true := by
  change (decide (∀ j, ((slice21.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step99 j slice22.row slice21.row)).Included
      (slice22.bounds j)) && ScalarTangentTrace.check slice22 certs22 slices22) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion21), scalar_checked22⟩
theorem integration_checked21 : QuadraticTangentTrace.check Leg2Tangent.Q3.state99 certs21 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step99_accepted integration_checked22
def certs20 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step98 :: certs21
def slices20 : List ScalarTangentTrace.Slice := slice21 :: slices21
theorem inclusion20 (j : Fin 2) :
    ((slice20.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step98 j
      slice21.row slice20.row)).Included (slice21.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked20 : ScalarTangentTrace.check slice20 certs20 slices20 = true := by
  change (decide (∀ j, ((slice20.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step98 j slice21.row slice20.row)).Included
      (slice21.bounds j)) && ScalarTangentTrace.check slice21 certs21 slices21) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion20), scalar_checked21⟩
theorem integration_checked20 : QuadraticTangentTrace.check Leg2Tangent.Q3.state98 certs20 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step98_accepted integration_checked21
def certs19 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step97 :: certs20
def slices19 : List ScalarTangentTrace.Slice := slice20 :: slices20
theorem inclusion19 (j : Fin 2) :
    ((slice19.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step97 j
      slice20.row slice19.row)).Included (slice20.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked19 : ScalarTangentTrace.check slice19 certs19 slices19 = true := by
  change (decide (∀ j, ((slice19.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step97 j slice20.row slice19.row)).Included
      (slice20.bounds j)) && ScalarTangentTrace.check slice20 certs20 slices20) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion19), scalar_checked20⟩
theorem integration_checked19 : QuadraticTangentTrace.check Leg2Tangent.Q3.state97 certs19 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step97_accepted integration_checked20
def certs18 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step96 :: certs19
def slices18 : List ScalarTangentTrace.Slice := slice19 :: slices19
theorem inclusion18 (j : Fin 2) :
    ((slice18.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step96 j
      slice19.row slice18.row)).Included (slice19.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked18 : ScalarTangentTrace.check slice18 certs18 slices18 = true := by
  change (decide (∀ j, ((slice18.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step96 j slice19.row slice18.row)).Included
      (slice19.bounds j)) && ScalarTangentTrace.check slice19 certs19 slices19) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion18), scalar_checked19⟩
theorem integration_checked18 : QuadraticTangentTrace.check Leg2Tangent.Q3.state96 certs18 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step96_accepted integration_checked19
def certs17 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step95 :: certs18
def slices17 : List ScalarTangentTrace.Slice := slice18 :: slices18
theorem inclusion17 (j : Fin 2) :
    ((slice17.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step95 j
      slice18.row slice17.row)).Included (slice18.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked17 : ScalarTangentTrace.check slice17 certs17 slices17 = true := by
  change (decide (∀ j, ((slice17.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step95 j slice18.row slice17.row)).Included
      (slice18.bounds j)) && ScalarTangentTrace.check slice18 certs18 slices18) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion17), scalar_checked18⟩
theorem integration_checked17 : QuadraticTangentTrace.check Leg2Tangent.Q3.state95 certs17 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step95_accepted integration_checked18
def certs16 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step94 :: certs17
def slices16 : List ScalarTangentTrace.Slice := slice17 :: slices17
theorem inclusion16 (j : Fin 2) :
    ((slice16.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step94 j
      slice17.row slice16.row)).Included (slice17.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked16 : ScalarTangentTrace.check slice16 certs16 slices16 = true := by
  change (decide (∀ j, ((slice16.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step94 j slice17.row slice16.row)).Included
      (slice17.bounds j)) && ScalarTangentTrace.check slice17 certs17 slices17) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion16), scalar_checked17⟩
theorem integration_checked16 : QuadraticTangentTrace.check Leg2Tangent.Q3.state94 certs16 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step94_accepted integration_checked17
def certs15 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step93 :: certs16
def slices15 : List ScalarTangentTrace.Slice := slice16 :: slices16
theorem inclusion15 (j : Fin 2) :
    ((slice15.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step93 j
      slice16.row slice15.row)).Included (slice16.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := by
  change (decide (∀ j, ((slice15.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step93 j slice16.row slice15.row)).Included
      (slice16.bounds j)) && ScalarTangentTrace.check slice16 certs16 slices16) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion15), scalar_checked16⟩
theorem integration_checked15 : QuadraticTangentTrace.check Leg2Tangent.Q3.state93 certs15 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step93_accepted integration_checked16
def certs14 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step92 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step92 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step92 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check Leg2Tangent.Q3.state92 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step92_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step91 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step91 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step91 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg2Tangent.Q3.state91 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step91_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step90 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step90 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step90 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg2Tangent.Q3.state90 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step90_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step89 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step89 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step89 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg2Tangent.Q3.state89 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step89_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step88 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step88 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step88 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg2Tangent.Q3.state88 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step88_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step87 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step87 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step87 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg2Tangent.Q3.state87 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step87_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step86 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step86 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step86 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg2Tangent.Q3.state86 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step86_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step85 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step85 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step85 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg2Tangent.Q3.state85 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step85_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step84 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step84 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step84 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg2Tangent.Q3.state84 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step84_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step83 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step83 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step83 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg2Tangent.Q3.state83 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step83_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step82 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step82 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step82 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg2Tangent.Q3.state82 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step82_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step81 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step81 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step81 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg2Tangent.Q3.state81 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step81_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step80 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step80 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step80 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg2Tangent.Q3.state80 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step80_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step79 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step79 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step79 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg2Tangent.Q3.state79 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step79_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg2Tangent.Q3.step78 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q3.step78 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q3.step78 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg2Tangent.Q3.state78 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q3.step78_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg2Tangent.Q3.state78.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg2Tangent.Q3.state78 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg2Tangent.Q3.state78.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg2ProjectedModels.before 3).take 78
theorem split_before : earlyTrace ++ certs0 = Leg2ProjectedModels.before 3 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg2ProjectedModels.initial 3) earlyTrace = Leg2Tangent.Q3.state78 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg2Tangent.Q3.state78 certs0 = (Leg2ProjectedModels.step 3).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg2ProjectedModels.before_elapsed 3
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 3 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice49.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 3)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg2ProjectedModels.step 3).input (terminal 3 0)
      (slice49.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 1).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 1).chart v) (SectionLegWindow.sourceDirection 2 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg2ProjectedModels.initial 3) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg2ProjectedModels.before_checked 3) 78)
    (Leg2ProjectedModels.initial_represents 3 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg2Tangent.Q3.state78 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(10834476876063/1099511627776 : ℚ), (11905044667813/1099511627776 : ℚ)⟩, ⟨(1679575773785/1099511627776 : ℚ), (1596427161431/274877906944 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice49.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg2ProjectedModels.model 3).scalarEntry 12 positionTilt rowTilt (terminal 3)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg2ProjectedModels.model 3).scalarEntry 12 positionTilt rowTilt (terminal 3)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg2ProjectedModels.model 3).entry 12 positionTilt rowTilt (terminal 3)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow2.mapDerivative (SourceGrid.cell grid (quarter 3)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg2ProjectedModels.model 3).scalarEntry_mem 12 positionTilt rowTilt (terminal 3)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg2ProjectedModels.model 3).entry_mem 12 positionTilt rowTilt (terminal 3) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg2ScalarQuarter3
