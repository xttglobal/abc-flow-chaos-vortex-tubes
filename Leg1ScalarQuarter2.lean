/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg1ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg1ScalarQuarter2
open Set N0Return Leg1ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-9842118321884429/274877906944 : ℚ), (-98598862700022471/274877906944 : ℚ), (-67905297781695655/1099511627776 : ℚ)], ![⟨(-101921893159/549755813888 : ℚ), (203843786353/1099511627776 : ℚ)⟩, ⟨(-663739185781/549755813888 : ℚ), (663739185775/549755813888 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-42038754934951491/1099511627776 : ℚ), (-101656070547510605/274877906944 : ℚ), (12557674656205991/549755813888 : ℚ)], ![⟨(-51023966323/274877906944 : ℚ), (204095865327/1099511627776 : ℚ)⟩, ⟨(-332208139901/274877906944 : ℚ), (166104069949/137438953472 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-22055301651747345/549755813888 : ℚ), (-426860854059429601/1099511627776 : ℚ), (118034711005647401/1099511627776 : ℚ)], ![⟨(-102178472083/549755813888 : ℚ), (204356944201/1099511627776 : ℚ)⟩, ⟨(-332559972875/274877906944 : ℚ), (41569996609/34359738368 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-45385240475172083/1099511627776 : ℚ), (-115445768966478365/274877906944 : ℚ), (214234565652364685/1099511627776 : ℚ)], ![⟨(-204640781189/1099511627776 : ℚ), (25580097653/137438953472 : ℚ)⟩, ⟨(-665886956765/549755813888 : ℚ), (665886956759/549755813888 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-45719143840768005/1099511627776 : ℚ), (-248243351354576711/549755813888 : ℚ), (159191317955948619/549755813888 : ℚ)], ![⟨(-204959870533/1099511627776 : ℚ), (25619983821/137438953472 : ℚ)⟩, ⟨(-666750589779/549755813888 : ℚ), (666750589773/549755813888 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-45058195886648109/1099511627776 : ℚ), (-223945662786203613/549755813888 : ℚ), (182051131472475271/549755813888 : ℚ)], ![⟨(-205322579677/1099511627776 : ℚ), (802041327/4294967296 : ℚ)⟩, ⟨(-1335467550745/1099511627776 : ℚ), (1335467550733/1099511627776 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-21727156409763377/549755813888 : ℚ), (-840422467538097/2147483648 : ℚ), (400517123762065233/1099511627776 : ℚ)], ![⟨(-205760827077/1099511627776 : ℚ), (25720103389/137438953472 : ℚ)⟩, ⟨(-1338057501271/1099511627776 : ℚ), (669028750629/549755813888 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-20528403066577357/549755813888 : ℚ), (-217155230427823571/549755813888 : ℚ), (440284610026862035/1099511627776 : ℚ)], ![⟨(-103177250587/549755813888 : ℚ), (206354501209/1099511627776 : ℚ)⟩, ⟨(-1341588527701/1099511627776 : ℚ), (167698565961/137438953472 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-19040664643768061/549755813888 : ℚ), (-226676185870083679/549755813888 : ℚ), (486526022972710787/1099511627776 : ℚ)], ![⟨(-207166687231/1099511627776 : ℚ), (207166687267/1099511627776 : ℚ)⟩, ⟨(-1346447776883/1099511627776 : ℚ), (673223888435/549755813888 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-17384181577712999/549755813888 : ℚ), (-120622017313489361/274877906944 : ℚ), (270895127916093923/549755813888 : ℚ)], ![⟨(-104139281215/549755813888 : ℚ), (104139281233/549755813888 : ℚ)⟩, ⟨(-1353138003579/1099511627776 : ℚ), (676569001783/549755813888 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-244884954314543/8589934592 : ℚ), (-518050736581261493/1099511627776 : ℚ), (608442300095717645/1099511627776 : ℚ)], ![⟨(-209807652619/1099511627776 : ℚ), (209807652655/1099511627776 : ℚ)⟩, ⟨(-681186992769/549755813888 : ℚ), (1362373985525/1099511627776 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-28001174997054183/1099511627776 : ℚ), (-69689347569934287/137438953472 : ℚ), (344430320454575749/549755813888 : ℚ)], ![⟨(-211924962677/1099511627776 : ℚ), (211924962713/1099511627776 : ℚ)⟩, ⟨(-687589972129/549755813888 : ℚ), (1375179944245/1099511627776 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-24876645805330665/1099511627776 : ℚ), (-149857556706457119/274877906944 : ℚ), (392776585163826451/549755813888 : ℚ)], ![⟨(-107425572079/549755813888 : ℚ), (107425572097/549755813888 : ℚ)⟩, ⟨(-348225453035/274877906944 : ℚ), (1392901812127/1099511627776 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-22065155612010205/1099511627776 : ℚ), (-40210969779867339/68719476736 : ℚ), (56330565131378645/68719476736 : ℚ)], ![⟨(-54717868907/274877906944 : ℚ), (13679467229/68719476736 : ℚ)⟩, ⟨(-1417276618077/1099511627776 : ℚ), (88579788629/68719476736 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(-4905298274395777/274877906944 : ℚ), (-344973631941778297/549755813888 : ℚ), (259856488735003255/274877906944 : ℚ)], ![⟨(-56079827771/274877906944 : ℚ), (14019956945/68719476736 : ℚ)⟩, ⟨(-1450330877617/1099511627776 : ℚ), (1450330877603/1099511627776 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(-9164935531076479/549755813888 : ℚ), (-720132865782683429/1099511627776 : ℚ), (568031120821796689/549755813888 : ℚ)], ![⟨(-227636081107/1099511627776 : ℚ), (227636081143/1099511627776 : ℚ)⟩, ⟨(-1470531032223/1099511627776 : ℚ), (735265516105/549755813888 : ℚ)⟩]⟩
def certs15 : List QuadraticTangentStepCertificate := []
def slices15 : List ScalarTangentTrace.Slice := []
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := rfl
theorem integration_checked15 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state127 certs15 = true := rfl
def certs14 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step126 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step126 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step126 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state126 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step126_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step125 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step125 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step125 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state125 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step125_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step124 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step124 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step124 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state124 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step124_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step123 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step123 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step123 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state123 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step123_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step122 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step122 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step122 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state122 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step122_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step121 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step121 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step121 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state121 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step121_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step120 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step120 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step120 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state120 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step120_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step119 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step119 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step119 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state119 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step119_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step118 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step118 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step118 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state118 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step118_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step117 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step117 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step117 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state117 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step117_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step116 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step116 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step116 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state116 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step116_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step115 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step115 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step115 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state115 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step115_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step114 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step114 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step114 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state114 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step114_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step113 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step113 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step113 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state113 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step113_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := N0ReturnTangent.Q2.step112 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect N0ReturnTangent.Q2.step112 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect N0ReturnTangent.Q2.step112 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check N0ReturnTangent.Q2.state112 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl N0ReturnTangent.Q2.step112_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (N0ReturnTangent.Q2.state112.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check N0ReturnTangent.Q2.state112 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (N0ReturnTangent.Q2.state112.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg1ProjectedModels.before 2).take 112
theorem split_before : earlyTrace ++ certs0 = Leg1ProjectedModels.before 2 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg1ProjectedModels.initial 2) earlyTrace = N0ReturnTangent.Q2.state112 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish N0ReturnTangent.Q2.state112 certs0 = (Leg1ProjectedModels.step 2).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg1ProjectedModels.before_elapsed 2
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 2 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice15.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 2)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg1ProjectedModels.step 2).input (terminal 2 0)
      (slice15.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 0).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 0).chart v) (SectionLegWindow.sourceDirection 1 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg1ProjectedModels.initial 2) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg1ProjectedModels.before_checked 2) 112)
    (Leg1ProjectedModels.initial_represents 2 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound N0ReturnTangent.Q2.state112 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(10675956803543/1099511627776 : ℚ), (5882988129143/549755813888 : ℚ)⟩, ⟨(103937655199/137438953472 : ℚ), (2641644445989/549755813888 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice15.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg1ProjectedModels.model 2).scalarEntry 12 positionTilt rowTilt (terminal 2)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg1ProjectedModels.model 2).scalarEntry 12 positionTilt rowTilt (terminal 2)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg1ProjectedModels.model 2).entry 12 positionTilt rowTilt (terminal 2)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow1.mapDerivative (SourceGrid.cell grid (quarter 2)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg1ProjectedModels.model 2).scalarEntry_mem 12 positionTilt rowTilt (terminal 2)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg1ProjectedModels.model 2).entry_mem 12 positionTilt rowTilt (terminal 2) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg1ScalarQuarter2
