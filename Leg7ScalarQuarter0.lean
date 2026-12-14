/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg7ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg7ScalarQuarter0
open Set Leg7 Leg7ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-17916770410052315/549755813888 : ℚ), (-348462815209931197/1099511627776 : ℚ), (-9520555934192959/1099511627776 : ℚ)], ![⟨(-32997806627/137438953472 : ℚ), (32997806633/137438953472 : ℚ)⟩, ⟨(-1684945351381/1099511627776 : ℚ), (842472675689/549755813888 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-37697319596032565/1099511627776 : ℚ), (-364988211819928113/1099511627776 : ℚ), (68665213771676217/1099511627776 : ℚ)], ![⟨(-264320874293/1099511627776 : ℚ), (264320874341/1099511627776 : ℚ)⟩, ⟨(-843369887321/549755813888 : ℚ), (1686739774639/1099511627776 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-38898478570982667/1099511627776 : ℚ), (-392698356173839045/1099511627776 : ℚ), (74049340689731333/549755813888 : ℚ)], ![⟨(-16543106707/68719476736 : ℚ), (264689707359/1099511627776 : ℚ)⟩, ⟨(-1688699948883/1099511627776 : ℚ), (105543746805/68719476736 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-39305025835251661/1099511627776 : ℚ), (-439937269766205855/1099511627776 : ℚ), (14509417691794911/68719476736 : ℚ)], ![⟨(-265105937669/1099511627776 : ℚ), (66276484429/274877906944 : ℚ)⟩, ⟨(-845457619425/549755813888 : ℚ), (1690915238847/1099511627776 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-19429077235851125/549755813888 : ℚ), (-419711425357172223/1099511627776 : ℚ), (154081926615954337/549755813888 : ℚ)], ![⟨(-33197709201/137438953472 : ℚ), (265581673655/1099511627776 : ℚ)⟩, ⟨(-846728807895/549755813888 : ℚ), (1693457615787/1099511627776 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-37589279516965485/1099511627776 : ℚ), (-199004872474523033/549755813888 : ℚ), (169597656856847801/549755813888 : ℚ)], ![⟨(-133079639457/549755813888 : ℚ), (266159278961/1099511627776 : ℚ)⟩, ⟨(-424198067745/274877906944 : ℚ), (1696792270977/1099511627776 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-17807926237132041/549755813888 : ℚ), (-397934202446930437/1099511627776 : ℚ), (46490427102628287/137438953472 : ℚ)], ![⟨(-266940807923/1099511627776 : ℚ), (133470403985/549755813888 : ℚ)⟩, ⟨(-1701330624409/1099511627776 : ℚ), (850665312203/549755813888 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-33117001595412915/1099511627776 : ℚ), (-25798175376401827/68719476736 : ℚ), (409394824052602595/1099511627776 : ℚ)], ![⟨(-134005371003/549755813888 : ℚ), (268010742053/1099511627776 : ℚ)⟩, ⟨(-26680896179/17179869184 : ℚ), (1707577355453/1099511627776 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-7574604864386503/274877906944 : ℚ), (-218791995049724429/549755813888 : ℚ), (56742534119475393/137438953472 : ℚ)], ![⟨(-269477050339/1099511627776 : ℚ), (134738525193/549755813888 : ℚ)⟩, ⟨(-1716183497799/1099511627776 : ℚ), (429045874449/274877906944 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-27358706697191689/1099511627776 : ℚ), (-58587535628023379/137438953472 : ℚ), (253809143491691189/549755813888 : ℚ)], ![⟨(-135744704993/549755813888 : ℚ), (271489410033/1099511627776 : ℚ)⟩, ⟨(-864023484413/549755813888 : ℚ), (1728046968823/1099511627776 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-1529120745939923/68719476736 : ℚ), (-125884094342616055/274877906944 : ℚ), (572424054358762031/1099511627776 : ℚ)], ![⟨(-274274294435/1099511627776 : ℚ), (137137147241/549755813888 : ℚ)⟩, ⟨(-1744489517169/1099511627776 : ℚ), (1744489517165/1099511627776 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-21747036512338711/1099511627776 : ℚ), (-270259888513462707/549755813888 : ℚ), (650390154851037427/1099511627776 : ℚ)], ![⟨(-139059744161/549755813888 : ℚ), (278119488369/1099511627776 : ℚ)⟩, ⟨(-1767227381975/1099511627776 : ℚ), (1767227381971/1099511627776 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-9643923802669335/549755813888 : ℚ), (-144757907824893087/274877906944 : ℚ), (371831253355605269/549755813888 : ℚ)], ![⟨(-70850831517/274877906944 : ℚ), (70850831529/274877906944 : ℚ)⟩, ⟨(-1798511662869/1099511627776 : ℚ), (1798511662865/1099511627776 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-17139482076900735/1099511627776 : ℚ), (-619375801621368053/1099511627776 : ℚ), (854678287811502669/1099511627776 : ℚ)], ![⟨(-290575713655/1099511627776 : ℚ), (290575713703/1099511627776 : ℚ)⟩, ⟨(-1841014495125/1099511627776 : ℚ), (920507247561/549755813888 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(-7851767502168907/549755813888 : ℚ), (-652700904552089887/1099511627776 : ℚ), (955070533943568183/1099511627776 : ℚ)], ![⟨(-148432558495/549755813888 : ℚ), (148432558519/549755813888 : ℚ)⟩, ⟨(-234796109261/137438953472 : ℚ), (1878368874085/1099511627776 : ℚ)⟩]⟩
def certs14 : List QuadraticTangentStepCertificate := []
def slices14 : List ScalarTangentTrace.Slice := []
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := rfl
theorem integration_checked14 : QuadraticTangentTrace.check Leg7Tangent.Q0.state128 certs14 = true := rfl
def certs13 : List QuadraticTangentStepCertificate := Leg7Tangent.Q0.step127 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q0.step127 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q0.step127 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg7Tangent.Q0.state127 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q0.step127_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg7Tangent.Q0.step126 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q0.step126 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q0.step126 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg7Tangent.Q0.state126 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q0.step126_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg7Tangent.Q0.step125 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q0.step125 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q0.step125 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg7Tangent.Q0.state125 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q0.step125_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg7Tangent.Q0.step124 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q0.step124 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q0.step124 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg7Tangent.Q0.state124 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q0.step124_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg7Tangent.Q0.step123 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q0.step123 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q0.step123 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg7Tangent.Q0.state123 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q0.step123_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg7Tangent.Q0.step122 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q0.step122 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q0.step122 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg7Tangent.Q0.state122 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q0.step122_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg7Tangent.Q0.step121 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q0.step121 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q0.step121 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg7Tangent.Q0.state121 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q0.step121_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg7Tangent.Q0.step120 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q0.step120 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q0.step120 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg7Tangent.Q0.state120 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q0.step120_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg7Tangent.Q0.step119 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q0.step119 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q0.step119 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg7Tangent.Q0.state119 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q0.step119_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg7Tangent.Q0.step118 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q0.step118 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q0.step118 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg7Tangent.Q0.state118 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q0.step118_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg7Tangent.Q0.step117 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q0.step117 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q0.step117 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg7Tangent.Q0.state117 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q0.step117_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg7Tangent.Q0.step116 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q0.step116 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q0.step116 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg7Tangent.Q0.state116 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q0.step116_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg7Tangent.Q0.step115 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q0.step115 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q0.step115 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg7Tangent.Q0.state115 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q0.step115_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg7Tangent.Q0.step114 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q0.step114 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q0.step114 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg7Tangent.Q0.state114 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q0.step114_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg7Tangent.Q0.state114.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg7Tangent.Q0.state114 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg7Tangent.Q0.state114.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg7ProjectedModels.before 0).take 114
theorem split_before : earlyTrace ++ certs0 = Leg7ProjectedModels.before 0 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg7ProjectedModels.initial 0) earlyTrace = Leg7Tangent.Q0.state114 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg7Tangent.Q0.state114 certs0 = (Leg7ProjectedModels.step 0).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg7ProjectedModels.before_elapsed 0
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 0 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice14.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 0)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg7ProjectedModels.step 0).input (terminal 0 0)
      (slice14.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 6).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 6).chart v) (SectionLegWindow.sourceDirection 7 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg7ProjectedModels.initial 0) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg7ProjectedModels.before_checked 0) 114)
    (Leg7ProjectedModels.initial_represents 0 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg7Tangent.Q0.state114 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(10236430146685/1099511627776 : ℚ), (5722433190547/549755813888 : ℚ)⟩, ⟨(-464663439789/1099511627776 : ℚ), (4364889025109/1099511627776 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice14.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg7ProjectedModels.model 0).scalarEntry 12 positionTilt rowTilt (terminal 0)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg7ProjectedModels.model 0).scalarEntry 12 positionTilt rowTilt (terminal 0)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg7ProjectedModels.model 0).entry 12 positionTilt rowTilt (terminal 0)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow7.mapDerivative (SourceGrid.cell grid (quarter 0)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg7ProjectedModels.model 0).scalarEntry_mem 12 positionTilt rowTilt (terminal 0)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg7ProjectedModels.model 0).entry_mem 12 positionTilt rowTilt (terminal 0) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg7ScalarQuarter0
