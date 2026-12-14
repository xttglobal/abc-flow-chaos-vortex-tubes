/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg2ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg2ScalarQuarter2
open Set Leg2 Leg2ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-15846853802529651/1099511627776 : ℚ), (-446878205783777439/1099511627776 : ℚ), (-1085292778013547493/1099511627776 : ℚ)], ![⟨(-151710422457/1099511627776 : ℚ), (75855211213/549755813888 : ℚ)⟩, ⟨(-1092739633311/1099511627776 : ℚ), (1092739633311/1099511627776 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-17767644612798799/1099511627776 : ℚ), (-426225132303024443/1099511627776 : ℚ), (-124756231020225219/137438953472 : ℚ)], ![⟨(-77240515317/549755813888 : ℚ), (154481030603/1099511627776 : ℚ)⟩, ⟨(-1108249893333/1099511627776 : ℚ), (1108249893333/1099511627776 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-20011906072151157/1099511627776 : ℚ), (-413271977898562119/1099511627776 : ℚ), (-900643772588632545/1099511627776 : ℚ)], ![⟨(-156573308387/1099511627776 : ℚ), (156573308355/1099511627776 : ℚ)⟩, ⟨(-559993740521/549755813888 : ℚ), (559993740521/549755813888 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-22577596035069885/1099511627776 : ℚ), (-405915406995654419/1099511627776 : ℚ), (-387602049380764353/549755813888 : ℚ)], ![⟨(-158109745333/1099511627776 : ℚ), (158109745301/1099511627776 : ℚ)⟩, ⟨(-564320923201/549755813888 : ℚ), (564320923201/549755813888 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-3181338599266111/137438953472 : ℚ), (-201358428342149601/549755813888 : ℚ), (-160829473685447807/274877906944 : ℚ)], ![⟨(-159220397493/1099511627776 : ℚ), (159220397461/1099511627776 : ℚ)⟩, ⟨(-283733315955/274877906944 : ℚ), (283733315955/274877906944 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-893707329714063/34359738368 : ℚ), (-100659572411730843/274877906944 : ℚ), (-517026722032740153/1099511627776 : ℚ)], ![⟨(-80009463051/549755813888 : ℚ), (80009463035/549755813888 : ℚ)⟩, ⟨(-569744231217/549755813888 : ℚ), (569744231217/549755813888 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-31962230077441725/1099511627776 : ℚ), (-404922726382599001/1099511627776 : ℚ), (-397184812407838041/1099511627776 : ℚ)], ![⟨(-160595802943/1099511627776 : ℚ), (160595802911/1099511627776 : ℚ)⟩, ⟨(-1142806737959/1099511627776 : ℚ), (1142806737959/1099511627776 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-4430937120893189/137438953472 : ℚ), (-204548228022882407/549755813888 : ℚ), (-283869392127704663/1099511627776 : ℚ)], ![⟨(-161017972849/1099511627776 : ℚ), (161017972817/1099511627776 : ℚ)⟩, ⟨(-572629239075/549755813888 : ℚ), (572629239075/549755813888 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-38918837500036969/1099511627776 : ℚ), (-25944387303670653/68719476736 : ℚ), (-88233730380818847/549755813888 : ℚ)], ![⟨(-80666551405/549755813888 : ℚ), (80666551389/549755813888 : ℚ)⟩, ⟨(-573554239887/549755813888 : ℚ), (573554239887/549755813888 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-21098593044141593/549755813888 : ℚ), (-423658433595206767/1099511627776 : ℚ), (-73733074839042359/1099511627776 : ℚ)], ![⟨(-161577578299/1099511627776 : ℚ), (161577578267/1099511627776 : ℚ)⟩, ⟨(-1148542415361/1099511627776 : ℚ), (1148542415361/1099511627776 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-45067295342582097/1099511627776 : ℚ), (-436716802747722341/1099511627776 : ℚ), (26225963631308347/1099511627776 : ℚ)], ![⟨(-161811219369/1099511627776 : ℚ), (161811219337/1099511627776 : ℚ)⟩, ⟨(-143737157257/137438953472 : ℚ), (1149897258055/1099511627776 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-23648966502543285/549755813888 : ℚ), (-458318466890208763/1099511627776 : ℚ), (126053844750908155/1099511627776 : ℚ)], ![⟨(-81026276581/549755813888 : ℚ), (81026276565/549755813888 : ℚ)⟩, ⟨(-1151301009349/1099511627776 : ℚ), (287825252337/274877906944 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-48675450312844689/1099511627776 : ℚ), (-495598356247401671/1099511627776 : ℚ), (7167858540252443/34359738368 : ℚ)], ![⟨(-81157142561/549755813888 : ℚ), (81157142545/549755813888 : ℚ)⟩, ⟨(-576413430641/549755813888 : ℚ), (1152826861281/1099511627776 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-24522513707899901/549755813888 : ℚ), (-33372379432908389/68719476736 : ℚ), (341177100547326427/1099511627776 : ℚ)], ![⟨(-162607958989/1099511627776 : ℚ), (40651989739/274877906944 : ℚ)⟩, ⟨(-288635254677/274877906944 : ℚ), (1154541018707/1099511627776 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(-24173718162006491/549755813888 : ℚ), (-481344438046996525/1099511627776 : ℚ), (195467275779945531/549755813888 : ℚ)], ![⟨(-2545958917/17179869184 : ℚ), (162941370655/1099511627776 : ℚ)⟩, ⟨(-72280940673/68719476736 : ℚ), (1156495050767/1099511627776 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(-46637143337025649/1099511627776 : ℚ), (-462154075324533817/1099511627776 : ℚ), (107506679273257497/274877906944 : ℚ)], ![⟨(-10208970439/68719476736 : ℚ), (163343526991/1099511627776 : ℚ)⟩, ⟨(-579533410039/549755813888 : ℚ), (1159066820077/1099511627776 : ℚ)⟩]⟩
def slice16 : ScalarTangentTrace.Slice :=
  ⟨![(-22036669566905893/549755813888 : ℚ), (-29141159130987737/68719476736 : ℚ), (472687732264219883/1099511627776 : ℚ)], ![⟨(-5121484573/34359738368 : ℚ), (163887506303/1099511627776 : ℚ)⟩, ⟨(-1162568019327/1099511627776 : ℚ), (1162568019327/1099511627776 : ℚ)⟩]⟩
def slice17 : ScalarTangentTrace.Slice :=
  ⟨![(-20443414156389587/549755813888 : ℚ), (-486567026254956979/1099511627776 : ℚ), (261139220776602411/549755813888 : ℚ)], ![⟨(-10289441181/68719476736 : ℚ), (164631058863/1099511627776 : ℚ)⟩, ⟨(-1167382320901/1099511627776 : ℚ), (583691160451/549755813888 : ℚ)⟩]⟩
def slice18 : ScalarTangentTrace.Slice :=
  ⟨![(-18667765593844351/549755813888 : ℚ), (-258882420342735925/549755813888 : ℚ), (72692523193622143/137438953472 : ℚ)], ![⟨(-41412120041/274877906944 : ℚ), (82824240065/549755813888 : ℚ)⟩, ⟨(-587004033895/549755813888 : ℚ), (587004033895/549755813888 : ℚ)⟩]⟩
def slice19 : ScalarTangentTrace.Slice :=
  ⟨![(-33663674337545677/1099511627776 : ℚ), (-69487550212536993/137438953472 : ℚ), (81626831478996177/137438953472 : ℚ)], ![⟨(-167047403025/1099511627776 : ℚ), (167047402991/1099511627776 : ℚ)⟩, ⟨(-1183152571047/1099511627776 : ℚ), (1183152571047/1099511627776 : ℚ)⟩]⟩
def slice20 : ScalarTangentTrace.Slice :=
  ⟨![(-3759331307779125/137438953472 : ℚ), (-598248737592190479/1099511627776 : ℚ), (739257133000736089/1099511627776 : ℚ)], ![⟨(-168985202093/1099511627776 : ℚ), (168985202059/1099511627776 : ℚ)⟩, ⟨(-298957760397/274877906944 : ℚ), (1195831041589/1099511627776 : ℚ)⟩]⟩
def slice21 : ScalarTangentTrace.Slice :=
  ⟨![(-26719832146572217/1099511627776 : ℚ), (-321620406998482451/549755813888 : ℚ), (421480714017806863/549755813888 : ℚ)], ![⟨(-171664313065/1099511627776 : ℚ), (21458039129/137438953472 : ℚ)⟩, ⟨(-1213378279107/1099511627776 : ℚ), (303344569777/274877906944 : ℚ)⟩]⟩
def slice22 : ScalarTangentTrace.Slice :=
  ⟨![(-2962498777777795/137438953472 : ℚ), (-690412593796088619/1099511627776 : ℚ), (483550315535437017/549755813888 : ℚ)], ![⟨(-87673341797/549755813888 : ℚ), (175346683561/1099511627776 : ℚ)⟩, ⟨(-1237519196029/1099511627776 : ℚ), (618759598015/549755813888 : ℚ)⟩]⟩
def slice23 : ScalarTangentTrace.Slice :=
  ⟨![(-5268491584322771/274877906944 : ℚ), (-370196719826658679/549755813888 : ℚ), (1115275088744953713/1099511627776 : ℚ)], ![⟨(-180338783815/1099511627776 : ℚ), (90169391891/549755813888 : ℚ)⟩, ⟨(-1270270551941/1099511627776 : ℚ), (635135275971/549755813888 : ℚ)⟩]⟩
def slice24 : ScalarTangentTrace.Slice :=
  ⟨![(-19662781257873469/1099511627776 : ℚ), (-386686617966208019/549755813888 : ℚ), (1220879400041013421/1099511627776 : ℚ)], ![⟨(-183454844125/1099511627776 : ℚ), (183454844091/1099511627776 : ℚ)⟩, ⟨(-161349375513/137438953472 : ℚ), (1290795004105/1099511627776 : ℚ)⟩]⟩
def certs24 : List QuadraticTangentStepCertificate := []
def slices24 : List ScalarTangentTrace.Slice := []
theorem scalar_checked24 : ScalarTangentTrace.check slice24 certs24 slices24 = true := rfl
theorem integration_checked24 : QuadraticTangentTrace.check Leg2Tangent.Q2.state127 certs24 = true := rfl
def certs23 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step126 :: certs24
def slices23 : List ScalarTangentTrace.Slice := slice24 :: slices24
theorem inclusion23 (j : Fin 2) :
    ((slice23.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step126 j
      slice24.row slice23.row)).Included (slice24.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked23 : ScalarTangentTrace.check slice23 certs23 slices23 = true := by
  change (decide (∀ j, ((slice23.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step126 j slice24.row slice23.row)).Included
      (slice24.bounds j)) && ScalarTangentTrace.check slice24 certs24 slices24) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion23), scalar_checked24⟩
theorem integration_checked23 : QuadraticTangentTrace.check Leg2Tangent.Q2.state126 certs23 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step126_accepted integration_checked24
def certs22 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step125 :: certs23
def slices22 : List ScalarTangentTrace.Slice := slice23 :: slices23
theorem inclusion22 (j : Fin 2) :
    ((slice22.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step125 j
      slice23.row slice22.row)).Included (slice23.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked22 : ScalarTangentTrace.check slice22 certs22 slices22 = true := by
  change (decide (∀ j, ((slice22.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step125 j slice23.row slice22.row)).Included
      (slice23.bounds j)) && ScalarTangentTrace.check slice23 certs23 slices23) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion22), scalar_checked23⟩
theorem integration_checked22 : QuadraticTangentTrace.check Leg2Tangent.Q2.state125 certs22 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step125_accepted integration_checked23
def certs21 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step124 :: certs22
def slices21 : List ScalarTangentTrace.Slice := slice22 :: slices22
theorem inclusion21 (j : Fin 2) :
    ((slice21.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step124 j
      slice22.row slice21.row)).Included (slice22.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked21 : ScalarTangentTrace.check slice21 certs21 slices21 = true := by
  change (decide (∀ j, ((slice21.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step124 j slice22.row slice21.row)).Included
      (slice22.bounds j)) && ScalarTangentTrace.check slice22 certs22 slices22) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion21), scalar_checked22⟩
theorem integration_checked21 : QuadraticTangentTrace.check Leg2Tangent.Q2.state124 certs21 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step124_accepted integration_checked22
def certs20 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step123 :: certs21
def slices20 : List ScalarTangentTrace.Slice := slice21 :: slices21
theorem inclusion20 (j : Fin 2) :
    ((slice20.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step123 j
      slice21.row slice20.row)).Included (slice21.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked20 : ScalarTangentTrace.check slice20 certs20 slices20 = true := by
  change (decide (∀ j, ((slice20.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step123 j slice21.row slice20.row)).Included
      (slice21.bounds j)) && ScalarTangentTrace.check slice21 certs21 slices21) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion20), scalar_checked21⟩
theorem integration_checked20 : QuadraticTangentTrace.check Leg2Tangent.Q2.state123 certs20 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step123_accepted integration_checked21
def certs19 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step122 :: certs20
def slices19 : List ScalarTangentTrace.Slice := slice20 :: slices20
theorem inclusion19 (j : Fin 2) :
    ((slice19.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step122 j
      slice20.row slice19.row)).Included (slice20.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked19 : ScalarTangentTrace.check slice19 certs19 slices19 = true := by
  change (decide (∀ j, ((slice19.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step122 j slice20.row slice19.row)).Included
      (slice20.bounds j)) && ScalarTangentTrace.check slice20 certs20 slices20) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion19), scalar_checked20⟩
theorem integration_checked19 : QuadraticTangentTrace.check Leg2Tangent.Q2.state122 certs19 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step122_accepted integration_checked20
def certs18 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step121 :: certs19
def slices18 : List ScalarTangentTrace.Slice := slice19 :: slices19
theorem inclusion18 (j : Fin 2) :
    ((slice18.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step121 j
      slice19.row slice18.row)).Included (slice19.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked18 : ScalarTangentTrace.check slice18 certs18 slices18 = true := by
  change (decide (∀ j, ((slice18.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step121 j slice19.row slice18.row)).Included
      (slice19.bounds j)) && ScalarTangentTrace.check slice19 certs19 slices19) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion18), scalar_checked19⟩
theorem integration_checked18 : QuadraticTangentTrace.check Leg2Tangent.Q2.state121 certs18 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step121_accepted integration_checked19
def certs17 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step120 :: certs18
def slices17 : List ScalarTangentTrace.Slice := slice18 :: slices18
theorem inclusion17 (j : Fin 2) :
    ((slice17.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step120 j
      slice18.row slice17.row)).Included (slice18.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked17 : ScalarTangentTrace.check slice17 certs17 slices17 = true := by
  change (decide (∀ j, ((slice17.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step120 j slice18.row slice17.row)).Included
      (slice18.bounds j)) && ScalarTangentTrace.check slice18 certs18 slices18) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion17), scalar_checked18⟩
theorem integration_checked17 : QuadraticTangentTrace.check Leg2Tangent.Q2.state120 certs17 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step120_accepted integration_checked18
def certs16 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step119 :: certs17
def slices16 : List ScalarTangentTrace.Slice := slice17 :: slices17
theorem inclusion16 (j : Fin 2) :
    ((slice16.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step119 j
      slice17.row slice16.row)).Included (slice17.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked16 : ScalarTangentTrace.check slice16 certs16 slices16 = true := by
  change (decide (∀ j, ((slice16.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step119 j slice17.row slice16.row)).Included
      (slice17.bounds j)) && ScalarTangentTrace.check slice17 certs17 slices17) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion16), scalar_checked17⟩
theorem integration_checked16 : QuadraticTangentTrace.check Leg2Tangent.Q2.state119 certs16 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step119_accepted integration_checked17
def certs15 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step118 :: certs16
def slices15 : List ScalarTangentTrace.Slice := slice16 :: slices16
theorem inclusion15 (j : Fin 2) :
    ((slice15.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step118 j
      slice16.row slice15.row)).Included (slice16.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := by
  change (decide (∀ j, ((slice15.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step118 j slice16.row slice15.row)).Included
      (slice16.bounds j)) && ScalarTangentTrace.check slice16 certs16 slices16) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion15), scalar_checked16⟩
theorem integration_checked15 : QuadraticTangentTrace.check Leg2Tangent.Q2.state118 certs15 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step118_accepted integration_checked16
def certs14 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step117 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step117 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step117 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check Leg2Tangent.Q2.state117 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step117_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step116 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step116 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step116 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg2Tangent.Q2.state116 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step116_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step115 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step115 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step115 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg2Tangent.Q2.state115 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step115_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step114 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step114 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step114 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg2Tangent.Q2.state114 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step114_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step113 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step113 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step113 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg2Tangent.Q2.state113 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step113_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step112 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step112 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step112 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg2Tangent.Q2.state112 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step112_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step111 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step111 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step111 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg2Tangent.Q2.state111 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step111_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step110 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step110 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step110 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg2Tangent.Q2.state110 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step110_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step109 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step109 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step109 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg2Tangent.Q2.state109 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step109_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step108 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step108 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step108 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg2Tangent.Q2.state108 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step108_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step107 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step107 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step107 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg2Tangent.Q2.state107 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step107_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step106 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step106 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step106 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg2Tangent.Q2.state106 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step106_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step105 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step105 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step105 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg2Tangent.Q2.state105 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step105_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step104 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step104 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step104 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg2Tangent.Q2.state104 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step104_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg2Tangent.Q2.step103 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q2.step103 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q2.step103 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg2Tangent.Q2.state103 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q2.step103_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg2Tangent.Q2.state103.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg2Tangent.Q2.state103 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg2Tangent.Q2.state103.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg2ProjectedModels.before 2).take 103
theorem split_before : earlyTrace ++ certs0 = Leg2ProjectedModels.before 2 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg2ProjectedModels.initial 2) earlyTrace = Leg2Tangent.Q2.state103 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg2Tangent.Q2.state103 certs0 = (Leg2ProjectedModels.step 2).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg2ProjectedModels.before_elapsed 2
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 2 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice24.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 2)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg2ProjectedModels.step 2).input (terminal 2 0)
      (slice24.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 1).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 1).chart v) (SectionLegWindow.sourceDirection 2 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg2ProjectedModels.initial 2) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg2ProjectedModels.before_checked 2) 103)
    (Leg2ProjectedModels.initial_represents 2 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg2Tangent.Q2.state103 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(10687125470573/1099511627776 : ℚ), (11755467788575/1099511627776 : ℚ)⟩, ⟨(936735291033/1099511627776 : ℚ), (2807388899977/549755813888 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice24.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg2ProjectedModels.model 2).scalarEntry 12 positionTilt rowTilt (terminal 2)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg2ProjectedModels.model 2).scalarEntry 12 positionTilt rowTilt (terminal 2)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg2ProjectedModels.model 2).entry 12 positionTilt rowTilt (terminal 2)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow2.mapDerivative (SourceGrid.cell grid (quarter 2)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg2ProjectedModels.model 2).scalarEntry_mem 12 positionTilt rowTilt (terminal 2)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg2ProjectedModels.model 2).entry_mem 12 positionTilt rowTilt (terminal 2) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg2ScalarQuarter2
