/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg0ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg0ScalarQuarter3
open Set N0Return Leg0ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-50611297147663725/1099511627776 : ℚ), (-189548532409508571/1099511627776 : ℚ), (-25210390189575379/1099511627776 : ℚ)], ![⟨(-6180923029/549755813888 : ℚ), (12361846047/1099511627776 : ℚ)⟩, ⟨(-24506220283/274877906944 : ℚ), (98024881161/1099511627776 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-44935436829359025/1099511627776 : ℚ), (-99016488524144223/549755813888 : ℚ), (-49588260861915333/1099511627776 : ℚ)], ![⟨(-12387449595/1099511627776 : ℚ), (12387449585/1099511627776 : ℚ)⟩, ⟨(-3069110151/34359738368 : ℚ), (98211524861/1099511627776 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-9873890776225741/274877906944 : ℚ), (-105553639635089315/549755813888 : ℚ), (-39942071635722359/549755813888 : ℚ)], ![⟨(-3105444599/274877906944 : ℚ), (6210889193/549755813888 : ℚ)⟩, ⟨(-98454490037/1099511627776 : ℚ), (49227245033/549755813888 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-34954239616308673/1099511627776 : ℚ), (-227876401686801887/1099511627776 : ℚ), (-116973926170666165/1099511627776 : ℚ)], ![⟨(-6234468097/549755813888 : ℚ), (1558617023/137438953472 : ℚ)⟩, ⟨(-98783221703/1099511627776 : ℚ), (24695805433/274877906944 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-31062140395582525/1099511627776 : ℚ), (-123902081547276683/549755813888 : ℚ), (-161502308786945499/1099511627776 : ℚ)], ![⟨(-6268375739/549755813888 : ℚ), (12536751467/1099511627776 : ℚ)⟩, ⟨(-99268124631/1099511627776 : ℚ), (24817031165/274877906944 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-864460488309257/34359738368 : ℚ), (-33820744151951433/137438953472 : ℚ), (-53428732695530463/274877906944 : ℚ)], ![⟨(-12637054669/1099511627776 : ℚ), (6318527329/549755813888 : ℚ)⟩, ⟨(-100003831029/1099511627776 : ℚ), (50001915529/549755813888 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-12328055023330009/549755813888 : ℚ), (-147960595193577917/549755813888 : ℚ), (-273238126863794769/1099511627776 : ℚ)], ![⟨(-12785222565/1099511627776 : ℚ), (6392611277/549755813888 : ℚ)⟩, ⟨(-1579919375/17179869184 : ℚ), (25278710007/274877906944 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-10989306840049531/549755813888 : ℚ), (-40449423381172475/137438953472 : ℚ), (-338809830495399411/1099511627776 : ℚ)], ![⟨(-1625896655/137438953472 : ℚ), (3251793307/274877906944 : ℚ)⟩, ⟨(-25694644837/274877906944 : ℚ), (6423661211/68719476736 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-19590630185832045/1099511627776 : ℚ), (-353173522065153707/1099511627776 : ℚ), (-203994881808291355/549755813888 : ℚ)], ![⟨(-6672446531/549755813888 : ℚ), (6672446525/549755813888 : ℚ)⟩, ⟨(-52623729697/549755813888 : ℚ), (52623729711/549755813888 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-17468713049587837/1099511627776 : ℚ), (-384018157483192641/1099511627776 : ℚ), (-238464640249629261/549755813888 : ℚ)], ![⟨(-13849369457/1099511627776 : ℚ), (13849369445/1099511627776 : ℚ)⟩, ⟨(-54434803551/549755813888 : ℚ), (54434803565/549755813888 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-7800093180020781/549755813888 : ℚ), (-415235176671691643/1099511627776 : ℚ), (-540369015448738299/1099511627776 : ℚ)], ![⟨(-911656139/68719476736 : ℚ), (3646624553/274877906944 : ℚ)⟩, ⟨(-57050883305/549755813888 : ℚ), (57050883319/549755813888 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-6989619743097417/549755813888 : ℚ), (-27193993777808929/68719476736 : ℚ), (-296070321968847331/549755813888 : ℚ)], ![⟨(-7816487755/549755813888 : ℚ), (7816487749/549755813888 : ℚ)⟩, ⟨(-121495406413/1099511627776 : ℚ), (121495406441/1099511627776 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-6302021661476735/549755813888 : ℚ), (-458216653287445283/1099511627776 : ℚ), (-626500828838371515/1099511627776 : ℚ)], ![⟨(-4271101605/274877906944 : ℚ), (2135550801/137438953472 : ℚ)⟩, ⟨(-131624697535/1099511627776 : ℚ), (131624697563/1099511627776 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-5737339727722713/549755813888 : ℚ), (-121449033982387277/274877906944 : ℚ), (-640443903589135525/1099511627776 : ℚ)], ![⟨(-19069815995/1099511627776 : ℚ), (19069815983/1099511627776 : ℚ)⟩, ⟨(-72535808939/549755813888 : ℚ), (72535808953/549755813888 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(-2647947919108157/274877906944 : ℚ), (-129607145866623901/274877906944 : ℚ), (-318251252633315381/549755813888 : ℚ)], ![⟨(-21712230981/1099511627776 : ℚ), (21712230969/1099511627776 : ℚ)⟩, ⟨(-162231182311/1099511627776 : ℚ), (162231182339/1099511627776 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(-2488973046400841/274877906944 : ℚ), (-538697582175311459/1099511627776 : ℚ), (-156123448292574447/274877906944 : ℚ)], ![⟨(-3126856393/137438953472 : ℚ), (6253712783/274877906944 : ℚ)⟩, ⟨(-91375925607/549755813888 : ℚ), (91375925621/549755813888 : ℚ)⟩]⟩
def slice16 : ScalarTangentTrace.Slice :=
  ⟨![(-4783611934885087/549755813888 : ℚ), (-276107446371630573/549755813888 : ℚ), (-155004080319372303/274877906944 : ℚ)], ![⟨(-14415118971/549755813888 : ℚ), (14415118965/549755813888 : ℚ)⟩, ⟨(-205454316417/1099511627776 : ℚ), (51363579111/274877906944 : ℚ)⟩]⟩
def slice17 : ScalarTangentTrace.Slice :=
  ⟨![(-9426034117001473/1099511627776 : ℚ), (-70344111444059049/137438953472 : ℚ), (-319355292585643495/549755813888 : ℚ)], ![⟨(-4102076723/137438953472 : ℚ), (8204153443/274877906944 : ℚ)⟩, ⟨(-228283538033/1099511627776 : ℚ), (228283538061/1099511627776 : ℚ)⟩]⟩
def slice18 : ScalarTangentTrace.Slice :=
  ⟨![(-4766542197455069/549755813888 : ℚ), (-571779967232635107/1099511627776 : ℚ), (-10760216956215739/17179869184 : ℚ)], ![⟨(-36870240431/1099511627776 : ℚ), (18435120209/549755813888 : ℚ)⟩, ⟨(-125392108695/549755813888 : ℚ), (250784217419/1099511627776 : ℚ)⟩]⟩
def slice19 : ScalarTangentTrace.Slice :=
  ⟨![(-9890215160136405/1099511627776 : ℚ), (-581204734651133699/1099511627776 : ℚ), (-765927264667533827/1099511627776 : ℚ)], ![⟨(-20553794039/549755813888 : ℚ), (20553794033/549755813888 : ℚ)⟩, ⟨(-273730835769/1099511627776 : ℚ), (136865417899/549755813888 : ℚ)⟩]⟩
def slice20 : ScalarTangentTrace.Slice :=
  ⟨![(-1312600110959511/137438953472 : ℚ), (-259621836036963217/549755813888 : ℚ), (-856702732094573961/1099511627776 : ℚ)], ![⟨(-11434200243/274877906944 : ℚ), (45736800961/1099511627776 : ℚ)⟩, ⟨(-298346035489/1099511627776 : ℚ), (149173017759/549755813888 : ℚ)⟩]⟩
def slice21 : ScalarTangentTrace.Slice :=
  ⟨![(-11369950057777605/1099511627776 : ℚ), (-7111796768374135/17179869184 : ℚ), (-236034298559005857/274877906944 : ℚ)], ![⟨(-25190548599/549755813888 : ℚ), (50381097187/1099511627776 : ℚ)⟩, ⟨(-322736761255/1099511627776 : ℚ), (322736761283/1099511627776 : ℚ)⟩]⟩
def slice22 : ScalarTangentTrace.Slice :=
  ⟨![(-12504317863843007/1099511627776 : ℚ), (-413668377205761765/1099511627776 : ℚ), (-1005010909891702641/1099511627776 : ℚ)], ![⟨(-27294541263/549755813888 : ℚ), (13647270629/274877906944 : ℚ)⟩, ⟨(-344671431755/1099511627776 : ℚ), (344671431783/1099511627776 : ℚ)⟩]⟩
def slice23 : ScalarTangentTrace.Slice :=
  ⟨![(-13911399410744583/1099511627776 : ℚ), (-386354946516167431/1099511627776 : ℚ), (-939637560847246823/1099511627776 : ℚ)], ![⟨(-58109546779/1099511627776 : ℚ), (58109546769/1099511627776 : ℚ)⟩, ⟨(-362958664199/1099511627776 : ℚ), (362958664227/1099511627776 : ℚ)⟩]⟩
def slice24 : ScalarTangentTrace.Slice :=
  ⟨![(-7799078021181749/549755813888 : ℚ), (-184260217095733629/549755813888 : ℚ), (-432014889630182197/549755813888 : ℚ)], ![⟨(-60883782827/1099511627776 : ℚ), (60883782817/1099511627776 : ℚ)⟩, ⟨(-377364823247/1099511627776 : ℚ), (377364823275/1099511627776 : ℚ)⟩]⟩
def slice25 : ScalarTangentTrace.Slice :=
  ⟨![(-8784399759290193/549755813888 : ℚ), (-22333737140755969/68719476736 : ℚ), (-779657563668261069/1099511627776 : ℚ)], ![⟨(-62978988129/1099511627776 : ℚ), (62978988119/1099511627776 : ℚ)⟩, ⟨(-48533487865/137438953472 : ℚ), (388267902947/1099511627776 : ℚ)⟩]⟩
def slice26 : ScalarTangentTrace.Slice :=
  ⟨![(-9910765857948303/549755813888 : ℚ), (-350997227051260279/1099511627776 : ℚ), (-167764519580244333/274877906944 : ℚ)], ![⟨(-64517898639/1099511627776 : ℚ), (64517898629/1099511627776 : ℚ)⟩, ⟨(-198154242665/549755813888 : ℚ), (396308485357/1099511627776 : ℚ)⟩]⟩
def slice27 : ScalarTangentTrace.Slice :=
  ⟨![(-22344044992625647/1099511627776 : ℚ), (-348251074192883589/1099511627776 : ℚ), (-34806180115508521/68719476736 : ℚ)], ![⟨(-65630724413/1099511627776 : ℚ), (16407681101/274877906944 : ℚ)⟩, ⟨(-12567358517/34359738368 : ℚ), (402155472571/1099511627776 : ℚ)⟩]⟩
def slice28 : ScalarTangentTrace.Slice :=
  ⟨![(-25107691776736789/1099511627776 : ℚ), (-348205781651064075/1099511627776 : ℚ), (-111901502782331825/274877906944 : ℚ)], ![⟨(-33215607049/549755813888 : ℚ), (66431214089/1099511627776 : ℚ)⟩, ⟨(-12699709983/34359738368 : ℚ), (406390719483/1099511627776 : ℚ)⟩]⟩
def slice29 : ScalarTangentTrace.Slice :=
  ⟨![(-14030261814759277/549755813888 : ℚ), (-43776118880089077/137438953472 : ℚ), (-171956525670103855/549755813888 : ℚ)], ![⟨(-33504955799/549755813888 : ℚ), (67009911589/1099511627776 : ℚ)⟩, ⟨(-409477814517/1099511627776 : ℚ), (25592363409/68719476736 : ℚ)⟩]⟩
def slice30 : ScalarTangentTrace.Slice :=
  ⟨![(-15559993810685955/549755813888 : ℚ), (-88463409680366699/274877906944 : ℚ), (-245882189419747865/1099511627776 : ℚ)], ![⟨(-67433801499/1099511627776 : ℚ), (67433801491/1099511627776 : ℚ)⟩, ⟨(-102940144809/274877906944 : ℚ), (411760579263/1099511627776 : ℚ)⟩]⟩
def slice31 : ScalarTangentTrace.Slice :=
  ⟨![(-34167010658472803/1099511627776 : ℚ), (-179550471293758759/549755813888 : ℚ), (-76489690445575899/549755813888 : ℚ)], ![⟨(-67750571679/1099511627776 : ℚ), (67750571671/1099511627776 : ℚ)⟩, ⟨(-413484766959/1099511627776 : ℚ), (206742383493/549755813888 : ℚ)⟩]⟩
def slice32 : ScalarTangentTrace.Slice :=
  ⟨![(-37044367990932009/1099511627776 : ℚ), (-183278448383168039/549755813888 : ℚ), (-32061930537252947/549755813888 : ℚ)], ![⟨(-33998291839/549755813888 : ℚ), (33998291835/549755813888 : ℚ)⟩, ⟨(-103705668811/274877906944 : ℚ), (414822675271/1099511627776 : ℚ)⟩]⟩
def slice33 : ScalarTangentTrace.Slice :=
  ⟨![(-19781546105873339/549755813888 : ℚ), (-377938242161953493/1099511627776 : ℚ), (11161713492531731/549755813888 : ℚ)], ![⟨(-17058213815/274877906944 : ℚ), (17058213813/274877906944 : ℚ)⟩, ⟨(-1625370595/4294967296 : ℚ), (416094872347/1099511627776 : ℚ)⟩]⟩
def slice34 : ScalarTangentTrace.Slice :=
  ⟨![(-41520217572133555/1099511627776 : ℚ), (-396745254095814261/1099511627776 : ℚ), (3395353081963465/34359738368 : ℚ)], ![⟨(-17119375615/274877906944 : ℚ), (17119375613/274877906944 : ℚ)⟩, ⟨(-208708339321/549755813888 : ℚ), (417416678669/1099511627776 : ℚ)⟩]⟩
def slice35 : ScalarTangentTrace.Slice :=
  ⟨![(-42728258077030393/1099511627776 : ℚ), (-429166697848762023/1099511627776 : ℚ), (98996299774675657/549755813888 : ℚ)], ![⟨(-34371714825/549755813888 : ℚ), (34371714821/549755813888 : ℚ)⟩, ⟨(-104714310299/274877906944 : ℚ), (418857241223/1099511627776 : ℚ)⟩]⟩
def slice36 : ScalarTangentTrace.Slice :=
  ⟨![(-21525706572075801/549755813888 : ℚ), (-28931744138439581/68719476736 : ℚ), (294670427685661539/1099511627776 : ℚ)], ![⟨(-17260593557/274877906944 : ℚ), (17260593555/274877906944 : ℚ)⟩, ⟨(-420479247077/1099511627776 : ℚ), (1642497059/4294967296 : ℚ)⟩]⟩
def slice37 : ScalarTangentTrace.Slice :=
  ⟨![(-42437822291024029/1099511627776 : ℚ), (-104362244414934155/274877906944 : ℚ), (338118854316035181/1099511627776 : ℚ)], ![⟨(-69382235525/1099511627776 : ℚ), (69382235517/1099511627776 : ℚ)⟩, ⟨(-105580974625/274877906944 : ℚ), (422323898527/1099511627776 : ℚ)⟩]⟩
def slice38 : ScalarTangentTrace.Slice :=
  ⟨![(-40935426398607589/1099511627776 : ℚ), (-400945980718387789/1099511627776 : ℚ), (371986507255537391/1099511627776 : ℚ)], ![⟨(-17448083499/274877906944 : ℚ), (17448083497/274877906944 : ℚ)⟩, ⟨(-212375977299/549755813888 : ℚ), (424751954625/1099511627776 : ℚ)⟩]⟩
def slice39 : ScalarTangentTrace.Slice :=
  ⟨![(-38684063040490849/1099511627776 : ℚ), (-101155440070963023/274877906944 : ℚ), (408940220709023137/1099511627776 : ℚ)], ![⟨(-70347818355/1099511627776 : ℚ), (70347818347/1099511627776 : ℚ)⟩, ⟨(-53507732275/137438953472 : ℚ), (428061858227/1099511627776 : ℚ)⟩]⟩
def slice40 : ScalarTangentTrace.Slice :=
  ⟨![(-35886382594185721/1099511627776 : ℚ), (-422331439434583703/1099511627776 : ℚ), (451891842294880299/1099511627776 : ℚ)], ![⟨(-71107763083/1099511627776 : ℚ), (71107763075/1099511627776 : ℚ)⟩, ⟨(-108154184465/274877906944 : ℚ), (432616737887/1099511627776 : ℚ)⟩]⟩
def slice41 : ScalarTangentTrace.Slice :=
  ⟨![(-16384393020312937/549755813888 : ℚ), (-224734617288945291/549755813888 : ℚ), (503215255745273927/1099511627776 : ℚ)], ![⟨(-4509258329/68719476736 : ℚ), (9018516657/137438953472 : ℚ)⟩, ⟨(-109721962681/274877906944 : ℚ), (438887850751/1099511627776 : ℚ)⟩]⟩
def slice42 : ScalarTangentTrace.Slice :=
  ⟨![(-1846600963120279/68719476736 : ℚ), (-30163172436860961/68719476736 : ℚ), (565110225633917847/1099511627776 : ℚ)], ![⟨(-36789182935/549755813888 : ℚ), (73578365863/1099511627776 : ℚ)⟩, ⟨(-111885716451/274877906944 : ℚ), (447542865831/1099511627776 : ℚ)⟩]⟩
def slice43 : ScalarTangentTrace.Slice :=
  ⟨![(-6598837265930069/274877906944 : ℚ), (-519394993618480995/1099511627776 : ℚ), (19993340730373147/34359738368 : ℚ)], ![⟨(-75558736809/1099511627776 : ℚ), (37779368401/549755813888 : ℚ)⟩, ⟨(-229771337711/549755813888 : ℚ), (57442834431/137438953472 : ℚ)⟩]⟩
def slice44 : ScalarTangentTrace.Slice :=
  ⟨![(-11725399613315345/549755813888 : ℚ), (-558463207549549545/1099511627776 : ℚ), (729573575954759701/1099511627776 : ℚ)], ![⟨(-19573887997/274877906944 : ℚ), (19573887995/274877906944 : ℚ)⟩, ⟨(-476148009587/1099511627776 : ℚ), (238074004807/549755813888 : ℚ)⟩]⟩
def slice45 : ScalarTangentTrace.Slice :=
  ⟨![(-10400183917721885/549755813888 : ℚ), (-599414942888325401/1099511627776 : ℚ), (52314875153920669/68719476736 : ℚ)], ![⟨(-82055714321/1099511627776 : ℚ), (82055714313/1099511627776 : ℚ)⟩, ⟨(-498987030601/1099511627776 : ℚ), (124746757657/274877906944 : ℚ)⟩]⟩
def slice46 : ScalarTangentTrace.Slice :=
  ⟨![(-1155979002714899/68719476736 : ℚ), (-642798083661883953/1099511627776 : ℚ), (965288002535174511/1099511627776 : ℚ)], ![⟨(-87151383583/1099511627776 : ℚ), (87151383575/1099511627776 : ℚ)⟩, ⟨(-264980530895/549755813888 : ℚ), (529961061817/1099511627776 : ℚ)⟩]⟩
def slice47 : ScalarTangentTrace.Slice :=
  ⟨![(-17277579130464321/1099511627776 : ℚ), (-670905908924473555/1099511627776 : ℚ), (1054992738067249469/1099511627776 : ℚ)], ![⟨(-5640890285/68719476736 : ℚ), (11281780569/137438953472 : ℚ)⟩, ⟨(-274446406261/549755813888 : ℚ), (137223203137/274877906944 : ℚ)⟩]⟩
def certs47 : List QuadraticTangentStepCertificate := []
def slices47 : List ScalarTangentTrace.Slice := []
theorem scalar_checked47 : ScalarTangentTrace.check slice47 certs47 slices47 = true := rfl
theorem integration_checked47 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state127 certs47 = true := rfl
def certs46 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step126 :: certs47
def slices46 : List ScalarTangentTrace.Slice := slice47 :: slices47
theorem inclusion46 (j : Fin 2) :
    ((slice46.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step126 j
      slice47.row slice46.row)).Included (slice47.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked46 : ScalarTangentTrace.check slice46 certs46 slices46 = true := by
  change (decide (∀ j, ((slice46.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step126 j slice47.row slice46.row)).Included
      (slice47.bounds j)) && ScalarTangentTrace.check slice47 certs47 slices47) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion46), scalar_checked47⟩
theorem integration_checked46 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state126 certs46 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step126_accepted integration_checked47
def certs45 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step125 :: certs46
def slices45 : List ScalarTangentTrace.Slice := slice46 :: slices46
theorem inclusion45 (j : Fin 2) :
    ((slice45.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step125 j
      slice46.row slice45.row)).Included (slice46.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked45 : ScalarTangentTrace.check slice45 certs45 slices45 = true := by
  change (decide (∀ j, ((slice45.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step125 j slice46.row slice45.row)).Included
      (slice46.bounds j)) && ScalarTangentTrace.check slice46 certs46 slices46) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion45), scalar_checked46⟩
theorem integration_checked45 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state125 certs45 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step125_accepted integration_checked46
def certs44 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step124 :: certs45
def slices44 : List ScalarTangentTrace.Slice := slice45 :: slices45
theorem inclusion44 (j : Fin 2) :
    ((slice44.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step124 j
      slice45.row slice44.row)).Included (slice45.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked44 : ScalarTangentTrace.check slice44 certs44 slices44 = true := by
  change (decide (∀ j, ((slice44.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step124 j slice45.row slice44.row)).Included
      (slice45.bounds j)) && ScalarTangentTrace.check slice45 certs45 slices45) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion44), scalar_checked45⟩
theorem integration_checked44 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state124 certs44 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step124_accepted integration_checked45
def certs43 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step123 :: certs44
def slices43 : List ScalarTangentTrace.Slice := slice44 :: slices44
theorem inclusion43 (j : Fin 2) :
    ((slice43.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step123 j
      slice44.row slice43.row)).Included (slice44.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked43 : ScalarTangentTrace.check slice43 certs43 slices43 = true := by
  change (decide (∀ j, ((slice43.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step123 j slice44.row slice43.row)).Included
      (slice44.bounds j)) && ScalarTangentTrace.check slice44 certs44 slices44) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion43), scalar_checked44⟩
theorem integration_checked43 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state123 certs43 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step123_accepted integration_checked44
def certs42 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step122 :: certs43
def slices42 : List ScalarTangentTrace.Slice := slice43 :: slices43
theorem inclusion42 (j : Fin 2) :
    ((slice42.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step122 j
      slice43.row slice42.row)).Included (slice43.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked42 : ScalarTangentTrace.check slice42 certs42 slices42 = true := by
  change (decide (∀ j, ((slice42.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step122 j slice43.row slice42.row)).Included
      (slice43.bounds j)) && ScalarTangentTrace.check slice43 certs43 slices43) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion42), scalar_checked43⟩
theorem integration_checked42 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state122 certs42 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step122_accepted integration_checked43
def certs41 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step121 :: certs42
def slices41 : List ScalarTangentTrace.Slice := slice42 :: slices42
theorem inclusion41 (j : Fin 2) :
    ((slice41.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step121 j
      slice42.row slice41.row)).Included (slice42.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked41 : ScalarTangentTrace.check slice41 certs41 slices41 = true := by
  change (decide (∀ j, ((slice41.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step121 j slice42.row slice41.row)).Included
      (slice42.bounds j)) && ScalarTangentTrace.check slice42 certs42 slices42) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion41), scalar_checked42⟩
theorem integration_checked41 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state121 certs41 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step121_accepted integration_checked42
def certs40 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step120 :: certs41
def slices40 : List ScalarTangentTrace.Slice := slice41 :: slices41
theorem inclusion40 (j : Fin 2) :
    ((slice40.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step120 j
      slice41.row slice40.row)).Included (slice41.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked40 : ScalarTangentTrace.check slice40 certs40 slices40 = true := by
  change (decide (∀ j, ((slice40.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step120 j slice41.row slice40.row)).Included
      (slice41.bounds j)) && ScalarTangentTrace.check slice41 certs41 slices41) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion40), scalar_checked41⟩
theorem integration_checked40 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state120 certs40 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step120_accepted integration_checked41
def certs39 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step119 :: certs40
def slices39 : List ScalarTangentTrace.Slice := slice40 :: slices40
theorem inclusion39 (j : Fin 2) :
    ((slice39.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step119 j
      slice40.row slice39.row)).Included (slice40.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked39 : ScalarTangentTrace.check slice39 certs39 slices39 = true := by
  change (decide (∀ j, ((slice39.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step119 j slice40.row slice39.row)).Included
      (slice40.bounds j)) && ScalarTangentTrace.check slice40 certs40 slices40) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion39), scalar_checked40⟩
theorem integration_checked39 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state119 certs39 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step119_accepted integration_checked40
def certs38 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step118 :: certs39
def slices38 : List ScalarTangentTrace.Slice := slice39 :: slices39
theorem inclusion38 (j : Fin 2) :
    ((slice38.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step118 j
      slice39.row slice38.row)).Included (slice39.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked38 : ScalarTangentTrace.check slice38 certs38 slices38 = true := by
  change (decide (∀ j, ((slice38.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step118 j slice39.row slice38.row)).Included
      (slice39.bounds j)) && ScalarTangentTrace.check slice39 certs39 slices39) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion38), scalar_checked39⟩
theorem integration_checked38 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state118 certs38 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step118_accepted integration_checked39
def certs37 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step117 :: certs38
def slices37 : List ScalarTangentTrace.Slice := slice38 :: slices38
theorem inclusion37 (j : Fin 2) :
    ((slice37.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step117 j
      slice38.row slice37.row)).Included (slice38.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked37 : ScalarTangentTrace.check slice37 certs37 slices37 = true := by
  change (decide (∀ j, ((slice37.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step117 j slice38.row slice37.row)).Included
      (slice38.bounds j)) && ScalarTangentTrace.check slice38 certs38 slices38) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion37), scalar_checked38⟩
theorem integration_checked37 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state117 certs37 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step117_accepted integration_checked38
def certs36 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step116 :: certs37
def slices36 : List ScalarTangentTrace.Slice := slice37 :: slices37
theorem inclusion36 (j : Fin 2) :
    ((slice36.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step116 j
      slice37.row slice36.row)).Included (slice37.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked36 : ScalarTangentTrace.check slice36 certs36 slices36 = true := by
  change (decide (∀ j, ((slice36.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step116 j slice37.row slice36.row)).Included
      (slice37.bounds j)) && ScalarTangentTrace.check slice37 certs37 slices37) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion36), scalar_checked37⟩
theorem integration_checked36 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state116 certs36 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step116_accepted integration_checked37
def certs35 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step115 :: certs36
def slices35 : List ScalarTangentTrace.Slice := slice36 :: slices36
theorem inclusion35 (j : Fin 2) :
    ((slice35.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step115 j
      slice36.row slice35.row)).Included (slice36.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked35 : ScalarTangentTrace.check slice35 certs35 slices35 = true := by
  change (decide (∀ j, ((slice35.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step115 j slice36.row slice35.row)).Included
      (slice36.bounds j)) && ScalarTangentTrace.check slice36 certs36 slices36) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion35), scalar_checked36⟩
theorem integration_checked35 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state115 certs35 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step115_accepted integration_checked36
def certs34 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step114 :: certs35
def slices34 : List ScalarTangentTrace.Slice := slice35 :: slices35
theorem inclusion34 (j : Fin 2) :
    ((slice34.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step114 j
      slice35.row slice34.row)).Included (slice35.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked34 : ScalarTangentTrace.check slice34 certs34 slices34 = true := by
  change (decide (∀ j, ((slice34.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step114 j slice35.row slice34.row)).Included
      (slice35.bounds j)) && ScalarTangentTrace.check slice35 certs35 slices35) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion34), scalar_checked35⟩
theorem integration_checked34 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state114 certs34 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step114_accepted integration_checked35
def certs33 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step113 :: certs34
def slices33 : List ScalarTangentTrace.Slice := slice34 :: slices34
theorem inclusion33 (j : Fin 2) :
    ((slice33.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step113 j
      slice34.row slice33.row)).Included (slice34.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked33 : ScalarTangentTrace.check slice33 certs33 slices33 = true := by
  change (decide (∀ j, ((slice33.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step113 j slice34.row slice33.row)).Included
      (slice34.bounds j)) && ScalarTangentTrace.check slice34 certs34 slices34) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion33), scalar_checked34⟩
theorem integration_checked33 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state113 certs33 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step113_accepted integration_checked34
def certs32 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step112 :: certs33
def slices32 : List ScalarTangentTrace.Slice := slice33 :: slices33
theorem inclusion32 (j : Fin 2) :
    ((slice32.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step112 j
      slice33.row slice32.row)).Included (slice33.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked32 : ScalarTangentTrace.check slice32 certs32 slices32 = true := by
  change (decide (∀ j, ((slice32.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step112 j slice33.row slice32.row)).Included
      (slice33.bounds j)) && ScalarTangentTrace.check slice33 certs33 slices33) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion32), scalar_checked33⟩
theorem integration_checked32 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state112 certs32 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step112_accepted integration_checked33
def certs31 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step111 :: certs32
def slices31 : List ScalarTangentTrace.Slice := slice32 :: slices32
theorem inclusion31 (j : Fin 2) :
    ((slice31.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step111 j
      slice32.row slice31.row)).Included (slice32.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked31 : ScalarTangentTrace.check slice31 certs31 slices31 = true := by
  change (decide (∀ j, ((slice31.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step111 j slice32.row slice31.row)).Included
      (slice32.bounds j)) && ScalarTangentTrace.check slice32 certs32 slices32) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion31), scalar_checked32⟩
theorem integration_checked31 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state111 certs31 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step111_accepted integration_checked32
def certs30 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step110 :: certs31
def slices30 : List ScalarTangentTrace.Slice := slice31 :: slices31
theorem inclusion30 (j : Fin 2) :
    ((slice30.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step110 j
      slice31.row slice30.row)).Included (slice31.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked30 : ScalarTangentTrace.check slice30 certs30 slices30 = true := by
  change (decide (∀ j, ((slice30.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step110 j slice31.row slice30.row)).Included
      (slice31.bounds j)) && ScalarTangentTrace.check slice31 certs31 slices31) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion30), scalar_checked31⟩
theorem integration_checked30 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state110 certs30 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step110_accepted integration_checked31
def certs29 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step109 :: certs30
def slices29 : List ScalarTangentTrace.Slice := slice30 :: slices30
theorem inclusion29 (j : Fin 2) :
    ((slice29.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step109 j
      slice30.row slice29.row)).Included (slice30.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked29 : ScalarTangentTrace.check slice29 certs29 slices29 = true := by
  change (decide (∀ j, ((slice29.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step109 j slice30.row slice29.row)).Included
      (slice30.bounds j)) && ScalarTangentTrace.check slice30 certs30 slices30) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion29), scalar_checked30⟩
theorem integration_checked29 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state109 certs29 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step109_accepted integration_checked30
def certs28 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step108 :: certs29
def slices28 : List ScalarTangentTrace.Slice := slice29 :: slices29
theorem inclusion28 (j : Fin 2) :
    ((slice28.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step108 j
      slice29.row slice28.row)).Included (slice29.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked28 : ScalarTangentTrace.check slice28 certs28 slices28 = true := by
  change (decide (∀ j, ((slice28.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step108 j slice29.row slice28.row)).Included
      (slice29.bounds j)) && ScalarTangentTrace.check slice29 certs29 slices29) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion28), scalar_checked29⟩
theorem integration_checked28 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state108 certs28 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step108_accepted integration_checked29
def certs27 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step107 :: certs28
def slices27 : List ScalarTangentTrace.Slice := slice28 :: slices28
theorem inclusion27 (j : Fin 2) :
    ((slice27.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step107 j
      slice28.row slice27.row)).Included (slice28.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked27 : ScalarTangentTrace.check slice27 certs27 slices27 = true := by
  change (decide (∀ j, ((slice27.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step107 j slice28.row slice27.row)).Included
      (slice28.bounds j)) && ScalarTangentTrace.check slice28 certs28 slices28) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion27), scalar_checked28⟩
theorem integration_checked27 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state107 certs27 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step107_accepted integration_checked28
def certs26 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step106 :: certs27
def slices26 : List ScalarTangentTrace.Slice := slice27 :: slices27
theorem inclusion26 (j : Fin 2) :
    ((slice26.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step106 j
      slice27.row slice26.row)).Included (slice27.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked26 : ScalarTangentTrace.check slice26 certs26 slices26 = true := by
  change (decide (∀ j, ((slice26.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step106 j slice27.row slice26.row)).Included
      (slice27.bounds j)) && ScalarTangentTrace.check slice27 certs27 slices27) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion26), scalar_checked27⟩
theorem integration_checked26 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state106 certs26 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step106_accepted integration_checked27
def certs25 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step105 :: certs26
def slices25 : List ScalarTangentTrace.Slice := slice26 :: slices26
theorem inclusion25 (j : Fin 2) :
    ((slice25.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step105 j
      slice26.row slice25.row)).Included (slice26.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked25 : ScalarTangentTrace.check slice25 certs25 slices25 = true := by
  change (decide (∀ j, ((slice25.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step105 j slice26.row slice25.row)).Included
      (slice26.bounds j)) && ScalarTangentTrace.check slice26 certs26 slices26) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion25), scalar_checked26⟩
theorem integration_checked25 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state105 certs25 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step105_accepted integration_checked26
def certs24 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step104 :: certs25
def slices24 : List ScalarTangentTrace.Slice := slice25 :: slices25
theorem inclusion24 (j : Fin 2) :
    ((slice24.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step104 j
      slice25.row slice24.row)).Included (slice25.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked24 : ScalarTangentTrace.check slice24 certs24 slices24 = true := by
  change (decide (∀ j, ((slice24.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step104 j slice25.row slice24.row)).Included
      (slice25.bounds j)) && ScalarTangentTrace.check slice25 certs25 slices25) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion24), scalar_checked25⟩
theorem integration_checked24 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state104 certs24 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step104_accepted integration_checked25
def certs23 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step103 :: certs24
def slices23 : List ScalarTangentTrace.Slice := slice24 :: slices24
theorem inclusion23 (j : Fin 2) :
    ((slice23.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step103 j
      slice24.row slice23.row)).Included (slice24.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked23 : ScalarTangentTrace.check slice23 certs23 slices23 = true := by
  change (decide (∀ j, ((slice23.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step103 j slice24.row slice23.row)).Included
      (slice24.bounds j)) && ScalarTangentTrace.check slice24 certs24 slices24) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion23), scalar_checked24⟩
theorem integration_checked23 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state103 certs23 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step103_accepted integration_checked24
def certs22 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step102 :: certs23
def slices22 : List ScalarTangentTrace.Slice := slice23 :: slices23
theorem inclusion22 (j : Fin 2) :
    ((slice22.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step102 j
      slice23.row slice22.row)).Included (slice23.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked22 : ScalarTangentTrace.check slice22 certs22 slices22 = true := by
  change (decide (∀ j, ((slice22.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step102 j slice23.row slice22.row)).Included
      (slice23.bounds j)) && ScalarTangentTrace.check slice23 certs23 slices23) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion22), scalar_checked23⟩
theorem integration_checked22 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state102 certs22 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step102_accepted integration_checked23
def certs21 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step101 :: certs22
def slices21 : List ScalarTangentTrace.Slice := slice22 :: slices22
theorem inclusion21 (j : Fin 2) :
    ((slice21.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step101 j
      slice22.row slice21.row)).Included (slice22.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked21 : ScalarTangentTrace.check slice21 certs21 slices21 = true := by
  change (decide (∀ j, ((slice21.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step101 j slice22.row slice21.row)).Included
      (slice22.bounds j)) && ScalarTangentTrace.check slice22 certs22 slices22) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion21), scalar_checked22⟩
theorem integration_checked21 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state101 certs21 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step101_accepted integration_checked22
def certs20 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step100 :: certs21
def slices20 : List ScalarTangentTrace.Slice := slice21 :: slices21
theorem inclusion20 (j : Fin 2) :
    ((slice20.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step100 j
      slice21.row slice20.row)).Included (slice21.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked20 : ScalarTangentTrace.check slice20 certs20 slices20 = true := by
  change (decide (∀ j, ((slice20.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step100 j slice21.row slice20.row)).Included
      (slice21.bounds j)) && ScalarTangentTrace.check slice21 certs21 slices21) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion20), scalar_checked21⟩
theorem integration_checked20 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state100 certs20 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step100_accepted integration_checked21
def certs19 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step99 :: certs20
def slices19 : List ScalarTangentTrace.Slice := slice20 :: slices20
theorem inclusion19 (j : Fin 2) :
    ((slice19.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step99 j
      slice20.row slice19.row)).Included (slice20.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked19 : ScalarTangentTrace.check slice19 certs19 slices19 = true := by
  change (decide (∀ j, ((slice19.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step99 j slice20.row slice19.row)).Included
      (slice20.bounds j)) && ScalarTangentTrace.check slice20 certs20 slices20) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion19), scalar_checked20⟩
theorem integration_checked19 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state99 certs19 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step99_accepted integration_checked20
def certs18 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step98 :: certs19
def slices18 : List ScalarTangentTrace.Slice := slice19 :: slices19
theorem inclusion18 (j : Fin 2) :
    ((slice18.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step98 j
      slice19.row slice18.row)).Included (slice19.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked18 : ScalarTangentTrace.check slice18 certs18 slices18 = true := by
  change (decide (∀ j, ((slice18.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step98 j slice19.row slice18.row)).Included
      (slice19.bounds j)) && ScalarTangentTrace.check slice19 certs19 slices19) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion18), scalar_checked19⟩
theorem integration_checked18 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state98 certs18 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step98_accepted integration_checked19
def certs17 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step97 :: certs18
def slices17 : List ScalarTangentTrace.Slice := slice18 :: slices18
theorem inclusion17 (j : Fin 2) :
    ((slice17.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step97 j
      slice18.row slice17.row)).Included (slice18.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked17 : ScalarTangentTrace.check slice17 certs17 slices17 = true := by
  change (decide (∀ j, ((slice17.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step97 j slice18.row slice17.row)).Included
      (slice18.bounds j)) && ScalarTangentTrace.check slice18 certs18 slices18) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion17), scalar_checked18⟩
theorem integration_checked17 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state97 certs17 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step97_accepted integration_checked18
def certs16 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step96 :: certs17
def slices16 : List ScalarTangentTrace.Slice := slice17 :: slices17
theorem inclusion16 (j : Fin 2) :
    ((slice16.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step96 j
      slice17.row slice16.row)).Included (slice17.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked16 : ScalarTangentTrace.check slice16 certs16 slices16 = true := by
  change (decide (∀ j, ((slice16.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step96 j slice17.row slice16.row)).Included
      (slice17.bounds j)) && ScalarTangentTrace.check slice17 certs17 slices17) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion16), scalar_checked17⟩
theorem integration_checked16 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state96 certs16 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step96_accepted integration_checked17
def certs15 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step95 :: certs16
def slices15 : List ScalarTangentTrace.Slice := slice16 :: slices16
theorem inclusion15 (j : Fin 2) :
    ((slice15.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step95 j
      slice16.row slice15.row)).Included (slice16.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := by
  change (decide (∀ j, ((slice15.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step95 j slice16.row slice15.row)).Included
      (slice16.bounds j)) && ScalarTangentTrace.check slice16 certs16 slices16) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion15), scalar_checked16⟩
theorem integration_checked15 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state95 certs15 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step95_accepted integration_checked16
def certs14 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step94 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step94 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step94 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state94 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step94_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step93 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step93 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step93 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state93 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step93_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step92 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step92 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step92 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state92 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step92_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step91 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step91 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step91 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state91 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step91_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step90 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step90 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step90 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state90 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step90_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step89 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step89 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step89 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state89 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step89_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step88 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step88 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step88 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state88 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step88_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step87 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step87 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step87 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state87 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step87_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step86 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step86 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step86 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state86 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step86_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step85 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step85 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step85 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state85 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step85_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step84 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step84 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step84 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state84 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step84_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step83 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step83 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step83 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state83 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step83_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step82 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step82 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step82 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state82 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step82_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step81 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step81 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step81 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state81 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step81_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q3.step80 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q3.step80 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q3.step80 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check N0ReturnTangent.Q3.state80 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q3.step80_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (N0ReturnTangent.Q3.state80.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check N0ReturnTangent.Q3.state80 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (N0ReturnTangent.Q3.state80.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg0ProjectedModels.before 3).take 80
theorem split_before : earlyTrace ++ certs0 = Leg0ProjectedModels.before 3 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg0ProjectedModels.initial 3) earlyTrace = N0ReturnTangent.Q3.state80 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish N0ReturnTangent.Q3.state80 certs0 = (Leg0ProjectedModels.step 3).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg0ProjectedModels.before_elapsed 3
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 3 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice47.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 3)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg0ProjectedModels.step 3).input (terminal 3 0)
      (slice47.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 0).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 0).chart v) (SectionLegWindow.sourceDirection 0 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg0ProjectedModels.initial 3) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg0ProjectedModels.before_checked 3) 80)
    (Leg0ProjectedModels.initial_represents 3 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound N0ReturnTangent.Q3.state80 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(5034591174335/549755813888 : ℚ), (346418427839/34359738368 : ℚ)⟩, ⟨(1417557111029/1099511627776 : ℚ), (5584053304805/1099511627776 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice47.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg0ProjectedModels.model 3).scalarEntry 12 positionTilt rowTilt (terminal 3)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg0ProjectedModels.model 3).scalarEntry 12 positionTilt rowTilt (terminal 3)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg0ProjectedModels.model 3).entry 12 positionTilt rowTilt (terminal 3)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow0.mapDerivative (SourceGrid.cell grid (quarter 3)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg0ProjectedModels.model 3).scalarEntry_mem 12 positionTilt rowTilt (terminal 3)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg0ProjectedModels.model 3).entry_mem 12 positionTilt rowTilt (terminal 3) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg0ScalarQuarter3
