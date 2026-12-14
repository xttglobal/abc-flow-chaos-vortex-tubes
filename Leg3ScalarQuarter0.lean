/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg3ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg3ScalarQuarter0
open Set Leg3 Leg3ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-48267603043342405/1099511627776 : ℚ), (-242202581743174481/549755813888 : ℚ), (7711222486794195/68719476736 : ℚ)], ![⟨(-266334752653/1099511627776 : ℚ), (133167376333/549755813888 : ℚ)⟩, ⟨(-988915800667/549755813888 : ℚ), (1977831601299/1099511627776 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-24899535877475519/549755813888 : ℚ), (-521053390730848921/1099511627776 : ℚ), (232844021082385507/1099511627776 : ℚ)], ![⟨(-133289196127/549755813888 : ℚ), (266578392267/1099511627776 : ℚ)⟩, ⟨(-1979331430781/1099511627776 : ℚ), (989665715373/549755813888 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-50311723109328885/1099511627776 : ℚ), (-36062801531115237/68719476736 : ℚ), (350616673095385803/1099511627776 : ℚ)], ![⟨(-33356296969/137438953472 : ℚ), (266850375765/1099511627776 : ℚ)⟩, ⟨(-1981007168173/1099511627776 : ℚ), (990503584069/549755813888 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-49731136733179697/1099511627776 : ℚ), (-515341406933514595/1099511627776 : ℚ), (103299121589092221/274877906944 : ℚ)], ![⟨(-16697415787/68719476736 : ℚ), (267158652605/1099511627776 : ℚ)⟩, ⟨(-495726198137/274877906944 : ℚ), (30982887383/17179869184 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-3006166362958359/68719476736 : ℚ), (-490924749329569395/1099511627776 : ℚ), (454444075931038941/1099511627776 : ℚ)], ![⟨(-133761762137/549755813888 : ℚ), (267523524287/1099511627776 : ℚ)⟩, ⟨(-1985378021257/1099511627776 : ℚ), (1985378021221/1099511627776 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-2847858809733331/68719476736 : ℚ), (-246198560214933171/549755813888 : ℚ), (974642733894119/2147483648 : ℚ)], ![⟨(-268015160235/1099511627776 : ℚ), (33501895031/137438953472 : ℚ)⟩, ⟨(-1988732307715/1099511627776 : ℚ), (1988732307679/1099511627776 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-42362439303760299/1099511627776 : ℚ), (-511918515178063527/1099511627776 : ℚ), (550604091179911713/1099511627776 : ℚ)], ![⟨(-268686221737/1099511627776 : ℚ), (134343110875/549755813888 : ℚ)⟩, ⟨(-1993338299745/1099511627776 : ℚ), (1993338299709/1099511627776 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-19376180350564659/549755813888 : ℚ), (-543636864921754877/1099511627776 : ℚ), (306082917890913027/549755813888 : ℚ)], ![⟨(-2106281355/8589934592 : ℚ), (67401003363/274877906944 : ℚ)⟩, ⟨(-1999674881087/1099511627776 : ℚ), (1999674881051/1099511627776 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-8747400992434447/274877906944 : ℚ), (-583180968130768741/1099511627776 : ℚ), (343209320983302009/549755813888 : ℚ)], ![⟨(-270864240369/1099511627776 : ℚ), (135432120191/549755813888 : ℚ)⟩, ⟨(-1004206125337/549755813888 : ℚ), (1004206125319/549755813888 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-31288908426164021/1099511627776 : ℚ), (-627495668303799863/1099511627776 : ℚ), (388039337765023369/549755813888 : ℚ)], ![⟨(-68152731925/274877906944 : ℚ), (136305463857/549755813888 : ℚ)⟩, ⟨(-1010264271993/549755813888 : ℚ), (1010264271975/549755813888 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-27812263456890219/1099511627776 : ℚ), (-42172643484626693/68719476736 : ℚ), (884000585426786313/1099511627776 : ℚ)], ![⟨(-137513851155/549755813888 : ℚ), (68756925581/274877906944 : ℚ)⟩, ⟨(-2037306999401/1099511627776 : ℚ), (2037306999365/1099511627776 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-24669057401019247/1099511627776 : ℚ), (-724340801223161059/1099511627776 : ℚ), (126664640893740183/137438953472 : ℚ)], ![⟨(-278354676749/1099511627776 : ℚ), (278354676763/1099511627776 : ℚ)⟩, ⟨(-515105847369/274877906944 : ℚ), (8048528865/4294967296 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-21924347313051859/1099511627776 : ℚ), (-388374671035463689/549755813888 : ℚ), (1167764485738710145/1099511627776 : ℚ)], ![⟨(-282877307395/1099511627776 : ℚ), (17679831713/68719476736 : ℚ)⟩, ⟨(-1045934603187/549755813888 : ℚ), (2091869206339/1099511627776 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-20130404330960567/1099511627776 : ℚ), (-819360996907503125/1099511627776 : ℚ), (1304655654523352953/1099511627776 : ℚ)], ![⟨(-286702389435/1099511627776 : ℚ), (35837798681/137438953472 : ℚ)⟩, ⟨(-2118543065537/1099511627776 : ℚ), (2118543065501/1099511627776 : ℚ)⟩]⟩
def certs13 : List QuadraticTangentStepCertificate := []
def slices13 : List ScalarTangentTrace.Slice := []
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := rfl
theorem integration_checked13 : QuadraticTangentTrace.check Leg3Tangent.Q0.state127 certs13 = true := rfl
def certs12 : List QuadraticTangentStepCertificate := Leg3Tangent.Q0.step126 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q0.step126 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q0.step126 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg3Tangent.Q0.state126 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q0.step126_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg3Tangent.Q0.step125 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q0.step125 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q0.step125 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg3Tangent.Q0.state125 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q0.step125_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg3Tangent.Q0.step124 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q0.step124 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q0.step124 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg3Tangent.Q0.state124 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q0.step124_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg3Tangent.Q0.step123 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q0.step123 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q0.step123 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg3Tangent.Q0.state123 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q0.step123_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg3Tangent.Q0.step122 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q0.step122 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q0.step122 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg3Tangent.Q0.state122 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q0.step122_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg3Tangent.Q0.step121 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q0.step121 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q0.step121 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg3Tangent.Q0.state121 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q0.step121_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg3Tangent.Q0.step120 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q0.step120 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q0.step120 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg3Tangent.Q0.state120 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q0.step120_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg3Tangent.Q0.step119 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q0.step119 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q0.step119 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg3Tangent.Q0.state119 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q0.step119_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg3Tangent.Q0.step118 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q0.step118 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q0.step118 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg3Tangent.Q0.state118 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q0.step118_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg3Tangent.Q0.step117 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q0.step117 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q0.step117 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg3Tangent.Q0.state117 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q0.step117_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg3Tangent.Q0.step116 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q0.step116 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q0.step116 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg3Tangent.Q0.state116 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q0.step116_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg3Tangent.Q0.step115 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q0.step115 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q0.step115 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg3Tangent.Q0.state115 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q0.step115_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg3Tangent.Q0.step114 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q0.step114 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q0.step114 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg3Tangent.Q0.state114 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q0.step114_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg3Tangent.Q0.state114.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg3Tangent.Q0.state114 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg3Tangent.Q0.state114.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg3ProjectedModels.before 0).take 114
theorem split_before : earlyTrace ++ certs0 = Leg3ProjectedModels.before 0 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg3ProjectedModels.initial 0) earlyTrace = Leg3Tangent.Q0.state114 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg3Tangent.Q0.state114 certs0 = (Leg3ProjectedModels.step 0).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg3ProjectedModels.before_elapsed 0
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 0 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice13.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 0)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg3ProjectedModels.step 0).input (terminal 0 0)
      (slice13.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 2).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 2).chart v) (SectionLegWindow.sourceDirection 3 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg3ProjectedModels.initial 0) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg3ProjectedModels.before_checked 0) 114)
    (Leg3ProjectedModels.initial_represents 0 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg3Tangent.Q0.state114 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(10394087353883/1099511627776 : ℚ), (11453862633043/1099511627776 : ℚ)⟩, ⟨(-268872991595/549755813888 : ℚ), (4301170391365/1099511627776 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice13.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg3ProjectedModels.model 0).scalarEntry 12 positionTilt rowTilt (terminal 0)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg3ProjectedModels.model 0).scalarEntry 12 positionTilt rowTilt (terminal 0)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg3ProjectedModels.model 0).entry 12 positionTilt rowTilt (terminal 0)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow3.mapDerivative (SourceGrid.cell grid (quarter 0)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg3ProjectedModels.model 0).scalarEntry_mem 12 positionTilt rowTilt (terminal 0)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg3ProjectedModels.model 0).entry_mem 12 positionTilt rowTilt (terminal 0) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg3ScalarQuarter0
