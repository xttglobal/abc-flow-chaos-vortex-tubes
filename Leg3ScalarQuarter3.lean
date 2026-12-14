/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg3ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg3ScalarQuarter3
open Set Leg3 Leg3ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-3154413609909015/274877906944 : ℚ), (-164034737543493325/274877906944 : ℚ), (-63783623130085229/68719476736 : ℚ)], ![⟨(-110332503317/1099511627776 : ℚ), (55166251651/549755813888 : ℚ)⟩, ⟨(-442450803145/549755813888 : ℚ), (13826587599/17179869184 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-13617979274332409/1099511627776 : ℚ), (-142728105136921931/274877906944 : ℚ), (-282402435223415803/274877906944 : ℚ)], ![⟨(-57404602811/549755813888 : ℚ), (114809205607/1099511627776 : ℚ)⟩, ⟨(-911996734739/1099511627776 : ℚ), (911996734785/1099511627776 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-1867398798110791/137438953472 : ℚ), (-516049338275741205/1099511627776 : ℚ), (-76325641542079897/68719476736 : ℚ)], ![⟨(-14866817795/137438953472 : ℚ), (59467271173/549755813888 : ℚ)⟩, ⟨(-936753073691/1099511627776 : ℚ), (936753073737/1099511627776 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-16590222783116781/1099511627776 : ℚ), (-239989134496492083/549755813888 : ℚ), (-289208376646651467/274877906944 : ℚ)], ![⟨(-122431245889/1099511627776 : ℚ), (122431245875/1099511627776 : ℚ)⟩, ⟨(-478823847243/549755813888 : ℚ), (957647694531/1099511627776 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-9289842852089015/549755813888 : ℚ), (-456352208054836805/1099511627776 : ℚ), (-266867184603560605/274877906944 : ℚ)], ![⟨(-62606728293/549755813888 : ℚ), (31303364143/274877906944 : ℚ)⟩, ⟨(-974257995921/1099511627776 : ℚ), (487128997983/549755813888 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-20913351325953169/1099511627776 : ℚ), (-441396630000127491/1099511627776 : ℚ), (-966758788891062637/1099511627776 : ℚ)], ![⟨(-127328785879/1099511627776 : ℚ), (127328785865/1099511627776 : ℚ)⟩, ⟨(-246727171411/274877906944 : ℚ), (986908685689/1099511627776 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-23590414479547193/1099511627776 : ℚ), (-432710693623901533/1099511627776 : ℚ), (-420098118986189553/549755813888 : ℚ)], ![⟨(-16111122341/137438953472 : ℚ), (128888978713/1099511627776 : ℚ)⟩, ⟨(-996274646513/1099511627776 : ℚ), (498137323279/549755813888 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-13299140254976335/549755813888 : ℚ), (-428668640620332611/1099511627776 : ℚ), (-700404061136919577/1099511627776 : ℚ)], ![⟨(-32504872941/274877906944 : ℚ), (130019491749/1099511627776 : ℚ)⟩, ⟨(-1003098118755/1099511627776 : ℚ), (1003098118799/1099511627776 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-1869108729305865/68719476736 : ℚ), (-428106006413848047/1099511627776 : ℚ), (-8845189673817363/17179869184 : ℚ)], ![⟨(-8177052213/68719476736 : ℚ), (130832835393/1099511627776 : ℚ)⟩, ⟨(-1008040924393/1099511627776 : ℚ), (1008040924437/1099511627776 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-33454696531619637/1099511627776 : ℚ), (-430170467073976635/1099511627776 : ℚ), (-54791736766009127/137438953472 : ℚ)], ![⟨(-131419787231/1099511627776 : ℚ), (8213736701/68719476736 : ℚ)⟩, ⟨(-15806830169/17179869184 : ℚ), (1011637130859/1099511627776 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-37151272729025929/1099511627776 : ℚ), (-27143952657947265/68719476736 : ℚ), (-317365450741288271/1099511627776 : ℚ)], ![⟨(-131848282399/1099511627776 : ℚ), (8240517649/68719476736 : ℚ)⟩, ⟨(-253571838373/274877906944 : ℚ), (507143676767/549755813888 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-20429090216472945/549755813888 : ℚ), (-220181956409717009/549755813888 : ℚ), (-101337120968835503/549755813888 : ℚ)], ![⟨(-132166987999/1099511627776 : ℚ), (8260436749/68719476736 : ℚ)⟩, ⟨(-508139847865/549755813888 : ℚ), (254069923943/274877906944 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-22195831554014539/549755813888 : ℚ), (-7014656457681983/17179869184 : ℚ), (-93067993891585679/1099511627776 : ℚ)], ![⟨(-132411777843/1099511627776 : ℚ), (33102944457/274877906944 : ℚ)⟩, ⟨(-1017816710873/1099511627776 : ℚ), (254454177729/274877906944 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-11881866705353237/274877906944 : ℚ), (-461871301599557963/1099511627776 : ℚ), (6663101080109067/549755813888 : ℚ)], ![⟨(-132638118939/1099511627776 : ℚ), (33159529731/274877906944 : ℚ)⟩, ⟨(-31850418125/34359738368 : ℚ), (1019213380043/1099511627776 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(-25010044053454553/549755813888 : ℚ), (-241528022794569509/549755813888 : ℚ), (119157720914894295/1099511627776 : ℚ)], ![⟨(-33217414963/274877906944 : ℚ), (132869659837/1099511627776 : ℚ)⟩, ⟨(-1020646031007/1099511627776 : ℚ), (1020646031049/1099511627776 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(-6454567854731173/137438953472 : ℚ), (-519491251289563707/1099511627776 : ℚ), (114034534931334359/549755813888 : ℚ)], ![⟨(-133118729919/1099511627776 : ℚ), (8319920619/68719476736 : ℚ)⟩, ⟨(-1022190086895/1099511627776 : ℚ), (1022190086937/1099511627776 : ℚ)⟩]⟩
def slice16 : ScalarTangentTrace.Slice :=
  ⟨![(-52199716242610843/1099511627776 : ℚ), (-580917103837785327/1099511627776 : ℚ), (345086534514426083/1099511627776 : ℚ)], ![⟨(-66698366871/549755813888 : ℚ), (133396733727/1099511627776 : ℚ)⟩, ⟨(-1023915096251/1099511627776 : ℚ), (1023915096293/1099511627776 : ℚ)⟩]⟩
def slice17 : ScalarTangentTrace.Slice :=
  ⟨![(-6453653132770575/137438953472 : ℚ), (-8097755570457893/17179869184 : ℚ), (102728694382523883/274877906944 : ℚ)], ![⟨(-133711951659/1099511627776 : ℚ), (33427987911/274877906944 : ℚ)⟩, ⟨(-1025869489163/1099511627776 : ℚ), (256467372301/274877906944 : ℚ)⟩]⟩
def slice18 : ScalarTangentTrace.Slice :=
  ⟨![(-49964527149432521/1099511627776 : ℚ), (-123324761336782219/274877906944 : ℚ), (452144459093785337/1099511627776 : ℚ)], ![⟨(-134083630667/1099511627776 : ℚ), (33520907663/274877906944 : ℚ)⟩, ⟨(-257100660395/274877906944 : ℚ), (257100660405/274877906944 : ℚ)⟩]⟩
def slice19 : ScalarTangentTrace.Slice :=
  ⟨![(-47359870804321743/1099511627776 : ℚ), (-494522507778977643/1099511627776 : ℚ), (62071459487705545/137438953472 : ℚ)], ![⟨(-67292126145/549755813888 : ℚ), (134584252275/1099511627776 : ℚ)⟩, ⟨(-1031836730179/1099511627776 : ℚ), (1031836730219/1099511627776 : ℚ)⟩]⟩
def slice20 : ScalarTangentTrace.Slice :=
  ⟨![(-44052264408544625/1099511627776 : ℚ), (-513999857688522159/1099511627776 : ℚ), (136979580792689719/274877906944 : ℚ)], ![⟨(-33816894483/274877906944 : ℚ), (135267577917/1099511627776 : ℚ)⟩, ⟨(-518275985645/549755813888 : ℚ), (518275985665/549755813888 : ℚ)⟩]⟩
def slice21 : ScalarTangentTrace.Slice :=
  ⟨![(-10078718329495679/274877906944 : ℚ), (-545819587024912759/1099511627776 : ℚ), (304578239369001729/549755813888 : ℚ)], ![⟨(-34050546083/274877906944 : ℚ), (136202184317/1099511627776 : ℚ)⟩, ⟨(-1043038672631/1099511627776 : ℚ), (521519336335/549755813888 : ℚ)⟩]⟩
def slice22 : ScalarTangentTrace.Slice :=
  ⟨![(-9103027090297009/274877906944 : ℚ), (-585561511799682821/1099511627776 : ℚ), (341500945242567327/549755813888 : ℚ)], ![⟨(-1074093721/8589934592 : ℚ), (137483996273/1099511627776 : ℚ)⟩, ⟨(-1051975851731/1099511627776 : ℚ), (525987925885/549755813888 : ℚ)⟩]⟩
def slice23 : ScalarTangentTrace.Slice :=
  ⟨![(-16284090737452865/549755813888 : ℚ), (-630127782320384875/1099511627776 : ℚ), (772161929529308957/1099511627776 : ℚ)], ![⟨(-139260470279/1099511627776 : ℚ), (139260470263/1099511627776 : ℚ)⟩, ⟨(-1064367203363/1099511627776 : ℚ), (532183601701/549755813888 : ℚ)⟩]⟩
def slice24 : ScalarTangentTrace.Slice :=
  ⟨![(-14476375748550967/549755813888 : ℚ), (-677662992011761665/1099511627776 : ℚ), (109934297947940515/137438953472 : ℚ)], ![⟨(-70859059759/549755813888 : ℚ), (70859059751/549755813888 : ℚ)⟩, ⟨(-1081523257705/1099511627776 : ℚ), (67595203609/68719476736 : ℚ)⟩]⟩
def slice25 : ScalarTangentTrace.Slice :=
  ⟨![(-25680756043574631/1099511627776 : ℚ), (-727496057117522231/1099511627776 : ℚ), (1008043014096013689/1099511627776 : ℚ)], ![⟨(-145101277689/1099511627776 : ℚ), (145101277673/1099511627776 : ℚ)⟩, ⟨(-1105158674649/1099511627776 : ℚ), (1105158674689/1099511627776 : ℚ)⟩]⟩
def slice26 : ScalarTangentTrace.Slice :=
  ⟨![(-22820831374257565/1099511627776 : ℚ), (-780118493815689765/1099511627776 : ℚ), (145193801796691307/137438953472 : ℚ)], ![⟨(-74850561363/549755813888 : ℚ), (74850561355/549755813888 : ℚ)⟩, ⟨(-1137316425689/1099511627776 : ℚ), (1137316425729/1099511627776 : ℚ)⟩]⟩
def slice27 : ScalarTangentTrace.Slice :=
  ⟨![(-20949891536997987/1099511627776 : ℚ), (-102856253569438113/137438953472 : ℚ), (648769028680421433/549755813888 : ℚ)], ![⟨(-153593277367/1099511627776 : ℚ), (153593277351/1099511627776 : ℚ)⟩, ⟨(-1164606100715/1099511627776 : ℚ), (1164606100755/1099511627776 : ℚ)⟩]⟩
def certs27 : List QuadraticTangentStepCertificate := []
def slices27 : List ScalarTangentTrace.Slice := []
theorem scalar_checked27 : ScalarTangentTrace.check slice27 certs27 slices27 = true := rfl
theorem integration_checked27 : QuadraticTangentTrace.check Leg3Tangent.Q3.state127 certs27 = true := rfl
def certs26 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step126 :: certs27
def slices26 : List ScalarTangentTrace.Slice := slice27 :: slices27
theorem inclusion26 (j : Fin 2) :
    ((slice26.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step126 j
      slice27.row slice26.row)).Included (slice27.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked26 : ScalarTangentTrace.check slice26 certs26 slices26 = true := by
  change (decide (∀ j, ((slice26.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step126 j slice27.row slice26.row)).Included
      (slice27.bounds j)) && ScalarTangentTrace.check slice27 certs27 slices27) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion26), scalar_checked27⟩
theorem integration_checked26 : QuadraticTangentTrace.check Leg3Tangent.Q3.state126 certs26 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step126_accepted integration_checked27
def certs25 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step125 :: certs26
def slices25 : List ScalarTangentTrace.Slice := slice26 :: slices26
theorem inclusion25 (j : Fin 2) :
    ((slice25.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step125 j
      slice26.row slice25.row)).Included (slice26.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked25 : ScalarTangentTrace.check slice25 certs25 slices25 = true := by
  change (decide (∀ j, ((slice25.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step125 j slice26.row slice25.row)).Included
      (slice26.bounds j)) && ScalarTangentTrace.check slice26 certs26 slices26) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion25), scalar_checked26⟩
theorem integration_checked25 : QuadraticTangentTrace.check Leg3Tangent.Q3.state125 certs25 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step125_accepted integration_checked26
def certs24 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step124 :: certs25
def slices24 : List ScalarTangentTrace.Slice := slice25 :: slices25
theorem inclusion24 (j : Fin 2) :
    ((slice24.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step124 j
      slice25.row slice24.row)).Included (slice25.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked24 : ScalarTangentTrace.check slice24 certs24 slices24 = true := by
  change (decide (∀ j, ((slice24.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step124 j slice25.row slice24.row)).Included
      (slice25.bounds j)) && ScalarTangentTrace.check slice25 certs25 slices25) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion24), scalar_checked25⟩
theorem integration_checked24 : QuadraticTangentTrace.check Leg3Tangent.Q3.state124 certs24 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step124_accepted integration_checked25
def certs23 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step123 :: certs24
def slices23 : List ScalarTangentTrace.Slice := slice24 :: slices24
theorem inclusion23 (j : Fin 2) :
    ((slice23.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step123 j
      slice24.row slice23.row)).Included (slice24.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked23 : ScalarTangentTrace.check slice23 certs23 slices23 = true := by
  change (decide (∀ j, ((slice23.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step123 j slice24.row slice23.row)).Included
      (slice24.bounds j)) && ScalarTangentTrace.check slice24 certs24 slices24) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion23), scalar_checked24⟩
theorem integration_checked23 : QuadraticTangentTrace.check Leg3Tangent.Q3.state123 certs23 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step123_accepted integration_checked24
def certs22 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step122 :: certs23
def slices22 : List ScalarTangentTrace.Slice := slice23 :: slices23
theorem inclusion22 (j : Fin 2) :
    ((slice22.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step122 j
      slice23.row slice22.row)).Included (slice23.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked22 : ScalarTangentTrace.check slice22 certs22 slices22 = true := by
  change (decide (∀ j, ((slice22.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step122 j slice23.row slice22.row)).Included
      (slice23.bounds j)) && ScalarTangentTrace.check slice23 certs23 slices23) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion22), scalar_checked23⟩
theorem integration_checked22 : QuadraticTangentTrace.check Leg3Tangent.Q3.state122 certs22 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step122_accepted integration_checked23
def certs21 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step121 :: certs22
def slices21 : List ScalarTangentTrace.Slice := slice22 :: slices22
theorem inclusion21 (j : Fin 2) :
    ((slice21.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step121 j
      slice22.row slice21.row)).Included (slice22.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked21 : ScalarTangentTrace.check slice21 certs21 slices21 = true := by
  change (decide (∀ j, ((slice21.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step121 j slice22.row slice21.row)).Included
      (slice22.bounds j)) && ScalarTangentTrace.check slice22 certs22 slices22) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion21), scalar_checked22⟩
theorem integration_checked21 : QuadraticTangentTrace.check Leg3Tangent.Q3.state121 certs21 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step121_accepted integration_checked22
def certs20 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step120 :: certs21
def slices20 : List ScalarTangentTrace.Slice := slice21 :: slices21
theorem inclusion20 (j : Fin 2) :
    ((slice20.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step120 j
      slice21.row slice20.row)).Included (slice21.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked20 : ScalarTangentTrace.check slice20 certs20 slices20 = true := by
  change (decide (∀ j, ((slice20.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step120 j slice21.row slice20.row)).Included
      (slice21.bounds j)) && ScalarTangentTrace.check slice21 certs21 slices21) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion20), scalar_checked21⟩
theorem integration_checked20 : QuadraticTangentTrace.check Leg3Tangent.Q3.state120 certs20 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step120_accepted integration_checked21
def certs19 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step119 :: certs20
def slices19 : List ScalarTangentTrace.Slice := slice20 :: slices20
theorem inclusion19 (j : Fin 2) :
    ((slice19.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step119 j
      slice20.row slice19.row)).Included (slice20.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked19 : ScalarTangentTrace.check slice19 certs19 slices19 = true := by
  change (decide (∀ j, ((slice19.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step119 j slice20.row slice19.row)).Included
      (slice20.bounds j)) && ScalarTangentTrace.check slice20 certs20 slices20) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion19), scalar_checked20⟩
theorem integration_checked19 : QuadraticTangentTrace.check Leg3Tangent.Q3.state119 certs19 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step119_accepted integration_checked20
def certs18 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step118 :: certs19
def slices18 : List ScalarTangentTrace.Slice := slice19 :: slices19
theorem inclusion18 (j : Fin 2) :
    ((slice18.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step118 j
      slice19.row slice18.row)).Included (slice19.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked18 : ScalarTangentTrace.check slice18 certs18 slices18 = true := by
  change (decide (∀ j, ((slice18.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step118 j slice19.row slice18.row)).Included
      (slice19.bounds j)) && ScalarTangentTrace.check slice19 certs19 slices19) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion18), scalar_checked19⟩
theorem integration_checked18 : QuadraticTangentTrace.check Leg3Tangent.Q3.state118 certs18 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step118_accepted integration_checked19
def certs17 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step117 :: certs18
def slices17 : List ScalarTangentTrace.Slice := slice18 :: slices18
theorem inclusion17 (j : Fin 2) :
    ((slice17.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step117 j
      slice18.row slice17.row)).Included (slice18.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked17 : ScalarTangentTrace.check slice17 certs17 slices17 = true := by
  change (decide (∀ j, ((slice17.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step117 j slice18.row slice17.row)).Included
      (slice18.bounds j)) && ScalarTangentTrace.check slice18 certs18 slices18) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion17), scalar_checked18⟩
theorem integration_checked17 : QuadraticTangentTrace.check Leg3Tangent.Q3.state117 certs17 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step117_accepted integration_checked18
def certs16 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step116 :: certs17
def slices16 : List ScalarTangentTrace.Slice := slice17 :: slices17
theorem inclusion16 (j : Fin 2) :
    ((slice16.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step116 j
      slice17.row slice16.row)).Included (slice17.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked16 : ScalarTangentTrace.check slice16 certs16 slices16 = true := by
  change (decide (∀ j, ((slice16.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step116 j slice17.row slice16.row)).Included
      (slice17.bounds j)) && ScalarTangentTrace.check slice17 certs17 slices17) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion16), scalar_checked17⟩
theorem integration_checked16 : QuadraticTangentTrace.check Leg3Tangent.Q3.state116 certs16 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step116_accepted integration_checked17
def certs15 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step115 :: certs16
def slices15 : List ScalarTangentTrace.Slice := slice16 :: slices16
theorem inclusion15 (j : Fin 2) :
    ((slice15.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step115 j
      slice16.row slice15.row)).Included (slice16.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := by
  change (decide (∀ j, ((slice15.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step115 j slice16.row slice15.row)).Included
      (slice16.bounds j)) && ScalarTangentTrace.check slice16 certs16 slices16) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion15), scalar_checked16⟩
theorem integration_checked15 : QuadraticTangentTrace.check Leg3Tangent.Q3.state115 certs15 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step115_accepted integration_checked16
def certs14 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step114 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step114 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step114 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check Leg3Tangent.Q3.state114 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step114_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step113 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step113 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step113 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg3Tangent.Q3.state113 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step113_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step112 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step112 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step112 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg3Tangent.Q3.state112 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step112_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step111 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step111 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step111 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg3Tangent.Q3.state111 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step111_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step110 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step110 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step110 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg3Tangent.Q3.state110 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step110_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step109 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step109 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step109 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg3Tangent.Q3.state109 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step109_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step108 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step108 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step108 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg3Tangent.Q3.state108 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step108_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step107 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step107 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step107 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg3Tangent.Q3.state107 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step107_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step106 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step106 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step106 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg3Tangent.Q3.state106 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step106_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step105 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step105 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step105 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg3Tangent.Q3.state105 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step105_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step104 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step104 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step104 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg3Tangent.Q3.state104 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step104_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step103 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step103 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step103 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg3Tangent.Q3.state103 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step103_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step102 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step102 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step102 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg3Tangent.Q3.state102 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step102_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step101 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step101 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step101 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg3Tangent.Q3.state101 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step101_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg3Tangent.Q3.step100 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg3Tangent.Q3.step100 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg3Tangent.Q3.step100 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg3Tangent.Q3.state100 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg3Tangent.Q3.step100_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg3Tangent.Q3.state100.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg3Tangent.Q3.state100 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg3Tangent.Q3.state100.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg3ProjectedModels.before 3).take 100
theorem split_before : earlyTrace ++ certs0 = Leg3ProjectedModels.before 3 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg3ProjectedModels.initial 3) earlyTrace = Leg3Tangent.Q3.state100 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg3Tangent.Q3.state100 certs0 = (Leg3ProjectedModels.step 3).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg3ProjectedModels.before_elapsed 3
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 3 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice27.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 3)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg3ProjectedModels.step 3).input (terminal 3 0)
      (slice27.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 2).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 2).chart v) (SectionLegWindow.sourceDirection 3 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg3ProjectedModels.initial 3) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg3ProjectedModels.before_checked 3) 100)
    (Leg3ProjectedModels.initial_represents 3 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg3Tangent.Q3.state100 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(10838136870767/1099511627776 : ℚ), (5952265584133/549755813888 : ℚ)⟩, ⟨(113036983859/68719476736 : ℚ), (3368347001065/549755813888 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice27.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg3ProjectedModels.model 3).scalarEntry 12 positionTilt rowTilt (terminal 3)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg3ProjectedModels.model 3).scalarEntry 12 positionTilt rowTilt (terminal 3)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg3ProjectedModels.model 3).entry 12 positionTilt rowTilt (terminal 3)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow3.mapDerivative (SourceGrid.cell grid (quarter 3)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg3ProjectedModels.model 3).scalarEntry_mem 12 positionTilt rowTilt (terminal 3)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg3ProjectedModels.model 3).entry_mem 12 positionTilt rowTilt (terminal 3) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg3ScalarQuarter3
