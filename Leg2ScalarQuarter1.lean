/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg2ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg2ScalarQuarter1
open Set Leg2 Leg2ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-22273437477091285/549755813888 : ℚ), (-437125315704757635/1099511627776 : ℚ), (13717399542343293/549755813888 : ℚ)], ![⟨(-214443852563/1099511627776 : ℚ), (26805481573/137438953472 : ℚ)⟩, ⟨(-752647874219/549755813888 : ℚ), (1505295748457/1099511627776 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-46743589069646561/1099511627776 : ℚ), (-458749228248838679/1099511627776 : ℚ), (63699092508624641/549755813888 : ℚ)], ![⟨(-214683431431/1099511627776 : ℚ), (53670857863/274877906944 : ℚ)⟩, ⟨(-1506686094109/1099511627776 : ℚ), (94167880883/68719476736 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-24047856453519847/549755813888 : ℚ), (-62013314349627531/137438953472 : ℚ), (7215504583887305/34359738368 : ℚ)], ![⟨(-107471652487/549755813888 : ℚ), (214943304995/1099511627776 : ℚ)⟩, ⟨(-1508197617125/1099511627776 : ℚ), (188524702143/137438953472 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-24225516041339035/549755813888 : ℚ), (-266396212057585713/549755813888 : ℚ), (342949332309321643/1099511627776 : ℚ)], ![⟨(-6726090767/34359738368 : ℚ), (215234904565/1099511627776 : ℚ)⟩, ⟨(-1509895705015/1099511627776 : ℚ), (754947852517/549755813888 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-47752044509384409/1099511627776 : ℚ), (-480465601061684291/1099511627776 : ℚ), (195825268258438401/549755813888 : ℚ)], ![⟨(-107782956585/549755813888 : ℚ), (107782956595/549755813888 : ℚ)⟩, ⟨(-1511833437737/1099511627776 : ℚ), (1511833437757/1099511627776 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-5756702051871165/137438953472 : ℚ), (-57678662329005103/137438953472 : ℚ), (430754241821936161/1099511627776 : ℚ)], ![⟨(-215965700059/1099511627776 : ℚ), (215965700079/1099511627776 : ℚ)⟩, ⟨(-1514385428757/1099511627776 : ℚ), (757192714389/549755813888 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-43513863762277909/1099511627776 : ℚ), (-465601416335601853/1099511627776 : ℚ), (473465017750891513/1099511627776 : ℚ)], ![⟨(-216506531785/1099511627776 : ℚ), (54126632951/274877906944 : ℚ)⟩, ⟨(-1517860134381/1099511627776 : ℚ), (758930067201/549755813888 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-20180633143456447/549755813888 : ℚ), (-60739553581695751/137438953472 : ℚ), (523134439134086871/1099511627776 : ℚ)], ![⟨(-217245779517/1099511627776 : ℚ), (13577861221/68719476736 : ℚ)⟩, ⟨(-190329762071/137438953472 : ℚ), (380659524147/274877906944 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-2303167155099037/68719476736 : ℚ), (-517077572223880559/1099511627776 : ℚ), (145625217678182175/274877906944 : ℚ)], ![⟨(-218257300557/1099511627776 : ℚ), (6820540643/34359738368 : ℚ)⟩, ⟨(-1529213913773/1099511627776 : ℚ), (764606956897/549755813888 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-16611542842078147/549755813888 : ℚ), (-555148252499789445/1099511627776 : ℚ), (163526634812941811/274877906944 : ℚ)], ![⟨(-54912160427/274877906944 : ℚ), (219648641727/1099511627776 : ℚ)⟩, ⟨(-769145998091/549755813888 : ℚ), (1538291996203/1099511627776 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-14839490430143597/549755813888 : ℚ), (-149354145778584543/274877906944 : ℚ), (740509794128649907/1099511627776 : ℚ)], ![⟨(-110787995893/549755813888 : ℚ), (110787995903/549755813888 : ℚ)⟩, ⟨(-775439531803/549755813888 : ℚ), (387719765907/274877906944 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-13183706015916489/549755813888 : ℚ), (-642324761773115889/1099511627776 : ℚ), (211102527601540563/274877906944 : ℚ)], ![⟨(-224240768699/1099511627776 : ℚ), (14015048045/68719476736 : ℚ)⟩, ⟨(-392075201129/274877906944 : ℚ), (196037600567/137438953472 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-23387496179476017/1099511627776 : ℚ), (-689418246802355663/1099511627776 : ℚ), (968790412206878495/1099511627776 : ℚ)], ![⟨(-227903436927/1099511627776 : ℚ), (56975859237/274877906944 : ℚ)⟩, ⟨(-796134610461/549755813888 : ℚ), (796134610471/549755813888 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-20797026275683979/1099511627776 : ℚ), (-739334622656623045/1099511627776 : ℚ), (279317378623466097/274877906944 : ℚ)], ![⟨(-58217115377/274877906944 : ℚ), (116434230765/549755813888 : ℚ)⟩, ⟨(-101549005321/68719476736 : ℚ), (812392042577/549755813888 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(-19405340550842005/1099511627776 : ℚ), (-96535612328701557/137438953472 : ℚ), (611554398518014761/549755813888 : ℚ)], ![⟨(-117983562361/549755813888 : ℚ), (29495890593/137438953472 : ℚ)⟩, ⟨(-1645157284425/1099511627776 : ℚ), (1645157284443/1099511627776 : ℚ)⟩]⟩
def certs14 : List QuadraticTangentStepCertificate := []
def slices14 : List ScalarTangentTrace.Slice := []
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := rfl
theorem integration_checked14 : QuadraticTangentTrace.check Leg2Tangent.Q1.state127 certs14 = true := rfl
def certs13 : List QuadraticTangentStepCertificate := Leg2Tangent.Q1.step126 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q1.step126 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q1.step126 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg2Tangent.Q1.state126 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q1.step126_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg2Tangent.Q1.step125 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q1.step125 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q1.step125 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg2Tangent.Q1.state125 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q1.step125_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg2Tangent.Q1.step124 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q1.step124 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q1.step124 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg2Tangent.Q1.state124 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q1.step124_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg2Tangent.Q1.step123 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q1.step123 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q1.step123 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg2Tangent.Q1.state123 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q1.step123_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg2Tangent.Q1.step122 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q1.step122 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q1.step122 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg2Tangent.Q1.state122 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q1.step122_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg2Tangent.Q1.step121 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q1.step121 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q1.step121 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg2Tangent.Q1.state121 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q1.step121_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg2Tangent.Q1.step120 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q1.step120 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q1.step120 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg2Tangent.Q1.state120 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q1.step120_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg2Tangent.Q1.step119 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q1.step119 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q1.step119 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg2Tangent.Q1.state119 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q1.step119_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg2Tangent.Q1.step118 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q1.step118 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q1.step118 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg2Tangent.Q1.state118 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q1.step118_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg2Tangent.Q1.step117 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q1.step117 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q1.step117 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg2Tangent.Q1.state117 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q1.step117_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg2Tangent.Q1.step116 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q1.step116 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q1.step116 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg2Tangent.Q1.state116 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q1.step116_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg2Tangent.Q1.step115 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q1.step115 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q1.step115 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg2Tangent.Q1.state115 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q1.step115_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg2Tangent.Q1.step114 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q1.step114 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q1.step114 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg2Tangent.Q1.state114 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q1.step114_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg2Tangent.Q1.step113 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg2Tangent.Q1.step113 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg2Tangent.Q1.step113 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg2Tangent.Q1.state113 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg2Tangent.Q1.step113_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg2Tangent.Q1.state113.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg2Tangent.Q1.state113 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg2Tangent.Q1.state113.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg2ProjectedModels.before 1).take 113
theorem split_before : earlyTrace ++ certs0 = Leg2ProjectedModels.before 1 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg2ProjectedModels.initial 1) earlyTrace = Leg2Tangent.Q1.state113 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg2Tangent.Q1.state113 certs0 = (Leg2ProjectedModels.step 1).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg2ProjectedModels.before_elapsed 1
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 1 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice14.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 1)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg2ProjectedModels.step 1).input (terminal 1 0)
      (slice14.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 1).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 1).chart v) (SectionLegWindow.sourceDirection 2 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg2ProjectedModels.initial 1) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg2ProjectedModels.before_checked 1) 113)
    (Leg2ProjectedModels.initial_represents 1 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg2Tangent.Q1.state113 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(10540543637745/1099511627776 : ℚ), (5803337051123/549755813888 : ℚ)⟩, ⟨(201717860467/1099511627776 : ℚ), (4851822439329/1099511627776 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice14.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg2ProjectedModels.model 1).scalarEntry 12 positionTilt rowTilt (terminal 1)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg2ProjectedModels.model 1).scalarEntry 12 positionTilt rowTilt (terminal 1)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg2ProjectedModels.model 1).entry 12 positionTilt rowTilt (terminal 1)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow2.mapDerivative (SourceGrid.cell grid (quarter 1)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg2ProjectedModels.model 1).scalarEntry_mem 12 positionTilt rowTilt (terminal 1)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg2ProjectedModels.model 1).entry_mem 12 positionTilt rowTilt (terminal 1) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg2ScalarQuarter1
