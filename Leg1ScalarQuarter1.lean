/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg1ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg1ScalarQuarter1
open Set N0Return Leg1ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-5449235262470421/137438953472 : ℚ), (-427262696889778837/1099511627776 : ℚ), (119287528812925631/1099511627776 : ℚ)], ![⟨(-304970888179/1099511627776 : ℚ), (304970888163/1099511627776 : ℚ)⟩, ⟨(-122585715753/68719476736 : ℚ), (980685726013/549755813888 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-2802809410212627/68719476736 : ℚ), (-57782222130800549/137438953472 : ℚ), (215655701681642761/1099511627776 : ℚ)], ![⟨(-152626369671/549755813888 : ℚ), (152626369663/549755813888 : ℚ)⟩, ⟨(-1962891207225/1099511627776 : ℚ), (1962891207203/1099511627776 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-22582840262235937/549755813888 : ℚ), (-495405054714226189/1099511627776 : ℚ), (320034908809970103/1099511627776 : ℚ)], ![⟨(-152784803489/549755813888 : ℚ), (305569606961/1099511627776 : ℚ)⟩, ⟨(-982301217765/549755813888 : ℚ), (491150608877/274877906944 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-11125888049007629/274877906944 : ℚ), (-447075217124423659/1099511627776 : ℚ), (364769350229287865/1099511627776 : ℚ)], ![⟨(-305929736717/1099511627776 : ℚ), (76482434175/274877906944 : ℚ)⟩, ⟨(-491638137935/274877906944 : ℚ), (983276275859/549755813888 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-21455420542441823/549755813888 : ℚ), (-429622722663815417/1099511627776 : ℚ), (200597650764505645/549755813888 : ℚ)], ![⟨(-306365443159/1099511627776 : ℚ), (306365443143/1099511627776 : ℚ)⟩, ⟨(-1969122750315/1099511627776 : ℚ), (1969122750293/1099511627776 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-20267922178032087/549755813888 : ℚ), (-216849617562278711/549755813888 : ℚ), (110252341719671753/274877906944 : ℚ)], ![⟨(-306955735419/1099511627776 : ℚ), (306955735403/1099511627776 : ℚ)⟩, ⟨(-1972627269049/1099511627776 : ℚ), (1972627269027/1099511627776 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-37592039951861039/1099511627776 : ℚ), (-452746775756977067/1099511627776 : ℚ), (121831070177324665/274877906944 : ℚ)], ![⟨(-153881644927/549755813888 : ℚ), (153881644919/549755813888 : ℚ)⟩, ⟨(-988725056983/549755813888 : ℚ), (247181264243/137438953472 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-34317044500274647/1099511627776 : ℚ), (-120462004315729489/274877906944 : ℚ), (33917887356991145/68719476736 : ℚ)], ![⟨(-154434405831/549755813888 : ℚ), (154434405823/549755813888 : ℚ)⟩, ⟨(-1984090285663/1099511627776 : ℚ), (1984090285641/1099511627776 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-30935216783422235/1099511627776 : ℚ), (-517350084871590747/1099511627776 : ℚ), (76182578890652307/137438953472 : ℚ)], ![⟨(-155194860395/549755813888 : ℚ), (155194860387/549755813888 : ℚ)⟩, ⟨(-249157461669/137438953472 : ℚ), (996629846665/549755813888 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-27632961247117673/1099511627776 : ℚ), (-278369777100996891/549755813888 : ℚ), (690028928769661035/1099511627776 : ℚ)], ![⟨(-78123939975/274877906944 : ℚ), (312495759883/1099511627776 : ℚ)⟩, ⟨(-2005974011853/1099511627776 : ℚ), (250746751479/137438953472 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-24548702079873941/1099511627776 : ℚ), (-299288447381789267/549755813888 : ℚ), (49181518134073063/68719476736 : ℚ)], ![⟨(-157703242641/549755813888 : ℚ), (315406485265/1099511627776 : ℚ)⟩, ⟨(-252946255327/137438953472 : ℚ), (1011785021297/549755813888 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-10887186757096073/549755813888 : ℚ), (-160612344477605859/274877906944 : ℚ), (902865067564321561/1099511627776 : ℚ)], ![⟨(-319405577757/1099511627776 : ℚ), (79851394435/274877906944 : ℚ)⟩, ⟨(-255971484517/137438953472 : ℚ), (2047771876115/1099511627776 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-4840873070888835/274877906944 : ℚ), (-688961269269827545/1099511627776 : ℚ), (65080391547143073/68719476736 : ℚ)], ![⟨(-324824229527/1099511627776 : ℚ), (162412114755/549755813888 : ℚ)⟩, ⟨(-520147252971/274877906944 : ℚ), (260073626483/137438953472 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-4522501894581379/274877906944 : ℚ), (-719119933660101959/1099511627776 : ℚ), (569068861041488371/549755813888 : ℚ)], ![⟨(-328122703531/1099511627776 : ℚ), (164061351757/549755813888 : ℚ)⟩, ⟨(-525160305543/274877906944 : ℚ), (262580152769/137438953472 : ℚ)⟩]⟩
def certs13 : List QuadraticTangentStepCertificate := []
def slices13 : List ScalarTangentTrace.Slice := []
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := rfl
theorem integration_checked13 : QuadraticTangentTrace.check N0ReturnTangent.Q1.state127 certs13 = true := rfl
def certs12 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q1.step126 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q1.step126 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q1.step126 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check N0ReturnTangent.Q1.state126 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q1.step126_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q1.step125 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q1.step125 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q1.step125 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check N0ReturnTangent.Q1.state125 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q1.step125_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q1.step124 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q1.step124 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q1.step124 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check N0ReturnTangent.Q1.state124 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q1.step124_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q1.step123 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q1.step123 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q1.step123 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check N0ReturnTangent.Q1.state123 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q1.step123_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q1.step122 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q1.step122 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q1.step122 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check N0ReturnTangent.Q1.state122 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q1.step122_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q1.step121 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q1.step121 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q1.step121 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check N0ReturnTangent.Q1.state121 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q1.step121_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q1.step120 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q1.step120 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q1.step120 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check N0ReturnTangent.Q1.state120 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q1.step120_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q1.step119 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q1.step119 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q1.step119 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check N0ReturnTangent.Q1.state119 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q1.step119_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q1.step118 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q1.step118 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q1.step118 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check N0ReturnTangent.Q1.state118 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q1.step118_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q1.step117 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q1.step117 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q1.step117 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check N0ReturnTangent.Q1.state117 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q1.step117_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q1.step116 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q1.step116 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q1.step116 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check N0ReturnTangent.Q1.state116 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q1.step116_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q1.step115 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q1.step115 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q1.step115 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check N0ReturnTangent.Q1.state115 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q1.step115_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q1.step114 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q1.step114 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q1.step114 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check N0ReturnTangent.Q1.state114 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q1.step114_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (N0ReturnTangent.Q1.state114.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check N0ReturnTangent.Q1.state114 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (N0ReturnTangent.Q1.state114.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg1ProjectedModels.before 1).take 114
theorem split_before : earlyTrace ++ certs0 = Leg1ProjectedModels.before 1 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg1ProjectedModels.initial 1) earlyTrace = N0ReturnTangent.Q1.state114 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish N0ReturnTangent.Q1.state114 certs0 = (Leg1ProjectedModels.step 1).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg1ProjectedModels.before_elapsed 1
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 1 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice13.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 1)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg1ProjectedModels.step 1).input (terminal 1 0)
      (slice13.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 0).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 0).chart v) (SectionLegWindow.sourceDirection 1 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg1ProjectedModels.initial 1) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg1ProjectedModels.before_checked 1) 114)
    (Leg1ProjectedModels.initial_represents 1 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound N0ReturnTangent.Q1.state114 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(10529500076555/1099511627776 : ℚ), (5808625672589/549755813888 : ℚ)⟩, ⟨(146785950575/1099511627776 : ℚ), (2286009078965/549755813888 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice13.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg1ProjectedModels.model 1).scalarEntry 12 positionTilt rowTilt (terminal 1)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg1ProjectedModels.model 1).scalarEntry 12 positionTilt rowTilt (terminal 1)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg1ProjectedModels.model 1).entry 12 positionTilt rowTilt (terminal 1)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow1.mapDerivative (SourceGrid.cell grid (quarter 1)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg1ProjectedModels.model 1).scalarEntry_mem 12 positionTilt rowTilt (terminal 1)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg1ProjectedModels.model 1).entry_mem 12 positionTilt rowTilt (terminal 1) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg1ScalarQuarter1
