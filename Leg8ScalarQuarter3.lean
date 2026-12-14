/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg8ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg8ScalarQuarter3
open Set Leg8 Leg8ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(-9596937111536801/1099511627776 : ℚ), (-549386529296075347/1099511627776 : ℚ), (-310137741332199535/549755813888 : ℚ)], ![⟨(-11417022657/137438953472 : ℚ), (91336181249/1099511627776 : ℚ)⟩, ⟨(-637836787153/1099511627776 : ℚ), (637836787141/1099511627776 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(-9430924105844983/1099511627776 : ℚ), (-560010055708300889/1099511627776 : ℚ), (-635920779777421351/1099511627776 : ℚ)], ![⟨(-47998156291/549755813888 : ℚ), (93746399/1073741824 : ℚ)⟩, ⟨(-331436727307/549755813888 : ℚ), (331436727301/549755813888 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(-9513095038456763/1099511627776 : ℚ), (-142236099550979665/274877906944 : ℚ), (-341235493621474063/549755813888 : ℚ)], ![⟨(-25172273121/274877906944 : ℚ), (50344546239/549755813888 : ℚ)⟩, ⟨(-171825171887/274877906944 : ℚ), (42956292971/68719476736 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(-2461290116025441/274877906944 : ℚ), (-578049707553825009/1099511627776 : ℚ), (-189307473374110105/274877906944 : ℚ)], ![⟨(-105642521083/1099511627776 : ℚ), (105642521077/1099511627776 : ℚ)⟩, ⟨(-89055532721/137438953472 : ℚ), (178111065439/274877906944 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(-10430331207954721/1099511627776 : ℚ), (-16462662552817919/34359738368 : ℚ), (-211774602222848953/274877906944 : ℚ)], ![⟨(-111021177805/1099511627776 : ℚ), (55510588899/549755813888 : ℚ)⟩, ⟨(-739240145017/1099511627776 : ℚ), (739240145005/1099511627776 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(-5636775298541033/549755813888 : ℚ), (-229810146808576863/549755813888 : ℚ), (-935187563983577337/1099511627776 : ℚ)], ![⟨(-116481178927/1099511627776 : ℚ), (116481178921/1099511627776 : ℚ)⟩, ⟨(-383047212983/549755813888 : ℚ), (383047212977/549755813888 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(-12381352878817559/1099511627776 : ℚ), (-208139803069644713/549755813888 : ℚ), (-31496277985650021/34359738368 : ℚ)], ![⟨(-30368782751/274877906944 : ℚ), (121475130999/1099511627776 : ℚ)⟩, ⟨(-197616135019/274877906944 : ℚ), (24702016877/34359738368 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(-6880608202837759/549755813888 : ℚ), (-387766654430778801/1099511627776 : ℚ), (-474219031062794753/549755813888 : ℚ)], ![⟨(-125683873285/1099511627776 : ℚ), (125683873279/1099511627776 : ℚ)⟩, ⟨(-810925298111/1099511627776 : ℚ), (810925298099/1099511627776 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(-7710133285827367/549755813888 : ℚ), (-369110045874430333/1099511627776 : ℚ), (-873771917065283009/1099511627776 : ℚ)], ![⟨(-129018722699/1099511627776 : ℚ), (64509361347/549755813888 : ℚ)⟩, ⟨(-827128069577/1099511627776 : ℚ), (827128069565/1099511627776 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(-4340789113396807/274877906944 : ℚ), (-357342056258958763/1099511627776 : ℚ), (-98772970352119889/137438953472 : ℚ)], ![⟨(-32886810037/274877906944 : ℚ), (65773620071/549755813888 : ℚ)⟩, ⟨(-839436442329/1099511627776 : ℚ), (839436442317/1099511627776 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(-9794462356515287/549755813888 : ℚ), (-175284676209727797/549755813888 : ℚ), (-684967357386515585/1099511627776 : ℚ)], ![⟨(-33352342037/274877906944 : ℚ), (66704684071/549755813888 : ℚ)⟩, ⟨(-106066974017/137438953472 : ℚ), (212133948031/274877906944 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(-11043315846884581/549755813888 : ℚ), (-86876680939173829/274877906944 : ℚ), (-285180928405690697/549755813888 : ℚ)], ![⟨(-16844767383/137438953472 : ℚ), (67379069529/549755813888 : ℚ)⟩, ⟨(-213790590651/274877906944 : ℚ), (26723823831/34359738368 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(-24829664024093171/1099511627776 : ℚ), (-347232442032471697/1099511627776 : ℚ), (-460544552906081867/1099511627776 : ℚ)], ![⟨(-135729137287/1099511627776 : ℚ), (135729137281/1099511627776 : ℚ)⟩, ⟨(-429982632187/549755813888 : ℚ), (859965264361/1099511627776 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(-27768864705457121/1099511627776 : ℚ), (-349073488096924237/1099511627776 : ℚ), (-356316529663088697/1099511627776 : ℚ)], ![⟨(-136431103795/1099511627776 : ℚ), (136431103789/1099511627776 : ℚ)⟩, ⟨(-431732700825/549755813888 : ℚ), (863465401637/1099511627776 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(-30825197553850477/1099511627776 : ℚ), (-352595706081929615/1099511627776 : ℚ), (-257805997917426853/1099511627776 : ℚ)], ![⟨(-136945030203/1099511627776 : ℚ), (136945030197/1099511627776 : ℚ)⟩, ⟨(-866051684661/1099511627776 : ℚ), (108256460581/137438953472 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(-33883561740802529/1099511627776 : ℚ), (-357710823407680293/1099511627776 : ℚ), (-164542994582702533/1099511627776 : ℚ)], ![⟨(-137328767277/1099511627776 : ℚ), (137328767271/1099511627776 : ℚ)⟩, ⟨(-434001485159/549755813888 : ℚ), (868002970305/1099511627776 : ℚ)⟩]⟩
def slice16 : ScalarTangentTrace.Slice :=
  ⟨![(-36790531390292147/1099511627776 : ℚ), (-364933049004742645/1099511627776 : ℚ), (-75514559782101737/1099511627776 : ℚ)], ![⟨(-137624940883/1099511627776 : ℚ), (137624940877/1099511627776 : ℚ)⟩, ⟨(-869514971577/1099511627776 : ℚ), (217378742891/274877906944 : ℚ)⟩]⟩
def slice17 : ScalarTangentTrace.Slice :=
  ⟨![(-39359729241192377/1099511627776 : ℚ), (-375820853703744267/1099511627776 : ℚ), (10838083723197807/1099511627776 : ℚ)], ![⟨(-137903833335/1099511627776 : ℚ), (137903833329/1099511627776 : ℚ)⟩, ⟨(-870920310361/1099511627776 : ℚ), (217730077587/274877906944 : ℚ)⟩]⟩
def slice18 : ScalarTangentTrace.Slice :=
  ⟨![(-41388281151354119/1099511627776 : ℚ), (-393623924231336271/1099511627776 : ℚ), (12087444408205449/137438953472 : ℚ)], ![⟨(-69095882041/549755813888 : ℚ), (34547941019/274877906944 : ℚ)⟩, ⟨(-109047076541/137438953472 : ℚ), (872376612315/1099511627776 : ℚ)⟩]⟩
def slice19 : ScalarTangentTrace.Slice :=
  ⟨![(-21342597183649639/549755813888 : ℚ), (-424153799759304921/1099511627776 : ℚ), (92529165175237891/549755813888 : ℚ)], ![⟨(-34626027535/274877906944 : ℚ), (138504110133/1099511627776 : ℚ)⟩, ⟨(-27311283973/34359738368 : ℚ), (873961087123/1099511627776 : ℚ)⟩]⟩
def slice20 : ScalarTangentTrace.Slice :=
  ⟨![(-43107302029950345/1099511627776 : ℚ), (-29568505688810885/68719476736 : ℚ), (280026216695108385/1099511627776 : ℚ)], ![⟨(-34713771671/274877906944 : ℚ), (138855086677/1099511627776 : ℚ)⟩, ⟨(-875745071739/1099511627776 : ℚ), (437872535863/549755813888 : ℚ)⟩]⟩
def slice21 : ScalarTangentTrace.Slice :=
  ⟨![(-42592585487142439/1099511627776 : ℚ), (-423263480135144221/1099511627776 : ℚ), (333816506001030763/1099511627776 : ℚ)], ![⟨(-139254763183/1099511627776 : ℚ), (17406845397/137438953472 : ℚ)⟩, ⟨(-877777297069/1099511627776 : ℚ), (27430540533/34359738368 : ℚ)⟩]⟩
def slice22 : ScalarTangentTrace.Slice :=
  ⟨![(-5147287945902747/137438953472 : ℚ), (-403876076776510817/1099511627776 : ℚ), (367497529263302905/1099511627776 : ℚ)], ![⟨(-69865027471/549755813888 : ℚ), (17466256867/137438953472 : ℚ)⟩, ⟨(-880402460765/1099511627776 : ℚ), (55025153797/68719476736 : ℚ)⟩]⟩
def slice23 : ScalarTangentTrace.Slice :=
  ⟨![(-19497845408505909/549755813888 : ℚ), (-202811426916083305/549755813888 : ℚ), (403815427854171007/1099511627776 : ℚ)], ![⟨(-4386666097/34359738368 : ℚ), (140373315097/1099511627776 : ℚ)⟩, ⟨(-220994517539/274877906944 : ℚ), (883978070143/1099511627776 : ℚ)⟩]⟩
def slice24 : ScalarTangentTrace.Slice :=
  ⟨![(-18121343471941113/549755813888 : ℚ), (-211040702081964517/549755813888 : ℚ), (222897001701086683/549755813888 : ℚ)], ![⟨(-17656720837/137438953472 : ℚ), (141253766689/1099511627776 : ℚ)⟩, ⟨(-888900543205/1099511627776 : ℚ), (888900543191/1099511627776 : ℚ)⟩]⟩
def slice25 : ScalarTangentTrace.Slice :=
  ⟨![(-33145245161877393/1099511627776 : ℚ), (-112115249789434111/274877906944 : ℚ), (495848026642857263/1099511627776 : ℚ)], ![⟨(-71229920189/549755813888 : ℚ), (71229920185/549755813888 : ℚ)⟩, ⟨(-895681110943/1099511627776 : ℚ), (55980069433/68719476736 : ℚ)⟩]⟩
def slice26 : ScalarTangentTrace.Slice :=
  ⟨![(-29920605543413221/1099511627776 : ℚ), (-120296574510370841/274877906944 : ℚ), (139045557949888155/274877906944 : ℚ)], ![⟨(-144115621639/1099511627776 : ℚ), (144115621631/1099511627776 : ℚ)⟩, ⟨(-905031412481/1099511627776 : ℚ), (452515706233/549755813888 : ℚ)⟩]⟩
def slice27 : ScalarTangentTrace.Slice :=
  ⟨![(-835999097223499/34359738368 : ℚ), (-129440471657553553/274877906944 : ℚ), (628990802929869753/1099511627776 : ℚ)], ![⟨(-146407864407/1099511627776 : ℚ), (9150491525/68719476736 : ℚ)⟩, ⟨(-458998630307/549755813888 : ℚ), (114749657575/137438953472 : ℚ)⟩]⟩
def slice28 : ScalarTangentTrace.Slice :=
  ⟨![(-11888637942172541/549755813888 : ℚ), (-278353427244973899/549755813888 : ℚ), (716568525796265267/1099511627776 : ℚ)], ![⟨(-149575195177/1099511627776 : ℚ), (74787597585/549755813888 : ℚ)⟩, ⟨(-935941491567/1099511627776 : ℚ), (29248171611/34359738368 : ℚ)⟩]⟩
def slice29 : ScalarTangentTrace.Slice :=
  ⟨![(-2636184443252513/137438953472 : ℚ), (-298753681194609005/549755813888 : ℚ), (205355332038858019/274877906944 : ℚ)], ![⟨(-76964621695/549755813888 : ℚ), (153929243383/1099511627776 : ℚ)⟩, ⟨(-960639868005/1099511627776 : ℚ), (960639867991/1099511627776 : ℚ)⟩]⟩
def slice30 : ScalarTangentTrace.Slice :=
  ⟨![(-4685927564121031/274877906944 : ℚ), (-640600012515996509/1099511627776 : ℚ), (946527103199560689/1099511627776 : ℚ)], ![⟨(-159839318829/1099511627776 : ℚ), (159839318823/1099511627776 : ℚ)⟩, ⟨(-994192070641/1099511627776 : ℚ), (994192070627/1099511627776 : ℚ)⟩]⟩
def slice31 : ScalarTangentTrace.Slice :=
  ⟨![(-17294953738970257/1099511627776 : ℚ), (-673496031187703299/1099511627776 : ℚ), (1050394313655296001/1099511627776 : ℚ)], ![⟨(-164400677901/1099511627776 : ℚ), (164400677895/1099511627776 : ℚ)⟩, ⟨(-510078927835/549755813888 : ℚ), (1020157855655/1099511627776 : ℚ)⟩]⟩
def certs31 : List QuadraticTangentStepCertificate := []
def slices31 : List ScalarTangentTrace.Slice := []
theorem scalar_checked31 : ScalarTangentTrace.check slice31 certs31 slices31 = true := rfl
theorem integration_checked31 : QuadraticTangentTrace.check Leg8Tangent.Q3.state127 certs31 = true := rfl
def certs30 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step126 :: certs31
def slices30 : List ScalarTangentTrace.Slice := slice31 :: slices31
theorem inclusion30 (j : Fin 2) :
    ((slice30.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step126 j
      slice31.row slice30.row)).Included (slice31.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked30 : ScalarTangentTrace.check slice30 certs30 slices30 = true := by
  change (decide (∀ j, ((slice30.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step126 j slice31.row slice30.row)).Included
      (slice31.bounds j)) && ScalarTangentTrace.check slice31 certs31 slices31) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion30), scalar_checked31⟩
theorem integration_checked30 : QuadraticTangentTrace.check Leg8Tangent.Q3.state126 certs30 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step126_accepted integration_checked31
def certs29 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step125 :: certs30
def slices29 : List ScalarTangentTrace.Slice := slice30 :: slices30
theorem inclusion29 (j : Fin 2) :
    ((slice29.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step125 j
      slice30.row slice29.row)).Included (slice30.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked29 : ScalarTangentTrace.check slice29 certs29 slices29 = true := by
  change (decide (∀ j, ((slice29.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step125 j slice30.row slice29.row)).Included
      (slice30.bounds j)) && ScalarTangentTrace.check slice30 certs30 slices30) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion29), scalar_checked30⟩
theorem integration_checked29 : QuadraticTangentTrace.check Leg8Tangent.Q3.state125 certs29 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step125_accepted integration_checked30
def certs28 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step124 :: certs29
def slices28 : List ScalarTangentTrace.Slice := slice29 :: slices29
theorem inclusion28 (j : Fin 2) :
    ((slice28.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step124 j
      slice29.row slice28.row)).Included (slice29.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked28 : ScalarTangentTrace.check slice28 certs28 slices28 = true := by
  change (decide (∀ j, ((slice28.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step124 j slice29.row slice28.row)).Included
      (slice29.bounds j)) && ScalarTangentTrace.check slice29 certs29 slices29) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion28), scalar_checked29⟩
theorem integration_checked28 : QuadraticTangentTrace.check Leg8Tangent.Q3.state124 certs28 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step124_accepted integration_checked29
def certs27 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step123 :: certs28
def slices27 : List ScalarTangentTrace.Slice := slice28 :: slices28
theorem inclusion27 (j : Fin 2) :
    ((slice27.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step123 j
      slice28.row slice27.row)).Included (slice28.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked27 : ScalarTangentTrace.check slice27 certs27 slices27 = true := by
  change (decide (∀ j, ((slice27.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step123 j slice28.row slice27.row)).Included
      (slice28.bounds j)) && ScalarTangentTrace.check slice28 certs28 slices28) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion27), scalar_checked28⟩
theorem integration_checked27 : QuadraticTangentTrace.check Leg8Tangent.Q3.state123 certs27 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step123_accepted integration_checked28
def certs26 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step122 :: certs27
def slices26 : List ScalarTangentTrace.Slice := slice27 :: slices27
theorem inclusion26 (j : Fin 2) :
    ((slice26.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step122 j
      slice27.row slice26.row)).Included (slice27.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked26 : ScalarTangentTrace.check slice26 certs26 slices26 = true := by
  change (decide (∀ j, ((slice26.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step122 j slice27.row slice26.row)).Included
      (slice27.bounds j)) && ScalarTangentTrace.check slice27 certs27 slices27) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion26), scalar_checked27⟩
theorem integration_checked26 : QuadraticTangentTrace.check Leg8Tangent.Q3.state122 certs26 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step122_accepted integration_checked27
def certs25 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step121 :: certs26
def slices25 : List ScalarTangentTrace.Slice := slice26 :: slices26
theorem inclusion25 (j : Fin 2) :
    ((slice25.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step121 j
      slice26.row slice25.row)).Included (slice26.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked25 : ScalarTangentTrace.check slice25 certs25 slices25 = true := by
  change (decide (∀ j, ((slice25.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step121 j slice26.row slice25.row)).Included
      (slice26.bounds j)) && ScalarTangentTrace.check slice26 certs26 slices26) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion25), scalar_checked26⟩
theorem integration_checked25 : QuadraticTangentTrace.check Leg8Tangent.Q3.state121 certs25 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step121_accepted integration_checked26
def certs24 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step120 :: certs25
def slices24 : List ScalarTangentTrace.Slice := slice25 :: slices25
theorem inclusion24 (j : Fin 2) :
    ((slice24.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step120 j
      slice25.row slice24.row)).Included (slice25.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked24 : ScalarTangentTrace.check slice24 certs24 slices24 = true := by
  change (decide (∀ j, ((slice24.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step120 j slice25.row slice24.row)).Included
      (slice25.bounds j)) && ScalarTangentTrace.check slice25 certs25 slices25) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion24), scalar_checked25⟩
theorem integration_checked24 : QuadraticTangentTrace.check Leg8Tangent.Q3.state120 certs24 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step120_accepted integration_checked25
def certs23 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step119 :: certs24
def slices23 : List ScalarTangentTrace.Slice := slice24 :: slices24
theorem inclusion23 (j : Fin 2) :
    ((slice23.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step119 j
      slice24.row slice23.row)).Included (slice24.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked23 : ScalarTangentTrace.check slice23 certs23 slices23 = true := by
  change (decide (∀ j, ((slice23.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step119 j slice24.row slice23.row)).Included
      (slice24.bounds j)) && ScalarTangentTrace.check slice24 certs24 slices24) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion23), scalar_checked24⟩
theorem integration_checked23 : QuadraticTangentTrace.check Leg8Tangent.Q3.state119 certs23 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step119_accepted integration_checked24
def certs22 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step118 :: certs23
def slices22 : List ScalarTangentTrace.Slice := slice23 :: slices23
theorem inclusion22 (j : Fin 2) :
    ((slice22.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step118 j
      slice23.row slice22.row)).Included (slice23.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked22 : ScalarTangentTrace.check slice22 certs22 slices22 = true := by
  change (decide (∀ j, ((slice22.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step118 j slice23.row slice22.row)).Included
      (slice23.bounds j)) && ScalarTangentTrace.check slice23 certs23 slices23) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion22), scalar_checked23⟩
theorem integration_checked22 : QuadraticTangentTrace.check Leg8Tangent.Q3.state118 certs22 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step118_accepted integration_checked23
def certs21 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step117 :: certs22
def slices21 : List ScalarTangentTrace.Slice := slice22 :: slices22
theorem inclusion21 (j : Fin 2) :
    ((slice21.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step117 j
      slice22.row slice21.row)).Included (slice22.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked21 : ScalarTangentTrace.check slice21 certs21 slices21 = true := by
  change (decide (∀ j, ((slice21.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step117 j slice22.row slice21.row)).Included
      (slice22.bounds j)) && ScalarTangentTrace.check slice22 certs22 slices22) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion21), scalar_checked22⟩
theorem integration_checked21 : QuadraticTangentTrace.check Leg8Tangent.Q3.state117 certs21 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step117_accepted integration_checked22
def certs20 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step116 :: certs21
def slices20 : List ScalarTangentTrace.Slice := slice21 :: slices21
theorem inclusion20 (j : Fin 2) :
    ((slice20.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step116 j
      slice21.row slice20.row)).Included (slice21.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked20 : ScalarTangentTrace.check slice20 certs20 slices20 = true := by
  change (decide (∀ j, ((slice20.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step116 j slice21.row slice20.row)).Included
      (slice21.bounds j)) && ScalarTangentTrace.check slice21 certs21 slices21) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion20), scalar_checked21⟩
theorem integration_checked20 : QuadraticTangentTrace.check Leg8Tangent.Q3.state116 certs20 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step116_accepted integration_checked21
def certs19 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step115 :: certs20
def slices19 : List ScalarTangentTrace.Slice := slice20 :: slices20
theorem inclusion19 (j : Fin 2) :
    ((slice19.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step115 j
      slice20.row slice19.row)).Included (slice20.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked19 : ScalarTangentTrace.check slice19 certs19 slices19 = true := by
  change (decide (∀ j, ((slice19.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step115 j slice20.row slice19.row)).Included
      (slice20.bounds j)) && ScalarTangentTrace.check slice20 certs20 slices20) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion19), scalar_checked20⟩
theorem integration_checked19 : QuadraticTangentTrace.check Leg8Tangent.Q3.state115 certs19 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step115_accepted integration_checked20
def certs18 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step114 :: certs19
def slices18 : List ScalarTangentTrace.Slice := slice19 :: slices19
theorem inclusion18 (j : Fin 2) :
    ((slice18.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step114 j
      slice19.row slice18.row)).Included (slice19.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked18 : ScalarTangentTrace.check slice18 certs18 slices18 = true := by
  change (decide (∀ j, ((slice18.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step114 j slice19.row slice18.row)).Included
      (slice19.bounds j)) && ScalarTangentTrace.check slice19 certs19 slices19) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion18), scalar_checked19⟩
theorem integration_checked18 : QuadraticTangentTrace.check Leg8Tangent.Q3.state114 certs18 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step114_accepted integration_checked19
def certs17 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step113 :: certs18
def slices17 : List ScalarTangentTrace.Slice := slice18 :: slices18
theorem inclusion17 (j : Fin 2) :
    ((slice17.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step113 j
      slice18.row slice17.row)).Included (slice18.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked17 : ScalarTangentTrace.check slice17 certs17 slices17 = true := by
  change (decide (∀ j, ((slice17.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step113 j slice18.row slice17.row)).Included
      (slice18.bounds j)) && ScalarTangentTrace.check slice18 certs18 slices18) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion17), scalar_checked18⟩
theorem integration_checked17 : QuadraticTangentTrace.check Leg8Tangent.Q3.state113 certs17 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step113_accepted integration_checked18
def certs16 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step112 :: certs17
def slices16 : List ScalarTangentTrace.Slice := slice17 :: slices17
theorem inclusion16 (j : Fin 2) :
    ((slice16.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step112 j
      slice17.row slice16.row)).Included (slice17.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked16 : ScalarTangentTrace.check slice16 certs16 slices16 = true := by
  change (decide (∀ j, ((slice16.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step112 j slice17.row slice16.row)).Included
      (slice17.bounds j)) && ScalarTangentTrace.check slice17 certs17 slices17) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion16), scalar_checked17⟩
theorem integration_checked16 : QuadraticTangentTrace.check Leg8Tangent.Q3.state112 certs16 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step112_accepted integration_checked17
def certs15 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step111 :: certs16
def slices15 : List ScalarTangentTrace.Slice := slice16 :: slices16
theorem inclusion15 (j : Fin 2) :
    ((slice15.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step111 j
      slice16.row slice15.row)).Included (slice16.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := by
  change (decide (∀ j, ((slice15.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step111 j slice16.row slice15.row)).Included
      (slice16.bounds j)) && ScalarTangentTrace.check slice16 certs16 slices16) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion15), scalar_checked16⟩
theorem integration_checked15 : QuadraticTangentTrace.check Leg8Tangent.Q3.state111 certs15 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step111_accepted integration_checked16
def certs14 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step110 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step110 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step110 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check Leg8Tangent.Q3.state110 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step110_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step109 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step109 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step109 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg8Tangent.Q3.state109 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step109_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step108 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step108 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step108 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg8Tangent.Q3.state108 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step108_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step107 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step107 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step107 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg8Tangent.Q3.state107 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step107_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step106 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step106 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step106 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg8Tangent.Q3.state106 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step106_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step105 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step105 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step105 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg8Tangent.Q3.state105 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step105_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step104 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step104 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step104 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg8Tangent.Q3.state104 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step104_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step103 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step103 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step103 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg8Tangent.Q3.state103 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step103_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step102 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step102 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step102 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg8Tangent.Q3.state102 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step102_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step101 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step101 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step101 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg8Tangent.Q3.state101 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step101_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step100 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step100 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step100 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg8Tangent.Q3.state100 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step100_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step99 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step99 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step99 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg8Tangent.Q3.state99 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step99_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step98 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step98 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step98 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg8Tangent.Q3.state98 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step98_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step97 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step97 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step97 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg8Tangent.Q3.state97 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step97_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg8Tangent.Q3.step96 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg8Tangent.Q3.step96 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg8Tangent.Q3.step96 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg8Tangent.Q3.state96 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg8Tangent.Q3.step96_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg8Tangent.Q3.state96.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg8Tangent.Q3.state96 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg8Tangent.Q3.state96.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg8ProjectedModels.before 3).take 96
theorem split_before : earlyTrace ++ certs0 = Leg8ProjectedModels.before 3 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg8ProjectedModels.initial 3) earlyTrace = Leg8Tangent.Q3.state96 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg8Tangent.Q3.state96 certs0 = (Leg8ProjectedModels.step 3).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg8ProjectedModels.before_elapsed 3
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 3 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice31.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 3)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg8ProjectedModels.step 3).input (terminal 3 0)
      (slice31.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 7).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 7).chart v) (SectionLegWindow.sourceDirection 8 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg8ProjectedModels.initial 3) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg8ProjectedModels.before_checked 3) 96)
    (Leg8ProjectedModels.initial_represents 3 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg8Tangent.Q3.state96 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(5401670458537/549755813888 : ℚ), (11928209144279/1099511627776 : ℚ)⟩, ⟨(1438089438069/1099511627776 : ℚ), (1444792254685/274877906944 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice31.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg8ProjectedModels.model 3).scalarEntry 12 positionTilt rowTilt (terminal 3)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg8ProjectedModels.model 3).scalarEntry 12 positionTilt rowTilt (terminal 3)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg8ProjectedModels.model 3).entry 12 positionTilt rowTilt (terminal 3)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow8.mapDerivative (SourceGrid.cell grid (quarter 3)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg8ProjectedModels.model 3).scalarEntry_mem 12 positionTilt rowTilt (terminal 3)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg8ProjectedModels.model 3).entry_mem 12 positionTilt rowTilt (terminal 3) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg8ScalarQuarter3
