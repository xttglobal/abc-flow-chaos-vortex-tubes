/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg4ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg4ScalarQuarter1
open Set Leg4 Leg4ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(9515527631552415/274877906944 : ℚ), (110221050170143701/274877906944 : ℚ), (12009076329033505/549755813888 : ℚ)], ![⟨(-226493807769/1099511627776 : ℚ), (14155862989/68719476736 : ℚ)⟩, ⟨(-1542311995723/1099511627776 : ℚ), (1542311995655/1099511627776 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(20210562123923605/549755813888 : ℚ), (56951946437467153/137438953472 : ℚ), (-9700914503196835/137438953472 : ℚ)], ![⟨(-28349769815/137438953472 : ℚ), (226798158575/1099511627776 : ℚ)⟩, ⟨(-385994764015/274877906944 : ℚ), (192997381999/137438953472 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(10537423874367561/274877906944 : ℚ), (240404075575622409/549755813888 : ℚ), (-180622596655331419/1099511627776 : ℚ)], ![⟨(-56779331475/274877906944 : ℚ), (227117325955/1099511627776 : ℚ)⟩, ⟨(-193216045801/137438953472 : ℚ), (386432091585/274877906944 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(21536340712269237/549755813888 : ℚ), (525012049134512245/1099511627776 : ℚ), (-36113056374861667/137438953472 : ℚ)], ![⟨(-227467241073/1099511627776 : ℚ), (28433405141/137438953472 : ℚ)⟩, ⟨(-1547645548579/1099511627776 : ℚ), (773822774255/549755813888 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(10769760461090451/274877906944 : ℚ), (130661345179033583/274877906944 : ℚ), (-391150696699651161/1099511627776 : ℚ)], ![⟨(-227861284129/1099511627776 : ℚ), (28482660523/137438953472 : ℚ)⟩, ⟨(-1549800745779/1099511627776 : ℚ), (774900372855/549755813888 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(164648440622299/4294967296 : ℚ), (480870517615941431/1099511627776 : ℚ), (-429286451414348265/1099511627776 : ℚ)], ![⟨(-57079122447/274877906944 : ℚ), (228316489843/1099511627776 : ℚ)⟩, ⟨(-776223819583/549755813888 : ℚ), (194055954887/137438953472 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(40367255943158375/1099511627776 : ℚ), (29350999900744383/68719476736 : ℚ), (-234317222715701287/549755813888 : ℚ)], ![⟨(-114447900517/549755813888 : ℚ), (228895801089/1099511627776 : ℚ)⟩, ⟨(-97248822879/68719476736 : ℚ), (777990582997/549755813888 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(9474233157866791/274877906944 : ℚ), (59957646214520221/137438953472 : ℚ), (-64158842474623521/137438953472 : ℚ)], ![⟨(-57420728841/274877906944 : ℚ), (229682915419/1099511627776 : ℚ)⟩, ⟨(-1560806638589/1099511627776 : ℚ), (195100829815/137438953472 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(34955349473449631/1099511627776 : ℚ), (504337357191978451/1099511627776 : ℚ), (-566249904650580217/1099511627776 : ℚ)], ![⟨(-230758682449/1099511627776 : ℚ), (28844835313/137438953472 : ℚ)⟩, ⟨(-1567435282303/1099511627776 : ℚ), (783717641117/549755813888 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(31769449414799033/1099511627776 : ℚ), (538619572779045523/1099511627776 : ℚ), (-630246288550333451/1099511627776 : ℚ)], ![⟨(-232229653435/1099511627776 : ℚ), (116114826745/549755813888 : ℚ)⟩, ⟨(-788272946521/549755813888 : ℚ), (1576545892973/1099511627776 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(3568031847454649/137438953472 : ℚ), (578836739006623929/1099511627776 : ℚ), (-176966736438395019/274877906944 : ℚ)], ![⟨(-234259468931/1099511627776 : ℚ), (234259468987/1099511627776 : ℚ)⟩, ⟨(-3103794909/2147483648 : ℚ), (397285748335/274877906944 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(3180479838499759/137438953472 : ℚ), (155641331119332789/274877906944 : ℚ), (-801812614423252025/1099511627776 : ℚ)], ![⟨(-237068525901/1099511627776 : ℚ), (118534262979/549755813888 : ℚ)⟩, ⟨(-50206020481/34359738368 : ℚ), (401648163831/274877906944 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(22585776159765745/1099511627776 : ℚ), (334280104281851443/549755813888 : ℚ), (-457491265744470215/549755813888 : ℚ)], ![⟨(-7529634583/34359738368 : ℚ), (240948306713/1099511627776 : ℚ)⟩, ⟨(-815356802285/549755813888 : ℚ), (1630713604501/1099511627776 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(20045150481382797/1099511627776 : ℚ), (358352990936046065/549755813888 : ℚ), (-65665082775000779/68719476736 : ℚ)], ![⟨(-123132728803/549755813888 : ℚ), (123132728831/549755813888 : ℚ)⟩, ⟨(-1663785837087/1099511627776 : ℚ), (831892918509/549755813888 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(8931697993049085/549755813888 : ℚ), (768018559307314721/1099511627776 : ℚ), (-1212901275066412649/1099511627776 : ℚ)], ![⟨(-253429833667/1099511627776 : ℚ), (253429833723/1099511627776 : ℚ)⟩, ⟨(-1708346512147/1099511627776 : ℚ), (854173256039/549755813888 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(17350908500583937/1099511627776 : ℚ), (195579039288539705/274877906944 : ℚ), (-630394106117443875/549755813888 : ℚ)], ![⟨(-254943314567/1099511627776 : ℚ), (3983489291/17179869184 : ℚ)⟩, ⟨(-858912916017/549755813888 : ℚ), (858912915983/549755813888 : ℚ)⟩]⟩
def certs15 : List QuadraticTangentStepCertificate := []
def slices15 : List ScalarTangentTrace.Slice := []
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := rfl
theorem integration_checked15 : QuadraticTangentTrace.check Leg4Tangent.Q1.state129 certs15 = true := rfl
def certs14 : List QuadraticTangentStepCertificate := Leg4Tangent.Q1.step128 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q1.step128 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q1.step128 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check Leg4Tangent.Q1.state128 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q1.step128_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := Leg4Tangent.Q1.step127 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q1.step127 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q1.step127 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg4Tangent.Q1.state127 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q1.step127_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg4Tangent.Q1.step126 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q1.step126 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q1.step126 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg4Tangent.Q1.state126 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q1.step126_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg4Tangent.Q1.step125 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q1.step125 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q1.step125 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg4Tangent.Q1.state125 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q1.step125_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg4Tangent.Q1.step124 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q1.step124 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q1.step124 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg4Tangent.Q1.state124 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q1.step124_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg4Tangent.Q1.step123 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q1.step123 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q1.step123 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg4Tangent.Q1.state123 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q1.step123_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg4Tangent.Q1.step122 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q1.step122 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q1.step122 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg4Tangent.Q1.state122 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q1.step122_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg4Tangent.Q1.step121 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q1.step121 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q1.step121 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg4Tangent.Q1.state121 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q1.step121_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg4Tangent.Q1.step120 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q1.step120 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q1.step120 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg4Tangent.Q1.state120 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q1.step120_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg4Tangent.Q1.step119 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q1.step119 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q1.step119 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg4Tangent.Q1.state119 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q1.step119_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg4Tangent.Q1.step118 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q1.step118 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q1.step118 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg4Tangent.Q1.state118 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q1.step118_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg4Tangent.Q1.step117 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q1.step117 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q1.step117 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg4Tangent.Q1.state117 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q1.step117_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg4Tangent.Q1.step116 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q1.step116 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q1.step116 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg4Tangent.Q1.state116 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q1.step116_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg4Tangent.Q1.step115 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q1.step115 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q1.step115 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg4Tangent.Q1.state115 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q1.step115_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg4Tangent.Q1.step114 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q1.step114 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q1.step114 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg4Tangent.Q1.state114 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q1.step114_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg4Tangent.Q1.state114.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg4Tangent.Q1.state114 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg4Tangent.Q1.state114.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg4ProjectedModels.before 1).take 114
theorem split_before : earlyTrace ++ certs0 = Leg4ProjectedModels.before 1 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg4ProjectedModels.initial 1) earlyTrace = Leg4Tangent.Q1.state114 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg4Tangent.Q1.state114 certs0 = (Leg4ProjectedModels.step 1).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg4ProjectedModels.before_elapsed 1
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 1 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice15.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 1)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg4ProjectedModels.step 1).input (terminal 1 0)
      (slice15.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 3).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 3).chart v) (SectionLegWindow.sourceDirection 4 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg4ProjectedModels.initial 1) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg4ProjectedModels.before_checked 1) 114)
    (Leg4ProjectedModels.initial_represents 1 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg4Tangent.Q1.state114 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(-730471361255/68719476736 : ℚ), (-652842806827/68719476736 : ℚ)⟩, ⟨(-4619137202277/1099511627776 : ℚ), (97267349033/549755813888 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice15.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg4ProjectedModels.model 1).scalarEntry 12 positionTilt rowTilt (terminal 1)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg4ProjectedModels.model 1).scalarEntry 12 positionTilt rowTilt (terminal 1)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg4ProjectedModels.model 1).entry 12 positionTilt rowTilt (terminal 1)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow4.mapDerivative (SourceGrid.cell grid (quarter 1)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg4ProjectedModels.model 1).scalarEntry_mem 12 positionTilt rowTilt (terminal 1)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg4ProjectedModels.model 1).entry_mem 12 positionTilt rowTilt (terminal 1) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg4ScalarQuarter1
