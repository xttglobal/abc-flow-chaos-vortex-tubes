/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg0ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg0ScalarQuarter0
open Set N0Return Leg0ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-17896449772558115/549755813888 : ℚ), (-183816477251327753/549755813888 : ℚ), (-61256014887004353/1099511627776 : ℚ)], ![⟨(-187471040657/1099511627776 : ℚ), (187471040661/1099511627776 : ℚ)⟩, ⟨(-1216713218063/1099511627776 : ℚ), (304178304513/274877906944 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-9552238864120943/274877906944 : ℚ), (-189500360986271315/549755813888 : ℚ), (25467168839457393/1099511627776 : ℚ)], ![⟨(-187702100323/1099511627776 : ℚ), (187702100327/1099511627776 : ℚ)⟩, ⟨(-1217948767819/1099511627776 : ℚ), (19030449497/17179869184 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-40078045625972671/1099511627776 : ℚ), (-397866788632089331/1099511627776 : ℚ), (112147895153390287/1099511627776 : ℚ)], ![⟨(-187941526007/1099511627776 : ℚ), (93970763005/549755813888 : ℚ)⟩, ⟨(-609616708679/549755813888 : ℚ), (609616708673/549755813888 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-10305075892594317/274877906944 : ℚ), (-26905723528041571/68719476736 : ℚ), (201958982718099059/1099511627776 : ℚ)], ![⟨(-47050477763/274877906944 : ℚ), (188201911055/1099511627776 : ℚ)⟩, ⟨(-610317081683/549755813888 : ℚ), (610317081677/549755813888 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-10376672240144127/274877906944 : ℚ), (-114972242248082761/274877906944 : ℚ), (299281923455952467/1099511627776 : ℚ)], ![⟨(-94247327641/549755813888 : ℚ), (188494655285/1099511627776 : ℚ)⟩, ⟨(-1222211410489/1099511627776 : ℚ), (305552852619/274877906944 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-40889800797038409/1099511627776 : ℚ), (-415171183679839325/1099511627776 : ℚ), (169990338910791943/549755813888 : ℚ)], ![⟨(-94413658969/549755813888 : ℚ), (188827317941/1099511627776 : ℚ)⟩, ⟨(-1224010698435/1099511627776 : ℚ), (612005349211/549755813888 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-39418583083621937/1099511627776 : ℚ), (-399065992859109981/1099511627776 : ℚ), (46734911146678703/137438953472 : ℚ)], ![⟨(-189230325611/1099511627776 : ℚ), (94615162807/549755813888 : ℚ)⟩, ⟨(-306595908325/274877906944 : ℚ), (1226383633287/1099511627776 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-2326877670648031/68719476736 : ℚ), (-50364476420335177/137438953472 : ℚ), (410963008278093207/1099511627776 : ℚ)], ![⟨(-189776372677/1099511627776 : ℚ), (189776372679/1099511627776 : ℚ)⟩, ⟨(-1229619562995/1099511627776 : ℚ), (1229619562983/1099511627776 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-34520758494945417/1099511627776 : ℚ), (-420641206386168875/1099511627776 : ℚ), (454119773339986373/1099511627776 : ℚ)], ![⟨(-190523392491/1099511627776 : ℚ), (190523392493/1099511627776 : ℚ)⟩, ⟨(-154259106359/137438953472 : ℚ), (308518212715/274877906944 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-31509137364645913/1099511627776 : ℚ), (-447682835882879531/1099511627776 : ℚ), (505715825269525651/1099511627776 : ℚ)], ![⟨(-191546033009/1099511627776 : ℚ), (191546033011/1099511627776 : ℚ)⟩, ⟨(-155025534671/137438953472 : ℚ), (310051069339/274877906944 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-14200563518036287/549755813888 : ℚ), (-240327612870551475/549755813888 : ℚ), (283976192595030755/549755813888 : ℚ)], ![⟨(-96476717975/549755813888 : ℚ), (192953435951/1099511627776 : ℚ)⟩, ⟨(-1248673507407/1099511627776 : ℚ), (1248673507395/1099511627776 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-25367646947152977/1099511627776 : ℚ), (-517231320292254407/1099511627776 : ℚ), (321523797265070227/549755813888 : ℚ)], ![⟨(-97451177351/549755813888 : ℚ), (194902354703/1099511627776 : ℚ)⟩, ⟨(-315104395451/274877906944 : ℚ), (39388049431/34359738368 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-5633872986904531/274877906944 : ℚ), (-556081537794908589/1099511627776 : ℚ), (366672276821510191/549755813888 : ℚ)], ![⟨(-197596038835/1099511627776 : ℚ), (49399009709/274877906944 : ℚ)⟩, ⟨(-1276671749641/1099511627776 : ℚ), (1276671749629/1099511627776 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-19988780156422269/1099511627776 : ℚ), (-298415032950139333/549755813888 : ℚ), (420718347551302571/549755813888 : ℚ)], ![⟨(-100648466295/549755813888 : ℚ), (12581058287/68719476736 : ℚ)⟩, ⟨(-649514033203/549755813888 : ℚ), (1299028066395/1099511627776 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(-17776407866214339/1099511627776 : ℚ), (-10000720992541073/17179869184 : ℚ), (30327504289301229/34359738368 : ℚ)], ![⟨(-103155581447/549755813888 : ℚ), (12894447681/68719476736 : ℚ)⟩, ⟨(-664670184021/549755813888 : ℚ), (1329340368031/1099511627776 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(-16608107953385165/1099511627776 : ℚ), (-668078782945233583/1099511627776 : ℚ), (265196354382920851/274877906944 : ℚ)], ![⟨(-52340741857/274877906944 : ℚ), (209362967431/1099511627776 : ℚ)⟩, ⟨(-336964814167/274877906944 : ℚ), (1347859256657/1099511627776 : ℚ)⟩]⟩
def certs15 : List QuadraticTangentStepCertificate := []
def slices15 : List ScalarTangentTrace.Slice := []
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := rfl
theorem integration_checked15 : QuadraticTangentTrace.check N0ReturnTangent.Q0.state127 certs15 = true := rfl
def certs14 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q0.step126 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q0.step126 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q0.step126 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check N0ReturnTangent.Q0.state126 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q0.step126_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q0.step125 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q0.step125 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q0.step125 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check N0ReturnTangent.Q0.state125 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q0.step125_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q0.step124 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q0.step124 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q0.step124 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check N0ReturnTangent.Q0.state124 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q0.step124_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q0.step123 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q0.step123 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q0.step123 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check N0ReturnTangent.Q0.state123 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q0.step123_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q0.step122 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q0.step122 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q0.step122 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check N0ReturnTangent.Q0.state122 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q0.step122_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q0.step121 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q0.step121 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q0.step121 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check N0ReturnTangent.Q0.state121 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q0.step121_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q0.step120 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q0.step120 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q0.step120 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check N0ReturnTangent.Q0.state120 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q0.step120_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q0.step119 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q0.step119 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q0.step119 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check N0ReturnTangent.Q0.state119 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q0.step119_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q0.step118 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q0.step118 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q0.step118 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check N0ReturnTangent.Q0.state118 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q0.step118_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q0.step117 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q0.step117 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q0.step117 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check N0ReturnTangent.Q0.state117 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q0.step117_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q0.step116 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q0.step116 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q0.step116 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check N0ReturnTangent.Q0.state116 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q0.step116_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q0.step115 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q0.step115 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q0.step115 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check N0ReturnTangent.Q0.state115 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q0.step115_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q0.step114 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q0.step114 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q0.step114 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check N0ReturnTangent.Q0.state114 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q0.step114_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q0.step113 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q0.step113 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q0.step113 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check N0ReturnTangent.Q0.state113 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q0.step113_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q0.step112 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q0.step112 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q0.step112 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check N0ReturnTangent.Q0.state112 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q0.step112_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (N0ReturnTangent.Q0.state112.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check N0ReturnTangent.Q0.state112 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (N0ReturnTangent.Q0.state112.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg0ProjectedModels.before 0).take 112
theorem split_before : earlyTrace ++ certs0 = Leg0ProjectedModels.before 0 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg0ProjectedModels.initial 0) earlyTrace = N0ReturnTangent.Q0.state112 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish N0ReturnTangent.Q0.state112 certs0 = (Leg0ProjectedModels.step 0).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg0ProjectedModels.before_elapsed 0
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 0 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice15.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 0)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg0ProjectedModels.step 0).input (terminal 0 0)
      (slice15.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 0).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 0).chart v) (SectionLegWindow.sourceDirection 0 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg0ProjectedModels.initial 0) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg0ProjectedModels.before_checked 0) 112)
    (Leg0ProjectedModels.initial_represents 0 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound N0ReturnTangent.Q0.state112 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(4830208015327/549755813888 : ℚ), (10670292792803/1099511627776 : ℚ)⟩, ⟨(-493539261235/1099511627776 : ℚ), (3598839721673/1099511627776 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice15.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg0ProjectedModels.model 0).scalarEntry 12 positionTilt rowTilt (terminal 0)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg0ProjectedModels.model 0).scalarEntry 12 positionTilt rowTilt (terminal 0)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg0ProjectedModels.model 0).entry 12 positionTilt rowTilt (terminal 0)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow0.mapDerivative (SourceGrid.cell grid (quarter 0)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg0ProjectedModels.model 0).scalarEntry_mem 12 positionTilt rowTilt (terminal 0)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg0ProjectedModels.model 0).entry_mem 12 positionTilt rowTilt (terminal 0) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg0ScalarQuarter0
