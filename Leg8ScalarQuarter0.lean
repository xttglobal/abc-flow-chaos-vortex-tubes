/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg8ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg8ScalarQuarter0
open Set Leg8 Leg8ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-38001314015978483/1099511627776 : ℚ), (-376891694363791127/1099511627776 : ℚ), (3486744444489959/274877906944 : ℚ)], ![⟨(-58941431385/274877906944 : ℚ), (235765725551/1099511627776 : ℚ)⟩, ⟨(-1424064233655/1099511627776 : ℚ), (356016058399/274877906944 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-39938935281556855/1099511627776 : ℚ), (-197371804056464409/549755813888 : ℚ), (100150613750524705/1099511627776 : ℚ)], ![⟨(-236047450639/1099511627776 : ℚ), (118023725325/549755813888 : ℚ)⟩, ⟨(-1425479098557/1099511627776 : ℚ), (712739549249/549755813888 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-41166608543208259/1099511627776 : ℚ), (-212728696174481411/549755813888 : ℚ), (188962047482722737/1099511627776 : ℚ)], ![⟨(-236353219993/1099511627776 : ℚ), (59088305001/274877906944 : ℚ)⟩, ⟨(-713509618827/549755813888 : ℚ), (1427019237595/1099511627776 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-20774080743807789/549755813888 : ℚ), (-469926614509896451/1099511627776 : ℚ), (142274172770358993/549755813888 : ℚ)], ![⟨(-236696846127/1099511627776 : ℚ), (118348423069/549755813888 : ℚ)⟩, ⟨(-178594177885/137438953472 : ℚ), (1428753423021/1099511627776 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-10256598960598289/274877906944 : ℚ), (-210450069050148469/549755813888 : ℚ), (83926092707364949/274877906944 : ℚ)], ![⟨(-237087985809/1099511627776 : ℚ), (59271996455/274877906944 : ℚ)⟩, ⟨(-1430727880107/1099511627776 : ℚ), (89420492503/68719476736 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-19819995806535915/549755813888 : ℚ), (-25121814994721697/68719476736 : ℚ), (369401112971212389/1099511627776 : ℚ)], ![⟨(-14847181463/68719476736 : ℚ), (237554903419/1099511627776 : ℚ)⟩, ⟨(-1433292180435/1099511627776 : ℚ), (1433292180375/1099511627776 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-37517723228760809/1099511627776 : ℚ), (-50486877465247401/137438953472 : ℚ), (202919698325533547/549755813888 : ℚ)], ![⟨(-119093519923/549755813888 : ℚ), (238187039857/1099511627776 : ℚ)⟩, ⟨(-718393120373/549755813888 : ℚ), (718393120343/549755813888 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-1089115246753033/34359738368 : ℚ), (-420386036785184383/1099511627776 : ℚ), (448015871921205895/1099511627776 : ℚ)], ![⟨(-59763060625/274877906944 : ℚ), (239052242511/1099511627776 : ℚ)⟩, ⟨(-90099789161/68719476736 : ℚ), (360399156629/274877906944 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-31859891147135347/1099511627776 : ℚ), (-446679849010861805/1099511627776 : ℚ), (7786500843041511/17179869184 : ℚ)], ![⟨(-240237356151/1099511627776 : ℚ), (120118678081/549755813888 : ℚ)⟩, ⟨(-1448222826813/1099511627776 : ℚ), (724111413377/549755813888 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-14375531649612901/549755813888 : ℚ), (-479241220100504459/1099511627776 : ℚ), (69875643415799253/137438953472 : ℚ)], ![⟨(-241866063289/1099511627776 : ℚ), (60466515825/274877906944 : ℚ)⟩, ⟨(-364341929989/274877906944 : ℚ), (728683859949/549755813888 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-3212579048952457/137438953472 : ℚ), (-515609715799810643/1099511627776 : ℚ), (632224501930170859/1099511627776 : ℚ)], ![⟨(-244120986181/1099511627776 : ℚ), (244120986193/1099511627776 : ℚ)⟩, ⟨(-1470050594847/1099511627776 : ℚ), (1470050594789/1099511627776 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-22840266260937203/1099511627776 : ℚ), (-554334526678025885/1099511627776 : ℚ), (360151338646127747/549755813888 : ℚ)], ![⟨(-123618582079/549755813888 : ℚ), (123618582085/549755813888 : ℚ)⟩, ⟨(-371901571997/274877906944 : ℚ), (1487606287929/1099511627776 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-20258406492357711/1099511627776 : ℚ), (-594927267913705219/1099511627776 : ℚ), (825769420247998149/1099511627776 : ℚ)], ![⟨(-125760480791/549755813888 : ℚ), (125760480797/549755813888 : ℚ)⟩, ⟨(-1511770638455/1099511627776 : ℚ), (1511770638397/1099511627776 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-18007296000274069/1099511627776 : ℚ), (-1245793861007803/2147483648 : ℚ), (475823493443047571/549755813888 : ℚ)], ![⟨(-257334540635/1099511627776 : ℚ), (257334540647/1099511627776 : ℚ)⟩, ⟨(-1544590574613/1099511627776 : ℚ), (1544590574555/1099511627776 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(-16618245320233149/1099511627776 : ℚ), (-83831371220478297/137438953472 : ℚ), (264052117694756571/274877906944 : ℚ)], ![⟨(-130909671011/549755813888 : ℚ), (261819342035/1099511627776 : ℚ)⟩, ⟨(-1569978101643/1099511627776 : ℚ), (98123631349/68719476736 : ℚ)⟩]⟩
def certs14 : List QuadraticTangentStepCertificate := []
def slices14 : List ScalarTangentTrace.Slice := []
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := rfl
theorem integration_checked14 : QuadraticTangentTrace.check Leg8Tangent.Q0.state127 certs14 = true := rfl
def certs13 : List QuadraticTangentStepCertificate := Leg8Tangent.Q0.step126 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q0.step126 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q0.step126 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg8Tangent.Q0.state126 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q0.step126_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg8Tangent.Q0.step125 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q0.step125 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q0.step125 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg8Tangent.Q0.state125 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q0.step125_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg8Tangent.Q0.step124 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q0.step124 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q0.step124 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg8Tangent.Q0.state124 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q0.step124_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg8Tangent.Q0.step123 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q0.step123 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q0.step123 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg8Tangent.Q0.state123 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q0.step123_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg8Tangent.Q0.step122 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q0.step122 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q0.step122 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg8Tangent.Q0.state122 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q0.step122_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg8Tangent.Q0.step121 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q0.step121 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q0.step121 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg8Tangent.Q0.state121 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q0.step121_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg8Tangent.Q0.step120 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q0.step120 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q0.step120 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg8Tangent.Q0.state120 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q0.step120_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg8Tangent.Q0.step119 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q0.step119 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q0.step119 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg8Tangent.Q0.state119 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q0.step119_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg8Tangent.Q0.step118 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q0.step118 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q0.step118 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg8Tangent.Q0.state118 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q0.step118_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg8Tangent.Q0.step117 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q0.step117 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q0.step117 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg8Tangent.Q0.state117 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q0.step117_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg8Tangent.Q0.step116 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q0.step116 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q0.step116 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg8Tangent.Q0.state116 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q0.step116_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg8Tangent.Q0.step115 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q0.step115 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q0.step115 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg8Tangent.Q0.state115 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q0.step115_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg8Tangent.Q0.step114 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q0.step114 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q0.step114 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg8Tangent.Q0.state114 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q0.step114_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg8Tangent.Q0.step113 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q0.step113 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q0.step113 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg8Tangent.Q0.state113 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q0.step113_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg8Tangent.Q0.state113.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg8Tangent.Q0.state113 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg8Tangent.Q0.state113.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg8ProjectedModels.before 0).take 113
theorem split_before : earlyTrace ++ certs0 = Leg8ProjectedModels.before 0 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg8ProjectedModels.initial 0) earlyTrace = Leg8Tangent.Q0.state113 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg8Tangent.Q0.state113 certs0 = (Leg8ProjectedModels.step 0).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg8ProjectedModels.before_elapsed 0
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 0 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice14.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 0)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg8ProjectedModels.step 0).input (terminal 0 0)
      (slice14.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 7).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 7).chart v) (SectionLegWindow.sourceDirection 8 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg8ProjectedModels.initial 0) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg8ProjectedModels.before_checked 0) 113)
    (Leg8ProjectedModels.initial_represents 0 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg8Tangent.Q0.state113 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(10360370070181/1099511627776 : ℚ), (11478121078897/1099511627776 : ℚ)⟩, ⟨(-256038134219/549755813888 : ℚ), (1875436051701/549755813888 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice14.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg8ProjectedModels.model 0).scalarEntry 12 positionTilt rowTilt (terminal 0)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg8ProjectedModels.model 0).scalarEntry 12 positionTilt rowTilt (terminal 0)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg8ProjectedModels.model 0).entry 12 positionTilt rowTilt (terminal 0)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow8.mapDerivative (SourceGrid.cell grid (quarter 0)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg8ProjectedModels.model 0).scalarEntry_mem 12 positionTilt rowTilt (terminal 0)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg8ProjectedModels.model 0).entry_mem 12 positionTilt rowTilt (terminal 0) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg8ScalarQuarter0
