/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg7ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg7ScalarQuarter1
open Set Leg7 Leg7ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-19097922323022211/549755813888 : ℚ), (-364611746895174679/1099511627776 : ℚ), (67594682021581525/1099511627776 : ℚ)], ![⟨(-353885729399/1099511627776 : ℚ), (353885729473/1099511627776 : ℚ)⟩, ⟨(-2245484552693/1099511627776 : ℚ), (2245484552685/1099511627776 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-9855285546959139/274877906944 : ℚ), (-392266126592336457/1099511627776 : ℚ), (73446862455640307/549755813888 : ℚ)], ![⟨(-177128762495/549755813888 : ℚ), (354257525065/1099511627776 : ℚ)⟩, ⟨(-1123732839373/549755813888 : ℚ), (1123732839369/549755813888 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-39842027979671887/1099511627776 : ℚ), (-439376406028431215/1099511627776 : ℚ), (57691459361937637/274877906944 : ℚ)], ![⟨(-44334635469/137438953472 : ℚ), (354677083827/1099511627776 : ℚ)⟩, ⟨(-2249704609829/1099511627776 : ℚ), (2249704609821/1099511627776 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-19699001404367647/549755813888 : ℚ), (-420542449232145499/1099511627776 : ℚ), (2402401035457989/8589934592 : ℚ)], ![⟨(-88789175431/274877906944 : ℚ), (44394587725/137438953472 : ℚ)⟩, ⟨(-2252271388517/1099511627776 : ℚ), (563067847127/274877906944 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-19059972701843769/549755813888 : ℚ), (-99667612674798057/274877906944 : ℚ), (84635705916134915/274877906944 : ℚ)], ![⟨(-355738212863/1099511627776 : ℚ), (355738212939/1099511627776 : ℚ)⟩, ⟨(-2255635711633/1099511627776 : ℚ), (281954463953/137438953472 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-9031526173438103/274877906944 : ℚ), (-199256767387768571/549755813888 : ℚ), (371236694443184999/1099511627776 : ℚ)], ![⟨(-178262463209/549755813888 : ℚ), (178262463247/549755813888 : ℚ)⟩, ⟨(-17657920109/8589934592 : ℚ), (2260213773943/1099511627776 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-33597581656328845/1099511627776 : ℚ), (-206665145932237439/549755813888 : ℚ), (408646877193270317/1099511627776 : ℚ)], ![⟨(-357601964999/1099511627776 : ℚ), (89400491269/274877906944 : ℚ)⟩, ⟨(-2266515058111/1099511627776 : ℚ), (1133257529051/549755813888 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-30742785824570907/1099511627776 : ℚ), (-109541793330590013/274877906944 : ℚ), (56638533029440737/137438953472 : ℚ)], ![⟨(-359078042915/1099511627776 : ℚ), (22442377687/68719476736 : ℚ)⟩, ⟨(-1137598175669/549755813888 : ℚ), (2275196351329/1099511627776 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-27763248667234873/1099511627776 : ℚ), (-58667026196126661/137438953472 : ℚ), (253339968097665175/549755813888 : ℚ)], ![⟨(-22568942547/68719476736 : ℚ), (361103080829/1099511627776 : ℚ)⟩, ⟨(-2287160151079/1099511627776 : ℚ), (2287160151071/1099511627776 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-3103716462182761/137438953472 : ℚ), (-252120753943165315/549755813888 : ℚ), (35709712570554727/68719476736 : ℚ)], ![⟨(-363905440859/1099511627776 : ℚ), (363905440937/1099511627776 : ℚ)⟩, ⟨(-2303740883011/1099511627776 : ℚ), (2303740883003/1099511627776 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-2758919628638865/137438953472 : ℚ), (-541299737483432737/1099511627776 : ℚ), (649163613394951717/1099511627776 : ℚ)], ![⟨(-367774633969/1099511627776 : ℚ), (5746478657/17179869184 : ℚ)⟩, ⟨(-581667167573/274877906944 : ℚ), (2326668670283/1099511627776 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-9787765026670515/549755813888 : ℚ), (-144970722215721735/274877906944 : ℚ), (742244135442644713/1099511627776 : ℚ)], ![⟨(-186545700371/549755813888 : ℚ), (186545700411/549755813888 : ℚ)⟩, ⟨(-2358213748985/1099511627776 : ℚ), (147388359311/68719476736 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-17394385698279921/1099511627776 : ℚ), (-620287028694181521/1099511627776 : ℚ), (426511120232894455/549755813888 : ℚ)], ![⟨(-47538621791/137438953472 : ℚ), (47538621801/137438953472 : ℚ)⟩, ⟨(-2401073894833/1099511627776 : ℚ), (300134236853/137438953472 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-3984010006707069/274877906944 : ℚ), (-81705793515610177/137438953472 : ℚ), (476591767372311267/549755813888 : ℚ)], ![⟨(-193319523197/549755813888 : ℚ), (193319523237/549755813888 : ℚ)⟩, ⟨(-1219374235427/549755813888 : ℚ), (2438748470845/1099511627776 : ℚ)⟩]⟩
def certs13 : List QuadraticTangentStepCertificate := []
def slices13 : List ScalarTangentTrace.Slice := []
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := rfl
theorem integration_checked13 : QuadraticTangentTrace.check Leg7Tangent.Q1.state128 certs13 = true := rfl
def certs12 : List QuadraticTangentStepCertificate := Leg7Tangent.Q1.step127 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q1.step127 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q1.step127 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg7Tangent.Q1.state127 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q1.step127_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg7Tangent.Q1.step126 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q1.step126 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q1.step126 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg7Tangent.Q1.state126 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q1.step126_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg7Tangent.Q1.step125 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q1.step125 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q1.step125 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg7Tangent.Q1.state125 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q1.step125_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg7Tangent.Q1.step124 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q1.step124 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q1.step124 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg7Tangent.Q1.state124 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q1.step124_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg7Tangent.Q1.step123 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q1.step123 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q1.step123 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg7Tangent.Q1.state123 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q1.step123_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg7Tangent.Q1.step122 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q1.step122 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q1.step122 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg7Tangent.Q1.state122 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q1.step122_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg7Tangent.Q1.step121 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q1.step121 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q1.step121 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg7Tangent.Q1.state121 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q1.step121_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg7Tangent.Q1.step120 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q1.step120 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q1.step120 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg7Tangent.Q1.state120 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q1.step120_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg7Tangent.Q1.step119 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q1.step119 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q1.step119 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg7Tangent.Q1.state119 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q1.step119_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg7Tangent.Q1.step118 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q1.step118 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q1.step118 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg7Tangent.Q1.state118 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q1.step118_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg7Tangent.Q1.step117 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q1.step117 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q1.step117 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg7Tangent.Q1.state117 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q1.step117_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg7Tangent.Q1.step116 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q1.step116 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q1.step116 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg7Tangent.Q1.state116 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q1.step116_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg7Tangent.Q1.step115 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg7Tangent.Q1.step115 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg7Tangent.Q1.step115 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg7Tangent.Q1.state115 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg7Tangent.Q1.step115_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg7Tangent.Q1.state115.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg7Tangent.Q1.state115 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg7Tangent.Q1.state115.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg7ProjectedModels.before 1).take 115
theorem split_before : earlyTrace ++ certs0 = Leg7ProjectedModels.before 1 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg7ProjectedModels.initial 1) earlyTrace = Leg7Tangent.Q1.state115 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg7Tangent.Q1.state115 certs0 = (Leg7ProjectedModels.step 1).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg7ProjectedModels.before_elapsed 1
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 1 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice13.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 1)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg7ProjectedModels.step 1).input (terminal 1 0)
      (slice13.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 6).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 6).chart v) (SectionLegWindow.sourceDirection 7 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg7ProjectedModels.initial 1) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg7ProjectedModels.before_checked 1) 115)
    (Leg7ProjectedModels.initial_represents 1 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg7Tangent.Q1.state115 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(10395031587715/1099511627776 : ℚ), (11606271674315/1099511627776 : ℚ)⟩, ⟨(133901496449/549755813888 : ℚ), (5130214342503/1099511627776 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice13.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg7ProjectedModels.model 1).scalarEntry 12 positionTilt rowTilt (terminal 1)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg7ProjectedModels.model 1).scalarEntry 12 positionTilt rowTilt (terminal 1)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg7ProjectedModels.model 1).entry 12 positionTilt rowTilt (terminal 1)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow7.mapDerivative (SourceGrid.cell grid (quarter 1)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg7ProjectedModels.model 1).scalarEntry_mem 12 positionTilt rowTilt (terminal 1)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg7ProjectedModels.model 1).entry_mem 12 positionTilt rowTilt (terminal 1) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg7ScalarQuarter1
