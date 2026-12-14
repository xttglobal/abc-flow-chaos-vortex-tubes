/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg3ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg3ScalarQuarter1
open Set Leg3 Leg3ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-25204475489597637/549755813888 : ℚ), (-260267751169912253/549755813888 : ℚ), (231252943728684939/1099511627776 : ℚ)], ![⟨(-83764766535/274877906944 : ℚ), (335059066109/1099511627776 : ℚ)⟩, ⟨(-620268566127/274877906944 : ℚ), (2481074264483/1099511627776 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-50938124324154717/1099511627776 : ℚ), (-578301998673486207/1099511627776 : ℚ), (348773766681328911/1099511627776 : ℚ)], ![⟨(-335333037965/1099511627776 : ℚ), (167666518967/549755813888 : ℚ)⟩, ⟨(-310345781407/137438953472 : ℚ), (2482766251231/1099511627776 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-6295079252974707/137438953472 : ℚ), (-4033665010372969/8589934592 : ℚ), (12888719235114581/34359738368 : ℚ)], ![⟨(-335643607387/1099511627776 : ℚ), (83910901839/274877906944 : ℚ)⟩, ⟨(-1242341298767/549755813888 : ℚ), (1242341298755/549755813888 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-6089653652898277/137438953472 : ℚ), (-491713945119263853/1099511627776 : ℚ), (226840124787442803/549755813888 : ℚ)], ![⟨(-336010729807/1099511627776 : ℚ), (21000670611/68719476736 : ℚ)⟩, ⟨(-2487175616327/1099511627776 : ℚ), (1243587808151/549755813888 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-23080154306802975/549755813888 : ℚ), (-246552173366746063/549755813888 : ℚ), (498204539865149929/1099511627776 : ℚ)], ![⟨(-336505338089/1099511627776 : ℚ), (168252669029/549755813888 : ℚ)⟩, ⟨(-2490556267939/1099511627776 : ℚ), (1245278133957/549755813888 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-42922257927183497/1099511627776 : ℚ), (-512611592599574339/1099511627776 : ℚ), (549711454577160343/1099511627776 : ℚ)], ![⟨(-168590228347/549755813888 : ℚ), (42147557083/137438953472 : ℚ)⟩, ⟨(-2495198356085/1099511627776 : ℚ), (623799589015/274877906944 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-39269859347766889/1099511627776 : ℚ), (-136090979132273765/274877906944 : ℚ), (611165443567859963/1099511627776 : ℚ)], ![⟨(-169051905207/549755813888 : ℚ), (338103810385/1099511627776 : ℚ)⟩, ⟨(-2501584534505/1099511627776 : ℚ), (2501584534479/1099511627776 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-4432578639666593/137438953472 : ℚ), (-18249183566885651/34359738368 : ℚ), (685282607222150401/1099511627776 : ℚ)], ![⟨(-339371177851/1099511627776 : ℚ), (169685588911/549755813888 : ℚ)⟩, ⟨(-2510387921875/1099511627776 : ℚ), (1255193960925/549755813888 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-31712439029050467/1099511627776 : ℚ), (-157093039248849257/274877906944 : ℚ), (387388076341523043/549755813888 : ℚ)], ![⟨(-170563859241/549755813888 : ℚ), (341127718453/1099511627776 : ℚ)⟩, ⟨(-630648774153/274877906944 : ℚ), (2522595096587/1099511627776 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-28189810176470011/1099511627776 : ℚ), (-675727925674892115/1099511627776 : ℚ), (882495076758599369/1099511627776 : ℚ)], ![⟨(-2684046993/8589934592 : ℚ), (343558015075/1099511627776 : ℚ)⟩, ⟨(-2539498324799/1099511627776 : ℚ), (1269749162387/549755813888 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-3125494962513067/137438953472 : ℚ), (-362695427590002445/549755813888 : ℚ), (63222651171510909/68719476736 : ℚ)], ![⟨(-173451788517/549755813888 : ℚ), (86725894251/274877906944 : ℚ)⟩, ⟨(-640696557993/274877906944 : ℚ), (640696557987/274877906944 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-2777640256176191/137438953472 : ℚ), (-777870282301232971/1099511627776 : ℚ), (1165696400334392999/1099511627776 : ℚ)], ![⟨(-351451752683/1099511627776 : ℚ), (175725876327/549755813888 : ℚ)⟩, ⟨(-2594467313385/1099511627776 : ℚ), (162154207085/68719476736 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-10200855818256021/549755813888 : ℚ), (-820521627009359669/1099511627776 : ℚ), (1302286122847418819/1099511627776 : ℚ)], ![⟨(-693943403/2147483648 : ℚ), (88824755577/274877906944 : ℚ)⟩, ⟨(-655336163499/274877906944 : ℚ), (2621344653969/1099511627776 : ℚ)⟩]⟩
def certs12 : List QuadraticTangentStepCertificate := []
def slices12 : List ScalarTangentTrace.Slice := []
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := rfl
theorem integration_checked12 : QuadraticTangentTrace.check Leg3Tangent.Q1.state127 certs12 = true := rfl
def certs11 : List QuadraticTangentStepCertificate := Leg3Tangent.Q1.step126 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q1.step126 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q1.step126 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg3Tangent.Q1.state126 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q1.step126_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg3Tangent.Q1.step125 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q1.step125 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q1.step125 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg3Tangent.Q1.state125 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q1.step125_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg3Tangent.Q1.step124 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q1.step124 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q1.step124 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg3Tangent.Q1.state124 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q1.step124_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg3Tangent.Q1.step123 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q1.step123 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q1.step123 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg3Tangent.Q1.state123 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q1.step123_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg3Tangent.Q1.step122 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q1.step122 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q1.step122 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg3Tangent.Q1.state122 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q1.step122_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg3Tangent.Q1.step121 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q1.step121 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q1.step121 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg3Tangent.Q1.state121 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q1.step121_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg3Tangent.Q1.step120 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q1.step120 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q1.step120 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg3Tangent.Q1.state120 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q1.step120_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg3Tangent.Q1.step119 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q1.step119 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q1.step119 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg3Tangent.Q1.state119 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q1.step119_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg3Tangent.Q1.step118 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q1.step118 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q1.step118 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg3Tangent.Q1.state118 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q1.step118_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg3Tangent.Q1.step117 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q1.step117 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q1.step117 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg3Tangent.Q1.state117 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q1.step117_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg3Tangent.Q1.step116 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q1.step116 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q1.step116 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg3Tangent.Q1.state116 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q1.step116_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg3Tangent.Q1.step115 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q1.step115 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q1.step115 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg3Tangent.Q1.state115 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q1.step115_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg3Tangent.Q1.state115.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg3Tangent.Q1.state115 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg3Tangent.Q1.state115.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg3ProjectedModels.before 1).take 115
theorem split_before : earlyTrace ++ certs0 = Leg3ProjectedModels.before 1 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg3ProjectedModels.initial 1) earlyTrace = Leg3Tangent.Q1.state115 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg3Tangent.Q1.state115 certs0 = (Leg3ProjectedModels.step 1).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg3ProjectedModels.before_elapsed 1
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 1 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice12.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 1)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg3ProjectedModels.step 1).input (terminal 1 0)
      (slice12.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 2).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 2).chart v) (SectionLegWindow.sourceDirection 3 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg3ProjectedModels.initial 1) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg3ProjectedModels.before_checked 1) 115)
    (Leg3ProjectedModels.initial_represents 1 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg3Tangent.Q1.state115 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(5270659702869/549755813888 : ℚ), (11603287368389/1099511627776 : ℚ)⟩, ⟨(117976904729/549755813888 : ℚ), (2552218073557/549755813888 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice12.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg3ProjectedModels.model 1).scalarEntry 12 positionTilt rowTilt (terminal 1)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg3ProjectedModels.model 1).scalarEntry 12 positionTilt rowTilt (terminal 1)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg3ProjectedModels.model 1).entry 12 positionTilt rowTilt (terminal 1)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow3.mapDerivative (SourceGrid.cell grid (quarter 1)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg3ProjectedModels.model 1).scalarEntry_mem 12 positionTilt rowTilt (terminal 1)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg3ProjectedModels.model 1).entry_mem 12 positionTilt rowTilt (terminal 1) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg3ScalarQuarter1
