/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg8ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg8ScalarQuarter1
open Set Leg8 Leg8ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-10105045726242139/274877906944 : ℚ), (-197186343910990001/549755813888 : ℚ), (12375079469402973/137438953472 : ℚ)], ![⟨(-319205022663/1099511627776 : ℚ), (79801255665/274877906944 : ℚ)⟩, ⟨(-1916512008371/1099511627776 : ℚ), (479128002089/274877906944 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-5208832155220667/137438953472 : ℚ), (-212512592117606337/549755813888 : ℚ), (23457658682060805/137438953472 : ℚ)], ![⟨(-319512962561/1099511627776 : ℚ), (319512962559/1099511627776 : ℚ)⟩, ⟨(-959033380905/549755813888 : ℚ), (1918066761795/1099511627776 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-21032732111155767/549755813888 : ℚ), (-470977512027738589/1099511627776 : ℚ), (283041347392716333/1099511627776 : ℚ)], ![⟨(-319859015447/1099511627776 : ℚ), (319859015445/1099511627776 : ℚ)⟩, ⟨(-239977170935/137438953472 : ℚ), (1919817367465/1099511627776 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-20772912859428985/549755813888 : ℚ), (-421684744691084153/1099511627776 : ℚ), (335077628125764323/1099511627776 : ℚ)], ![⟨(-320252973959/1099511627776 : ℚ), (160126486979/549755813888 : ℚ)⟩, ⟨(-1921810873803/1099511627776 : ℚ), (480452718447/274877906944 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-40149973198668423/1099511627776 : ℚ), (-201294796500133317/549755813888 : ℚ), (184384406136271397/549755813888 : ℚ)], ![⟨(-320722658265/1099511627776 : ℚ), (40090332283/137438953472 : ℚ)⟩, ⟨(-962197632205/549755813888 : ℚ), (1924395264395/1099511627776 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-19003759099221895/549755813888 : ℚ), (-50558748122037683/137438953472 : ℚ), (405166869370218237/1099511627776 : ℚ)], ![⟨(-321358471631/1099511627776 : ℚ), (160679235815/549755813888 : ℚ)⟩, ⟨(-1927916254437/1099511627776 : ℚ), (963958127211/549755813888 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-35312510242236493/1099511627776 : ℚ), (-420950611215156199/1099511627776 : ℚ), (447277396704906591/1099511627776 : ℚ)], ![⟨(-40278589413/137438953472 : ℚ), (322228715303/1099511627776 : ℚ)⟩, ⟨(-60398864301/34359738368 : ℚ), (1932763657617/1099511627776 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-32285596479803145/1099511627776 : ℚ), (-111818290320894925/274877906944 : ℚ), (124377236344705535/274877906944 : ℚ)], ![⟨(-161710378733/549755813888 : ℚ), (323420757465/1099511627776 : ℚ)⟩, ⟨(-969720418049/549755813888 : ℚ), (1939440836083/1099511627776 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-14569163570682311/549755813888 : ℚ), (-59986137509766659/137438953472 : ℚ), (279033267302323159/549755813888 : ℚ)], ![⟨(-325058414221/1099511627776 : ℚ), (81264603555/274877906944 : ℚ)⟩, ⟨(-487163391579/274877906944 : ℚ), (1948653566301/1099511627776 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-13024350567877501/549755813888 : ℚ), (-64540799802953659/137438953472 : ℚ), (631149103059818045/1099511627776 : ℚ)], ![⟨(-163662836565/549755813888 : ℚ), (327325673129/1099511627776 : ℚ)⟩, ⟨(-1961429895379/1099511627776 : ℚ), (490357473841/274877906944 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-11575227293620819/549755813888 : ℚ), (-555124275575944361/1099511627776 : ℚ), (359530296175149767/549755813888 : ℚ)], ![⟨(-330458760567/1099511627776 : ℚ), (165229380283/549755813888 : ℚ)⟩, ⟨(-494778479203/274877906944 : ℚ), (1979113916797/1099511627776 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-20533516563752337/1099511627776 : ℚ), (-297892959292965921/549755813888 : ℚ), (206080691531162567/274877906944 : ℚ)], ![⟨(-167382890903/549755813888 : ℚ), (334765781805/1099511627776 : ℚ)⟩, ⟨(-2003454658561/1099511627776 : ℚ), (1001727329273/549755813888 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-9125541449988891/549755813888 : ℚ), (-79845323593393889/137438953472 : ℚ), (949943008661371999/1099511627776 : ℚ)], ![⟨(-340611261127/1099511627776 : ℚ), (170305630563/549755813888 : ℚ)⟩, ⟨(-509129116097/274877906944 : ℚ), (1018258232187/549755813888 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-16842284211201485/1099511627776 : ℚ), (-671597393616374033/1099511627776 : ℚ), (263568212507007649/274877906944 : ℚ)], ![⟨(-345121369373/1099511627776 : ℚ), (86280342343/274877906944 : ℚ)⟩, ⟨(-2062094973153/1099511627776 : ℚ), (2062094973139/1099511627776 : ℚ)⟩]⟩
def certs13 : List QuadraticTangentStepCertificate := []
def slices13 : List ScalarTangentTrace.Slice := []
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := rfl
theorem integration_checked13 : QuadraticTangentTrace.check Leg8Tangent.Q1.state127 certs13 = true := rfl
def certs12 : List QuadraticTangentStepCertificate := Leg8Tangent.Q1.step126 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q1.step126 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q1.step126 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg8Tangent.Q1.state126 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q1.step126_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg8Tangent.Q1.step125 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q1.step125 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q1.step125 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg8Tangent.Q1.state125 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q1.step125_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg8Tangent.Q1.step124 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q1.step124 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q1.step124 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg8Tangent.Q1.state124 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q1.step124_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg8Tangent.Q1.step123 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q1.step123 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q1.step123 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg8Tangent.Q1.state123 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q1.step123_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg8Tangent.Q1.step122 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q1.step122 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q1.step122 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg8Tangent.Q1.state122 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q1.step122_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg8Tangent.Q1.step121 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q1.step121 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q1.step121 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg8Tangent.Q1.state121 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q1.step121_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg8Tangent.Q1.step120 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q1.step120 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q1.step120 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg8Tangent.Q1.state120 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q1.step120_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg8Tangent.Q1.step119 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q1.step119 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q1.step119 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg8Tangent.Q1.state119 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q1.step119_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg8Tangent.Q1.step118 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q1.step118 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q1.step118 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg8Tangent.Q1.state118 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q1.step118_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg8Tangent.Q1.step117 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q1.step117 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q1.step117 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg8Tangent.Q1.state117 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q1.step117_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg8Tangent.Q1.step116 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q1.step116 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q1.step116 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg8Tangent.Q1.state116 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q1.step116_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg8Tangent.Q1.step115 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q1.step115 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q1.step115 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg8Tangent.Q1.state115 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q1.step115_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg8Tangent.Q1.step114 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q1.step114 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q1.step114 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg8Tangent.Q1.state114 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q1.step114_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg8Tangent.Q1.state114.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg8Tangent.Q1.state114 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg8Tangent.Q1.state114.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg8ProjectedModels.before 1).take 114
theorem split_before : earlyTrace ++ certs0 = Leg8ProjectedModels.before 1 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg8ProjectedModels.initial 1) earlyTrace = Leg8Tangent.Q1.state114 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg8Tangent.Q1.state114 certs0 = (Leg8ProjectedModels.step 1).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg8ProjectedModels.before_elapsed 1
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 1 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice13.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 1)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg8ProjectedModels.step 1).input (terminal 1 0)
      (slice13.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 7).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 7).chart v) (SectionLegWindow.sourceDirection 8 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg8ProjectedModels.initial 1) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg8ProjectedModels.before_checked 1) 114)
    (Leg8ProjectedModels.initial_represents 1 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg8Tangent.Q1.state114 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(5253623293447/549755813888 : ℚ), (5813677548413/549755813888 : ℚ)⟩, ⟨(4094544809/34359738368 : ℚ), (4419873436217/1099511627776 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice13.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg8ProjectedModels.model 1).scalarEntry 12 positionTilt rowTilt (terminal 1)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg8ProjectedModels.model 1).scalarEntry 12 positionTilt rowTilt (terminal 1)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg8ProjectedModels.model 1).entry 12 positionTilt rowTilt (terminal 1)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow8.mapDerivative (SourceGrid.cell grid (quarter 1)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg8ProjectedModels.model 1).scalarEntry_mem 12 positionTilt rowTilt (terminal 1)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg8ProjectedModels.model 1).entry_mem 12 positionTilt rowTilt (terminal 1) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg8ScalarQuarter1
