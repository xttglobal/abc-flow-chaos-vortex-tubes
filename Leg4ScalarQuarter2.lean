/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg4ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg4ScalarQuarter2
open Set Leg4 Leg4ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(1657250046964623/137438953472 : ℚ), (489833379553136043/1099511627776 : ℚ), (534396399929128101/549755813888 : ℚ)], ![⟨(-167176442475/1099511627776 : ℚ), (167176442477/1099511627776 : ℚ)⟩, ⟨(-1175991583951/1099511627776 : ℚ), (587995791979/549755813888 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(230567181437411/17179869184 : ℚ), (459218812392898911/1099511627776 : ℚ), (500990291357756213/549755813888 : ℚ)], ![⟨(-171100355099/1099511627776 : ℚ), (42775088775/274877906944 : ℚ)⟩, ⟨(-1197006321127/1099511627776 : ℚ), (598503160567/549755813888 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(16545320020535349/1099511627776 : ℚ), (27459968373955607/68719476736 : ℚ), (922426252597060151/1099511627776 : ℚ)], ![⟨(-43550398799/274877906944 : ℚ), (43550398799/274877906944 : ℚ)⟩, ⟨(-1213613349987/1099511627776 : ℚ), (606806674997/549755813888 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(9313614031817363/549755813888 : ℚ), (427078125662463419/1099511627776 : ℚ), (207731702393862461/274877906944 : ℚ)], ![⟨(-88276583631/549755813888 : ℚ), (88276583631/549755813888 : ℚ)⟩, ⟨(-1226237944781/1099511627776 : ℚ), (306559486197/274877906944 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(20996794665359275/1099511627776 : ℚ), (420303228689012313/1099511627776 : ℚ), (176190540779702617/274877906944 : ℚ)], ![⟨(-1392884105/8589934592 : ℚ), (1392884105/8589934592 : ℚ)⟩, ⟨(-1235600827315/1099511627776 : ℚ), (617800413661/549755813888 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(5909091728224239/274877906944 : ℚ), (417596543358134067/1099511627776 : ℚ), (580634850073284575/1099511627776 : ℚ)], ![⟨(-179552221501/1099511627776 : ℚ), (179552221501/1099511627776 : ℚ)⟩, ⟨(-310613967529/274877906944 : ℚ), (1242455870123/1099511627776 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(26509496218824461/1099511627776 : ℚ), (417909052567824273/1099511627776 : ℚ), (460317559255268919/1099511627776 : ℚ)], ![⟨(-180467592043/1099511627776 : ℚ), (90233796021/549755813888 : ℚ)⟩, ⟨(-623731194797/549755813888 : ℚ), (38983199675/34359738368 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(29553586399868985/1099511627776 : ℚ), (52560462213154487/137438953472 : ℚ), (172387203303889583/549755813888 : ℚ)], ![⟨(-45283769987/274877906944 : ℚ), (181135079947/1099511627776 : ℚ)⟩, ⟨(-1251146288267/1099511627776 : ℚ), (1251146288273/1099511627776 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(4084080300163269/137438953472 : ℚ), (424891003584561097/1099511627776 : ℚ), (234191087867328345/1099511627776 : ℚ)], ![⟨(-45407192541/274877906944 : ℚ), (181628770163/1099511627776 : ℚ)⟩, ⟨(-1253899153029/1099511627776 : ℚ), (1253899153035/1099511627776 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(17866134137975491/549755813888 : ℚ), (431222244822658659/1099511627776 : ℚ), (64025582858784337/549755813888 : ℚ)], ![⟨(-11375101365/68719476736 : ℚ), (11375101365/68719476736 : ℚ)⟩, ⟨(-314000563313/274877906944 : ℚ), (628001126629/549755813888 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(38560237108980799/1099511627776 : ℚ), (440482192427750339/1099511627776 : ℚ), (12586841273230383/549755813888 : ℚ)], ![⟨(-182312682071/1099511627776 : ℚ), (182312682071/1099511627776 : ℚ)⟩, ⟨(-1257735252877/1099511627776 : ℚ), (1257735252883/1099511627776 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(10239131852149925/274877906944 : ℚ), (56901918772793111/137438953472 : ℚ), (-76327281499696063/1099511627776 : ℚ)], ![⟨(-91309759893/549755813888 : ℚ), (182619519785/1099511627776 : ℚ)⟩, ⟨(-1259420627169/1099511627776 : ℚ), (157427578397/137438953472 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(21357768485211809/549755813888 : ℚ), (240187690947278859/549755813888 : ℚ), (-2799767770367235/17179869184 : ℚ)], ![⟨(-182941233833/1099511627776 : ℚ), (22867654229/137438953472 : ℚ)⟩, ⟨(-1261188856775/1099511627776 : ℚ), (630594428391/549755813888 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(43659294606547489/1099511627776 : ℚ), (16390033537374745/34359738368 : ℚ), (-143629329339967113/549755813888 : ℚ)], ![⟨(-11455869061/68719476736 : ℚ), (183293904975/1099511627776 : ℚ)⟩, ⟨(-1263126630755/1099511627776 : ℚ), (1263126630763/1099511627776 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(43674489418160889/1099511627776 : ℚ), (523763609434286015/1099511627776 : ℚ), (-195217859148510965/549755813888 : ℚ)], ![⟨(-2870172971/17179869184 : ℚ), (183691070143/1099511627776 : ℚ)⟩, ⟨(-632652585615/549755813888 : ℚ), (632652585619/549755813888 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(5342644470819845/137438953472 : ℚ), (481744251069463811/1099511627776 : ℚ), (-428586081228669653/1099511627776 : ℚ)], ![⟨(-92074852703/549755813888 : ℚ), (92074852703/549755813888 : ℚ)⟩, ⟨(-79248509799/68719476736 : ℚ), (158497019599/137438953472 : ℚ)⟩]⟩
def slice16 : ScalarTangentTrace.Slice :=
  ⟨![(40941216232321217/1099511627776 : ℚ), (235182447169392349/549755813888 : ℚ), (-29243776274653419/68719476736 : ℚ)], ![⟨(-184732860551/1099511627776 : ℚ), (184732860551/1099511627776 : ℚ)⟩, ⟨(-1271541004531/1099511627776 : ℚ), (1271541004539/1099511627776 : ℚ)⟩]⟩
def slice17 : ScalarTangentTrace.Slice :=
  ⟨![(19221214313781917/549755813888 : ℚ), (240182812283975641/549755813888 : ℚ), (-512470139736717407/1099511627776 : ℚ)], ![⟨(-92762582623/549755813888 : ℚ), (92762582623/549755813888 : ℚ)⟩, ⟨(-638204474423/549755813888 : ℚ), (638204474427/549755813888 : ℚ)⟩]⟩
def slice18 : ScalarTangentTrace.Slice :=
  ⟨![(8865949305228585/274877906944 : ℚ), (126263580485043097/274877906944 : ℚ), (-282677792056201179/549755813888 : ℚ)], ![⟨(-93304023405/549755813888 : ℚ), (93304023405/549755813888 : ℚ)⟩, ⟨(-1283095894003/1099511627776 : ℚ), (1283095894011/1099511627776 : ℚ)⟩]⟩
def slice19 : ScalarTangentTrace.Slice :=
  ⟨![(4029430949445317/137438953472 : ℚ), (134847059217423513/274877906944 : ℚ), (-629232117252779195/1099511627776 : ℚ)], ![⟨(-188088745263/1099511627776 : ℚ), (11755546579/68719476736 : ℚ)⟩, ⟨(-1292286407257/1099511627776 : ℚ), (646143203633/549755813888 : ℚ)⟩]⟩
def slice20 : ScalarTangentTrace.Slice :=
  ⟨![(28965528983949265/1099511627776 : ℚ), (579681147884236655/1099511627776 : ℚ), (-706704897970058499/1099511627776 : ℚ)], ![⟨(-95065613695/549755813888 : ℚ), (190131227391/1099511627776 : ℚ)⟩, ⟨(-652495242461/549755813888 : ℚ), (1304990484931/1099511627776 : ℚ)⟩]⟩
def slice21 : ScalarTangentTrace.Slice :=
  ⟨![(25820790444917467/1099511627776 : ℚ), (623496453950990537/1099511627776 : ℚ), (-800470384935817777/1099511627776 : ℚ)], ![⟨(-192957665853/1099511627776 : ℚ), (192957665853/1099511627776 : ℚ)⟩, ⟨(-1322586987871/1099511627776 : ℚ), (165323373485/137438953472 : ℚ)⟩]⟩
def slice22 : ScalarTangentTrace.Slice :=
  ⟨![(11460422496388741/549755813888 : ℚ), (669578024935517723/1099511627776 : ℚ), (-913420612733655041/1099511627776 : ℚ)], ![⟨(-196861326781/1099511627776 : ℚ), (196861326781/1099511627776 : ℚ)⟩, ⟨(-1346909824839/1099511627776 : ℚ), (84181864053/68719476736 : ℚ)⟩]⟩
def slice23 : ScalarTangentTrace.Slice :=
  ⟨![(10171082315441087/549755813888 : ℚ), (717801272397146255/1099511627776 : ℚ), (-65550485815055489/68719476736 : ℚ)], ![⟨(-50552826181/274877906944 : ℚ), (50552826181/274877906944 : ℚ)⟩, ⟨(-1380259456207/1099511627776 : ℚ), (172532432027/137438953472 : ℚ)⟩]⟩
def slice24 : ScalarTangentTrace.Slice :=
  ⟨![(9063509244408507/549755813888 : ℚ), (769174156693586675/1099511627776 : ℚ), (-1210720266095743371/1099511627776 : ℚ)], ![⟨(-13088789325/68719476736 : ℚ), (13088789325/68719476736 : ℚ)⟩, ⟨(-712599416671/549755813888 : ℚ), (712599416675/549755813888 : ℚ)⟩]⟩
def slice25 : ScalarTangentTrace.Slice :=
  ⟨![(4401642273546279/274877906944 : ℚ), (783483831106754425/1099511627776 : ℚ), (-39328053474835539/34359738368 : ℚ)], ![⟨(-105471930293/549755813888 : ℚ), (105471930293/549755813888 : ℚ)⟩, ⟨(-358690016657/274877906944 : ℚ), (1434760066637/1099511627776 : ℚ)⟩]⟩
def certs25 : List QuadraticTangentStepCertificate := []
def slices25 : List ScalarTangentTrace.Slice := []
theorem scalar_checked25 : ScalarTangentTrace.check slice25 certs25 slices25 = true := rfl
theorem integration_checked25 : QuadraticTangentTrace.check Leg4Tangent.Q2.state129 certs25 = true := rfl
def certs24 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step128 :: certs25
def slices24 : List ScalarTangentTrace.Slice := slice25 :: slices25
theorem inclusion24 (j : Fin 2) :
    ((slice24.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step128 j
      slice25.row slice24.row)).Included (slice25.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked24 : ScalarTangentTrace.check slice24 certs24 slices24 = true := by
  change (decide (∀ j, ((slice24.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step128 j slice25.row slice24.row)).Included
      (slice25.bounds j)) && ScalarTangentTrace.check slice25 certs25 slices25) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion24), scalar_checked25⟩
theorem integration_checked24 : QuadraticTangentTrace.check Leg4Tangent.Q2.state128 certs24 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step128_accepted integration_checked25
def certs23 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step127 :: certs24
def slices23 : List ScalarTangentTrace.Slice := slice24 :: slices24
theorem inclusion23 (j : Fin 2) :
    ((slice23.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step127 j
      slice24.row slice23.row)).Included (slice24.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked23 : ScalarTangentTrace.check slice23 certs23 slices23 = true := by
  change (decide (∀ j, ((slice23.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step127 j slice24.row slice23.row)).Included
      (slice24.bounds j)) && ScalarTangentTrace.check slice24 certs24 slices24) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion23), scalar_checked24⟩
theorem integration_checked23 : QuadraticTangentTrace.check Leg4Tangent.Q2.state127 certs23 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step127_accepted integration_checked24
def certs22 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step126 :: certs23
def slices22 : List ScalarTangentTrace.Slice := slice23 :: slices23
theorem inclusion22 (j : Fin 2) :
    ((slice22.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step126 j
      slice23.row slice22.row)).Included (slice23.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked22 : ScalarTangentTrace.check slice22 certs22 slices22 = true := by
  change (decide (∀ j, ((slice22.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step126 j slice23.row slice22.row)).Included
      (slice23.bounds j)) && ScalarTangentTrace.check slice23 certs23 slices23) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion22), scalar_checked23⟩
theorem integration_checked22 : QuadraticTangentTrace.check Leg4Tangent.Q2.state126 certs22 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step126_accepted integration_checked23
def certs21 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step125 :: certs22
def slices21 : List ScalarTangentTrace.Slice := slice22 :: slices22
theorem inclusion21 (j : Fin 2) :
    ((slice21.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step125 j
      slice22.row slice21.row)).Included (slice22.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked21 : ScalarTangentTrace.check slice21 certs21 slices21 = true := by
  change (decide (∀ j, ((slice21.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step125 j slice22.row slice21.row)).Included
      (slice22.bounds j)) && ScalarTangentTrace.check slice22 certs22 slices22) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion21), scalar_checked22⟩
theorem integration_checked21 : QuadraticTangentTrace.check Leg4Tangent.Q2.state125 certs21 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step125_accepted integration_checked22
def certs20 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step124 :: certs21
def slices20 : List ScalarTangentTrace.Slice := slice21 :: slices21
theorem inclusion20 (j : Fin 2) :
    ((slice20.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step124 j
      slice21.row slice20.row)).Included (slice21.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked20 : ScalarTangentTrace.check slice20 certs20 slices20 = true := by
  change (decide (∀ j, ((slice20.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step124 j slice21.row slice20.row)).Included
      (slice21.bounds j)) && ScalarTangentTrace.check slice21 certs21 slices21) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion20), scalar_checked21⟩
theorem integration_checked20 : QuadraticTangentTrace.check Leg4Tangent.Q2.state124 certs20 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step124_accepted integration_checked21
def certs19 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step123 :: certs20
def slices19 : List ScalarTangentTrace.Slice := slice20 :: slices20
theorem inclusion19 (j : Fin 2) :
    ((slice19.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step123 j
      slice20.row slice19.row)).Included (slice20.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked19 : ScalarTangentTrace.check slice19 certs19 slices19 = true := by
  change (decide (∀ j, ((slice19.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step123 j slice20.row slice19.row)).Included
      (slice20.bounds j)) && ScalarTangentTrace.check slice20 certs20 slices20) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion19), scalar_checked20⟩
theorem integration_checked19 : QuadraticTangentTrace.check Leg4Tangent.Q2.state123 certs19 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step123_accepted integration_checked20
def certs18 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step122 :: certs19
def slices18 : List ScalarTangentTrace.Slice := slice19 :: slices19
theorem inclusion18 (j : Fin 2) :
    ((slice18.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step122 j
      slice19.row slice18.row)).Included (slice19.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked18 : ScalarTangentTrace.check slice18 certs18 slices18 = true := by
  change (decide (∀ j, ((slice18.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step122 j slice19.row slice18.row)).Included
      (slice19.bounds j)) && ScalarTangentTrace.check slice19 certs19 slices19) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion18), scalar_checked19⟩
theorem integration_checked18 : QuadraticTangentTrace.check Leg4Tangent.Q2.state122 certs18 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step122_accepted integration_checked19
def certs17 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step121 :: certs18
def slices17 : List ScalarTangentTrace.Slice := slice18 :: slices18
theorem inclusion17 (j : Fin 2) :
    ((slice17.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step121 j
      slice18.row slice17.row)).Included (slice18.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked17 : ScalarTangentTrace.check slice17 certs17 slices17 = true := by
  change (decide (∀ j, ((slice17.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step121 j slice18.row slice17.row)).Included
      (slice18.bounds j)) && ScalarTangentTrace.check slice18 certs18 slices18) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion17), scalar_checked18⟩
theorem integration_checked17 : QuadraticTangentTrace.check Leg4Tangent.Q2.state121 certs17 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step121_accepted integration_checked18
def certs16 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step120 :: certs17
def slices16 : List ScalarTangentTrace.Slice := slice17 :: slices17
theorem inclusion16 (j : Fin 2) :
    ((slice16.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step120 j
      slice17.row slice16.row)).Included (slice17.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked16 : ScalarTangentTrace.check slice16 certs16 slices16 = true := by
  change (decide (∀ j, ((slice16.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step120 j slice17.row slice16.row)).Included
      (slice17.bounds j)) && ScalarTangentTrace.check slice17 certs17 slices17) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion16), scalar_checked17⟩
theorem integration_checked16 : QuadraticTangentTrace.check Leg4Tangent.Q2.state120 certs16 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step120_accepted integration_checked17
def certs15 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step119 :: certs16
def slices15 : List ScalarTangentTrace.Slice := slice16 :: slices16
theorem inclusion15 (j : Fin 2) :
    ((slice15.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step119 j
      slice16.row slice15.row)).Included (slice16.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := by
  change (decide (∀ j, ((slice15.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step119 j slice16.row slice15.row)).Included
      (slice16.bounds j)) && ScalarTangentTrace.check slice16 certs16 slices16) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion15), scalar_checked16⟩
theorem integration_checked15 : QuadraticTangentTrace.check Leg4Tangent.Q2.state119 certs15 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step119_accepted integration_checked16
def certs14 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step118 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step118 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step118 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check Leg4Tangent.Q2.state118 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step118_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step117 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step117 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step117 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg4Tangent.Q2.state117 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step117_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step116 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step116 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step116 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg4Tangent.Q2.state116 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step116_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step115 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step115 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step115 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg4Tangent.Q2.state115 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step115_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step114 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step114 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step114 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg4Tangent.Q2.state114 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step114_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step113 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step113 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step113 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg4Tangent.Q2.state113 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step113_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step112 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step112 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step112 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg4Tangent.Q2.state112 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step112_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step111 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step111 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step111 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg4Tangent.Q2.state111 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step111_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step110 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step110 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step110 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg4Tangent.Q2.state110 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step110_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step109 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step109 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step109 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg4Tangent.Q2.state109 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step109_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step108 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step108 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step108 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg4Tangent.Q2.state108 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step108_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step107 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step107 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step107 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg4Tangent.Q2.state107 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step107_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step106 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step106 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step106 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg4Tangent.Q2.state106 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step106_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step105 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step105 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step105 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg4Tangent.Q2.state105 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step105_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg4Tangent.Q2.step104 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg4Tangent.Q2.step104 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg4Tangent.Q2.step104 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg4Tangent.Q2.state104 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg4Tangent.Q2.step104_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg4Tangent.Q2.state104.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg4Tangent.Q2.state104 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg4Tangent.Q2.state104.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg4ProjectedModels.before 2).take 104
theorem split_before : earlyTrace ++ certs0 = Leg4ProjectedModels.before 2 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg4ProjectedModels.initial 2) earlyTrace = Leg4Tangent.Q2.state104 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg4Tangent.Q2.state104 certs0 = (Leg4ProjectedModels.step 2).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg4ProjectedModels.before_elapsed 2
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 2 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice25.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 2)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg4ProjectedModels.step 2).input (terminal 2 0)
      (slice25.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 3).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 3).chart v) (SectionLegWindow.sourceDirection 4 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg4ProjectedModels.initial 2) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg4ProjectedModels.before_checked 2) 104)
    (Leg4ProjectedModels.initial_represents 2 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg4Tangent.Q2.state104 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(-11853816518099/1099511627776 : ℚ), (-10609025468277/1099511627776 : ℚ)⟩, ⟨(-5404110161841/1099511627776 : ℚ), (-277793381631/549755813888 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice25.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg4ProjectedModels.model 2).scalarEntry 12 positionTilt rowTilt (terminal 2)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg4ProjectedModels.model 2).scalarEntry 12 positionTilt rowTilt (terminal 2)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg4ProjectedModels.model 2).entry 12 positionTilt rowTilt (terminal 2)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow4.mapDerivative (SourceGrid.cell grid (quarter 2)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg4ProjectedModels.model 2).scalarEntry_mem 12 positionTilt rowTilt (terminal 2)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg4ProjectedModels.model 2).entry_mem 12 positionTilt rowTilt (terminal 2) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg4ScalarQuarter2
