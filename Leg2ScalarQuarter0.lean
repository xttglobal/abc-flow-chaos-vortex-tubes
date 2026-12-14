/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg2ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg2ScalarQuarter0
open Set Leg2 Leg2ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-1326015908646597/137438953472 : ℚ), (-663186095497439163/1099511627776 : ℚ), (-398988816405480281/549755813888 : ℚ)], ![⟨(-94215467311/1099511627776 : ℚ), (94215467323/1099511627776 : ℚ)⟩, ⟨(-182641957837/274877906944 : ℚ), (730567831345/1099511627776 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-11009027319873041/1099511627776 : ℚ), (-674213569558965809/1099511627776 : ℚ), (-110983319562616509/137438953472 : ℚ)], ![⟨(-192198515/2147483648 : ℚ), (24601409923/274877906944 : ℚ)⟩, ⟨(-754927729871/1099511627776 : ℚ), (188731932467/274877906944 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-5845962575927031/549755813888 : ℚ), (-300206528777565751/549755813888 : ℚ), (-496580477948891703/549755813888 : ℚ)], ![⟨(-102981567955/1099511627776 : ℚ), (102981567967/1099511627776 : ℚ)⟩, ⟨(-97630237935/137438953472 : ℚ), (195260475869/274877906944 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-6331260936285633/549755813888 : ℚ), (-263336183116284013/549755813888 : ℚ), (-1094375096632714075/1099511627776 : ℚ)], ![⟨(-107563982813/1099511627776 : ℚ), (13445497853/137438953472 : ℚ)⟩, ⟨(-806865604921/1099511627776 : ℚ), (806865604917/1099511627776 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-6964114800501749/549755813888 : ℚ), (-478911703851250837/1099511627776 : ℚ), (-36301054308745773/34359738368 : ℚ)], ![⟨(-111709743939/1099511627776 : ℚ), (111709743951/1099511627776 : ℚ)⟩, ⟨(-830051981301/1099511627776 : ℚ), (415025990649/549755813888 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-15497375147702173/1099511627776 : ℚ), (-447461223011950933/1099511627776 : ℚ), (-1085871171267286789/1099511627776 : ℚ)], ![⟨(-57587017207/549755813888 : ℚ), (115174034425/1099511627776 : ℚ)⟩, ⟨(-849358977793/1099511627776 : ℚ), (424679488895/549755813888 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-2172207370600543/137438953472 : ℚ), (-213463305067972257/549755813888 : ℚ), (-998221080238349433/1099511627776 : ℚ)], ![⟨(-117901404491/1099511627776 : ℚ), (58950702251/549755813888 : ℚ)⟩, ⟨(-216138526017/274877906944 : ℚ), (864554104065/1099511627776 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-19573673819284551/1099511627776 : ℚ), (-207028344557002419/549755813888 : ℚ), (-900422452139737179/1099511627776 : ℚ)], ![⟨(-119959600015/1099511627776 : ℚ), (59979800013/549755813888 : ℚ)⟩, ⟨(-876045828015/1099511627776 : ℚ), (219011457003/274877906944 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-22083257888117849/1099511627776 : ℚ), (-406758430729442797/1099511627776 : ℚ), (-387009984930043713/549755813888 : ℚ)], ![⟨(-121470297879/1099511627776 : ℚ), (60735148945/549755813888 : ℚ)⟩, ⟨(-442257707299/549755813888 : ℚ), (884515414595/1099511627776 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-24892466470065843/1099511627776 : ℚ), (-100899475340361875/274877906944 : ℚ), (-320962552042718705/549755813888 : ℚ)], ![⟨(-61281013315/549755813888 : ℚ), (122562026641/1099511627776 : ℚ)⟩, ⟨(-55666944323/68719476736 : ℚ), (890671109165/1099511627776 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-27969064164687723/1099511627776 : ℚ), (-201769321208399867/549755813888 : ℚ), (-515457043632944351/1099511627776 : ℚ)], ![⟨(-30836714163/274877906944 : ℚ), (123346856663/1099511627776 : ℚ)⟩, ⟨(-447563916877/549755813888 : ℚ), (895127833751/1099511627776 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-31254768399409855/1099511627776 : ℚ), (-202912028260128335/549755813888 : ℚ), (-395458228510396109/1099511627776 : ℚ)], ![⟨(-123913838805/1099511627776 : ℚ), (3872307463/34359738368 : ℚ)⟩, ⟨(-898374648555/1099511627776 : ℚ), (112296831069/137438953472 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-2166070946642275/68719476736 : ℚ), (-204990781915458139/549755813888 : ℚ), (-140996668081495765/549755813888 : ℚ)], ![⟨(-124328806309/1099511627776 : ℚ), (7770550395/68719476736 : ℚ)⟩, ⟨(-450387017155/549755813888 : ℚ), (900774034307/1099511627776 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-9510758123016989/274877906944 : ℚ), (-207983156295937911/549755813888 : ℚ), (-174436406709048269/1099511627776 : ℚ)], ![⟨(-124638606869/1099511627776 : ℚ), (3894956465/34359738368 : ℚ)⟩, ⟨(-902584994167/1099511627776 : ℚ), (902584994163/1099511627776 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(-2577309031011655/68719476736 : ℚ), (-424483838417602905/1099511627776 : ℚ), (-71527248348504929/1099511627776 : ℚ)], ![⟨(-124879206367/1099511627776 : ℚ), (62439603189/549755813888 : ℚ)⟩, ⟨(-903989111595/1099511627776 : ℚ), (451994555795/549755813888 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(-11007072403401571/274877906944 : ℚ), (-109382810747398451/274877906944 : ℚ), (14321727385880451/549755813888 : ℚ)], ![⟨(-125109354271/1099511627776 : ℚ), (62554677141/549755813888 : ℚ)⟩, ⟨(-905317595375/1099511627776 : ℚ), (452658797685/549755813888 : ℚ)⟩]⟩
def slice16 : ScalarTangentTrace.Slice :=
  ⟨![(-46191387206599249/1099511627776 : ℚ), (-229588687935251865/549755813888 : ℚ), (16092765117948457/137438953472 : ℚ)], ![⟨(-125347195273/1099511627776 : ℚ), (31336798821/274877906944 : ℚ)⟩, ⟨(-453347341387/549755813888 : ℚ), (906694682769/1099511627776 : ℚ)⟩]⟩
def slice17 : ScalarTangentTrace.Slice :=
  ⟨![(-47518431406954115/1099511627776 : ℚ), (-121243175578923/268435456 : ℚ), (29052543838715301/137438953472 : ℚ)], ![⟨(-125605227705/1099511627776 : ℚ), (31401306929/274877906944 : ℚ)⟩, ⟨(-908192028925/1099511627776 : ℚ), (113524003615/137438953472 : ℚ)⟩]⟩
def slice18 : ScalarTangentTrace.Slice :=
  ⟨![(-47859786828255559/1099511627776 : ℚ), (-531632666105897017/1099511627776 : ℚ), (344721234716746607/1099511627776 : ℚ)], ![⟨(-125894771665/1099511627776 : ℚ), (31473692919/274877906944 : ℚ)⟩, ⟨(-454937106863/549755813888 : ℚ), (454937106861/549755813888 : ℚ)⟩]⟩
def slice19 : ScalarTangentTrace.Slice :=
  ⟨![(-47159646816988395/1099511627776 : ℚ), (-29974382004029097/68719476736 : ℚ), (392363714225238085/1099511627776 : ℚ)], ![⟨(-63111699341/549755813888 : ℚ), (126223398693/1099511627776 : ℚ)⟩, ⟨(-227948952333/274877906944 : ℚ), (56987238083/68719476736 : ℚ)⟩]⟩
def slice20 : ScalarTangentTrace.Slice :=
  ⟨![(-45473249795807335/1099511627776 : ℚ), (-460706405568447283/1099511627776 : ℚ), (431479281235067827/1099511627776 : ℚ)], ![⟨(-63310417493/549755813888 : ℚ), (126620834997/1099511627776 : ℚ)⟩, ⟨(-914328200021/1099511627776 : ℚ), (914328200017/1099511627776 : ℚ)⟩]⟩
def slice21 : ScalarTangentTrace.Slice :=
  ⟨![(-5369702383400989/137438953472 : ℚ), (-29059081895784925/68719476736 : ℚ), (474239910803975587/1099511627776 : ℚ)], ![⟨(-127158542819/1099511627776 : ℚ), (63579271415/549755813888 : ℚ)⟩, ⟨(-458888320341/549755813888 : ℚ), (458888320339/549755813888 : ℚ)⟩]⟩
def slice22 : ScalarTangentTrace.Slice :=
  ⟨![(-39838905597484827/1099511627776 : ℚ), (-485266408753277081/1099511627776 : ℚ), (523988014055049761/1099511627776 : ℚ)], ![⟨(-63946758921/549755813888 : ℚ), (127893517853/1099511627776 : ℚ)⟩, ⟨(-922518575011/1099511627776 : ℚ), (922518575007/1099511627776 : ℚ)⟩]⟩
def slice23 : ScalarTangentTrace.Slice :=
  ⟨![(-9092224979270099/274877906944 : ℚ), (-516390749549073123/1099511627776 : ℚ), (18233094735650151/34359738368 : ℚ)], ![⟨(-128899183121/1099511627776 : ℚ), (32224795783/274877906944 : ℚ)⟩, ⟨(-464522446477/549755813888 : ℚ), (464522446475/549755813888 : ℚ)⟩]⟩
def slice24 : ScalarTangentTrace.Slice :=
  ⟨![(-32785389658546763/1099511627776 : ℚ), (-34649790913186849/68719476736 : ℚ), (327597880090825381/549755813888 : ℚ)], ![⟨(-130282999129/1099511627776 : ℚ), (130282999141/1099511627776 : ℚ)⟩, ⟨(-938057122065/1099511627776 : ℚ), (938057122061/1099511627776 : ℚ)⟩]⟩
def slice25 : ScalarTangentTrace.Slice :=
  ⟨![(-14642983828796289/549755813888 : ℚ), (-596585250101178687/1099511627776 : ℚ), (741759631834708739/1099511627776 : ℚ)], ![⟨(-16524997309/137438953472 : ℚ), (33049994621/274877906944 : ℚ)⟩, ⟨(-950553565551/1099511627776 : ℚ), (475276782773/549755813888 : ℚ)⟩]⟩
def slice26 : ScalarTangentTrace.Slice :=
  ⟨![(-13008694077889297/549755813888 : ℚ), (-320704948124439895/549755813888 : ℚ), (211463957352444553/274877906944 : ℚ)], ![⟨(-67425263893/549755813888 : ℚ), (67425263899/549755813888 : ℚ)⟩, ⟨(-967850868879/1099511627776 : ℚ), (483925434437/549755813888 : ℚ)⟩]⟩
def slice27 : ScalarTangentTrace.Slice :=
  ⟨![(-11538566607436437/549755813888 : ℚ), (-86053185496229431/137438953472 : ℚ), (970477160252567593/1099511627776 : ℚ)], ![⟨(-34623409781/274877906944 : ℚ), (138493639137/1099511627776 : ℚ)⟩, ⟨(-991648230697/1099511627776 : ℚ), (991648230693/1099511627776 : ℚ)⟩]⟩
def slice28 : ScalarTangentTrace.Slice :=
  ⟨![(-5130490268278033/274877906944 : ℚ), (-184569441336280027/274877906944 : ℚ), (559630505951737869/549755813888 : ℚ)], ![⟨(-143431788295/1099511627776 : ℚ), (143431788309/1099511627776 : ℚ)⟩, ⟨(-511964294697/549755813888 : ℚ), (255982147347/274877906944 : ℚ)⟩]⟩
def slice29 : ScalarTangentTrace.Slice :=
  ⟨![(-19149625165456109/1099511627776 : ℚ), (-771198721717545677/1099511627776 : ℚ), (306333876132628345/274877906944 : ℚ)], ![⟨(-73256592393/549755813888 : ℚ), (146513184801/1099511627776 : ℚ)⟩, ⟨(-522075910937/549755813888 : ℚ), (261037955467/274877906944 : ℚ)⟩]⟩
def certs29 : List QuadraticTangentStepCertificate := []
def slices29 : List ScalarTangentTrace.Slice := []
theorem scalar_checked29 : ScalarTangentTrace.check slice29 certs29 slices29 = true := rfl
theorem integration_checked29 : QuadraticTangentTrace.check Leg2Tangent.Q0.state127 certs29 = true := rfl
def certs28 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step126 :: certs29
def slices28 : List ScalarTangentTrace.Slice := slice29 :: slices29
theorem inclusion28 (j : Fin 2) :
    ((slice28.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step126 j
      slice29.row slice28.row)).Included (slice29.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked28 : ScalarTangentTrace.check slice28 certs28 slices28 = true := by
  change (decide (∀ j, ((slice28.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step126 j slice29.row slice28.row)).Included
      (slice29.bounds j)) && ScalarTangentTrace.check slice29 certs29 slices29) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion28), scalar_checked29⟩
theorem integration_checked28 : QuadraticTangentTrace.check Leg2Tangent.Q0.state126 certs28 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step126_accepted integration_checked29
def certs27 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step125 :: certs28
def slices27 : List ScalarTangentTrace.Slice := slice28 :: slices28
theorem inclusion27 (j : Fin 2) :
    ((slice27.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step125 j
      slice28.row slice27.row)).Included (slice28.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked27 : ScalarTangentTrace.check slice27 certs27 slices27 = true := by
  change (decide (∀ j, ((slice27.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step125 j slice28.row slice27.row)).Included
      (slice28.bounds j)) && ScalarTangentTrace.check slice28 certs28 slices28) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion27), scalar_checked28⟩
theorem integration_checked27 : QuadraticTangentTrace.check Leg2Tangent.Q0.state125 certs27 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step125_accepted integration_checked28
def certs26 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step124 :: certs27
def slices26 : List ScalarTangentTrace.Slice := slice27 :: slices27
theorem inclusion26 (j : Fin 2) :
    ((slice26.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step124 j
      slice27.row slice26.row)).Included (slice27.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked26 : ScalarTangentTrace.check slice26 certs26 slices26 = true := by
  change (decide (∀ j, ((slice26.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step124 j slice27.row slice26.row)).Included
      (slice27.bounds j)) && ScalarTangentTrace.check slice27 certs27 slices27) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion26), scalar_checked27⟩
theorem integration_checked26 : QuadraticTangentTrace.check Leg2Tangent.Q0.state124 certs26 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step124_accepted integration_checked27
def certs25 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step123 :: certs26
def slices25 : List ScalarTangentTrace.Slice := slice26 :: slices26
theorem inclusion25 (j : Fin 2) :
    ((slice25.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step123 j
      slice26.row slice25.row)).Included (slice26.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked25 : ScalarTangentTrace.check slice25 certs25 slices25 = true := by
  change (decide (∀ j, ((slice25.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step123 j slice26.row slice25.row)).Included
      (slice26.bounds j)) && ScalarTangentTrace.check slice26 certs26 slices26) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion25), scalar_checked26⟩
theorem integration_checked25 : QuadraticTangentTrace.check Leg2Tangent.Q0.state123 certs25 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step123_accepted integration_checked26
def certs24 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step122 :: certs25
def slices24 : List ScalarTangentTrace.Slice := slice25 :: slices25
theorem inclusion24 (j : Fin 2) :
    ((slice24.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step122 j
      slice25.row slice24.row)).Included (slice25.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked24 : ScalarTangentTrace.check slice24 certs24 slices24 = true := by
  change (decide (∀ j, ((slice24.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step122 j slice25.row slice24.row)).Included
      (slice25.bounds j)) && ScalarTangentTrace.check slice25 certs25 slices25) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion24), scalar_checked25⟩
theorem integration_checked24 : QuadraticTangentTrace.check Leg2Tangent.Q0.state122 certs24 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step122_accepted integration_checked25
def certs23 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step121 :: certs24
def slices23 : List ScalarTangentTrace.Slice := slice24 :: slices24
theorem inclusion23 (j : Fin 2) :
    ((slice23.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step121 j
      slice24.row slice23.row)).Included (slice24.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked23 : ScalarTangentTrace.check slice23 certs23 slices23 = true := by
  change (decide (∀ j, ((slice23.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step121 j slice24.row slice23.row)).Included
      (slice24.bounds j)) && ScalarTangentTrace.check slice24 certs24 slices24) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion23), scalar_checked24⟩
theorem integration_checked23 : QuadraticTangentTrace.check Leg2Tangent.Q0.state121 certs23 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step121_accepted integration_checked24
def certs22 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step120 :: certs23
def slices22 : List ScalarTangentTrace.Slice := slice23 :: slices23
theorem inclusion22 (j : Fin 2) :
    ((slice22.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step120 j
      slice23.row slice22.row)).Included (slice23.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked22 : ScalarTangentTrace.check slice22 certs22 slices22 = true := by
  change (decide (∀ j, ((slice22.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step120 j slice23.row slice22.row)).Included
      (slice23.bounds j)) && ScalarTangentTrace.check slice23 certs23 slices23) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion22), scalar_checked23⟩
theorem integration_checked22 : QuadraticTangentTrace.check Leg2Tangent.Q0.state120 certs22 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step120_accepted integration_checked23
def certs21 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step119 :: certs22
def slices21 : List ScalarTangentTrace.Slice := slice22 :: slices22
theorem inclusion21 (j : Fin 2) :
    ((slice21.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step119 j
      slice22.row slice21.row)).Included (slice22.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked21 : ScalarTangentTrace.check slice21 certs21 slices21 = true := by
  change (decide (∀ j, ((slice21.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step119 j slice22.row slice21.row)).Included
      (slice22.bounds j)) && ScalarTangentTrace.check slice22 certs22 slices22) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion21), scalar_checked22⟩
theorem integration_checked21 : QuadraticTangentTrace.check Leg2Tangent.Q0.state119 certs21 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step119_accepted integration_checked22
def certs20 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step118 :: certs21
def slices20 : List ScalarTangentTrace.Slice := slice21 :: slices21
theorem inclusion20 (j : Fin 2) :
    ((slice20.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step118 j
      slice21.row slice20.row)).Included (slice21.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked20 : ScalarTangentTrace.check slice20 certs20 slices20 = true := by
  change (decide (∀ j, ((slice20.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step118 j slice21.row slice20.row)).Included
      (slice21.bounds j)) && ScalarTangentTrace.check slice21 certs21 slices21) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion20), scalar_checked21⟩
theorem integration_checked20 : QuadraticTangentTrace.check Leg2Tangent.Q0.state118 certs20 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step118_accepted integration_checked21
def certs19 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step117 :: certs20
def slices19 : List ScalarTangentTrace.Slice := slice20 :: slices20
theorem inclusion19 (j : Fin 2) :
    ((slice19.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step117 j
      slice20.row slice19.row)).Included (slice20.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked19 : ScalarTangentTrace.check slice19 certs19 slices19 = true := by
  change (decide (∀ j, ((slice19.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step117 j slice20.row slice19.row)).Included
      (slice20.bounds j)) && ScalarTangentTrace.check slice20 certs20 slices20) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion19), scalar_checked20⟩
theorem integration_checked19 : QuadraticTangentTrace.check Leg2Tangent.Q0.state117 certs19 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step117_accepted integration_checked20
def certs18 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step116 :: certs19
def slices18 : List ScalarTangentTrace.Slice := slice19 :: slices19
theorem inclusion18 (j : Fin 2) :
    ((slice18.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step116 j
      slice19.row slice18.row)).Included (slice19.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked18 : ScalarTangentTrace.check slice18 certs18 slices18 = true := by
  change (decide (∀ j, ((slice18.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step116 j slice19.row slice18.row)).Included
      (slice19.bounds j)) && ScalarTangentTrace.check slice19 certs19 slices19) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion18), scalar_checked19⟩
theorem integration_checked18 : QuadraticTangentTrace.check Leg2Tangent.Q0.state116 certs18 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step116_accepted integration_checked19
def certs17 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step115 :: certs18
def slices17 : List ScalarTangentTrace.Slice := slice18 :: slices18
theorem inclusion17 (j : Fin 2) :
    ((slice17.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step115 j
      slice18.row slice17.row)).Included (slice18.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked17 : ScalarTangentTrace.check slice17 certs17 slices17 = true := by
  change (decide (∀ j, ((slice17.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step115 j slice18.row slice17.row)).Included
      (slice18.bounds j)) && ScalarTangentTrace.check slice18 certs18 slices18) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion17), scalar_checked18⟩
theorem integration_checked17 : QuadraticTangentTrace.check Leg2Tangent.Q0.state115 certs17 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step115_accepted integration_checked18
def certs16 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step114 :: certs17
def slices16 : List ScalarTangentTrace.Slice := slice17 :: slices17
theorem inclusion16 (j : Fin 2) :
    ((slice16.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step114 j
      slice17.row slice16.row)).Included (slice17.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked16 : ScalarTangentTrace.check slice16 certs16 slices16 = true := by
  change (decide (∀ j, ((slice16.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step114 j slice17.row slice16.row)).Included
      (slice17.bounds j)) && ScalarTangentTrace.check slice17 certs17 slices17) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion16), scalar_checked17⟩
theorem integration_checked16 : QuadraticTangentTrace.check Leg2Tangent.Q0.state114 certs16 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step114_accepted integration_checked17
def certs15 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step113 :: certs16
def slices15 : List ScalarTangentTrace.Slice := slice16 :: slices16
theorem inclusion15 (j : Fin 2) :
    ((slice15.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step113 j
      slice16.row slice15.row)).Included (slice16.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := by
  change (decide (∀ j, ((slice15.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step113 j slice16.row slice15.row)).Included
      (slice16.bounds j)) && ScalarTangentTrace.check slice16 certs16 slices16) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion15), scalar_checked16⟩
theorem integration_checked15 : QuadraticTangentTrace.check Leg2Tangent.Q0.state113 certs15 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step113_accepted integration_checked16
def certs14 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step112 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step112 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step112 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check Leg2Tangent.Q0.state112 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step112_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step111 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step111 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step111 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg2Tangent.Q0.state111 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step111_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step110 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step110 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step110 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg2Tangent.Q0.state110 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step110_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step109 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step109 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step109 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg2Tangent.Q0.state109 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step109_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step108 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step108 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step108 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg2Tangent.Q0.state108 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step108_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step107 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step107 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step107 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg2Tangent.Q0.state107 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step107_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step106 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step106 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step106 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg2Tangent.Q0.state106 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step106_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step105 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step105 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step105 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg2Tangent.Q0.state105 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step105_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step104 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step104 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step104 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg2Tangent.Q0.state104 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step104_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step103 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step103 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step103 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg2Tangent.Q0.state103 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step103_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step102 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step102 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step102 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg2Tangent.Q0.state102 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step102_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step101 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step101 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step101 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg2Tangent.Q0.state101 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step101_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step100 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step100 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step100 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg2Tangent.Q0.state100 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step100_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step99 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step99 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step99 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg2Tangent.Q0.state99 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step99_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg2Tangent.Q0.step98 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q0.step98 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q0.step98 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg2Tangent.Q0.state98 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q0.step98_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg2Tangent.Q0.state98.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg2Tangent.Q0.state98 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg2Tangent.Q0.state98.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg2ProjectedModels.before 0).take 98
theorem split_before : earlyTrace ++ certs0 = Leg2ProjectedModels.before 0 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg2ProjectedModels.initial 0) earlyTrace = Leg2Tangent.Q0.state98 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg2Tangent.Q0.state98 certs0 = (Leg2ProjectedModels.step 0).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg2ProjectedModels.before_elapsed 0
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 0 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice29.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 0)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg2ProjectedModels.step 0).input (terminal 0 0)
      (slice29.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 1).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 1).chart v) (SectionLegWindow.sourceDirection 2 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg2ProjectedModels.initial 0) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg2ProjectedModels.before_checked 0) 98)
    (Leg2ProjectedModels.initial_represents 0 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg2Tangent.Q0.state98 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(5197363189951/549755813888 : ℚ), (11458658543673/1099511627776 : ℚ)⟩, ⟨(-525537459785/1099511627776 : ℚ), (2048390343413/549755813888 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice29.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg2ProjectedModels.model 0).scalarEntry 12 positionTilt rowTilt (terminal 0)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg2ProjectedModels.model 0).scalarEntry 12 positionTilt rowTilt (terminal 0)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg2ProjectedModels.model 0).entry 12 positionTilt rowTilt (terminal 0)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow2.mapDerivative (SourceGrid.cell grid (quarter 0)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg2ProjectedModels.model 0).scalarEntry_mem 12 positionTilt rowTilt (terminal 0)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg2ProjectedModels.model 0).entry_mem 12 positionTilt rowTilt (terminal 0) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg2ScalarQuarter0
