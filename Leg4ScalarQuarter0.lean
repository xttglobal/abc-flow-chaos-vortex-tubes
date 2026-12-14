/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg4ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg4ScalarQuarter0
open Set Leg4 Leg4ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(35311282382293947/1099511627776 : ℚ), (136700572368026509/549755813888 : ℚ), (46956673346305531/549755813888 : ℚ)], ![⟨(-13356911521/549755813888 : ℚ), (26713823009/1099511627776 : ℚ)⟩, ⟨(-220130507219/1099511627776 : ℚ), (110065253603/549755813888 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(7856115128228075/274877906944 : ℚ), (149111043379392179/549755813888 : ℚ), (145552980964610099/1099511627776 : ℚ)], ![⟨(-6697805707/274877906944 : ℚ), (26791222795/1099511627776 : ℚ)⟩, ⟨(-107778489/536870912 : ℚ), (220730345459/1099511627776 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(28004817698413407/1099511627776 : ℚ), (326138389968937053/1099511627776 : ℚ), (6410642614766761/34359738368 : ℚ)], ![⟨(-3363423599/137438953472 : ℚ), (26907388759/1099511627776 : ℚ)⟩, ⟨(-110824833183/549755813888 : ℚ), (221649666353/1099511627776 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(24966273924158053/1099511627776 : ℚ), (178466187740987061/549755813888 : ℚ), (68100341476040983/274877906944 : ℚ)], ![⟨(-27082886307/1099511627776 : ℚ), (13541443137/549755813888 : ℚ)⟩, ⟨(-55761312429/274877906944 : ℚ), (223045249703/1099511627776 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(2781691355515877/137438953472 : ℚ), (195160518389672877/549755813888 : ℚ), (346053003686443351/1099511627776 : ℚ)], ![⟨(-27354547445/1099511627776 : ℚ), (6838636853/274877906944 : ℚ)⟩, ⟨(-112572384157/549755813888 : ℚ), (225144768301/1099511627776 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(19832006651747089/1099511627776 : ℚ), (425845937694642199/1099511627776 : ℚ), (423467231445533505/1099511627776 : ℚ)], ![⟨(-27768175029/1099511627776 : ℚ), (6942043749/274877906944 : ℚ)⟩, ⟨(-228272163065/1099511627776 : ℚ), (228272163053/1099511627776 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(1105074591156693/68719476736 : ℚ), (115697385500600251/274877906944 : ℚ), (500399964370092343/1099511627776 : ℚ)], ![⟨(-1774167193/68719476736 : ℚ), (28386675055/1099511627776 : ℚ)⟩, ⟨(-232873367491/1099511627776 : ℚ), (232873367479/1099511627776 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(15789993788177271/1099511627776 : ℚ), (124766120179455275/274877906944 : ℚ), (142746469045148095/274877906944 : ℚ)], ![⟨(-14645530333/549755813888 : ℚ), (29291060633/1099511627776 : ℚ)⟩, ⟨(-239530547919/1099511627776 : ℚ), (119765273953/549755813888 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(14153292293205873/1099511627776 : ℚ), (523776149809121573/1099511627776 : ℚ), (157079654895876621/274877906944 : ℚ)], ![⟨(-15288162909/549755813888 : ℚ), (15288162893/549755813888 : ℚ)⟩, ⟨(-248944874087/1099511627776 : ℚ), (124472437037/549755813888 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(12769403603841983/1099511627776 : ℚ), (276460298307460079/549755813888 : ℚ), (665992950898989971/1099511627776 : ℚ)], ![⟨(-32347739369/1099511627776 : ℚ), (32347739337/1099511627776 : ℚ)⟩, ⟨(-261836951969/1099511627776 : ℚ), (65459237989/274877906944 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(11638242659707781/1099511627776 : ℚ), (587407442688795931/1099511627776 : ℚ), (680762407701759963/1099511627776 : ℚ)], ![⟨(-34768242945/1099511627776 : ℚ), (34768242913/1099511627776 : ℚ)⟩, ⟨(-139453048743/549755813888 : ℚ), (278906097473/1099511627776 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(2690038003373381/274877906944 : ℚ), (627904115709908201/1099511627776 : ℚ), (675713510980046059/1099511627776 : ℚ)], ![⟨(-2373677953/68719476736 : ℚ), (2373677951/68719476736 : ℚ)⟩, ⟨(-150284783283/549755813888 : ℚ), (300569566553/1099511627776 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(10135329486959595/1099511627776 : ℚ), (650080795473268223/1099511627776 : ℚ), (662152939653800821/1099511627776 : ℚ)], ![⟨(-41974257075/1099511627776 : ℚ), (41974257043/1099511627776 : ℚ)⟩, ⟨(-81576164893/274877906944 : ℚ), (326304659559/1099511627776 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(9763763829571903/1099511627776 : ℚ), (41718901809212069/68719476736 : ℚ), (657730281106941971/1099511627776 : ℚ)], ![⟨(-23285641801/549755813888 : ℚ), (46571283569/1099511627776 : ℚ)⟩, ⟨(-44323848965/137438953472 : ℚ), (88647697927/274877906944 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(4822769933809761/549755813888 : ℚ), (681665440500660085/1099511627776 : ℚ), (679829594893392039/1099511627776 : ℚ)], ![⟨(-51358342319/1099511627776 : ℚ), (51358342287/1099511627776 : ℚ)⟩, ⟨(-95721524589/274877906944 : ℚ), (47860762293/137438953472 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(4890672096918495/549755813888 : ℚ), (347178132336097413/549755813888 : ℚ), (92138671423010801/137438953472 : ℚ)], ![⟨(-55992826957/1099511627776 : ℚ), (55992826925/1099511627776 : ℚ)⟩, ⟨(-409375781875/1099511627776 : ℚ), (204687890931/549755813888 : ℚ)⟩]⟩
def slice16 : ScalarTangentTrace.Slice :=
  ⟨![(2543249275245601/274877906944 : ℚ), (353965294895721031/549755813888 : ℚ), (824860051752688465/1099511627776 : ℚ)], ![⟨(-30404909387/549755813888 : ℚ), (60809818743/1099511627776 : ℚ)⟩, ⟨(-436186439663/1099511627776 : ℚ), (218093219825/549755813888 : ℚ)⟩]⟩
def slice17 : ScalarTangentTrace.Slice :=
  ⟨![(10823848654771211/1099511627776 : ℚ), (607871945280293943/1099511627776 : ℚ), (927642931232226201/1099511627776 : ℚ)], ![⟨(-65891869505/1099511627776 : ℚ), (32945934737/549755813888 : ℚ)⟩, ⟨(-463923024151/1099511627776 : ℚ), (231961512069/549755813888 : ℚ)⟩]⟩
def slice18 : ScalarTangentTrace.Slice :=
  ⟨![(5869446086526967/549755813888 : ℚ), (536555406695123485/1099511627776 : ℚ), (1027011948115023539/1099511627776 : ℚ)], ![⟨(-35493315435/549755813888 : ℚ), (8873328855/137438953472 : ℚ)⟩, ⟨(-491362659365/1099511627776 : ℚ), (61420332419/137438953472 : ℚ)⟩]⟩
def slice19 : ScalarTangentTrace.Slice :=
  ⟨![(12924456309696017/1099511627776 : ℚ), (490242751307746315/1099511627776 : ℚ), (1069860637520476151/1099511627776 : ℚ)], ![⟨(-18900220209/274877906944 : ℚ), (37800440403/549755813888 : ℚ)⟩, ⟨(-64502444039/137438953472 : ℚ), (516019552299/1099511627776 : ℚ)⟩]⟩
def slice20 : ScalarTangentTrace.Slice :=
  ⟨![(14387332667297293/1099511627776 : ℚ), (229900249665652943/549755813888 : ℚ), (1002655672140274945/1099511627776 : ℚ)], ![⟨(-79463755369/1099511627776 : ℚ), (79463755339/1099511627776 : ℚ)⟩, ⟨(-536589406335/1099511627776 : ℚ), (536589406323/1099511627776 : ℚ)⟩]⟩
def slice21 : ScalarTangentTrace.Slice :=
  ⟨![(1008323634081757/68719476736 : ℚ), (220029454479070087/549755813888 : ℚ), (461337697153429867/549755813888 : ℚ)], ![⟨(-82513833369/1099511627776 : ℚ), (82513833339/1099511627776 : ℚ)⟩, ⟨(-276415069283/549755813888 : ℚ), (276415069277/549755813888 : ℚ)⟩]⟩
def slice22 : ScalarTangentTrace.Slice :=
  ⟨![(4541001141409867/274877906944 : ℚ), (427860269032093921/1099511627776 : ℚ), (830123006586474383/1099511627776 : ℚ)], ![⟨(-331347761/4294967296 : ℚ), (84825026787/1099511627776 : ℚ)⟩, ⟨(-282584273067/549755813888 : ℚ), (282584273061/549755813888 : ℚ)⟩]⟩
def slice23 : ScalarTangentTrace.Slice :=
  ⟨![(5118637681253487/274877906944 : ℚ), (26321412937982967/68719476736 : ℚ), (703673426957953259/1099511627776 : ℚ)], ![⟨(-10816302881/137438953472 : ℚ), (86530423019/1099511627776 : ℚ)⟩, ⟨(-35894720697/68719476736 : ℚ), (143578882785/274877906944 : ℚ)⟩]⟩
def slice24 : ScalarTangentTrace.Slice :=
  ⟨![(23047365265365645/1099511627776 : ℚ), (209235896241142457/549755813888 : ℚ), (72412809765851887/137438953472 : ℚ)], ![⟨(-43885427887/549755813888 : ℚ), (43885427873/549755813888 : ℚ)⟩, ⟨(-18156595775/34359738368 : ℚ), (145252766197/274877906944 : ℚ)⟩]⟩
def slice25 : ScalarTangentTrace.Slice :=
  ⟨![(25846584443229423/1099511627776 : ℚ), (418800122309794879/1099511627776 : ℚ), (229387141699351073/549755813888 : ℚ)], ![⟨(-88669723047/1099511627776 : ℚ), (88669723019/1099511627776 : ℚ)⟩, ⟨(-73237613901/137438953472 : ℚ), (585900911197/1099511627776 : ℚ)⟩]⟩
def slice26 : ScalarTangentTrace.Slice :=
  ⟨![(7202692010088295/274877906944 : ℚ), (210685499158735813/549755813888 : ℚ), (343041169230274111/1099511627776 : ℚ)], ![⟨(-89325173311/1099511627776 : ℚ), (22331293321/274877906944 : ℚ)⟩, ⟨(-18421852401/34359738368 : ℚ), (294749638411/549755813888 : ℚ)⟩]⟩
def slice27 : ScalarTangentTrace.Slice :=
  ⟨![(31845861145402887/1099511627776 : ℚ), (212878371892921881/549755813888 : ℚ), (58069018923223327/274877906944 : ℚ)], ![⟨(-89809996715/1099511627776 : ℚ), (5613124793/68719476736 : ℚ)⟩, ⟨(-296094355335/549755813888 : ℚ), (148047177665/274877906944 : ℚ)⟩]⟩
def slice28 : ScalarTangentTrace.Slice :=
  ⟨![(34820393765965973/1099511627776 : ℚ), (27003415770353527/68719476736 : ℚ), (62974468078674977/549755813888 : ℚ)], ![⟨(-45088098639/549755813888 : ℚ), (45088098625/549755813888 : ℚ)⟩, ⟨(-594243851451/1099511627776 : ℚ), (297121925721/549755813888 : ℚ)⟩]⟩
def slice29 : ScalarTangentTrace.Slice :=
  ⟨![(37566169741720803/1099511627776 : ℚ), (110320835978724153/274877906944 : ℚ), (11431610794208233/549755813888 : ℚ)], ![⟨(-90482050687/1099511627776 : ℚ), (22620512665/274877906944 : ℚ)⟩, ⟨(-148984481937/274877906944 : ℚ), (595937927739/1099511627776 : ℚ)⟩]⟩
def slice30 : ScalarTangentTrace.Slice :=
  ⟨![(19944116268997789/549755813888 : ℚ), (57001608692797561/137438953472 : ℚ), (-78886305642093407/1099511627776 : ℚ)], ![⟨(-45391970077/549755813888 : ℚ), (90783940127/1099511627776 : ℚ)⟩, ⟨(-597586892167/1099511627776 : ℚ), (298793446079/549755813888 : ℚ)⟩]⟩
def slice31 : ScalarTangentTrace.Slice :=
  ⟨![(1299584428428807/34359738368 : ℚ), (481237934193932845/1099511627776 : ℚ), (-22757338881140771/137438953472 : ℚ)], ![⟨(-11387573265/137438953472 : ℚ), (91100586093/1099511627776 : ℚ)⟩, ⟨(-599317501441/1099511627776 : ℚ), (599317501431/1099511627776 : ℚ)⟩]⟩
def slice32 : ScalarTangentTrace.Slice :=
  ⟨![(42489238453426793/1099511627776 : ℚ), (131384983536696881/274877906944 : ℚ), (-145274378892158553/549755813888 : ℚ)], ![⟨(-45723885843/549755813888 : ℚ), (45723885829/549755813888 : ℚ)⟩, ⟨(-601214323169/1099511627776 : ℚ), (601214323159/1099511627776 : ℚ)⟩]⟩
def slice33 : ScalarTangentTrace.Slice :=
  ⟨![(42487043082218231/1099511627776 : ℚ), (260766547616074927/549755813888 : ℚ), (-391862002978960617/1099511627776 : ℚ)], ![⟨(-91838721951/1099511627776 : ℚ), (45919360961/549755813888 : ℚ)⟩, ⟨(-301673218379/549755813888 : ℚ), (603346436749/1099511627776 : ℚ)⟩]⟩
def slice34 : ScalarTangentTrace.Slice :=
  ⟨![(5195312345362721/137438953472 : ℚ), (240000166695774715/549755813888 : ℚ), (-429983668248281007/1099511627776 : ℚ)], ![⟨(-92290529959/1099511627776 : ℚ), (92290529929/1099511627776 : ℚ)⟩, ⟨(-605969475111/1099511627776 : ℚ), (605969475101/1099511627776 : ℚ)⟩]⟩
def slice35 : ScalarTangentTrace.Slice :=
  ⟨![(19898527325055359/549755813888 : ℚ), (234434634122851941/549755813888 : ℚ), (-469365470044659105/1099511627776 : ℚ)], ![⟨(-46433013703/549755813888 : ℚ), (92866027377/1099511627776 : ℚ)⟩, ⟨(-304735985541/549755813888 : ℚ), (609471971071/1099511627776 : ℚ)⟩]⟩
def slice36 : ScalarTangentTrace.Slice :=
  ⟨![(37355193125608655/1099511627776 : ℚ), (119739528522537271/274877906944 : ℚ), (-32129268989747591/68719476736 : ℚ)], ![⟨(-23411997693/274877906944 : ℚ), (93647990743/1099511627776 : ℚ)⟩, ⟨(-38390959787/68719476736 : ℚ), (614255356581/1099511627776 : ℚ)⟩]⟩
def slice37 : ScalarTangentTrace.Slice :=
  ⟨![(8612637945986745/274877906944 : ℚ), (125905366660583219/274877906944 : ℚ), (-567141041862014851/1099511627776 : ℚ)], ![⟨(-94716697551/1099511627776 : ℚ), (47358348761/549755813888 : ℚ)⟩, ⟨(-620826227749/1099511627776 : ℚ), (620826227739/1099511627776 : ℚ)⟩]⟩
def slice38 : ScalarTangentTrace.Slice :=
  ⟨![(31306908259155181/1099511627776 : ℚ), (537851991266220765/1099511627776 : ℚ), (-157814264032071561/274877906944 : ℚ)], ![⟨(-48089007913/549755813888 : ℚ), (24044503949/274877906944 : ℚ)⟩, ⟨(-19683051995/34359738368 : ℚ), (629857663829/1099511627776 : ℚ)⟩]⟩
def slice39 : ScalarTangentTrace.Slice :=
  ⟨![(878943204986645/34359738368 : ℚ), (577993662401051311/1099511627776 : ℚ), (-709025320854897743/1099511627776 : ℚ)], ![⟨(-98195260173/1099511627776 : ℚ), (6137203759/68719476736 : ℚ)⟩, ⟨(-642348747245/1099511627776 : ℚ), (321174373617/549755813888 : ℚ)⟩]⟩
def slice40 : ScalarTangentTrace.Slice :=
  ⟨![(12534898978987479/549755813888 : ℚ), (4856530709769027/8589934592 : ℚ), (-803150876677333329/1099511627776 : ℚ)], ![⟨(-50493532759/549755813888 : ℚ), (100987065489/1099511627776 : ℚ)⟩, ⟨(-329826436107/549755813888 : ℚ), (329826436101/549755813888 : ℚ)⟩]⟩
def slice41 : ScalarTangentTrace.Slice :=
  ⟨![(22253314549705135/1099511627776 : ℚ), (667544604694622045/1099511627776 : ℚ), (-229135048903650269/274877906944 : ℚ)], ![⟨(-3276348217/34359738368 : ℚ), (52421571457/549755813888 : ℚ)⟩, ⟨(-341786854717/549755813888 : ℚ), (341786854711/549755813888 : ℚ)⟩]⟩
def slice42 : ScalarTangentTrace.Slice :=
  ⟨![(19750445141091961/1099511627776 : ℚ), (357806691355037379/549755813888 : ℚ), (-1052470400710193065/1099511627776 : ℚ)], ![⟨(-27531927383/274877906944 : ℚ), (55063854751/549755813888 : ℚ)⟩, ⟨(-358185488315/549755813888 : ℚ), (358185488309/549755813888 : ℚ)⟩]⟩
def slice43 : ScalarTangentTrace.Slice :=
  ⟨![(17601801840083411/1099511627776 : ℚ), (766866074268436403/1099511627776 : ℚ), (-1215077776259482531/1099511627776 : ℚ)], ![⟨(-58623736699/549755813888 : ℚ), (14655934171/137438953472 : ℚ)⟩, ⟨(-95069537971/137438953472 : ℚ), (190139075939/274877906944 : ℚ)⟩]⟩
def slice44 : ScalarTangentTrace.Slice :=
  ⟨![(2137150803590839/137438953472 : ℚ), (781151690308930131/1099511627776 : ℚ), (-1263074255116147273/1099511627776 : ℚ)], ![⟨(-14843909797/137438953472 : ℚ), (59375639173/549755813888 : ℚ)⟩, ⟨(-384977223961/549755813888 : ℚ), (769954447911/1099511627776 : ℚ)⟩]⟩
def certs44 : List QuadraticTangentStepCertificate := []
def slices44 : List ScalarTangentTrace.Slice := []
theorem scalar_checked44 : ScalarTangentTrace.check slice44 certs44 slices44 = true := rfl
theorem integration_checked44 : QuadraticTangentTrace.check Leg4Tangent.Q0.state129 certs44 = true := rfl
def certs43 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step128 :: certs44
def slices43 : List ScalarTangentTrace.Slice := slice44 :: slices44
theorem inclusion43 (j : Fin 2) :
    ((slice43.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step128 j
      slice44.row slice43.row)).Included (slice44.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked43 : ScalarTangentTrace.check slice43 certs43 slices43 = true := by
  change (decide (∀ j, ((slice43.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step128 j slice44.row slice43.row)).Included
      (slice44.bounds j)) && ScalarTangentTrace.check slice44 certs44 slices44) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion43), scalar_checked44⟩
theorem integration_checked43 : QuadraticTangentTrace.check Leg4Tangent.Q0.state128 certs43 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step128_accepted integration_checked44
def certs42 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step127 :: certs43
def slices42 : List ScalarTangentTrace.Slice := slice43 :: slices43
theorem inclusion42 (j : Fin 2) :
    ((slice42.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step127 j
      slice43.row slice42.row)).Included (slice43.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked42 : ScalarTangentTrace.check slice42 certs42 slices42 = true := by
  change (decide (∀ j, ((slice42.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step127 j slice43.row slice42.row)).Included
      (slice43.bounds j)) && ScalarTangentTrace.check slice43 certs43 slices43) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion42), scalar_checked43⟩
theorem integration_checked42 : QuadraticTangentTrace.check Leg4Tangent.Q0.state127 certs42 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step127_accepted integration_checked43
def certs41 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step126 :: certs42
def slices41 : List ScalarTangentTrace.Slice := slice42 :: slices42
theorem inclusion41 (j : Fin 2) :
    ((slice41.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step126 j
      slice42.row slice41.row)).Included (slice42.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked41 : ScalarTangentTrace.check slice41 certs41 slices41 = true := by
  change (decide (∀ j, ((slice41.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step126 j slice42.row slice41.row)).Included
      (slice42.bounds j)) && ScalarTangentTrace.check slice42 certs42 slices42) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion41), scalar_checked42⟩
theorem integration_checked41 : QuadraticTangentTrace.check Leg4Tangent.Q0.state126 certs41 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step126_accepted integration_checked42
def certs40 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step125 :: certs41
def slices40 : List ScalarTangentTrace.Slice := slice41 :: slices41
theorem inclusion40 (j : Fin 2) :
    ((slice40.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step125 j
      slice41.row slice40.row)).Included (slice41.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked40 : ScalarTangentTrace.check slice40 certs40 slices40 = true := by
  change (decide (∀ j, ((slice40.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step125 j slice41.row slice40.row)).Included
      (slice41.bounds j)) && ScalarTangentTrace.check slice41 certs41 slices41) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion40), scalar_checked41⟩
theorem integration_checked40 : QuadraticTangentTrace.check Leg4Tangent.Q0.state125 certs40 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step125_accepted integration_checked41
def certs39 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step124 :: certs40
def slices39 : List ScalarTangentTrace.Slice := slice40 :: slices40
theorem inclusion39 (j : Fin 2) :
    ((slice39.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step124 j
      slice40.row slice39.row)).Included (slice40.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked39 : ScalarTangentTrace.check slice39 certs39 slices39 = true := by
  change (decide (∀ j, ((slice39.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step124 j slice40.row slice39.row)).Included
      (slice40.bounds j)) && ScalarTangentTrace.check slice40 certs40 slices40) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion39), scalar_checked40⟩
theorem integration_checked39 : QuadraticTangentTrace.check Leg4Tangent.Q0.state124 certs39 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step124_accepted integration_checked40
def certs38 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step123 :: certs39
def slices38 : List ScalarTangentTrace.Slice := slice39 :: slices39
theorem inclusion38 (j : Fin 2) :
    ((slice38.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step123 j
      slice39.row slice38.row)).Included (slice39.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked38 : ScalarTangentTrace.check slice38 certs38 slices38 = true := by
  change (decide (∀ j, ((slice38.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step123 j slice39.row slice38.row)).Included
      (slice39.bounds j)) && ScalarTangentTrace.check slice39 certs39 slices39) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion38), scalar_checked39⟩
theorem integration_checked38 : QuadraticTangentTrace.check Leg4Tangent.Q0.state123 certs38 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step123_accepted integration_checked39
def certs37 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step122 :: certs38
def slices37 : List ScalarTangentTrace.Slice := slice38 :: slices38
theorem inclusion37 (j : Fin 2) :
    ((slice37.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step122 j
      slice38.row slice37.row)).Included (slice38.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked37 : ScalarTangentTrace.check slice37 certs37 slices37 = true := by
  change (decide (∀ j, ((slice37.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step122 j slice38.row slice37.row)).Included
      (slice38.bounds j)) && ScalarTangentTrace.check slice38 certs38 slices38) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion37), scalar_checked38⟩
theorem integration_checked37 : QuadraticTangentTrace.check Leg4Tangent.Q0.state122 certs37 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step122_accepted integration_checked38
def certs36 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step121 :: certs37
def slices36 : List ScalarTangentTrace.Slice := slice37 :: slices37
theorem inclusion36 (j : Fin 2) :
    ((slice36.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step121 j
      slice37.row slice36.row)).Included (slice37.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked36 : ScalarTangentTrace.check slice36 certs36 slices36 = true := by
  change (decide (∀ j, ((slice36.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step121 j slice37.row slice36.row)).Included
      (slice37.bounds j)) && ScalarTangentTrace.check slice37 certs37 slices37) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion36), scalar_checked37⟩
theorem integration_checked36 : QuadraticTangentTrace.check Leg4Tangent.Q0.state121 certs36 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step121_accepted integration_checked37
def certs35 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step120 :: certs36
def slices35 : List ScalarTangentTrace.Slice := slice36 :: slices36
theorem inclusion35 (j : Fin 2) :
    ((slice35.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step120 j
      slice36.row slice35.row)).Included (slice36.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked35 : ScalarTangentTrace.check slice35 certs35 slices35 = true := by
  change (decide (∀ j, ((slice35.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step120 j slice36.row slice35.row)).Included
      (slice36.bounds j)) && ScalarTangentTrace.check slice36 certs36 slices36) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion35), scalar_checked36⟩
theorem integration_checked35 : QuadraticTangentTrace.check Leg4Tangent.Q0.state120 certs35 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step120_accepted integration_checked36
def certs34 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step119 :: certs35
def slices34 : List ScalarTangentTrace.Slice := slice35 :: slices35
theorem inclusion34 (j : Fin 2) :
    ((slice34.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step119 j
      slice35.row slice34.row)).Included (slice35.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked34 : ScalarTangentTrace.check slice34 certs34 slices34 = true := by
  change (decide (∀ j, ((slice34.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step119 j slice35.row slice34.row)).Included
      (slice35.bounds j)) && ScalarTangentTrace.check slice35 certs35 slices35) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion34), scalar_checked35⟩
theorem integration_checked34 : QuadraticTangentTrace.check Leg4Tangent.Q0.state119 certs34 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step119_accepted integration_checked35
def certs33 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step118 :: certs34
def slices33 : List ScalarTangentTrace.Slice := slice34 :: slices34
theorem inclusion33 (j : Fin 2) :
    ((slice33.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step118 j
      slice34.row slice33.row)).Included (slice34.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked33 : ScalarTangentTrace.check slice33 certs33 slices33 = true := by
  change (decide (∀ j, ((slice33.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step118 j slice34.row slice33.row)).Included
      (slice34.bounds j)) && ScalarTangentTrace.check slice34 certs34 slices34) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion33), scalar_checked34⟩
theorem integration_checked33 : QuadraticTangentTrace.check Leg4Tangent.Q0.state118 certs33 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step118_accepted integration_checked34
def certs32 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step117 :: certs33
def slices32 : List ScalarTangentTrace.Slice := slice33 :: slices33
theorem inclusion32 (j : Fin 2) :
    ((slice32.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step117 j
      slice33.row slice32.row)).Included (slice33.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked32 : ScalarTangentTrace.check slice32 certs32 slices32 = true := by
  change (decide (∀ j, ((slice32.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step117 j slice33.row slice32.row)).Included
      (slice33.bounds j)) && ScalarTangentTrace.check slice33 certs33 slices33) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion32), scalar_checked33⟩
theorem integration_checked32 : QuadraticTangentTrace.check Leg4Tangent.Q0.state117 certs32 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step117_accepted integration_checked33
def certs31 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step116 :: certs32
def slices31 : List ScalarTangentTrace.Slice := slice32 :: slices32
theorem inclusion31 (j : Fin 2) :
    ((slice31.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step116 j
      slice32.row slice31.row)).Included (slice32.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked31 : ScalarTangentTrace.check slice31 certs31 slices31 = true := by
  change (decide (∀ j, ((slice31.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step116 j slice32.row slice31.row)).Included
      (slice32.bounds j)) && ScalarTangentTrace.check slice32 certs32 slices32) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion31), scalar_checked32⟩
theorem integration_checked31 : QuadraticTangentTrace.check Leg4Tangent.Q0.state116 certs31 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step116_accepted integration_checked32
def certs30 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step115 :: certs31
def slices30 : List ScalarTangentTrace.Slice := slice31 :: slices31
theorem inclusion30 (j : Fin 2) :
    ((slice30.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step115 j
      slice31.row slice30.row)).Included (slice31.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked30 : ScalarTangentTrace.check slice30 certs30 slices30 = true := by
  change (decide (∀ j, ((slice30.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step115 j slice31.row slice30.row)).Included
      (slice31.bounds j)) && ScalarTangentTrace.check slice31 certs31 slices31) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion30), scalar_checked31⟩
theorem integration_checked30 : QuadraticTangentTrace.check Leg4Tangent.Q0.state115 certs30 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step115_accepted integration_checked31
def certs29 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step114 :: certs30
def slices29 : List ScalarTangentTrace.Slice := slice30 :: slices30
theorem inclusion29 (j : Fin 2) :
    ((slice29.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step114 j
      slice30.row slice29.row)).Included (slice30.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked29 : ScalarTangentTrace.check slice29 certs29 slices29 = true := by
  change (decide (∀ j, ((slice29.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step114 j slice30.row slice29.row)).Included
      (slice30.bounds j)) && ScalarTangentTrace.check slice30 certs30 slices30) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion29), scalar_checked30⟩
theorem integration_checked29 : QuadraticTangentTrace.check Leg4Tangent.Q0.state114 certs29 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step114_accepted integration_checked30
def certs28 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step113 :: certs29
def slices28 : List ScalarTangentTrace.Slice := slice29 :: slices29
theorem inclusion28 (j : Fin 2) :
    ((slice28.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step113 j
      slice29.row slice28.row)).Included (slice29.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked28 : ScalarTangentTrace.check slice28 certs28 slices28 = true := by
  change (decide (∀ j, ((slice28.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step113 j slice29.row slice28.row)).Included
      (slice29.bounds j)) && ScalarTangentTrace.check slice29 certs29 slices29) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion28), scalar_checked29⟩
theorem integration_checked28 : QuadraticTangentTrace.check Leg4Tangent.Q0.state113 certs28 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step113_accepted integration_checked29
def certs27 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step112 :: certs28
def slices27 : List ScalarTangentTrace.Slice := slice28 :: slices28
theorem inclusion27 (j : Fin 2) :
    ((slice27.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step112 j
      slice28.row slice27.row)).Included (slice28.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked27 : ScalarTangentTrace.check slice27 certs27 slices27 = true := by
  change (decide (∀ j, ((slice27.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step112 j slice28.row slice27.row)).Included
      (slice28.bounds j)) && ScalarTangentTrace.check slice28 certs28 slices28) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion27), scalar_checked28⟩
theorem integration_checked27 : QuadraticTangentTrace.check Leg4Tangent.Q0.state112 certs27 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step112_accepted integration_checked28
def certs26 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step111 :: certs27
def slices26 : List ScalarTangentTrace.Slice := slice27 :: slices27
theorem inclusion26 (j : Fin 2) :
    ((slice26.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step111 j
      slice27.row slice26.row)).Included (slice27.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked26 : ScalarTangentTrace.check slice26 certs26 slices26 = true := by
  change (decide (∀ j, ((slice26.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step111 j slice27.row slice26.row)).Included
      (slice27.bounds j)) && ScalarTangentTrace.check slice27 certs27 slices27) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion26), scalar_checked27⟩
theorem integration_checked26 : QuadraticTangentTrace.check Leg4Tangent.Q0.state111 certs26 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step111_accepted integration_checked27
def certs25 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step110 :: certs26
def slices25 : List ScalarTangentTrace.Slice := slice26 :: slices26
theorem inclusion25 (j : Fin 2) :
    ((slice25.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step110 j
      slice26.row slice25.row)).Included (slice26.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked25 : ScalarTangentTrace.check slice25 certs25 slices25 = true := by
  change (decide (∀ j, ((slice25.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step110 j slice26.row slice25.row)).Included
      (slice26.bounds j)) && ScalarTangentTrace.check slice26 certs26 slices26) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion25), scalar_checked26⟩
theorem integration_checked25 : QuadraticTangentTrace.check Leg4Tangent.Q0.state110 certs25 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step110_accepted integration_checked26
def certs24 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step109 :: certs25
def slices24 : List ScalarTangentTrace.Slice := slice25 :: slices25
theorem inclusion24 (j : Fin 2) :
    ((slice24.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step109 j
      slice25.row slice24.row)).Included (slice25.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked24 : ScalarTangentTrace.check slice24 certs24 slices24 = true := by
  change (decide (∀ j, ((slice24.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step109 j slice25.row slice24.row)).Included
      (slice25.bounds j)) && ScalarTangentTrace.check slice25 certs25 slices25) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion24), scalar_checked25⟩
theorem integration_checked24 : QuadraticTangentTrace.check Leg4Tangent.Q0.state109 certs24 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step109_accepted integration_checked25
def certs23 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step108 :: certs24
def slices23 : List ScalarTangentTrace.Slice := slice24 :: slices24
theorem inclusion23 (j : Fin 2) :
    ((slice23.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step108 j
      slice24.row slice23.row)).Included (slice24.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked23 : ScalarTangentTrace.check slice23 certs23 slices23 = true := by
  change (decide (∀ j, ((slice23.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step108 j slice24.row slice23.row)).Included
      (slice24.bounds j)) && ScalarTangentTrace.check slice24 certs24 slices24) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion23), scalar_checked24⟩
theorem integration_checked23 : QuadraticTangentTrace.check Leg4Tangent.Q0.state108 certs23 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step108_accepted integration_checked24
def certs22 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step107 :: certs23
def slices22 : List ScalarTangentTrace.Slice := slice23 :: slices23
theorem inclusion22 (j : Fin 2) :
    ((slice22.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step107 j
      slice23.row slice22.row)).Included (slice23.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked22 : ScalarTangentTrace.check slice22 certs22 slices22 = true := by
  change (decide (∀ j, ((slice22.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step107 j slice23.row slice22.row)).Included
      (slice23.bounds j)) && ScalarTangentTrace.check slice23 certs23 slices23) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion22), scalar_checked23⟩
theorem integration_checked22 : QuadraticTangentTrace.check Leg4Tangent.Q0.state107 certs22 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step107_accepted integration_checked23
def certs21 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step106 :: certs22
def slices21 : List ScalarTangentTrace.Slice := slice22 :: slices22
theorem inclusion21 (j : Fin 2) :
    ((slice21.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step106 j
      slice22.row slice21.row)).Included (slice22.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked21 : ScalarTangentTrace.check slice21 certs21 slices21 = true := by
  change (decide (∀ j, ((slice21.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step106 j slice22.row slice21.row)).Included
      (slice22.bounds j)) && ScalarTangentTrace.check slice22 certs22 slices22) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion21), scalar_checked22⟩
theorem integration_checked21 : QuadraticTangentTrace.check Leg4Tangent.Q0.state106 certs21 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step106_accepted integration_checked22
def certs20 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step105 :: certs21
def slices20 : List ScalarTangentTrace.Slice := slice21 :: slices21
theorem inclusion20 (j : Fin 2) :
    ((slice20.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step105 j
      slice21.row slice20.row)).Included (slice21.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked20 : ScalarTangentTrace.check slice20 certs20 slices20 = true := by
  change (decide (∀ j, ((slice20.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step105 j slice21.row slice20.row)).Included
      (slice21.bounds j)) && ScalarTangentTrace.check slice21 certs21 slices21) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion20), scalar_checked21⟩
theorem integration_checked20 : QuadraticTangentTrace.check Leg4Tangent.Q0.state105 certs20 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step105_accepted integration_checked21
def certs19 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step104 :: certs20
def slices19 : List ScalarTangentTrace.Slice := slice20 :: slices20
theorem inclusion19 (j : Fin 2) :
    ((slice19.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step104 j
      slice20.row slice19.row)).Included (slice20.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked19 : ScalarTangentTrace.check slice19 certs19 slices19 = true := by
  change (decide (∀ j, ((slice19.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step104 j slice20.row slice19.row)).Included
      (slice20.bounds j)) && ScalarTangentTrace.check slice20 certs20 slices20) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion19), scalar_checked20⟩
theorem integration_checked19 : QuadraticTangentTrace.check Leg4Tangent.Q0.state104 certs19 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step104_accepted integration_checked20
def certs18 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step103 :: certs19
def slices18 : List ScalarTangentTrace.Slice := slice19 :: slices19
theorem inclusion18 (j : Fin 2) :
    ((slice18.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step103 j
      slice19.row slice18.row)).Included (slice19.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked18 : ScalarTangentTrace.check slice18 certs18 slices18 = true := by
  change (decide (∀ j, ((slice18.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step103 j slice19.row slice18.row)).Included
      (slice19.bounds j)) && ScalarTangentTrace.check slice19 certs19 slices19) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion18), scalar_checked19⟩
theorem integration_checked18 : QuadraticTangentTrace.check Leg4Tangent.Q0.state103 certs18 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step103_accepted integration_checked19
def certs17 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step102 :: certs18
def slices17 : List ScalarTangentTrace.Slice := slice18 :: slices18
theorem inclusion17 (j : Fin 2) :
    ((slice17.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step102 j
      slice18.row slice17.row)).Included (slice18.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked17 : ScalarTangentTrace.check slice17 certs17 slices17 = true := by
  change (decide (∀ j, ((slice17.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step102 j slice18.row slice17.row)).Included
      (slice18.bounds j)) && ScalarTangentTrace.check slice18 certs18 slices18) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion17), scalar_checked18⟩
theorem integration_checked17 : QuadraticTangentTrace.check Leg4Tangent.Q0.state102 certs17 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step102_accepted integration_checked18
def certs16 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step101 :: certs17
def slices16 : List ScalarTangentTrace.Slice := slice17 :: slices17
theorem inclusion16 (j : Fin 2) :
    ((slice16.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step101 j
      slice17.row slice16.row)).Included (slice17.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked16 : ScalarTangentTrace.check slice16 certs16 slices16 = true := by
  change (decide (∀ j, ((slice16.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step101 j slice17.row slice16.row)).Included
      (slice17.bounds j)) && ScalarTangentTrace.check slice17 certs17 slices17) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion16), scalar_checked17⟩
theorem integration_checked16 : QuadraticTangentTrace.check Leg4Tangent.Q0.state101 certs16 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step101_accepted integration_checked17
def certs15 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step100 :: certs16
def slices15 : List ScalarTangentTrace.Slice := slice16 :: slices16
theorem inclusion15 (j : Fin 2) :
    ((slice15.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step100 j
      slice16.row slice15.row)).Included (slice16.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := by
  change (decide (∀ j, ((slice15.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step100 j slice16.row slice15.row)).Included
      (slice16.bounds j)) && ScalarTangentTrace.check slice16 certs16 slices16) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion15), scalar_checked16⟩
theorem integration_checked15 : QuadraticTangentTrace.check Leg4Tangent.Q0.state100 certs15 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step100_accepted integration_checked16
def certs14 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step99 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step99 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step99 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check Leg4Tangent.Q0.state99 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step99_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step98 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step98 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step98 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg4Tangent.Q0.state98 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step98_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step97 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step97 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step97 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg4Tangent.Q0.state97 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step97_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step96 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step96 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step96 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg4Tangent.Q0.state96 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step96_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step95 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step95 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step95 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg4Tangent.Q0.state95 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step95_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step94 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step94 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step94 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg4Tangent.Q0.state94 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step94_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step93 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step93 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step93 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg4Tangent.Q0.state93 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step93_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step92 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step92 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step92 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg4Tangent.Q0.state92 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step92_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step91 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step91 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step91 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg4Tangent.Q0.state91 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step91_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step90 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step90 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step90 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg4Tangent.Q0.state90 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step90_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step89 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step89 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step89 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg4Tangent.Q0.state89 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step89_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step88 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step88 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step88 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg4Tangent.Q0.state88 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step88_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step87 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step87 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step87 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg4Tangent.Q0.state87 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step87_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step86 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step86 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step86 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg4Tangent.Q0.state86 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step86_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg4Tangent.Q0.step85 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q0.step85 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q0.step85 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg4Tangent.Q0.state85 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q0.step85_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg4Tangent.Q0.state85.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg4Tangent.Q0.state85 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg4Tangent.Q0.state85.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg4ProjectedModels.before 0).take 85
theorem split_before : earlyTrace ++ certs0 = Leg4ProjectedModels.before 0 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg4ProjectedModels.initial 0) earlyTrace = Leg4Tangent.Q0.state85 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg4Tangent.Q0.state85 certs0 = (Leg4ProjectedModels.step 0).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg4ProjectedModels.before_elapsed 0
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 0 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice44.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 0)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg4ProjectedModels.step 0).input (terminal 0 0)
      (slice44.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 3).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 3).chart v) (SectionLegWindow.sourceDirection 4 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg4ProjectedModels.initial 0) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg4ProjectedModels.before_checked 0) 85)
    (Leg4ProjectedModels.initial_represents 0 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg4Tangent.Q0.state85 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(-11522291356295/1099511627776 : ℚ), (-10282949989161/1099511627776 : ℚ)⟩, ⟨(-1921949456101/549755813888 : ℚ), (935127214365/1099511627776 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice44.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg4ProjectedModels.model 0).scalarEntry 12 positionTilt rowTilt (terminal 0)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg4ProjectedModels.model 0).scalarEntry 12 positionTilt rowTilt (terminal 0)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg4ProjectedModels.model 0).entry 12 positionTilt rowTilt (terminal 0)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow4.mapDerivative (SourceGrid.cell grid (quarter 0)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg4ProjectedModels.model 0).scalarEntry_mem 12 positionTilt rowTilt (terminal 0)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg4ProjectedModels.model 0).entry_mem 12 positionTilt rowTilt (terminal 0) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg4ScalarQuarter0
