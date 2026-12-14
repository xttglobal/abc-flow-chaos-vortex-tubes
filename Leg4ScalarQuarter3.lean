/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg4ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg4ScalarQuarter3
open Set Leg4 Leg4ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(60662838273476865/1099511627776 : ℚ), (16910805482569511/137438953472 : ℚ), (-68834507113059467/549755813888 : ℚ)], ![⟨(-11779444069/1099511627776 : ℚ), (2944861003/274877906944 : ℚ)⟩, ⟨(-49589285015/549755813888 : ℚ), (99178570067/1099511627776 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(7775007759196675/137438953472 : ℚ), (140585108512504663/1099511627776 : ℚ), (-57527485236458545/549755813888 : ℚ)], ![⟨(-2953038297/274877906944 : ℚ), (11812153131/1099511627776 : ℚ)⟩, ⟨(-99432179109/1099511627776 : ℚ), (49716089573/549755813888 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(31159824588574027/549755813888 : ℚ), (152922997449657939/1099511627776 : ℚ), (-93217899485073061/1099511627776 : ℚ)], ![⟨(-5920390399/549755813888 : ℚ), (11840780741/1099511627776 : ℚ)⟩, ⟨(-49827252759/549755813888 : ℚ), (99654505555/1099511627776 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(61031064215945881/1099511627776 : ℚ), (172576566007241791/1099511627776 : ℚ), (-35432510193764087/549755813888 : ℚ)], ![⟨(-5933638913/549755813888 : ℚ), (11867277769/1099511627776 : ℚ)⟩, ⟨(-99859883151/1099511627776 : ℚ), (24964970797/274877906944 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(58496251518838963/1099511627776 : ℚ), (199106228216090887/1099511627776 : ℚ), (-46734659278644009/1099511627776 : ℚ)], ![⟨(-11893130841/1099511627776 : ℚ), (371660337/34359738368 : ℚ)⟩, ⟨(-50030125915/549755813888 : ℚ), (100060251867/1099511627776 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(53873943729963433/1099511627776 : ℚ), (13769613164365521/68719476736 : ℚ), (-19562608145031529/1099511627776 : ℚ)], ![⟨(-11919646953/1099511627776 : ℚ), (744977931/68719476736 : ℚ)⟩, ⟨(-100266823217/1099511627776 : ℚ), (50133411627/549755813888 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(5891166379095685/137438953472 : ℚ), (233059323444235381/1099511627776 : ℚ), (11916954183774735/1099511627776 : ℚ)], ![⟨(-1493604303/137438953472 : ℚ), (11948834367/1099511627776 : ℚ)⟩, ⟨(-50245768595/549755813888 : ℚ), (100491537227/1099511627776 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(41587087590135969/1099511627776 : ℚ), (62619451311362511/274877906944 : ℚ), (48933175497766499/1099511627776 : ℚ)], ![⟨(-5992357771/549755813888 : ℚ), (5992357743/549755813888 : ℚ)⟩, ⟨(-25190345071/274877906944 : ℚ), (100761380321/1099511627776 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(4611771671593557/137438953472 : ℚ), (271758087874118563/1099511627776 : ℚ), (46298883570840269/549755813888 : ℚ)], ![⟨(-12036873169/1099511627776 : ℚ), (12036873113/1099511627776 : ℚ)⟩, ⟨(-50579330627/549755813888 : ℚ), (101158661291/1099511627776 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(32831126257161739/1099511627776 : ℚ), (148212863483671073/549755813888 : ℚ), (71887475615225267/549755813888 : ℚ)], ![⟨(-12114631373/1099511627776 : ℚ), (12114631317/1099511627776 : ℚ)⟩, ⟨(-25441031391/274877906944 : ℚ), (3180128925/34359738368 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(29257659376308757/1099511627776 : ℚ), (324195937421084463/1099511627776 : ℚ), (202894274905758297/1099511627776 : ℚ)], ![⟨(-3057834621/274877906944 : ℚ), (3057834607/274877906944 : ℚ)⟩, ⟨(-51346197397/549755813888 : ℚ), (51346197415/549755813888 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(6520767187811105/274877906944 : ℚ), (88711190428965649/274877906944 : ℚ), (134850083482353233/549755813888 : ℚ)], ![⟨(-6203790055/549755813888 : ℚ), (6203790027/549755813888 : ℚ)⟩, ⟨(-52051030891/549755813888 : ℚ), (52051030909/549755813888 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(11624530341698977/549755813888 : ℚ), (388087948889709123/1099511627776 : ℚ), (171471028948126967/549755813888 : ℚ)], ![⟨(-6340271245/549755813888 : ℚ), (6340271217/549755813888 : ℚ)⟩, ⟨(-106223589595/1099511627776 : ℚ), (53111794815/549755813888 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(5179785557563093/274877906944 : ℚ), (423470397970177927/1099511627776 : ℚ), (420037013625090751/1099511627776 : ℚ)], ![⟨(-13096377359/1099511627776 : ℚ), (13096377303/1099511627776 : ℚ)⟩, ⟨(-109385216621/1099511627776 : ℚ), (109385216657/1099511627776 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(9235815679220085/549755813888 : ℚ), (115070394993121989/274877906944 : ℚ), (496796597555495651/1099511627776 : ℚ)], ![⟨(-13718559961/1099511627776 : ℚ), (13718559905/1099511627776 : ℚ)⟩, ⟨(-57019730597/549755813888 : ℚ), (57019730615/549755813888 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(16494757180853161/1099511627776 : ℚ), (496786345620106731/1099511627776 : ℚ), (141852621358226727/274877906944 : ℚ)], ![⟨(-3657252457/274877906944 : ℚ), (3657252443/274877906944 : ℚ)⟩, ⟨(-120778381481/1099511627776 : ℚ), (120778381517/1099511627776 : ℚ)⟩]⟩
def slice16 : ScalarTangentTrace.Slice :=
  ⟨![(14783061237888765/1099511627776 : ℚ), (521301526405827181/1099511627776 : ℚ), (156250964024481635/274877906944 : ℚ)], ![⟨(-15924123895/1099511627776 : ℚ), (15924123839/1099511627776 : ℚ)⟩, ⟨(-130317601145/1099511627776 : ℚ), (130317601181/1099511627776 : ℚ)⟩]⟩
def slice17 : ScalarTangentTrace.Slice :=
  ⟨![(3333679484973499/274877906944 : ℚ), (137549433541538281/274877906944 : ℚ), (663144712620433407/1099511627776 : ℚ)], ![⟨(-8854899077/549755813888 : ℚ), (17709798099/1099511627776 : ℚ)⟩, ⟨(-143397530225/1099511627776 : ℚ), (143397530261/1099511627776 : ℚ)⟩]⟩
def slice18 : ScalarTangentTrace.Slice :=
  ⟨![(6074805094004683/549755813888 : ℚ), (584387247364631053/1099511627776 : ℚ), (339233181478946381/549755813888 : ℚ)], ![⟨(-20151880329/1099511627776 : ℚ), (10075940137/549755813888 : ℚ)⟩, ⟨(-160740455521/1099511627776 : ℚ), (80370227779/549755813888 : ℚ)⟩]⟩
def slice19 : ScalarTangentTrace.Slice :=
  ⟨![(11228090675953615/1099511627776 : ℚ), (78067625812017975/137438953472 : ℚ), (673835859680932659/1099511627776 : ℚ)], ![⟨(-11698216399/549755813888 : ℚ), (23396432743/1099511627776 : ℚ)⟩, ⟨(-91398298359/549755813888 : ℚ), (182796596755/1099511627776 : ℚ)⟩]⟩
def slice20 : ScalarTangentTrace.Slice :=
  ⟨![(10570370371098223/1099511627776 : ℚ), (323656586512580413/549755813888 : ℚ), (330151314303052683/549755813888 : ℚ)], ![⟨(-13721138561/549755813888 : ℚ), (27442277067/1099511627776 : ℚ)⟩, ⟨(-209061094183/1099511627776 : ℚ), (52265273555/274877906944 : ℚ)⟩]⟩
def slice21 : ScalarTangentTrace.Slice :=
  ⟨![(2544109809108285/274877906944 : ℚ), (664737497021439999/1099511627776 : ℚ), (655354146236023945/1099511627776 : ℚ)], ![⟨(-32109674149/1099511627776 : ℚ), (16054837047/549755813888 : ℚ)⟩, ⟨(-238014278459/1099511627776 : ℚ), (7437946203/34359738368 : ℚ)⟩]⟩
def slice22 : ScalarTangentTrace.Slice :=
  ⟨![(5023188036658985/549755813888 : ℚ), (339435603031112991/549755813888 : ℚ), (676437652418271075/1099511627776 : ℚ)], ![⟨(-18492480699/549755813888 : ℚ), (36984961343/1099511627776 : ℚ)⟩, ⟨(-16692205483/68719476736 : ℚ), (267075287765/1099511627776 : ℚ)⟩]⟩
def slice23 : ScalarTangentTrace.Slice :=
  ⟨![(2545218008644287/274877906944 : ℚ), (691477580751903519/1099511627776 : ℚ), (732507296080645859/1099511627776 : ℚ)], ![⟨(-41689054129/1099511627776 : ℚ), (41689054075/1099511627776 : ℚ)⟩, ⟨(-1149197331/4294967296 : ℚ), (147097258387/549755813888 : ℚ)⟩]⟩
def slice24 : ScalarTangentTrace.Slice :=
  ⟨![(10581786149219507/1099511627776 : ℚ), (352444788250010761/549755813888 : ℚ), (51201741603137539/68719476736 : ℚ)], ![⟨(-5823873461/137438953472 : ℚ), (46590987635/1099511627776 : ℚ)⟩, ⟨(-160857616135/549755813888 : ℚ), (80428808077/274877906944 : ℚ)⟩]⟩
def slice25 : ScalarTangentTrace.Slice :=
  ⟨![(11252563609963239/1099511627776 : ℚ), (304167874434280227/549755813888 : ℚ), (460706564291966961/549755813888 : ℚ)], ![⟨(-25877223447/549755813888 : ℚ), (51754446841/1099511627776 : ℚ)⟩, ⟨(-350141978217/1099511627776 : ℚ), (350141978255/1099511627776 : ℚ)⟩]⟩
def slice26 : ScalarTangentTrace.Slice :=
  ⟨![(12198363669315993/1099511627776 : ℚ), (536342989263352139/1099511627776 : ℚ), (510325902272573441/549755813888 : ℚ)], ![⟨(-56947309141/1099511627776 : ℚ), (1779603409/34359738368 : ℚ)⟩, ⟨(-378353620655/1099511627776 : ℚ), (94588405173/274877906944 : ℚ)⟩]⟩
def slice27 : ScalarTangentTrace.Slice :=
  ⟨![(13425752539247427/1099511627776 : ℚ), (489628150941085677/1099511627776 : ℚ), (267059221642492777/274877906944 : ℚ)], ![⟨(-61662257545/1099511627776 : ℚ), (15415564373/274877906944 : ℚ)⟩, ⟨(-403767049815/1099511627776 : ℚ), (100941762463/274877906944 : ℚ)⟩]⟩
def slice28 : ScalarTangentTrace.Slice :=
  ⟨![(14941812603933679/1099511627776 : ℚ), (458926438131793073/1099511627776 : ℚ), (1001623278628968353/1099511627776 : ℚ)], ![⟨(-65617088733/1099511627776 : ℚ), (65617088681/1099511627776 : ℚ)⟩, ⟨(-425007848091/1099511627776 : ℚ), (6640747627/17179869184 : ℚ)⟩]⟩
def slice29 : ScalarTangentTrace.Slice :=
  ⟨![(16752501149022001/1099511627776 : ℚ), (1714873475719387/4294967296 : ℚ), (461142338020008093/549755813888 : ℚ)], ![⟨(-68744283179/1099511627776 : ℚ), (68744283127/1099511627776 : ℚ)⟩, ⟨(-220900623391/549755813888 : ℚ), (220900623409/549755813888 : ℚ)⟩]⟩
def slice30 : ScalarTangentTrace.Slice :=
  ⟨![(18860064112550601/1099511627776 : ℚ), (106671103745918481/274877906944 : ℚ), (207829213496883291/274877906944 : ℚ)], ![⟨(-35558180271/549755813888 : ℚ), (71116360489/1099511627776 : ℚ)⟩, ⟨(-454571585005/1099511627776 : ℚ), (227285792521/549755813888 : ℚ)⟩]⟩
def slice31 : ScalarTangentTrace.Slice :=
  ⟨![(21259291526578829/1099511627776 : ℚ), (209940270066393553/549755813888 : ℚ), (705297581746786885/1099511627776 : ℚ)], ![⟨(-36433955171/549755813888 : ℚ), (72867910289/1099511627776 : ℚ)⟩, ⟨(-232022241669/549755813888 : ℚ), (464044483375/1099511627776 : ℚ)⟩]⟩
def slice32 : ScalarTangentTrace.Slice :=
  ⟨![(11966216825948511/549755813888 : ℚ), (104288904283031293/274877906944 : ℚ), (581294595588690627/1099511627776 : ℚ)], ![⟨(-37071234415/549755813888 : ℚ), (74142468777/1099511627776 : ℚ)⟩, ⟨(-470980839787/1099511627776 : ℚ), (29436302489/68719476736 : ℚ)⟩]⟩
def slice33 : ScalarTangentTrace.Slice :=
  ⟨![(26842754191237125/1099511627776 : ℚ), (417459949594690389/1099511627776 : ℚ), (115271215983656967/274877906944 : ℚ)], ![⟨(-4691639519/68719476736 : ℚ), (75066232251/1099511627776 : ℚ)⟩, ⟨(-238023423531/549755813888 : ℚ), (119011711775/274877906944 : ℚ)⟩]⟩
def slice34 : ScalarTangentTrace.Slice :=
  ⟨![(3740885498824505/137438953472 : ℚ), (210018120295612213/549755813888 : ℚ), (86409608455864617/274877906944 : ℚ)], ![⟨(-37869921335/549755813888 : ℚ), (37869921309/549755813888 : ℚ)⟩, ⟨(-479774357557/1099511627776 : ℚ), (479774357595/1099511627776 : ℚ)⟩]⟩
def slice35 : ScalarTangentTrace.Slice :=
  ⟨![(16544231114705209/549755813888 : ℚ), (424454118189601483/1099511627776 : ℚ), (235147424714903995/1099511627776 : ℚ)], ![⟨(-76238042471/1099511627776 : ℚ), (76238042419/1099511627776 : ℚ)⟩, ⟨(-482559561671/1099511627776 : ℚ), (482559561709/1099511627776 : ℚ)⟩]⟩
def slice36 : ScalarTangentTrace.Slice :=
  ⟨![(2261939485795921/68719476736 : ℚ), (430801856439772247/1099511627776 : ℚ), (64551127826459221/549755813888 : ℚ)], ![⟨(-76614276417/1099511627776 : ℚ), (38307138183/549755813888 : ℚ)⟩, ⟨(-484687109025/1099511627776 : ℚ), (484687109063/1099511627776 : ℚ)⟩]⟩
def slice37 : ScalarTangentTrace.Slice :=
  ⟨![(4882568355562341/137438953472 : ℚ), (440077308537561515/1099511627776 : ℚ), (26329786894775357/1099511627776 : ℚ)], ![⟨(-38463991641/549755813888 : ℚ), (76927983231/1099511627776 : ℚ)⟩, ⟨(-243219975983/549755813888 : ℚ), (121609988001/274877906944 : ℚ)⟩]⟩
def slice38 : ScalarTangentTrace.Slice :=
  ⟨![(20747220643146465/549755813888 : ℚ), (56851524256424659/137438953472 : ℚ), (-75046222181199945/1099511627776 : ℚ)], ![⟨(-77237333971/1099511627776 : ℚ), (2413666685/34359738368 : ℚ)⟩, ⟨(-122035965309/274877906944 : ℚ), (488143861273/1099511627776 : ℚ)⟩]⟩
def slice39 : ScalarTangentTrace.Slice :=
  ⟨![(338158031762409/8589934592 : ℚ), (479939614924138217/1099511627776 : ℚ), (-177746350139767003/1099511627776 : ℚ)], ![⟨(-4847601265/68719476736 : ℚ), (77561620189/1099511627776 : ℚ)⟩, ⟨(-244965615541/549755813888 : ℚ), (30620701945/68719476736 : ℚ)⟩]⟩
def slice40 : ScalarTangentTrace.Slice :=
  ⟨![(44249083303539269/1099511627776 : ℚ), (523946996096858929/1099511627776 : ℚ), (-142805698137625019/549755813888 : ℚ)], ![⟨(-77917074007/1099511627776 : ℚ), (19479268489/274877906944 : ℚ)⟩, ⟨(-491889831009/1099511627776 : ℚ), (61486228881/137438953472 : ℚ)⟩]⟩
def slice41 : ScalarTangentTrace.Slice :=
  ⟨![(44273394949042171/1099511627776 : ℚ), (524887840068772297/1099511627776 : ℚ), (-389717049532499025/1099511627776 : ℚ)], ![⟨(-9789673863/137438953472 : ℚ), (78317390853/1099511627776 : ℚ)⟩, ⟨(-494091977361/1099511627776 : ℚ), (494091977399/1099511627776 : ℚ)⟩]⟩
def slice42 : ScalarTangentTrace.Slice :=
  ⟨![(43335976754172761/1099511627776 : ℚ), (482621562882884035/1099511627776 : ℚ), (-427882547203242467/1099511627776 : ℚ)], ![⟨(-19694872009/274877906944 : ℚ), (78779487985/1099511627776 : ℚ)⟩, ⟨(-248393647375/549755813888 : ℚ), (124196823697/274877906944 : ℚ)⟩]⟩
def slice43 : ScalarTangentTrace.Slice :=
  ⟨![(20759476102931335/549755813888 : ℚ), (58889496012520087/137438953472 : ℚ), (-467163387914299663/1099511627776 : ℚ)], ![⟨(-79366517417/1099511627776 : ℚ), (39683258683/549755813888 : ℚ)⟩, ⟨(-250191877929/549755813888 : ℚ), (62547969487/137438953472 : ℚ)⟩]⟩
def slice44 : ScalarTangentTrace.Slice :=
  ⟨![(19495850323113795/549755813888 : ℚ), (481071479956845715/1099511627776 : ℚ), (-511666498337595553/1099511627776 : ℚ)], ![⟨(-2505126629/34359738368 : ℚ), (80164052077/1099511627776 : ℚ)⟩, ⟨(-252647279903/549755813888 : ℚ), (126323639961/274877906944 : ℚ)⟩]⟩
def slice45 : ScalarTangentTrace.Slice :=
  ⟨![(8993979095664393/274877906944 : ℚ), (63221544443421613/137438953472 : ℚ), (-564458075828151781/1099511627776 : ℚ)], ![⟨(-81254102671/1099511627776 : ℚ), (20313525655/274877906944 : ℚ)⟩, ⟨(-512040339401/1099511627776 : ℚ), (256020169719/549755813888 : ℚ)⟩]⟩
def slice46 : ScalarTangentTrace.Slice :=
  ⟨![(32704924887844241/1099511627776 : ℚ), (67519746847892601/137438953472 : ℚ), (-628214538350977473/1099511627776 : ℚ)], ![⟨(-41372301903/549755813888 : ℚ), (41372301877/549755813888 : ℚ)⟩, ⟨(-521311488737/1099511627776 : ℚ), (260655744387/549755813888 : ℚ)⟩]⟩
def slice47 : ScalarTangentTrace.Slice :=
  ⟨![(14695013496179167/549755813888 : ℚ), (580526879522931335/1099511627776 : ℚ), (-705539174043581047/1099511627776 : ℚ)], ![⟨(-84799848591/1099511627776 : ℚ), (42399924269/549755813888 : ℚ)⟩, ⟨(-16691359733/34359738368 : ℚ), (534123511493/1099511627776 : ℚ)⟩]⟩
def slice48 : ScalarTangentTrace.Slice :=
  ⟨![(3275084241290179/137438953472 : ℚ), (624429311079119755/1099511627776 : ℚ), (-399562092630607485/549755813888 : ℚ)], ![⟨(-87643800015/1099511627776 : ℚ), (87643799961/1099511627776 : ℚ)⟩, ⟨(-551868174149/1099511627776 : ℚ), (275934087093/549755813888 : ℚ)⟩]⟩
def slice49 : ScalarTangentTrace.Slice :=
  ⟨![(23258540202424897/1099511627776 : ℚ), (335299024198647237/549755813888 : ℚ), (-455927218594776991/549755813888 : ℚ)], ![⟨(-91571520121/1099511627776 : ℚ), (91571520067/1099511627776 : ℚ)⟩, ⟨(-576394694701/1099511627776 : ℚ), (576394694737/1099511627776 : ℚ)⟩]⟩
def slice50 : ScalarTangentTrace.Slice :=
  ⟨![(20641504811956787/1099511627776 : ℚ), (359449626266567963/549755813888 : ℚ), (-523484872924735727/549755813888 : ℚ)], ![⟨(-12119321315/137438953472 : ℚ), (48477285233/549755813888 : ℚ)⟩, ⟨(-610024184911/1099511627776 : ℚ), (610024184947/1099511627776 : ℚ)⟩]⟩
def slice51 : ScalarTangentTrace.Slice :=
  ⟨![(18392684497988415/1099511627776 : ℚ), (385166434362490581/549755813888 : ℚ), (-1208534751044699933/1099511627776 : ℚ)], ![⟨(-52104591641/549755813888 : ℚ), (26052295807/274877906944 : ℚ)⟩, ⟨(-327672826705/549755813888 : ℚ), (327672826723/549755813888 : ℚ)⟩]⟩
def slice52 : ScalarTangentTrace.Slice :=
  ⟨![(8932101403580205/549755813888 : ℚ), (196163678886461987/274877906944 : ℚ), (-628101377319811853/549755813888 : ℚ)], ![⟨(-52871120237/549755813888 : ℚ), (105742240421/1099511627776 : ℚ)⟩, ⟨(-664989545227/1099511627776 : ℚ), (664989545263/1099511627776 : ℚ)⟩]⟩
def certs52 : List QuadraticTangentStepCertificate := []
def slices52 : List ScalarTangentTrace.Slice := []
theorem scalar_checked52 : ScalarTangentTrace.check slice52 certs52 slices52 = true := rfl
theorem integration_checked52 : QuadraticTangentTrace.check Leg4Tangent.Q3.state129 certs52 = true := rfl
def certs51 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step128 :: certs52
def slices51 : List ScalarTangentTrace.Slice := slice52 :: slices52
theorem inclusion51 (j : Fin 2) :
    ((slice51.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step128 j
      slice52.row slice51.row)).Included (slice52.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked51 : ScalarTangentTrace.check slice51 certs51 slices51 = true := by
  change (decide (∀ j, ((slice51.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step128 j slice52.row slice51.row)).Included
      (slice52.bounds j)) && ScalarTangentTrace.check slice52 certs52 slices52) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion51), scalar_checked52⟩
theorem integration_checked51 : QuadraticTangentTrace.check Leg4Tangent.Q3.state128 certs51 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step128_accepted integration_checked52
def certs50 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step127 :: certs51
def slices50 : List ScalarTangentTrace.Slice := slice51 :: slices51
theorem inclusion50 (j : Fin 2) :
    ((slice50.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step127 j
      slice51.row slice50.row)).Included (slice51.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked50 : ScalarTangentTrace.check slice50 certs50 slices50 = true := by
  change (decide (∀ j, ((slice50.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step127 j slice51.row slice50.row)).Included
      (slice51.bounds j)) && ScalarTangentTrace.check slice51 certs51 slices51) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion50), scalar_checked51⟩
theorem integration_checked50 : QuadraticTangentTrace.check Leg4Tangent.Q3.state127 certs50 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step127_accepted integration_checked51
def certs49 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step126 :: certs50
def slices49 : List ScalarTangentTrace.Slice := slice50 :: slices50
theorem inclusion49 (j : Fin 2) :
    ((slice49.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step126 j
      slice50.row slice49.row)).Included (slice50.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked49 : ScalarTangentTrace.check slice49 certs49 slices49 = true := by
  change (decide (∀ j, ((slice49.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step126 j slice50.row slice49.row)).Included
      (slice50.bounds j)) && ScalarTangentTrace.check slice50 certs50 slices50) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion49), scalar_checked50⟩
theorem integration_checked49 : QuadraticTangentTrace.check Leg4Tangent.Q3.state126 certs49 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step126_accepted integration_checked50
def certs48 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step125 :: certs49
def slices48 : List ScalarTangentTrace.Slice := slice49 :: slices49
theorem inclusion48 (j : Fin 2) :
    ((slice48.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step125 j
      slice49.row slice48.row)).Included (slice49.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked48 : ScalarTangentTrace.check slice48 certs48 slices48 = true := by
  change (decide (∀ j, ((slice48.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step125 j slice49.row slice48.row)).Included
      (slice49.bounds j)) && ScalarTangentTrace.check slice49 certs49 slices49) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion48), scalar_checked49⟩
theorem integration_checked48 : QuadraticTangentTrace.check Leg4Tangent.Q3.state125 certs48 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step125_accepted integration_checked49
def certs47 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step124 :: certs48
def slices47 : List ScalarTangentTrace.Slice := slice48 :: slices48
theorem inclusion47 (j : Fin 2) :
    ((slice47.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step124 j
      slice48.row slice47.row)).Included (slice48.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked47 : ScalarTangentTrace.check slice47 certs47 slices47 = true := by
  change (decide (∀ j, ((slice47.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step124 j slice48.row slice47.row)).Included
      (slice48.bounds j)) && ScalarTangentTrace.check slice48 certs48 slices48) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion47), scalar_checked48⟩
theorem integration_checked47 : QuadraticTangentTrace.check Leg4Tangent.Q3.state124 certs47 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step124_accepted integration_checked48
def certs46 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step123 :: certs47
def slices46 : List ScalarTangentTrace.Slice := slice47 :: slices47
theorem inclusion46 (j : Fin 2) :
    ((slice46.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step123 j
      slice47.row slice46.row)).Included (slice47.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked46 : ScalarTangentTrace.check slice46 certs46 slices46 = true := by
  change (decide (∀ j, ((slice46.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step123 j slice47.row slice46.row)).Included
      (slice47.bounds j)) && ScalarTangentTrace.check slice47 certs47 slices47) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion46), scalar_checked47⟩
theorem integration_checked46 : QuadraticTangentTrace.check Leg4Tangent.Q3.state123 certs46 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step123_accepted integration_checked47
def certs45 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step122 :: certs46
def slices45 : List ScalarTangentTrace.Slice := slice46 :: slices46
theorem inclusion45 (j : Fin 2) :
    ((slice45.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step122 j
      slice46.row slice45.row)).Included (slice46.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked45 : ScalarTangentTrace.check slice45 certs45 slices45 = true := by
  change (decide (∀ j, ((slice45.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step122 j slice46.row slice45.row)).Included
      (slice46.bounds j)) && ScalarTangentTrace.check slice46 certs46 slices46) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion45), scalar_checked46⟩
theorem integration_checked45 : QuadraticTangentTrace.check Leg4Tangent.Q3.state122 certs45 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step122_accepted integration_checked46
def certs44 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step121 :: certs45
def slices44 : List ScalarTangentTrace.Slice := slice45 :: slices45
theorem inclusion44 (j : Fin 2) :
    ((slice44.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step121 j
      slice45.row slice44.row)).Included (slice45.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked44 : ScalarTangentTrace.check slice44 certs44 slices44 = true := by
  change (decide (∀ j, ((slice44.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step121 j slice45.row slice44.row)).Included
      (slice45.bounds j)) && ScalarTangentTrace.check slice45 certs45 slices45) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion44), scalar_checked45⟩
theorem integration_checked44 : QuadraticTangentTrace.check Leg4Tangent.Q3.state121 certs44 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step121_accepted integration_checked45
def certs43 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step120 :: certs44
def slices43 : List ScalarTangentTrace.Slice := slice44 :: slices44
theorem inclusion43 (j : Fin 2) :
    ((slice43.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step120 j
      slice44.row slice43.row)).Included (slice44.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked43 : ScalarTangentTrace.check slice43 certs43 slices43 = true := by
  change (decide (∀ j, ((slice43.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step120 j slice44.row slice43.row)).Included
      (slice44.bounds j)) && ScalarTangentTrace.check slice44 certs44 slices44) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion43), scalar_checked44⟩
theorem integration_checked43 : QuadraticTangentTrace.check Leg4Tangent.Q3.state120 certs43 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step120_accepted integration_checked44
def certs42 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step119 :: certs43
def slices42 : List ScalarTangentTrace.Slice := slice43 :: slices43
theorem inclusion42 (j : Fin 2) :
    ((slice42.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step119 j
      slice43.row slice42.row)).Included (slice43.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked42 : ScalarTangentTrace.check slice42 certs42 slices42 = true := by
  change (decide (∀ j, ((slice42.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step119 j slice43.row slice42.row)).Included
      (slice43.bounds j)) && ScalarTangentTrace.check slice43 certs43 slices43) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion42), scalar_checked43⟩
theorem integration_checked42 : QuadraticTangentTrace.check Leg4Tangent.Q3.state119 certs42 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step119_accepted integration_checked43
def certs41 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step118 :: certs42
def slices41 : List ScalarTangentTrace.Slice := slice42 :: slices42
theorem inclusion41 (j : Fin 2) :
    ((slice41.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step118 j
      slice42.row slice41.row)).Included (slice42.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked41 : ScalarTangentTrace.check slice41 certs41 slices41 = true := by
  change (decide (∀ j, ((slice41.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step118 j slice42.row slice41.row)).Included
      (slice42.bounds j)) && ScalarTangentTrace.check slice42 certs42 slices42) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion41), scalar_checked42⟩
theorem integration_checked41 : QuadraticTangentTrace.check Leg4Tangent.Q3.state118 certs41 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step118_accepted integration_checked42
def certs40 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step117 :: certs41
def slices40 : List ScalarTangentTrace.Slice := slice41 :: slices41
theorem inclusion40 (j : Fin 2) :
    ((slice40.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step117 j
      slice41.row slice40.row)).Included (slice41.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked40 : ScalarTangentTrace.check slice40 certs40 slices40 = true := by
  change (decide (∀ j, ((slice40.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step117 j slice41.row slice40.row)).Included
      (slice41.bounds j)) && ScalarTangentTrace.check slice41 certs41 slices41) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion40), scalar_checked41⟩
theorem integration_checked40 : QuadraticTangentTrace.check Leg4Tangent.Q3.state117 certs40 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step117_accepted integration_checked41
def certs39 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step116 :: certs40
def slices39 : List ScalarTangentTrace.Slice := slice40 :: slices40
theorem inclusion39 (j : Fin 2) :
    ((slice39.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step116 j
      slice40.row slice39.row)).Included (slice40.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked39 : ScalarTangentTrace.check slice39 certs39 slices39 = true := by
  change (decide (∀ j, ((slice39.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step116 j slice40.row slice39.row)).Included
      (slice40.bounds j)) && ScalarTangentTrace.check slice40 certs40 slices40) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion39), scalar_checked40⟩
theorem integration_checked39 : QuadraticTangentTrace.check Leg4Tangent.Q3.state116 certs39 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step116_accepted integration_checked40
def certs38 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step115 :: certs39
def slices38 : List ScalarTangentTrace.Slice := slice39 :: slices39
theorem inclusion38 (j : Fin 2) :
    ((slice38.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step115 j
      slice39.row slice38.row)).Included (slice39.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked38 : ScalarTangentTrace.check slice38 certs38 slices38 = true := by
  change (decide (∀ j, ((slice38.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step115 j slice39.row slice38.row)).Included
      (slice39.bounds j)) && ScalarTangentTrace.check slice39 certs39 slices39) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion38), scalar_checked39⟩
theorem integration_checked38 : QuadraticTangentTrace.check Leg4Tangent.Q3.state115 certs38 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step115_accepted integration_checked39
def certs37 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step114 :: certs38
def slices37 : List ScalarTangentTrace.Slice := slice38 :: slices38
theorem inclusion37 (j : Fin 2) :
    ((slice37.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step114 j
      slice38.row slice37.row)).Included (slice38.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked37 : ScalarTangentTrace.check slice37 certs37 slices37 = true := by
  change (decide (∀ j, ((slice37.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step114 j slice38.row slice37.row)).Included
      (slice38.bounds j)) && ScalarTangentTrace.check slice38 certs38 slices38) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion37), scalar_checked38⟩
theorem integration_checked37 : QuadraticTangentTrace.check Leg4Tangent.Q3.state114 certs37 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step114_accepted integration_checked38
def certs36 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step113 :: certs37
def slices36 : List ScalarTangentTrace.Slice := slice37 :: slices37
theorem inclusion36 (j : Fin 2) :
    ((slice36.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step113 j
      slice37.row slice36.row)).Included (slice37.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked36 : ScalarTangentTrace.check slice36 certs36 slices36 = true := by
  change (decide (∀ j, ((slice36.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step113 j slice37.row slice36.row)).Included
      (slice37.bounds j)) && ScalarTangentTrace.check slice37 certs37 slices37) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion36), scalar_checked37⟩
theorem integration_checked36 : QuadraticTangentTrace.check Leg4Tangent.Q3.state113 certs36 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step113_accepted integration_checked37
def certs35 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step112 :: certs36
def slices35 : List ScalarTangentTrace.Slice := slice36 :: slices36
theorem inclusion35 (j : Fin 2) :
    ((slice35.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step112 j
      slice36.row slice35.row)).Included (slice36.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked35 : ScalarTangentTrace.check slice35 certs35 slices35 = true := by
  change (decide (∀ j, ((slice35.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step112 j slice36.row slice35.row)).Included
      (slice36.bounds j)) && ScalarTangentTrace.check slice36 certs36 slices36) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion35), scalar_checked36⟩
theorem integration_checked35 : QuadraticTangentTrace.check Leg4Tangent.Q3.state112 certs35 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step112_accepted integration_checked36
def certs34 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step111 :: certs35
def slices34 : List ScalarTangentTrace.Slice := slice35 :: slices35
theorem inclusion34 (j : Fin 2) :
    ((slice34.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step111 j
      slice35.row slice34.row)).Included (slice35.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked34 : ScalarTangentTrace.check slice34 certs34 slices34 = true := by
  change (decide (∀ j, ((slice34.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step111 j slice35.row slice34.row)).Included
      (slice35.bounds j)) && ScalarTangentTrace.check slice35 certs35 slices35) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion34), scalar_checked35⟩
theorem integration_checked34 : QuadraticTangentTrace.check Leg4Tangent.Q3.state111 certs34 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step111_accepted integration_checked35
def certs33 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step110 :: certs34
def slices33 : List ScalarTangentTrace.Slice := slice34 :: slices34
theorem inclusion33 (j : Fin 2) :
    ((slice33.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step110 j
      slice34.row slice33.row)).Included (slice34.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked33 : ScalarTangentTrace.check slice33 certs33 slices33 = true := by
  change (decide (∀ j, ((slice33.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step110 j slice34.row slice33.row)).Included
      (slice34.bounds j)) && ScalarTangentTrace.check slice34 certs34 slices34) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion33), scalar_checked34⟩
theorem integration_checked33 : QuadraticTangentTrace.check Leg4Tangent.Q3.state110 certs33 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step110_accepted integration_checked34
def certs32 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step109 :: certs33
def slices32 : List ScalarTangentTrace.Slice := slice33 :: slices33
theorem inclusion32 (j : Fin 2) :
    ((slice32.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step109 j
      slice33.row slice32.row)).Included (slice33.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked32 : ScalarTangentTrace.check slice32 certs32 slices32 = true := by
  change (decide (∀ j, ((slice32.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step109 j slice33.row slice32.row)).Included
      (slice33.bounds j)) && ScalarTangentTrace.check slice33 certs33 slices33) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion32), scalar_checked33⟩
theorem integration_checked32 : QuadraticTangentTrace.check Leg4Tangent.Q3.state109 certs32 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step109_accepted integration_checked33
def certs31 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step108 :: certs32
def slices31 : List ScalarTangentTrace.Slice := slice32 :: slices32
theorem inclusion31 (j : Fin 2) :
    ((slice31.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step108 j
      slice32.row slice31.row)).Included (slice32.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked31 : ScalarTangentTrace.check slice31 certs31 slices31 = true := by
  change (decide (∀ j, ((slice31.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step108 j slice32.row slice31.row)).Included
      (slice32.bounds j)) && ScalarTangentTrace.check slice32 certs32 slices32) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion31), scalar_checked32⟩
theorem integration_checked31 : QuadraticTangentTrace.check Leg4Tangent.Q3.state108 certs31 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step108_accepted integration_checked32
def certs30 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step107 :: certs31
def slices30 : List ScalarTangentTrace.Slice := slice31 :: slices31
theorem inclusion30 (j : Fin 2) :
    ((slice30.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step107 j
      slice31.row slice30.row)).Included (slice31.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked30 : ScalarTangentTrace.check slice30 certs30 slices30 = true := by
  change (decide (∀ j, ((slice30.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step107 j slice31.row slice30.row)).Included
      (slice31.bounds j)) && ScalarTangentTrace.check slice31 certs31 slices31) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion30), scalar_checked31⟩
theorem integration_checked30 : QuadraticTangentTrace.check Leg4Tangent.Q3.state107 certs30 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step107_accepted integration_checked31
def certs29 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step106 :: certs30
def slices29 : List ScalarTangentTrace.Slice := slice30 :: slices30
theorem inclusion29 (j : Fin 2) :
    ((slice29.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step106 j
      slice30.row slice29.row)).Included (slice30.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked29 : ScalarTangentTrace.check slice29 certs29 slices29 = true := by
  change (decide (∀ j, ((slice29.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step106 j slice30.row slice29.row)).Included
      (slice30.bounds j)) && ScalarTangentTrace.check slice30 certs30 slices30) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion29), scalar_checked30⟩
theorem integration_checked29 : QuadraticTangentTrace.check Leg4Tangent.Q3.state106 certs29 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step106_accepted integration_checked30
def certs28 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step105 :: certs29
def slices28 : List ScalarTangentTrace.Slice := slice29 :: slices29
theorem inclusion28 (j : Fin 2) :
    ((slice28.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step105 j
      slice29.row slice28.row)).Included (slice29.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked28 : ScalarTangentTrace.check slice28 certs28 slices28 = true := by
  change (decide (∀ j, ((slice28.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step105 j slice29.row slice28.row)).Included
      (slice29.bounds j)) && ScalarTangentTrace.check slice29 certs29 slices29) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion28), scalar_checked29⟩
theorem integration_checked28 : QuadraticTangentTrace.check Leg4Tangent.Q3.state105 certs28 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step105_accepted integration_checked29
def certs27 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step104 :: certs28
def slices27 : List ScalarTangentTrace.Slice := slice28 :: slices28
theorem inclusion27 (j : Fin 2) :
    ((slice27.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step104 j
      slice28.row slice27.row)).Included (slice28.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked27 : ScalarTangentTrace.check slice27 certs27 slices27 = true := by
  change (decide (∀ j, ((slice27.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step104 j slice28.row slice27.row)).Included
      (slice28.bounds j)) && ScalarTangentTrace.check slice28 certs28 slices28) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion27), scalar_checked28⟩
theorem integration_checked27 : QuadraticTangentTrace.check Leg4Tangent.Q3.state104 certs27 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step104_accepted integration_checked28
def certs26 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step103 :: certs27
def slices26 : List ScalarTangentTrace.Slice := slice27 :: slices27
theorem inclusion26 (j : Fin 2) :
    ((slice26.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step103 j
      slice27.row slice26.row)).Included (slice27.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked26 : ScalarTangentTrace.check slice26 certs26 slices26 = true := by
  change (decide (∀ j, ((slice26.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step103 j slice27.row slice26.row)).Included
      (slice27.bounds j)) && ScalarTangentTrace.check slice27 certs27 slices27) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion26), scalar_checked27⟩
theorem integration_checked26 : QuadraticTangentTrace.check Leg4Tangent.Q3.state103 certs26 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step103_accepted integration_checked27
def certs25 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step102 :: certs26
def slices25 : List ScalarTangentTrace.Slice := slice26 :: slices26
theorem inclusion25 (j : Fin 2) :
    ((slice25.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step102 j
      slice26.row slice25.row)).Included (slice26.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked25 : ScalarTangentTrace.check slice25 certs25 slices25 = true := by
  change (decide (∀ j, ((slice25.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step102 j slice26.row slice25.row)).Included
      (slice26.bounds j)) && ScalarTangentTrace.check slice26 certs26 slices26) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion25), scalar_checked26⟩
theorem integration_checked25 : QuadraticTangentTrace.check Leg4Tangent.Q3.state102 certs25 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step102_accepted integration_checked26
def certs24 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step101 :: certs25
def slices24 : List ScalarTangentTrace.Slice := slice25 :: slices25
theorem inclusion24 (j : Fin 2) :
    ((slice24.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step101 j
      slice25.row slice24.row)).Included (slice25.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked24 : ScalarTangentTrace.check slice24 certs24 slices24 = true := by
  change (decide (∀ j, ((slice24.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step101 j slice25.row slice24.row)).Included
      (slice25.bounds j)) && ScalarTangentTrace.check slice25 certs25 slices25) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion24), scalar_checked25⟩
theorem integration_checked24 : QuadraticTangentTrace.check Leg4Tangent.Q3.state101 certs24 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step101_accepted integration_checked25
def certs23 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step100 :: certs24
def slices23 : List ScalarTangentTrace.Slice := slice24 :: slices24
theorem inclusion23 (j : Fin 2) :
    ((slice23.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step100 j
      slice24.row slice23.row)).Included (slice24.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked23 : ScalarTangentTrace.check slice23 certs23 slices23 = true := by
  change (decide (∀ j, ((slice23.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step100 j slice24.row slice23.row)).Included
      (slice24.bounds j)) && ScalarTangentTrace.check slice24 certs24 slices24) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion23), scalar_checked24⟩
theorem integration_checked23 : QuadraticTangentTrace.check Leg4Tangent.Q3.state100 certs23 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step100_accepted integration_checked24
def certs22 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step99 :: certs23
def slices22 : List ScalarTangentTrace.Slice := slice23 :: slices23
theorem inclusion22 (j : Fin 2) :
    ((slice22.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step99 j
      slice23.row slice22.row)).Included (slice23.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked22 : ScalarTangentTrace.check slice22 certs22 slices22 = true := by
  change (decide (∀ j, ((slice22.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step99 j slice23.row slice22.row)).Included
      (slice23.bounds j)) && ScalarTangentTrace.check slice23 certs23 slices23) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion22), scalar_checked23⟩
theorem integration_checked22 : QuadraticTangentTrace.check Leg4Tangent.Q3.state99 certs22 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step99_accepted integration_checked23
def certs21 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step98 :: certs22
def slices21 : List ScalarTangentTrace.Slice := slice22 :: slices22
theorem inclusion21 (j : Fin 2) :
    ((slice21.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step98 j
      slice22.row slice21.row)).Included (slice22.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked21 : ScalarTangentTrace.check slice21 certs21 slices21 = true := by
  change (decide (∀ j, ((slice21.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step98 j slice22.row slice21.row)).Included
      (slice22.bounds j)) && ScalarTangentTrace.check slice22 certs22 slices22) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion21), scalar_checked22⟩
theorem integration_checked21 : QuadraticTangentTrace.check Leg4Tangent.Q3.state98 certs21 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step98_accepted integration_checked22
def certs20 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step97 :: certs21
def slices20 : List ScalarTangentTrace.Slice := slice21 :: slices21
theorem inclusion20 (j : Fin 2) :
    ((slice20.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step97 j
      slice21.row slice20.row)).Included (slice21.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked20 : ScalarTangentTrace.check slice20 certs20 slices20 = true := by
  change (decide (∀ j, ((slice20.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step97 j slice21.row slice20.row)).Included
      (slice21.bounds j)) && ScalarTangentTrace.check slice21 certs21 slices21) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion20), scalar_checked21⟩
theorem integration_checked20 : QuadraticTangentTrace.check Leg4Tangent.Q3.state97 certs20 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step97_accepted integration_checked21
def certs19 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step96 :: certs20
def slices19 : List ScalarTangentTrace.Slice := slice20 :: slices20
theorem inclusion19 (j : Fin 2) :
    ((slice19.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step96 j
      slice20.row slice19.row)).Included (slice20.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked19 : ScalarTangentTrace.check slice19 certs19 slices19 = true := by
  change (decide (∀ j, ((slice19.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step96 j slice20.row slice19.row)).Included
      (slice20.bounds j)) && ScalarTangentTrace.check slice20 certs20 slices20) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion19), scalar_checked20⟩
theorem integration_checked19 : QuadraticTangentTrace.check Leg4Tangent.Q3.state96 certs19 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step96_accepted integration_checked20
def certs18 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step95 :: certs19
def slices18 : List ScalarTangentTrace.Slice := slice19 :: slices19
theorem inclusion18 (j : Fin 2) :
    ((slice18.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step95 j
      slice19.row slice18.row)).Included (slice19.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked18 : ScalarTangentTrace.check slice18 certs18 slices18 = true := by
  change (decide (∀ j, ((slice18.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step95 j slice19.row slice18.row)).Included
      (slice19.bounds j)) && ScalarTangentTrace.check slice19 certs19 slices19) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion18), scalar_checked19⟩
theorem integration_checked18 : QuadraticTangentTrace.check Leg4Tangent.Q3.state95 certs18 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step95_accepted integration_checked19
def certs17 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step94 :: certs18
def slices17 : List ScalarTangentTrace.Slice := slice18 :: slices18
theorem inclusion17 (j : Fin 2) :
    ((slice17.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step94 j
      slice18.row slice17.row)).Included (slice18.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked17 : ScalarTangentTrace.check slice17 certs17 slices17 = true := by
  change (decide (∀ j, ((slice17.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step94 j slice18.row slice17.row)).Included
      (slice18.bounds j)) && ScalarTangentTrace.check slice18 certs18 slices18) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion17), scalar_checked18⟩
theorem integration_checked17 : QuadraticTangentTrace.check Leg4Tangent.Q3.state94 certs17 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step94_accepted integration_checked18
def certs16 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step93 :: certs17
def slices16 : List ScalarTangentTrace.Slice := slice17 :: slices17
theorem inclusion16 (j : Fin 2) :
    ((slice16.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step93 j
      slice17.row slice16.row)).Included (slice17.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked16 : ScalarTangentTrace.check slice16 certs16 slices16 = true := by
  change (decide (∀ j, ((slice16.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step93 j slice17.row slice16.row)).Included
      (slice17.bounds j)) && ScalarTangentTrace.check slice17 certs17 slices17) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion16), scalar_checked17⟩
theorem integration_checked16 : QuadraticTangentTrace.check Leg4Tangent.Q3.state93 certs16 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step93_accepted integration_checked17
def certs15 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step92 :: certs16
def slices15 : List ScalarTangentTrace.Slice := slice16 :: slices16
theorem inclusion15 (j : Fin 2) :
    ((slice15.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step92 j
      slice16.row slice15.row)).Included (slice16.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := by
  change (decide (∀ j, ((slice15.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step92 j slice16.row slice15.row)).Included
      (slice16.bounds j)) && ScalarTangentTrace.check slice16 certs16 slices16) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion15), scalar_checked16⟩
theorem integration_checked15 : QuadraticTangentTrace.check Leg4Tangent.Q3.state92 certs15 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step92_accepted integration_checked16
def certs14 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step91 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step91 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step91 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check Leg4Tangent.Q3.state91 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step91_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step90 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step90 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step90 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg4Tangent.Q3.state90 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step90_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step89 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step89 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step89 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg4Tangent.Q3.state89 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step89_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step88 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step88 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step88 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg4Tangent.Q3.state88 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step88_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step87 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step87 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step87 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg4Tangent.Q3.state87 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step87_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step86 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step86 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step86 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg4Tangent.Q3.state86 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step86_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step85 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step85 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step85 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg4Tangent.Q3.state85 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step85_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step84 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step84 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step84 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg4Tangent.Q3.state84 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step84_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step83 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step83 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step83 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg4Tangent.Q3.state83 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step83_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step82 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step82 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step82 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg4Tangent.Q3.state82 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step82_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step81 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step81 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step81 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg4Tangent.Q3.state81 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step81_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step80 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step80 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step80 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg4Tangent.Q3.state80 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step80_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step79 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step79 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step79 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg4Tangent.Q3.state79 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step79_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step78 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step78 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step78 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg4Tangent.Q3.state78 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step78_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg4Tangent.Q3.step77 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q3.step77 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q3.step77 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg4Tangent.Q3.state77 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q3.step77_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg4Tangent.Q3.state77.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg4Tangent.Q3.state77 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg4Tangent.Q3.state77.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg4ProjectedModels.before 3).take 77
theorem split_before : earlyTrace ++ certs0 = Leg4ProjectedModels.before 3 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg4ProjectedModels.initial 3) earlyTrace = Leg4Tangent.Q3.state77 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg4Tangent.Q3.state77 certs0 = (Leg4ProjectedModels.step 3).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg4ProjectedModels.before_elapsed 3
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 3 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice52.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 3)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg4ProjectedModels.step 3).input (terminal 3 0)
      (slice52.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 3).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 3).chart v) (SectionLegWindow.sourceDirection 4 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg4ProjectedModels.initial 3) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg4ProjectedModels.before_checked 3) 77)
    (Leg4ProjectedModels.initial_represents 3 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg4Tangent.Q3.state77 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(-6010561208837/549755813888 : ℚ), (-5386789173123/549755813888 : ℚ)⟩, ⟨(-1549726003853/274877906944 : ℚ), (-657660735127/549755813888 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice52.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg4ProjectedModels.model 3).scalarEntry 12 positionTilt rowTilt (terminal 3)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg4ProjectedModels.model 3).scalarEntry 12 positionTilt rowTilt (terminal 3)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg4ProjectedModels.model 3).entry 12 positionTilt rowTilt (terminal 3)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow4.mapDerivative (SourceGrid.cell grid (quarter 3)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg4ProjectedModels.model 3).scalarEntry_mem 12 positionTilt rowTilt (terminal 3)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg4ProjectedModels.model 3).entry_mem 12 positionTilt rowTilt (terminal 3) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg4ScalarQuarter3
