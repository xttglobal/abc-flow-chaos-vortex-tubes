/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg7ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg7ScalarQuarter2
open Set Leg7 Leg7ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-31612428274839361/1099511627776 : ℚ), (-41275967921973693/137438953472 : ℚ), (-173007190592512903/1099511627776 : ℚ)], ![⟨(-253579798619/1099511627776 : ℚ), (126789899287/549755813888 : ℚ)⟩, ⟨(-813347108191/549755813888 : ℚ), (406673554083/274877906944 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-34344850441089893/1099511627776 : ℚ), (-337324351609595743/1099511627776 : ℚ), (-45347159188502995/549755813888 : ℚ)], ![⟨(-126966998237/549755813888 : ℚ), (253933996429/1099511627776 : ℚ)⟩, ⟨(-1628618549519/1099511627776 : ℚ), (1628618549469/1099511627776 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-18384702029058905/549755813888 : ℚ), (-86934269060109023/274877906944 : ℚ), (-11453410797906289/1099511627776 : ℚ)], ![⟨(-127132883151/549755813888 : ℚ), (15891610391/68719476736 : ℚ)⟩, ⟨(-815190806083/549755813888 : ℚ), (407595403029/274877906944 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-38696527057735579/1099511627776 : ℚ), (-45529085371404681/137438953472 : ℚ), (8315421312411959/137438953472 : ℚ)], ![⟨(-127304887135/549755813888 : ℚ), (15913110889/68719476736 : ℚ)⟩, ⟨(-1632215233295/1099511627776 : ℚ), (1632215233245/1099511627776 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-39946282582310381/1099511627776 : ℚ), (-195915623503007203/549755813888 : ℚ), (145687759911817295/1099511627776 : ℚ)], ![⟨(-127492281071/549755813888 : ℚ), (15936535131/68719476736 : ℚ)⟩, ⟨(-817108776919/549755813888 : ℚ), (408554388447/274877906944 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-20190905024714035/549755813888 : ℚ), (-219406410334738777/549755813888 : ℚ), (229379886432518183/1099511627776 : ℚ)], ![⟨(-127703740799/549755813888 : ℚ), (15962967597/68719476736 : ℚ)⟩, ⟨(-818240196729/549755813888 : ℚ), (25570006147/17179869184 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-9985221824773549/274877906944 : ℚ), (-210688841709287633/549755813888 : ℚ), (153423849883547181/549755813888 : ℚ)], ![⟨(-255891019015/1099511627776 : ℚ), (255891018969/1099511627776 : ℚ)⟩, ⟨(-819535918483/549755813888 : ℚ), (409767959229/274877906944 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-38653827826241115/1099511627776 : ℚ), (-199666791317671825/549755813888 : ℚ), (168943819755022177/549755813888 : ℚ)], ![⟨(-256476468397/1099511627776 : ℚ), (256476468351/1099511627776 : ℚ)⟩, ⟨(-821233057275/549755813888 : ℚ), (410616528625/274877906944 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-36639658072966287/1099511627776 : ℚ), (-199547127764447617/549755813888 : ℚ), (370547403850954371/1099511627776 : ℚ)], ![⟨(-128634203371/549755813888 : ℚ), (32158550837/137438953472 : ℚ)⟩, ⟨(-1647084251353/1099511627776 : ℚ), (1647084251303/1099511627776 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-8520361427946015/274877906944 : ℚ), (-413890611654501353/1099511627776 : ℚ), (407896335906069763/1099511627776 : ℚ)], ![⟨(-129176302139/549755813888 : ℚ), (258352604231/1099511627776 : ℚ)⟩, ⟨(-826720293255/549755813888 : ℚ), (413360146615/274877906944 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-15595162742286489/549755813888 : ℚ), (-219375496691832301/549755813888 : ℚ), (452273545734987555/1099511627776 : ℚ)], ![⟨(-16239907969/68719476736 : ℚ), (259838527457/1099511627776 : ℚ)⟩, ⟨(-415549430261/274877906944 : ℚ), (831098860497/549755813888 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-28170778521855599/1099511627776 : ℚ), (-469972843939672871/1099511627776 : ℚ), (252869352421281701/549755813888 : ℚ)], ![⟨(-16367271297/68719476736 : ℚ), (261876340705/1099511627776 : ℚ)⟩, ⟨(-418565690967/274877906944 : ℚ), (837131381909/549755813888 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-25196283010682455/1099511627776 : ℚ), (-504947612141847377/1099511627776 : ℚ), (570283664901158597/1099511627776 : ℚ)], ![⟨(-66174077815/274877906944 : ℚ), (264696311213/1099511627776 : ℚ)⟩, ⟨(-1690982937391/1099511627776 : ℚ), (1690982937341/1099511627776 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-5599541349037539/274877906944 : ℚ), (-542081051186299999/1099511627776 : ℚ), (323966890025733605/549755813888 : ℚ)], ![⟨(-268589688051/1099511627776 : ℚ), (67147422001/274877906944 : ℚ)⟩, ⟨(-1714102365645/1099511627776 : ℚ), (428525591399/274877906944 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(-19865429242525561/1099511627776 : ℚ), (-290367963133411043/549755813888 : ℚ), (185205573959447237/274877906944 : ℚ)], ![⟨(-273939635077/1099511627776 : ℚ), (136969817515/549755813888 : ℚ)⟩, ⟨(-436477646113/274877906944 : ℚ), (872955292201/549755813888 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(-17651242489472603/1099511627776 : ℚ), (-310600225019533367/549755813888 : ℚ), (851362654601818583/1099511627776 : ℚ)], ![⟨(-281202740365/1099511627776 : ℚ), (140601370159/549755813888 : ℚ)⟩, ⟨(-1789131260075/1099511627776 : ℚ), (1789131260025/1099511627776 : ℚ)⟩]⟩
def slice16 : ScalarTangentTrace.Slice :=
  ⟨![(-2021288177905513/137438953472 : ℚ), (-327297133544152111/549755813888 : ℚ), (118911638466789119/137438953472 : ℚ)], ![⟨(-287573797545/1099511627776 : ℚ), (143786898749/549755813888 : ℚ)⟩, ⟨(-1827128957431/1099511627776 : ℚ), (1827128957381/1099511627776 : ℚ)⟩]⟩
def certs16 : List QuadraticTangentStepCertificate := []
def slices16 : List ScalarTangentTrace.Slice := []
theorem scalar_checked16 : ScalarTangentTrace.check slice16 certs16 slices16 = true := rfl
theorem integration_checked16 : QuadraticTangentTrace.check Leg7Tangent.Q2.state128 certs16 = true := rfl
def certs15 : List QuadraticTangentStepCertificate := Leg7Tangent.Q2.step127 :: certs16
def slices15 : List ScalarTangentTrace.Slice := slice16 :: slices16
theorem inclusion15 (j : Fin 2) :
    ((slice15.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q2.step127 j
      slice16.row slice15.row)).Included (slice16.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := by
  change (decide (∀ j, ((slice15.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q2.step127 j slice16.row slice15.row)).Included
      (slice16.bounds j)) && ScalarTangentTrace.check slice16 certs16 slices16) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion15), scalar_checked16⟩
theorem integration_checked15 : QuadraticTangentTrace.check Leg7Tangent.Q2.state127 certs15 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q2.step127_accepted integration_checked16
def certs14 : List QuadraticTangentStepCertificate := Leg7Tangent.Q2.step126 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q2.step126 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q2.step126 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check Leg7Tangent.Q2.state126 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q2.step126_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := Leg7Tangent.Q2.step125 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q2.step125 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q2.step125 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg7Tangent.Q2.state125 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q2.step125_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg7Tangent.Q2.step124 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q2.step124 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q2.step124 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg7Tangent.Q2.state124 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q2.step124_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg7Tangent.Q2.step123 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q2.step123 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q2.step123 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg7Tangent.Q2.state123 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q2.step123_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg7Tangent.Q2.step122 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q2.step122 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q2.step122 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg7Tangent.Q2.state122 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q2.step122_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg7Tangent.Q2.step121 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q2.step121 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q2.step121 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg7Tangent.Q2.state121 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q2.step121_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg7Tangent.Q2.step120 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q2.step120 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q2.step120 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg7Tangent.Q2.state120 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q2.step120_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg7Tangent.Q2.step119 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q2.step119 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q2.step119 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg7Tangent.Q2.state119 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q2.step119_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg7Tangent.Q2.step118 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q2.step118 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q2.step118 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg7Tangent.Q2.state118 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q2.step118_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg7Tangent.Q2.step117 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q2.step117 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q2.step117 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg7Tangent.Q2.state117 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q2.step117_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg7Tangent.Q2.step116 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q2.step116 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q2.step116 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg7Tangent.Q2.state116 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q2.step116_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg7Tangent.Q2.step115 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q2.step115 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q2.step115 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg7Tangent.Q2.state115 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q2.step115_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg7Tangent.Q2.step114 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q2.step114 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q2.step114 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg7Tangent.Q2.state114 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q2.step114_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg7Tangent.Q2.step113 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q2.step113 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q2.step113 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg7Tangent.Q2.state113 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q2.step113_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg7Tangent.Q2.step112 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q2.step112 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q2.step112 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg7Tangent.Q2.state112 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q2.step112_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg7Tangent.Q2.state112.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg7Tangent.Q2.state112 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg7Tangent.Q2.state112.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg7ProjectedModels.before 2).take 112
theorem split_before : earlyTrace ++ certs0 = Leg7ProjectedModels.before 2 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg7ProjectedModels.initial 2) earlyTrace = Leg7Tangent.Q2.state112 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg7Tangent.Q2.state112 certs0 = (Leg7ProjectedModels.step 2).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg7ProjectedModels.before_elapsed 2
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 2 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice16.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 2)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg7ProjectedModels.step 2).input (terminal 2 0)
      (slice16.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 6).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 6).chart v) (SectionLegWindow.sourceDirection 7 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg7ProjectedModels.initial 2) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg7ProjectedModels.before_checked 2) 112)
    (Leg7ProjectedModels.initial_represents 2 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg7Tangent.Q2.state112 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(10554579968491/1099511627776 : ℚ), (11768643713235/1099511627776 : ℚ)⟩, ⟨(1009102611681/1099511627776 : ℚ), (5904571746397/1099511627776 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice16.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg7ProjectedModels.model 2).scalarEntry 12 positionTilt rowTilt (terminal 2)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg7ProjectedModels.model 2).scalarEntry 12 positionTilt rowTilt (terminal 2)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg7ProjectedModels.model 2).entry 12 positionTilt rowTilt (terminal 2)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow7.mapDerivative (SourceGrid.cell grid (quarter 2)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg7ProjectedModels.model 2).scalarEntry_mem 12 positionTilt rowTilt (terminal 2)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg7ProjectedModels.model 2).entry_mem 12 positionTilt rowTilt (terminal 2) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg7ScalarQuarter2
