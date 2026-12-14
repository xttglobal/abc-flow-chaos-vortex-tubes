/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg3ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg3ScalarQuarter2
open Set Leg3 Leg3ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-46978330387919335/1099511627776 : ℚ), (-57788278260998991/137438953472 : ℚ), (14594123739333241/1099511627776 : ℚ)], ![⟨(-49685471361/274877906944 : ℚ), (12421367843/68719476736 : ℚ)⟩, ⟨(-373261578855/274877906944 : ℚ), (1493046315419/1099511627776 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-6179206457740299/137438953472 : ℚ), (-483508558108164831/1099511627776 : ℚ), (120565461449522581/1099511627776 : ℚ)], ![⟨(-198971687615/1099511627776 : ℚ), (198971687659/1099511627776 : ℚ)⟩, ⟨(-373616228173/274877906944 : ℚ), (1494464912691/1099511627776 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-51021440762972077/1099511627776 : ℚ), (-65001848988042387/137438953472 : ℚ), (114830644483032011/549755813888 : ℚ)], ![⟨(-199218930657/1099511627776 : ℚ), (199218930701/1099511627776 : ℚ)⟩, ⟨(-186999258539/137438953472 : ℚ), (186999258539/137438953472 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-402870732205201/8589934592 : ℚ), (-579606067869047079/1099511627776 : ℚ), (173465191666354797/549755813888 : ℚ)], ![⟨(-49873727399/274877906944 : ℚ), (24936863705/137438953472 : ℚ)⟩, ⟨(-748851240781/549755813888 : ℚ), (1497702481561/1099511627776 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-1593541477982137/34359738368 : ℚ), (-258640379571144527/549755813888 : ℚ), (411678450452986663/1099511627776 : ℚ)], ![⟨(-99903896561/549755813888 : ℚ), (99903896583/549755813888 : ℚ)⟩, ⟨(-749818876881/549755813888 : ℚ), (1499637753761/1099511627776 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-6167397538939791/137438953472 : ℚ), (-492505371404099809/1099511627776 : ℚ), (226456856682469153/549755813888 : ℚ)], ![⟨(-100088592619/549755813888 : ℚ), (100088592641/549755813888 : ℚ)⟩, ⟨(-751075375825/549755813888 : ℚ), (1502150751649/1099511627776 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-23379173413578035/549755813888 : ℚ), (-246906403668154239/549755813888 : ℚ), (497389407128161281/1099511627776 : ℚ)], ![⟨(-200674789601/1099511627776 : ℚ), (200674789645/1099511627776 : ℚ)⟩, ⟨(-752779005323/549755813888 : ℚ), (1505558010645/1099511627776 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-21742763554412227/549755813888 : ℚ), (-513305374080794959/1099511627776 : ℚ), (274408100009545485/549755813888 : ℚ)], ![⟨(-201353997479/1099511627776 : ℚ), (100676998761/549755813888 : ℚ)⟩, ⟨(-23597445699/17179869184 : ℚ), (1510236524735/1099511627776 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-39790690572150727/1099511627776 : ℚ), (-545091492691197701/1099511627776 : ℚ), (610162325765928157/1099511627776 : ℚ)], ![⟨(-50570739455/274877906944 : ℚ), (202282957863/1099511627776 : ℚ)⟩, ⟨(-758336378327/549755813888 : ℚ), (1516672756653/1099511627776 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-17967395399154035/549755813888 : ℚ), (-292383695736531699/549755813888 : ℚ), (171035922785028445/274877906944 : ℚ)], ![⟨(-203557522667/1099511627776 : ℚ), (101778761355/549755813888 : ℚ)⟩, ⟨(-762771383047/549755813888 : ℚ), (1525542766093/1099511627776 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-16069428538693401/549755813888 : ℚ), (-157312382768115365/274877906944 : ℚ), (193367642915839771/274877906944 : ℚ)], ![⟨(-205323995495/1099511627776 : ℚ), (205323995539/1099511627776 : ℚ)⟩, ⟨(-1537841653117/1099511627776 : ℚ), (384460413279/274877906944 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-28569966918585921/1099511627776 : ℚ), (-338347413301250263/549755813888 : ℚ), (880986343684578487/1099511627776 : ℚ)], ![⟨(-207767921555/1099511627776 : ℚ), (103883960799/549755813888 : ℚ)⟩, ⟨(-1554870783817/1099511627776 : ℚ), (777435391909/549755813888 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-12670593574215325/549755813888 : ℚ), (-363221304198384023/549755813888 : ℚ), (504902190887764979/549755813888 : ℚ)], ![⟨(-52783054409/274877906944 : ℚ), (211132217679/1099511627776 : ℚ)⟩, ⟨(-1578331749625/1099511627776 : ℚ), (1578331749627/1099511627776 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-22519945220709347/1099511627776 : ℚ), (-194748333250179979/274877906944 : ℚ), (1163625043669961663/1099511627776 : ℚ)], ![⟨(-107853069915/549755813888 : ℚ), (215706139873/1099511627776 : ℚ)⟩, ⟨(-1610250209493/1099511627776 : ℚ), (805125104747/549755813888 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(-20674869652680683/1099511627776 : ℚ), (-410842318375893617/549755813888 : ℚ), (649956795306670729/549755813888 : ℚ)], ![⟨(-109787887057/549755813888 : ℚ), (54893943539/274877906944 : ℚ)⟩, ⟨(-1637332878663/1099511627776 : ℚ), (204666609833/137438953472 : ℚ)⟩]⟩
def certs14 : List QuadraticTangentStepCertificate := []
def slices14 : List ScalarTangentTrace.Slice := []
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := rfl
theorem integration_checked14 : QuadraticTangentTrace.check Leg3Tangent.Q2.state127 certs14 = true := rfl
def certs13 : List QuadraticTangentStepCertificate := Leg3Tangent.Q2.step126 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q2.step126 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q2.step126 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg3Tangent.Q2.state126 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q2.step126_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg3Tangent.Q2.step125 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q2.step125 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q2.step125 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg3Tangent.Q2.state125 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q2.step125_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg3Tangent.Q2.step124 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q2.step124 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q2.step124 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg3Tangent.Q2.state124 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q2.step124_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg3Tangent.Q2.step123 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q2.step123 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q2.step123 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg3Tangent.Q2.state123 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q2.step123_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg3Tangent.Q2.step122 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q2.step122 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q2.step122 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg3Tangent.Q2.state122 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q2.step122_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg3Tangent.Q2.step121 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q2.step121 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q2.step121 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg3Tangent.Q2.state121 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q2.step121_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg3Tangent.Q2.step120 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q2.step120 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q2.step120 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg3Tangent.Q2.state120 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q2.step120_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg3Tangent.Q2.step119 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q2.step119 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q2.step119 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg3Tangent.Q2.state119 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q2.step119_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg3Tangent.Q2.step118 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q2.step118 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q2.step118 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg3Tangent.Q2.state118 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q2.step118_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg3Tangent.Q2.step117 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q2.step117 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q2.step117 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg3Tangent.Q2.state117 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q2.step117_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg3Tangent.Q2.step116 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q2.step116 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q2.step116 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg3Tangent.Q2.state116 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q2.step116_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg3Tangent.Q2.step115 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q2.step115 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q2.step115 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg3Tangent.Q2.state115 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q2.step115_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg3Tangent.Q2.step114 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q2.step114 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q2.step114 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg3Tangent.Q2.state114 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q2.step114_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg3Tangent.Q2.step113 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q2.step113 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q2.step113 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg3Tangent.Q2.state113 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q2.step113_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg3Tangent.Q2.state113.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg3Tangent.Q2.state113 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg3Tangent.Q2.state113.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg3ProjectedModels.before 2).take 113
theorem split_before : earlyTrace ++ certs0 = Leg3ProjectedModels.before 2 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg3ProjectedModels.initial 2) earlyTrace = Leg3Tangent.Q2.state113 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg3Tangent.Q2.state113 certs0 = (Leg3ProjectedModels.step 2).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg3ProjectedModels.before_elapsed 2
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 2 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice14.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 2)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg3ProjectedModels.step 2).input (terminal 2 0)
      (slice14.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 2).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 2).chart v) (SectionLegWindow.sourceDirection 3 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg3ProjectedModels.initial 2) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg3ProjectedModels.before_checked 2) 113)
    (Leg3ProjectedModels.initial_represents 2 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg3Tangent.Q2.state113 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(10689334197623/1099511627776 : ℚ), (5876754242791/549755813888 : ℚ)⟩, ⟨(254511037609/274877906944 : ℚ), (739531859707/137438953472 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice14.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg3ProjectedModels.model 2).scalarEntry 12 positionTilt rowTilt (terminal 2)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg3ProjectedModels.model 2).scalarEntry 12 positionTilt rowTilt (terminal 2)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg3ProjectedModels.model 2).entry 12 positionTilt rowTilt (terminal 2)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow3.mapDerivative (SourceGrid.cell grid (quarter 2)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg3ProjectedModels.model 2).scalarEntry_mem 12 positionTilt rowTilt (terminal 2)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg3ProjectedModels.model 2).entry_mem 12 positionTilt rowTilt (terminal 2) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg3ScalarQuarter2
