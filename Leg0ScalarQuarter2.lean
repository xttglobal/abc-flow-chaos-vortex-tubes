/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg0ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg0ScalarQuarter2
open Set N0Return Leg0ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-15428341469618983/1099511627776 : ℚ), (-368826488748788465/1099511627776 : ℚ), (-432057929152446959/549755813888 : ℚ)], ![⟨(-80062030871/549755813888 : ℚ), (10007753861/68719476736 : ℚ)⟩, ⟨(-1057044643299/1099511627776 : ℚ), (1057044643287/1099511627776 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-17377985138610843/1099511627776 : ℚ), (-178841039971258309/549755813888 : ℚ), (-779571630037997309/1099511627776 : ℚ)], ![⟨(-162202268955/1099511627776 : ℚ), (162202268989/1099511627776 : ℚ)⟩, ⟨(-8342448231/8589934592 : ℚ), (266958343389/274877906944 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-19606287071190515/1099511627776 : ℚ), (-351364918117589869/1099511627776 : ℚ), (-670551590431841617/1099511627776 : ℚ)], ![⟨(-40932082795/274877906944 : ℚ), (81864165607/549755813888 : ℚ)⟩, ⟨(-1075787964033/1099511627776 : ℚ), (1075787964021/1099511627776 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-11050481776228475/549755813888 : ℚ), (-174317682200459245/549755813888 : ℚ), (-556300356634012531/1099511627776 : ℚ)], ![⟨(-82415851739/549755813888 : ℚ), (164831703511/1099511627776 : ℚ)⟩, ⟨(-540785876189/549755813888 : ℚ), (540785876183/549755813888 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-24833526379310367/1099511627776 : ℚ), (-348598556937886365/1099511627776 : ℚ), (-446929471312287739/1099511627776 : ℚ)], ![⟨(-5175792033/34359738368 : ℚ), (2587896017/17179869184 : ℚ)⟩, ⟨(-1085761120423/1099511627776 : ℚ), (1085761120411/1099511627776 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-27752397156659257/1099511627776 : ℚ), (-350602268897233715/1099511627776 : ℚ), (-171583688233524239/549755813888 : ℚ)], ![⟨(-1298430409/8589934592 : ℚ), (166199092385/1099511627776 : ℚ)⟩, ⟨(-1088814901367/1099511627776 : ℚ), (1088814901355/1099511627776 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-7693923558258707/274877906944 : ℚ), (-354240053638266193/1099511627776 : ℚ), (-245070787197289363/1099511627776 : ℚ)], ![⟨(-83309687923/549755813888 : ℚ), (83309687939/549755813888 : ℚ)⟩, ⟨(-1091073240731/1099511627776 : ℚ), (1091073240719/1099511627776 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-33785412510079629/1099511627776 : ℚ), (-359474940636255865/1099511627776 : ℚ), (-76050006241391967/549755813888 : ℚ)], ![⟨(-166933474703/1099511627776 : ℚ), (166933474735/1099511627776 : ℚ)⟩, ⟨(-1092779197217/1099511627776 : ℚ), (273194799301/274877906944 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-18312934187654159/549755813888 : ℚ), (-366917776019754081/1099511627776 : ℚ), (-63168086942856299/1099511627776 : ℚ)], ![⟨(-167177545071/1099511627776 : ℚ), (167177545103/1099511627776 : ℚ)⟩, ⟨(-1094103166411/1099511627776 : ℚ), (547051583199/549755813888 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-39110124836788573/1099511627776 : ℚ), (-189147323174413729/549755813888 : ℚ), (11685742987625233/549755813888 : ℚ)], ![⟨(-83706030971/549755813888 : ℚ), (83706030987/549755813888 : ℚ)⟩, ⟨(-1095363009455/1099511627776 : ℚ), (547681504721/549755813888 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-2564852367320305/68719476736 : ℚ), (-198560683640042233/549755813888 : ℚ), (54908585236079745/549755813888 : ℚ)], ![⟨(-83827475971/549755813888 : ℚ), (167654951975/1099511627776 : ℚ)⟩, ⟨(-1096672295187/1099511627776 : ℚ), (548336147587/549755813888 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-10555869360773315/274877906944 : ℚ), (-13425331319679061/34359738368 : ℚ), (99657561351242395/549755813888 : ℚ)], ![⟨(-10494938425/68719476736 : ℚ), (167919014833/1099511627776 : ℚ)⟩, ⟨(-549049723007/549755813888 : ℚ), (1098099446001/1099511627776 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-21267059714426737/549755813888 : ℚ), (-461896489914012501/1099511627776 : ℚ), (296207865557880889/1099511627776 : ℚ)], ![⟨(-168215874261/1099511627776 : ℚ), (84107937147/549755813888 : ℚ)⟩, ⟨(-274926594805/274877906944 : ℚ), (1099706379207/1099511627776 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-5239902052207729/137438953472 : ℚ), (-416686814214258283/1099511627776 : ℚ), (338741895874187305/1099511627776 : ℚ)], ![⟨(-168553314889/1099511627776 : ℚ), (84276657461/549755813888 : ℚ)⟩, ⟨(-1101535761079/1099511627776 : ℚ), (550767880533/549755813888 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(-40427067873400957/1099511627776 : ℚ), (-400317690589434701/1099511627776 : ℚ), (372619588695308563/1099511627776 : ℚ)], ![⟨(-21120128943/137438953472 : ℚ), (168961031577/1099511627776 : ℚ)⟩, ⟨(-1103945281285/1099511627776 : ℚ), (1103945281271/1099511627776 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(-38196583503772611/1099511627776 : ℚ), (-101013057447376481/274877906944 : ℚ), (409616556451930591/1099511627776 : ℚ)], ![⟨(-169513347283/1099511627776 : ℚ), (42378336829/274877906944 : ℚ)⟩, ⟨(-553615159225/549755813888 : ℚ), (276807579609/274877906944 : ℚ)⟩]⟩
def slice16 : ScalarTangentTrace.Slice :=
  ⟨![(-35428393269281041/1099511627776 : ℚ), (-421767534872585065/1099511627776 : ℚ), (226318292503934303/549755813888 : ℚ)], ![⟨(-42567238169/274877906944 : ℚ), (170268952709/1099511627776 : ℚ)⟩, ⟨(-34742220303/34359738368 : ℚ), (555875524841/549755813888 : ℚ)⟩]⟩
def slice17 : ScalarTangentTrace.Slice :=
  ⟨![(-16173112470666469/549755813888 : ℚ), (-448873389192429625/1099511627776 : ℚ), (252025482814096641/549755813888 : ℚ)], ![⟨(-85651684965/549755813888 : ℚ), (85651684981/549755813888 : ℚ)⟩, ⟨(-558987603403/549755813888 : ℚ), (139746900849/137438953472 : ℚ)⟩]⟩
def slice18 : ScalarTangentTrace.Slice :=
  ⟨![(-29161605452759685/1099511627776 : ℚ), (-481958443480238733/1099511627776 : ℚ), (566059921472097447/1099511627776 : ℚ)], ![⟨(-172725937843/1099511627776 : ℚ), (172725937875/1099511627776 : ℚ)⟩, ⟨(-281641943727/274877906944 : ℚ), (563283887447/549755813888 : ℚ)⟩]⟩
def slice19 : ScalarTangentTrace.Slice :=
  ⟨![(-13025236491971473/549755813888 : ℚ), (-518673063065503299/1099511627776 : ℚ), (640876244894463123/1099511627776 : ℚ)], ![⟨(-174695748891/1099511627776 : ℚ), (174695748923/1099511627776 : ℚ)⟩, ⟨(-569240813525/549755813888 : ℚ), (1138481627035/1099511627776 : ℚ)⟩]⟩
def slice20 : ScalarTangentTrace.Slice :=
  ⟨![(-23143614135873261/1099511627776 : ℚ), (-278834146928377143/549755813888 : ℚ), (730833132947898015/1099511627776 : ℚ)], ![⟨(-177418083977/1099511627776 : ℚ), (177418084009/1099511627776 : ℚ)⟩, ⟨(-577484468787/549755813888 : ℚ), (577484468779/549755813888 : ℚ)⟩]⟩
def slice21 : ScalarTangentTrace.Slice :=
  ⟨![(-10263993211314179/549755813888 : ℚ), (-598551947758483581/1099511627776 : ℚ), (838506856030961485/1099511627776 : ℚ)], ![⟨(-22644793671/137438953472 : ℚ), (22644793675/137438953472 : ℚ)⟩, ⟨(-1177645735179/1099511627776 : ℚ), (1177645735163/1099511627776 : ℚ)⟩]⟩
def slice22 : ScalarTangentTrace.Slice :=
  ⟨![(-18254282570466787/1099511627776 : ℚ), (-641879074150085519/1099511627776 : ℚ), (967021242228471203/1099511627776 : ℚ)], ![⟨(-93113339193/549755813888 : ℚ), (93113339209/549755813888 : ℚ)⟩, ⟨(-1208397372989/1099511627776 : ℚ), (1208397372973/1099511627776 : ℚ)⟩]⟩
def slice23 : ScalarTangentTrace.Slice :=
  ⟨![(-17052920491872501/1099511627776 : ℚ), (-669961665626827933/1099511627776 : ℚ), (264231488428380437/274877906944 : ℚ)], ![⟨(-94656198615/549755813888 : ℚ), (189312397263/1099511627776 : ℚ)⟩, ⟨(-1227190354503/1099511627776 : ℚ), (153398794311/137438953472 : ℚ)⟩]⟩
def certs23 : List QuadraticTangentStepCertificate := []
def slices23 : List ScalarTangentTrace.Slice := []
theorem scalar_checked23 : ScalarTangentTrace.check slice23 certs23 slices23 = true := rfl
theorem integration_checked23 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state127 certs23 = true := rfl
def certs22 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step126 :: certs23
def slices22 : List ScalarTangentTrace.Slice := slice23 :: slices23
theorem inclusion22 (j : Fin 2) :
    ((slice22.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step126 j
      slice23.row slice22.row)).Included (slice23.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked22 : ScalarTangentTrace.check slice22 certs22 slices22 = true := by
  change (decide (∀ j, ((slice22.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step126 j slice23.row slice22.row)).Included
      (slice23.bounds j)) && ScalarTangentTrace.check slice23 certs23 slices23) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion22), scalar_checked23⟩
theorem integration_checked22 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state126 certs22 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step126_accepted integration_checked23
def certs21 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step125 :: certs22
def slices21 : List ScalarTangentTrace.Slice := slice22 :: slices22
theorem inclusion21 (j : Fin 2) :
    ((slice21.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step125 j
      slice22.row slice21.row)).Included (slice22.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked21 : ScalarTangentTrace.check slice21 certs21 slices21 = true := by
  change (decide (∀ j, ((slice21.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step125 j slice22.row slice21.row)).Included
      (slice22.bounds j)) && ScalarTangentTrace.check slice22 certs22 slices22) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion21), scalar_checked22⟩
theorem integration_checked21 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state125 certs21 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step125_accepted integration_checked22
def certs20 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step124 :: certs21
def slices20 : List ScalarTangentTrace.Slice := slice21 :: slices21
theorem inclusion20 (j : Fin 2) :
    ((slice20.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step124 j
      slice21.row slice20.row)).Included (slice21.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked20 : ScalarTangentTrace.check slice20 certs20 slices20 = true := by
  change (decide (∀ j, ((slice20.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step124 j slice21.row slice20.row)).Included
      (slice21.bounds j)) && ScalarTangentTrace.check slice21 certs21 slices21) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion20), scalar_checked21⟩
theorem integration_checked20 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state124 certs20 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step124_accepted integration_checked21
def certs19 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step123 :: certs20
def slices19 : List ScalarTangentTrace.Slice := slice20 :: slices20
theorem inclusion19 (j : Fin 2) :
    ((slice19.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step123 j
      slice20.row slice19.row)).Included (slice20.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked19 : ScalarTangentTrace.check slice19 certs19 slices19 = true := by
  change (decide (∀ j, ((slice19.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step123 j slice20.row slice19.row)).Included
      (slice20.bounds j)) && ScalarTangentTrace.check slice20 certs20 slices20) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion19), scalar_checked20⟩
theorem integration_checked19 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state123 certs19 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step123_accepted integration_checked20
def certs18 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step122 :: certs19
def slices18 : List ScalarTangentTrace.Slice := slice19 :: slices19
theorem inclusion18 (j : Fin 2) :
    ((slice18.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step122 j
      slice19.row slice18.row)).Included (slice19.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked18 : ScalarTangentTrace.check slice18 certs18 slices18 = true := by
  change (decide (∀ j, ((slice18.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step122 j slice19.row slice18.row)).Included
      (slice19.bounds j)) && ScalarTangentTrace.check slice19 certs19 slices19) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion18), scalar_checked19⟩
theorem integration_checked18 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state122 certs18 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step122_accepted integration_checked19
def certs17 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step121 :: certs18
def slices17 : List ScalarTangentTrace.Slice := slice18 :: slices18
theorem inclusion17 (j : Fin 2) :
    ((slice17.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step121 j
      slice18.row slice17.row)).Included (slice18.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked17 : ScalarTangentTrace.check slice17 certs17 slices17 = true := by
  change (decide (∀ j, ((slice17.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step121 j slice18.row slice17.row)).Included
      (slice18.bounds j)) && ScalarTangentTrace.check slice18 certs18 slices18) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion17), scalar_checked18⟩
theorem integration_checked17 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state121 certs17 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step121_accepted integration_checked18
def certs16 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step120 :: certs17
def slices16 : List ScalarTangentTrace.Slice := slice17 :: slices17
theorem inclusion16 (j : Fin 2) :
    ((slice16.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step120 j
      slice17.row slice16.row)).Included (slice17.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked16 : ScalarTangentTrace.check slice16 certs16 slices16 = true := by
  change (decide (∀ j, ((slice16.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step120 j slice17.row slice16.row)).Included
      (slice17.bounds j)) && ScalarTangentTrace.check slice17 certs17 slices17) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion16), scalar_checked17⟩
theorem integration_checked16 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state120 certs16 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step120_accepted integration_checked17
def certs15 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step119 :: certs16
def slices15 : List ScalarTangentTrace.Slice := slice16 :: slices16
theorem inclusion15 (j : Fin 2) :
    ((slice15.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step119 j
      slice16.row slice15.row)).Included (slice16.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := by
  change (decide (∀ j, ((slice15.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step119 j slice16.row slice15.row)).Included
      (slice16.bounds j)) && ScalarTangentTrace.check slice16 certs16 slices16) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion15), scalar_checked16⟩
theorem integration_checked15 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state119 certs15 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step119_accepted integration_checked16
def certs14 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step118 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step118 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step118 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state118 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step118_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step117 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step117 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step117 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state117 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step117_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step116 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step116 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step116 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state116 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step116_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step115 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step115 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step115 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state115 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step115_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step114 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step114 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step114 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state114 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step114_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step113 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step113 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step113 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state113 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step113_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step112 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step112 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step112 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state112 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step112_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step111 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step111 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step111 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state111 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step111_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step110 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step110 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step110 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state110 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step110_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step109 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step109 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step109 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state109 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step109_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step108 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step108 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step108 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state108 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step108_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step107 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step107 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step107 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state107 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step107_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step106 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step106 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step106 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state106 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step106_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step105 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step105 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step105 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state105 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step105_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step104 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step104 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step104 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state104 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step104_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (N0ReturnTangent.Q2.state104.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check N0ReturnTangent.Q2.state104 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (N0ReturnTangent.Q2.state104.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg0ProjectedModels.before 2).take 104
theorem split_before : earlyTrace ++ certs0 = Leg0ProjectedModels.before 2 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg0ProjectedModels.initial 2) earlyTrace = N0ReturnTangent.Q2.state104 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish N0ReturnTangent.Q2.state104 certs0 = (Leg0ProjectedModels.step 2).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg0ProjectedModels.before_elapsed 2
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 2 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice23.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 2)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg0ProjectedModels.step 2).input (terminal 2 0)
      (slice23.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 0).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 0).chart v) (SectionLegWindow.sourceDirection 0 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg0ProjectedModels.initial 2) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg0ProjectedModels.before_checked 2) 104)
    (Leg0ProjectedModels.initial_represents 2 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound N0ReturnTangent.Q2.state104 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(4966106944203/549755813888 : ℚ), (10946298020025/1099511627776 : ℚ)⟩, ⟨(773770341891/1099511627776 : ℚ), (4915425859615/1099511627776 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice23.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg0ProjectedModels.model 2).scalarEntry 12 positionTilt rowTilt (terminal 2)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg0ProjectedModels.model 2).scalarEntry 12 positionTilt rowTilt (terminal 2)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg0ProjectedModels.model 2).entry 12 positionTilt rowTilt (terminal 2)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow0.mapDerivative (SourceGrid.cell grid (quarter 2)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg0ProjectedModels.model 2).scalarEntry_mem 12 positionTilt rowTilt (terminal 2)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg0ProjectedModels.model 2).entry_mem 12 positionTilt rowTilt (terminal 2) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg0ScalarQuarter2
