/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg6ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg6ScalarQuarter3
open Set Leg6 Leg6ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(6107742238458333/274877906944 : ℚ), (-144734477074490017/549755813888 : ℚ), (737559354328385737/1099511627776 : ℚ)], ![⟨(-651920983425/1099511627776 : ℚ), (651920983385/1099511627776 : ℚ)⟩, ⟨(-1780594480083/549755813888 : ℚ), (111287155005/34359738368 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(27601828911737805/1099511627776 : ℚ), (-287755390578845211/1099511627776 : ℚ), (636009896184725233/1099511627776 : ℚ)], ![⟨(-655878516229/1099511627776 : ℚ), (327939258095/549755813888 : ℚ)⟩, ⟨(-3577842200635/1099511627776 : ℚ), (3577842200629/1099511627776 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(31098219533151119/1099511627776 : ℚ), (-288900410828045507/1099511627776 : ℚ), (534134633403262335/1099511627776 : ℚ)], ![⟨(-164689150511/274877906944 : ℚ), (329378301003/549755813888 : ℚ)⟩, ⟨(-897503915547/274877906944 : ℚ), (3590015662183/1099511627776 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(17436244594326177/549755813888 : ℚ), (-292428878467492313/1099511627776 : ℚ), (109806077336708665/274877906944 : ℚ)], ![⟨(-330432459899/549755813888 : ℚ), (41304057485/68719476736 : ℚ)⟩, ⟨(-1799492222627/549755813888 : ℚ), (3598984445249/1099511627776 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(19421692495700793/549755813888 : ℚ), (-149013401473045877/549755813888 : ℚ), (175628922707677179/549755813888 : ℚ)], ![⟨(-662432481841/1099511627776 : ℚ), (662432481803/1099511627776 : ℚ)⟩, ⟨(-1802847109377/549755813888 : ℚ), (3605694218749/1099511627776 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(42887241322755985/1099511627776 : ℚ), (-305559709775140941/1099511627776 : ℚ), (134964157882346005/549755813888 : ℚ)], ![⟨(-331813710573/549755813888 : ℚ), (165906855277/274877906944 : ℚ)⟩, ⟨(-225677645783/68719476736 : ℚ), (1805421166261/549755813888 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(46832105582226555/1099511627776 : ℚ), (-315177524207343859/1099511627776 : ℚ), (194730247708593349/1099511627776 : ℚ)], ![⟨(-664577887685/1099511627776 : ℚ), (664577887647/1099511627776 : ℚ)⟩, ⟨(-3614964706703/1099511627776 : ℚ), (451870588337/137438953472 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(25229455696519613/549755813888 : ℚ), (-40942265421712945/137438953472 : ℚ), (62506471406857529/549755813888 : ℚ)], ![⟨(-83185842445/137438953472 : ℚ), (332743369761/549755813888 : ℚ)⟩, ⟨(-904733400041/274877906944 : ℚ), (3618933600157/1099511627776 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(53514473672518491/1099511627776 : ℚ), (-344177505475919213/1099511627776 : ℚ), (3749186783260391/68719476736 : ℚ)], ![⟨(-333201994549/549755813888 : ℚ), (166600997265/274877906944 : ℚ)⟩, ⟨(-3622966959905/1099511627776 : ℚ), (1811483479949/549755813888 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(55739588468790909/1099511627776 : ℚ), (-368014425600883129/1099511627776 : ℚ), (-1318120205353635/1099511627776 : ℚ)], ![⟨(-166845980247/274877906944 : ℚ), (333691960475/549755813888 : ℚ)⟩, ⟨(-3627305883107/1099511627776 : ℚ), (3627305883101/1099511627776 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(14227681980039211/274877906944 : ℚ), (-403900274970679241/1099511627776 : ℚ), (-15035492720146983/274877906944 : ℚ)], ![⟨(-668502298241/1099511627776 : ℚ), (668502298203/1099511627776 : ℚ)⟩, ⟨(-3632262755545/1099511627776 : ℚ), (908065688885/274877906944 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(14221612452490083/274877906944 : ℚ), (-57385320521860035/137438953472 : ℚ), (-29530945264197355/274877906944 : ℚ)], ![⟨(-669845260627/1099511627776 : ℚ), (669845260589/1099511627776 : ℚ)⟩, ⟨(-3638286436259/1099511627776 : ℚ), (1819143218127/549755813888 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(13910869058142313/274877906944 : ℚ), (-543619229243149167/1099511627776 : ℚ), (-177481220473867491/1099511627776 : ℚ)], ![⟨(-671561803115/1099511627776 : ℚ), (671561803077/1099511627776 : ℚ)⟩, ⟨(-455753575901/137438953472 : ℚ), (911507151801/274877906944 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(13321930271761645/274877906944 : ℚ), (-154334433637510999/274877906944 : ℚ), (-241264419917704583/1099511627776 : ℚ)], ![⟨(-84230802533/137438953472 : ℚ), (336923210113/549755813888 : ℚ)⟩, ⟨(-3656385893861/1099511627776 : ℚ), (3656385893857/1099511627776 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(50034476730184719/1099511627776 : ℚ), (-310443786751053127/549755813888 : ℚ), (-313751796438013881/1099511627776 : ℚ)], ![⟨(-676968616393/1099511627776 : ℚ), (676968616355/1099511627776 : ℚ)⟩, ⟨(-3670593951411/1099511627776 : ℚ), (3670593951407/1099511627776 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(46165008993585337/1099511627776 : ℚ), (-322357096260159225/549755813888 : ℚ), (-358477466142987887/1099511627776 : ℚ)], ![⟨(-340635242853/549755813888 : ℚ), (170317621417/274877906944 : ℚ)⟩, ⟨(-1845119879687/549755813888 : ℚ), (1845119879685/549755813888 : ℚ)⟩]⟩
def slice16 : ScalarTangentTrace.Slice :=
  ⟨![(10493920612039449/274877906944 : ℚ), (-680264198823714569/1099511627776 : ℚ), (-390206970167551465/1099511627776 : ℚ)], ![⟨(-85899694775/137438953472 : ℚ), (343598779081/549755813888 : ℚ)⟩, ⟨(-1858705149857/549755813888 : ℚ), (1858705149855/549755813888 : ℚ)⟩]⟩
def slice17 : ScalarTangentTrace.Slice :=
  ⟨![(1179235338424611/34359738368 : ℚ), (-180359527625050839/274877906944 : ℚ), (-107290644195935287/274877906944 : ℚ)], ![⟨(-695363804589/1099511627776 : ℚ), (695363804551/1099511627776 : ℚ)⟩, ⟨(-3754982875099/1099511627776 : ℚ), (3754982875095/1099511627776 : ℚ)⟩]⟩
def slice18 : ScalarTangentTrace.Slice :=
  ⟨![(16830486250016435/549755813888 : ℚ), (-764114648437343309/1099511627776 : ℚ), (-119211540942409757/274877906944 : ℚ)], ![⟨(-706612635301/1099511627776 : ℚ), (706612635263/1099511627776 : ℚ)⟩, ⟨(-29741457223/8589934592 : ℚ), (951726631135/274877906944 : ℚ)⟩]⟩
def slice19 : ScalarTangentTrace.Slice :=
  ⟨![(29907999991387363/1099511627776 : ℚ), (-805915038745763303/1099511627776 : ℚ), (-534440411097469443/1099511627776 : ℚ)], ![⟨(-722059007091/1099511627776 : ℚ), (722059007053/1099511627776 : ℚ)⟩, ⟨(-3878394381077/1099511627776 : ℚ), (3878394381073/1099511627776 : ℚ)⟩]⟩
def slice20 : ScalarTangentTrace.Slice :=
  ⟨![(26576992438008673/1099511627776 : ℚ), (-846000990040481575/1099511627776 : ℚ), (-301352963959093555/549755813888 : ℚ)], ![⟨(-743069188985/1099511627776 : ℚ), (743069188947/1099511627776 : ℚ)⟩, ⟨(-3975821888847/1099511627776 : ℚ), (3975821888843/1099511627776 : ℚ)⟩]⟩
def slice21 : ScalarTangentTrace.Slice :=
  ⟨![(23724080956774761/1099511627776 : ℚ), (-442438285366879317/549755813888 : ℚ), (-340944304443605709/549755813888 : ℚ)], ![⟨(-771105244585/1099511627776 : ℚ), (771105244547/1099511627776 : ℚ)⟩, ⟨(-4105988842935/1099511627776 : ℚ), (1026497210733/274877906944 : ℚ)⟩]⟩
def slice22 : ScalarTangentTrace.Slice :=
  ⟨![(5857255300878731/274877906944 : ℚ), (-889319062422411307/1099511627776 : ℚ), (-345827827725988313/549755813888 : ℚ)], ![⟨(-773477092395/1099511627776 : ℚ), (773477092357/1099511627776 : ℚ)⟩, ⟨(-2058523293207/549755813888 : ℚ), (2058523293205/549755813888 : ℚ)⟩]⟩
def certs22 : List QuadraticTangentStepCertificate := []
def slices22 : List ScalarTangentTrace.Slice := []
theorem scalar_checked22 : ScalarTangentTrace.check slice22 certs22 slices22 = true := rfl
theorem integration_checked22 : QuadraticTangentTrace.check Leg6Tangent.Q3.state189 certs22 = true := rfl
def certs21 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step188 :: certs22
def slices21 : List ScalarTangentTrace.Slice := slice22 :: slices22
theorem inclusion21 (j : Fin 2) :
    ((slice21.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step188 j
      slice22.row slice21.row)).Included (slice22.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked21 : ScalarTangentTrace.check slice21 certs21 slices21 = true := by
  change (decide (∀ j, ((slice21.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step188 j slice22.row slice21.row)).Included
      (slice22.bounds j)) && ScalarTangentTrace.check slice22 certs22 slices22) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion21), scalar_checked22⟩
theorem integration_checked21 : QuadraticTangentTrace.check Leg6Tangent.Q3.state188 certs21 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step188_accepted integration_checked22
def certs20 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step187 :: certs21
def slices20 : List ScalarTangentTrace.Slice := slice21 :: slices21
theorem inclusion20 (j : Fin 2) :
    ((slice20.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step187 j
      slice21.row slice20.row)).Included (slice21.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked20 : ScalarTangentTrace.check slice20 certs20 slices20 = true := by
  change (decide (∀ j, ((slice20.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step187 j slice21.row slice20.row)).Included
      (slice21.bounds j)) && ScalarTangentTrace.check slice21 certs21 slices21) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion20), scalar_checked21⟩
theorem integration_checked20 : QuadraticTangentTrace.check Leg6Tangent.Q3.state187 certs20 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step187_accepted integration_checked21
def certs19 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step186 :: certs20
def slices19 : List ScalarTangentTrace.Slice := slice20 :: slices20
theorem inclusion19 (j : Fin 2) :
    ((slice19.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step186 j
      slice20.row slice19.row)).Included (slice20.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked19 : ScalarTangentTrace.check slice19 certs19 slices19 = true := by
  change (decide (∀ j, ((slice19.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step186 j slice20.row slice19.row)).Included
      (slice20.bounds j)) && ScalarTangentTrace.check slice20 certs20 slices20) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion19), scalar_checked20⟩
theorem integration_checked19 : QuadraticTangentTrace.check Leg6Tangent.Q3.state186 certs19 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step186_accepted integration_checked20
def certs18 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step185 :: certs19
def slices18 : List ScalarTangentTrace.Slice := slice19 :: slices19
theorem inclusion18 (j : Fin 2) :
    ((slice18.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step185 j
      slice19.row slice18.row)).Included (slice19.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked18 : ScalarTangentTrace.check slice18 certs18 slices18 = true := by
  change (decide (∀ j, ((slice18.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step185 j slice19.row slice18.row)).Included
      (slice19.bounds j)) && ScalarTangentTrace.check slice19 certs19 slices19) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion18), scalar_checked19⟩
theorem integration_checked18 : QuadraticTangentTrace.check Leg6Tangent.Q3.state185 certs18 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step185_accepted integration_checked19
def certs17 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step184 :: certs18
def slices17 : List ScalarTangentTrace.Slice := slice18 :: slices18
theorem inclusion17 (j : Fin 2) :
    ((slice17.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step184 j
      slice18.row slice17.row)).Included (slice18.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked17 : ScalarTangentTrace.check slice17 certs17 slices17 = true := by
  change (decide (∀ j, ((slice17.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step184 j slice18.row slice17.row)).Included
      (slice18.bounds j)) && ScalarTangentTrace.check slice18 certs18 slices18) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion17), scalar_checked18⟩
theorem integration_checked17 : QuadraticTangentTrace.check Leg6Tangent.Q3.state184 certs17 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step184_accepted integration_checked18
def certs16 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step183 :: certs17
def slices16 : List ScalarTangentTrace.Slice := slice17 :: slices17
theorem inclusion16 (j : Fin 2) :
    ((slice16.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step183 j
      slice17.row slice16.row)).Included (slice17.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked16 : ScalarTangentTrace.check slice16 certs16 slices16 = true := by
  change (decide (∀ j, ((slice16.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step183 j slice17.row slice16.row)).Included
      (slice17.bounds j)) && ScalarTangentTrace.check slice17 certs17 slices17) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion16), scalar_checked17⟩
theorem integration_checked16 : QuadraticTangentTrace.check Leg6Tangent.Q3.state183 certs16 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step183_accepted integration_checked17
def certs15 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step182 :: certs16
def slices15 : List ScalarTangentTrace.Slice := slice16 :: slices16
theorem inclusion15 (j : Fin 2) :
    ((slice15.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step182 j
      slice16.row slice15.row)).Included (slice16.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := by
  change (decide (∀ j, ((slice15.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step182 j slice16.row slice15.row)).Included
      (slice16.bounds j)) && ScalarTangentTrace.check slice16 certs16 slices16) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion15), scalar_checked16⟩
theorem integration_checked15 : QuadraticTangentTrace.check Leg6Tangent.Q3.state182 certs15 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step182_accepted integration_checked16
def certs14 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step181 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step181 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step181 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check Leg6Tangent.Q3.state181 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step181_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step180 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step180 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step180 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg6Tangent.Q3.state180 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step180_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step179 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step179 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step179 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg6Tangent.Q3.state179 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step179_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step178 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step178 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step178 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg6Tangent.Q3.state178 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step178_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step177 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step177 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step177 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg6Tangent.Q3.state177 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step177_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step176 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step176 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step176 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg6Tangent.Q3.state176 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step176_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step175 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step175 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step175 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg6Tangent.Q3.state175 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step175_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step174 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step174 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step174 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg6Tangent.Q3.state174 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step174_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step173 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step173 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step173 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg6Tangent.Q3.state173 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step173_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step172 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step172 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step172 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg6Tangent.Q3.state172 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step172_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step171 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step171 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step171 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg6Tangent.Q3.state171 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step171_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step170 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step170 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step170 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg6Tangent.Q3.state170 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step170_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step169 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step169 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step169 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg6Tangent.Q3.state169 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step169_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step168 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step168 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step168 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg6Tangent.Q3.state168 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step168_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg6Tangent.Q3.step167 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q3.step167 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q3.step167 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg6Tangent.Q3.state167 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q3.step167_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg6Tangent.Q3.state167.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg6Tangent.Q3.state167 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg6Tangent.Q3.state167.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg6ProjectedModels.before 3).take 167
theorem split_before : earlyTrace ++ certs0 = Leg6ProjectedModels.before 3 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg6ProjectedModels.initial 3) earlyTrace = Leg6Tangent.Q3.state167 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg6Tangent.Q3.state167 certs0 = (Leg6ProjectedModels.step 3).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg6ProjectedModels.before_elapsed 3
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 3 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice22.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 3)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg6ProjectedModels.step 3).input (terminal 3 0)
      (slice22.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 5).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 5).chart v) (SectionLegWindow.sourceDirection 6 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg6ProjectedModels.initial 3) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg6ProjectedModels.before_checked 3) 167)
    (Leg6ProjectedModels.initial_represents 3 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg6Tangent.Q3.state167 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(-5208214545271/274877906944 : ℚ), (-4756163288285/274877906944 : ℚ)⟩, ⟨(-2628897545943/274877906944 : ℚ), (-5269611681635/1099511627776 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice22.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg6ProjectedModels.model 3).scalarEntry 12 positionTilt rowTilt (terminal 3)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg6ProjectedModels.model 3).scalarEntry 12 positionTilt rowTilt (terminal 3)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg6ProjectedModels.model 3).entry 12 positionTilt rowTilt (terminal 3)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow6.mapDerivative (SourceGrid.cell grid (quarter 3)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg6ProjectedModels.model 3).scalarEntry_mem 12 positionTilt rowTilt (terminal 3)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg6ProjectedModels.model 3).entry_mem 12 positionTilt rowTilt (terminal 3) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg6ScalarQuarter3
