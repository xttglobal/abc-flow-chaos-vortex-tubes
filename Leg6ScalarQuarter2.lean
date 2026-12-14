/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg6ScalarData
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.Leg6ScalarQuarter2
open Set Leg6 Leg6ScalarData QuadraticStepCertificate
/- Every scalar numerical inclusion below is checked by the kernel.
The original ODE certificates are reused by their accepted theorems. -/
def slice0 : ScalarTangentTrace.Slice :=
  ⟨![(13681069066168415/1099511627776 : ℚ), (-191492572136406167/549755813888 : ℚ), (13718300457121759/17179869184 : ℚ)], ![⟨(-468261939937/1099511627776 : ℚ), (234130970019/549755813888 : ℚ)⟩, ⟨(-2693739007793/1099511627776 : ℚ), (168358687991/68719476736 : ℚ)⟩]⟩
def slice1 : ScalarTangentTrace.Slice :=
  ⟨![(3778088119723489/274877906944 : ℚ), (-345269280595578281/1099511627776 : ℚ), (460136710755421651/549755813888 : ℚ)], ![⟨(-483516172453/1099511627776 : ℚ), (241758086277/549755813888 : ℚ)⟩, ⟨(-2757452617501/1099511627776 : ℚ), (689363154391/274877906944 : ℚ)⟩]⟩
def slice2 : ScalarTangentTrace.Slice :=
  ⟨![(2108885332908241/137438953472 : ℚ), (-320667614506863735/1099511627776 : ℚ), (938698787352086071/1099511627776 : ℚ)], ![⟨(-124011990665/274877906944 : ℚ), (496047962761/1099511627776 : ℚ)⟩, ⟨(-351202614567/137438953472 : ℚ), (1404810458299/549755813888 : ℚ)⟩]⟩
def slice3 : ScalarTangentTrace.Slice :=
  ⟨![(9484272851838429/549755813888 : ℚ), (-76188891650258635/274877906944 : ℚ), (451502009760376977/549755813888 : ℚ)], ![⟨(-252910120171/549755813888 : ℚ), (505820240443/1099511627776 : ℚ)⟩, ⟨(-2850284848317/1099511627776 : ℚ), (712571212095/274877906944 : ℚ)⟩]⟩
def slice4 : ScalarTangentTrace.Slice :=
  ⟨![(21413881126619767/1099511627776 : ℚ), (-294971334943872571/1099511627776 : ℚ), (102695801431227093/137438953472 : ℚ)], ![⟨(-513171908467/1099511627776 : ℚ), (513171908569/1099511627776 : ℚ)⟩, ⟨(-2880929518031/1099511627776 : ℚ), (1440464759047/549755813888 : ℚ)⟩]⟩
def slice5 : ScalarTangentTrace.Slice :=
  ⟨![(12105364164534223/549755813888 : ℚ), (-4527206213355171/17179869184 : ℚ), (92278435997248603/137438953472 : ℚ)], ![⟨(-129645279745/274877906944 : ℚ), (259290559541/549755813888 : ℚ)⟩, ⟨(-1451775744459/549755813888 : ℚ), (2903551488981/1099511627776 : ℚ)⟩]⟩
def slice6 : ScalarTangentTrace.Slice :=
  ⟨![(13676256233152039/549755813888 : ℚ), (-72012392689463111/274877906944 : ℚ), (636244825606645261/1099511627776 : ℚ)], ![⟨(-261259336637/549755813888 : ℚ), (522518673375/1099511627776 : ℚ)⟩, ⟨(-2920091162613/1099511627776 : ℚ), (730022790669/274877906944 : ℚ)⟩]⟩
def slice7 : ScalarTangentTrace.Slice :=
  ⟨![(30816155929355739/1099511627776 : ℚ), (-289211712940448451/1099511627776 : ℚ), (534222426058686865/1099511627776 : ℚ)], ![⟨(-525382026343/1099511627776 : ℚ), (131345506611/274877906944 : ℚ)⟩, ⟨(-733045237037/274877906944 : ℚ), (2932180948211/1099511627776 : ℚ)⟩]⟩
def slice8 : ScalarTangentTrace.Slice :=
  ⟨![(34554206905252941/1099511627776 : ℚ), (-146376527512322387/549755813888 : ℚ), (439187891902548029/1099511627776 : ℚ)], ![⟨(-527479542807/1099511627776 : ℚ), (131869885727/274877906944 : ℚ)⟩, ⟨(-735272048119/274877906944 : ℚ), (2941088192539/1099511627776 : ℚ)⟩]⟩
def slice9 : ScalarTangentTrace.Slice :=
  ⟨![(19242932276752367/549755813888 : ℚ), (-149179948656625911/549755813888 : ℚ), (351115902931203183/1099511627776 : ℚ)], ![⟨(-132259798593/274877906944 : ℚ), (529039194473/1099511627776 : ℚ)⟩, ⟨(-2947752552803/1099511627776 : ℚ), (1473876276433/549755813888 : ℚ)⟩]⟩
def slice10 : ScalarTangentTrace.Slice :=
  ⟨![(42488271283939505/1099511627776 : ℚ), (-76474568871912361/274877906944 : ℚ), (67423996974924639/274877906944 : ℚ)], ![⟨(-265114135505/549755813888 : ℚ), (530228271111/1099511627776 : ℚ)⟩, ⟨(-2952866629753/1099511627776 : ℚ), (369108328727/137438953472 : ℚ)⟩]⟩
def slice11 : ScalarTangentTrace.Slice :=
  ⟨![(11597686566165651/274877906944 : ℚ), (-315519528798859661/1099511627776 : ℚ), (194419815926199117/1099511627776 : ℚ)], ![⟨(-531174004075/1099511627776 : ℚ), (33198375261/68719476736 : ℚ)⟩, ⟨(-369620189399/137438953472 : ℚ), (2956961515255/1099511627776 : ℚ)⟩]⟩
def slice12 : ScalarTangentTrace.Slice :=
  ⟨![(24988020284335249/549755813888 : ℚ), (-163942392160790787/549755813888 : ℚ), (62317129670381697/549755813888 : ℚ)], ![⟨(-133019645717/274877906944 : ℚ), (66509822871/137438953472 : ℚ)⟩, ⟨(-2960905115171/1099511627776 : ℚ), (1480452557617/549755813888 : ℚ)⟩]⟩
def slice13 : ScalarTangentTrace.Slice :=
  ⟨![(52993337782920479/1099511627776 : ℚ), (-344536146628012823/1099511627776 : ℚ), (59547533902523697/1099511627776 : ℚ)], ![⟨(-532991823813/1099511627776 : ℚ), (532991823913/1099511627776 : ℚ)⟩, ⟨(-741228543007/274877906944 : ℚ), (2964914172091/1099511627776 : ℚ)⟩]⟩
def slice14 : ScalarTangentTrace.Slice :=
  ⟨![(55186219020042855/1099511627776 : ℚ), (-368401902939573931/1099511627776 : ℚ), (-226696988406975/137438953472 : ℚ)], ![⟨(-533967855275/1099511627776 : ℚ), (33372990961/68719476736 : ℚ)⟩, ⟨(-742307175749/274877906944 : ℚ), (2969228703059/1099511627776 : ℚ)⟩]⟩
def slice15 : ScalarTangentTrace.Slice :=
  ⟨![(3520877133627337/68719476736 : ℚ), (-3158951142160163/8589934592 : ℚ), (-60692074044554727/1099511627776 : ℚ)], ![⟨(-535082136639/1099511627776 : ℚ), (133770534185/274877906944 : ℚ)⟩, ⟨(-1487079987517/549755813888 : ℚ), (2974159975097/1099511627776 : ℚ)⟩]⟩
def slice16 : ScalarTangentTrace.Slice :=
  ⟨![(28148906972022689/549755813888 : ℚ), (-459628356486677417/1099511627776 : ℚ), (-118731640319096105/1099511627776 : ℚ)], ![⟨(-268210485021/549755813888 : ℚ), (536420970143/1099511627776 : ℚ)⟩, ⟨(-2980155333321/1099511627776 : ℚ), (2980155333383/1099511627776 : ℚ)⟩]⟩
def slice17 : ScalarTangentTrace.Slice :=
  ⟨![(13763948866339203/274877906944 : ℚ), (-272160482407910541/549755813888 : ℚ), (-44538963933390355/274877906944 : ℚ)], ![⟨(-269066429945/549755813888 : ℚ), (538132859991/1099511627776 : ℚ)⟩, ⟨(-2987863944001/1099511627776 : ℚ), (2987863944063/1099511627776 : ℚ)⟩]⟩
def slice18 : ScalarTangentTrace.Slice :=
  ⟨![(52714038684129735/1099511627776 : ℚ), (-617105237893897477/1099511627776 : ℚ), (-121011446357872159/549755813888 : ℚ)], ![⟨(-540411723335/1099511627776 : ℚ), (135102930859/274877906944 : ℚ)⟩, ⟨(-2998178375755/1099511627776 : ℚ), (2998178375817/1099511627776 : ℚ)⟩]⟩
def slice19 : ScalarTangentTrace.Slice :=
  ⟨![(49486526026350937/1099511627776 : ℚ), (-310385471627251059/549755813888 : ℚ), (-314622697347695317/1099511627776 : ℚ)], ![⟨(-543526697587/1099511627776 : ℚ), (67940837211/137438953472 : ℚ)⟩, ⟨(-1506165124669/549755813888 : ℚ), (376541281175/137438953472 : ℚ)⟩]⟩
def slice20 : ScalarTangentTrace.Slice :=
  ⟨![(45652041088319305/1099511627776 : ℚ), (-40289823082598473/68719476736 : ℚ), (-179527987653306895/549755813888 : ℚ)], ![⟨(-273909250635/549755813888 : ℚ), (547818501371/1099511627776 : ℚ)⟩, ⟨(-3031898165469/1099511627776 : ℚ), (3031898165531/1099511627776 : ℚ)⟩]⟩
def slice21 : ScalarTangentTrace.Slice :=
  ⟨![(41503828157466055/1099511627776 : ℚ), (-85021364136732989/137438953472 : ℚ), (-48851898924466299/137438953472 : ℚ)], ![⟨(-69216459475/137438953472 : ℚ), (553731675901/1099511627776 : ℚ)⟩, ⟨(-764740284527/274877906944 : ℚ), (1529480569085/549755813888 : ℚ)⟩]⟩
def slice22 : ScalarTangentTrace.Slice :=
  ⟨![(2331733684573681/68719476736 : ℚ), (-721288996817152049/1099511627776 : ℚ), (-53726429760579075/137438953472 : ℚ)], ![⟨(-280939502653/549755813888 : ℚ), (280939502703/549755813888 : ℚ)⟩, ⟨(-774096562453/274877906944 : ℚ), (1548193124937/549755813888 : ℚ)⟩]⟩
def slice23 : ScalarTangentTrace.Slice :=
  ⟨![(519959224210567/17179869184 : ℚ), (-381942536815334375/549755813888 : ℚ), (-477544758105389689/1099511627776 : ℚ)], ![⟨(-573102212451/1099511627776 : ℚ), (573102212551/1099511627776 : ℚ)⟩, ⟨(-3148108197993/1099511627776 : ℚ), (3148108198055/1099511627776 : ℚ)⟩]⟩
def slice24 : ScalarTangentTrace.Slice :=
  ⟨![(29566587659518571/1099511627776 : ℚ), (-805593958710944475/1099511627776 : ℚ), (-16724867209391679/34359738368 : ℚ)], ![⟨(-18391050117/34359738368 : ℚ), (147128400961/274877906944 : ℚ)⟩, ⟨(-3219319156309/1099511627776 : ℚ), (3219319156371/1099511627776 : ℚ)⟩]⟩
def slice25 : ScalarTangentTrace.Slice :=
  ⟨![(13137090899972263/549755813888 : ℚ), (-845589112094546785/1099511627776 : ℚ), (-603522302335954471/1099511627776 : ℚ)], ![⟨(-9523049935/17179869184 : ℚ), (609475195941/1099511627776 : ℚ)⟩, ⟨(-414545512513/137438953472 : ℚ), (1658182050083/549755813888 : ℚ)⟩]⟩
def slice26 : ScalarTangentTrace.Slice :=
  ⟨![(2931919503168929/137438953472 : ℚ), (-884384202525758917/1099511627776 : ℚ), (-682767771990506279/1099511627776 : ℚ)], ![⟨(-79680306175/137438953472 : ℚ), (318721224751/549755813888 : ℚ)⟩, ⟨(-1723000229191/549755813888 : ℚ), (861500114611/274877906944 : ℚ)⟩]⟩
def slice27 : ScalarTangentTrace.Slice :=
  ⟨![(2895486003514783/137438953472 : ℚ), (-888818482266685905/1099511627776 : ℚ), (-173135524663200793/274877906944 : ℚ)], ![⟨(-39988006085/68719476736 : ℚ), (319904048731/549755813888 : ℚ)⟩, ⟨(-432126424715/137438953472 : ℚ), (3457011397783/1099511627776 : ℚ)⟩]⟩
def certs27 : List QuadraticTangentStepCertificate := []
def slices27 : List ScalarTangentTrace.Slice := []
theorem scalar_checked27 : ScalarTangentTrace.check slice27 certs27 slices27 = true := rfl
theorem integration_checked27 : QuadraticTangentTrace.check Leg6Tangent.Q2.state189 certs27 = true := rfl
def certs26 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step188 :: certs27
def slices26 : List ScalarTangentTrace.Slice := slice27 :: slices27
theorem inclusion26 (j : Fin 2) :
    ((slice26.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step188 j
      slice27.row slice26.row)).Included (slice27.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked26 : ScalarTangentTrace.check slice26 certs26 slices26 = true := by
  change (decide (∀ j, ((slice26.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step188 j slice27.row slice26.row)).Included
      (slice27.bounds j)) && ScalarTangentTrace.check slice27 certs27 slices27) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion26), scalar_checked27⟩
theorem integration_checked26 : QuadraticTangentTrace.check Leg6Tangent.Q2.state188 certs26 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step188_accepted integration_checked27
def certs25 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step187 :: certs26
def slices25 : List ScalarTangentTrace.Slice := slice26 :: slices26
theorem inclusion25 (j : Fin 2) :
    ((slice25.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step187 j
      slice26.row slice25.row)).Included (slice26.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked25 : ScalarTangentTrace.check slice25 certs25 slices25 = true := by
  change (decide (∀ j, ((slice25.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step187 j slice26.row slice25.row)).Included
      (slice26.bounds j)) && ScalarTangentTrace.check slice26 certs26 slices26) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion25), scalar_checked26⟩
theorem integration_checked25 : QuadraticTangentTrace.check Leg6Tangent.Q2.state187 certs25 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step187_accepted integration_checked26
def certs24 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step186 :: certs25
def slices24 : List ScalarTangentTrace.Slice := slice25 :: slices25
theorem inclusion24 (j : Fin 2) :
    ((slice24.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step186 j
      slice25.row slice24.row)).Included (slice25.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked24 : ScalarTangentTrace.check slice24 certs24 slices24 = true := by
  change (decide (∀ j, ((slice24.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step186 j slice25.row slice24.row)).Included
      (slice25.bounds j)) && ScalarTangentTrace.check slice25 certs25 slices25) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion24), scalar_checked25⟩
theorem integration_checked24 : QuadraticTangentTrace.check Leg6Tangent.Q2.state186 certs24 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step186_accepted integration_checked25
def certs23 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step185 :: certs24
def slices23 : List ScalarTangentTrace.Slice := slice24 :: slices24
theorem inclusion23 (j : Fin 2) :
    ((slice23.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step185 j
      slice24.row slice23.row)).Included (slice24.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked23 : ScalarTangentTrace.check slice23 certs23 slices23 = true := by
  change (decide (∀ j, ((slice23.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step185 j slice24.row slice23.row)).Included
      (slice24.bounds j)) && ScalarTangentTrace.check slice24 certs24 slices24) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion23), scalar_checked24⟩
theorem integration_checked23 : QuadraticTangentTrace.check Leg6Tangent.Q2.state185 certs23 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step185_accepted integration_checked24
def certs22 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step184 :: certs23
def slices22 : List ScalarTangentTrace.Slice := slice23 :: slices23
theorem inclusion22 (j : Fin 2) :
    ((slice22.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step184 j
      slice23.row slice22.row)).Included (slice23.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked22 : ScalarTangentTrace.check slice22 certs22 slices22 = true := by
  change (decide (∀ j, ((slice22.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step184 j slice23.row slice22.row)).Included
      (slice23.bounds j)) && ScalarTangentTrace.check slice23 certs23 slices23) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion22), scalar_checked23⟩
theorem integration_checked22 : QuadraticTangentTrace.check Leg6Tangent.Q2.state184 certs22 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step184_accepted integration_checked23
def certs21 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step183 :: certs22
def slices21 : List ScalarTangentTrace.Slice := slice22 :: slices22
theorem inclusion21 (j : Fin 2) :
    ((slice21.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step183 j
      slice22.row slice21.row)).Included (slice22.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked21 : ScalarTangentTrace.check slice21 certs21 slices21 = true := by
  change (decide (∀ j, ((slice21.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step183 j slice22.row slice21.row)).Included
      (slice22.bounds j)) && ScalarTangentTrace.check slice22 certs22 slices22) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion21), scalar_checked22⟩
theorem integration_checked21 : QuadraticTangentTrace.check Leg6Tangent.Q2.state183 certs21 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step183_accepted integration_checked22
def certs20 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step182 :: certs21
def slices20 : List ScalarTangentTrace.Slice := slice21 :: slices21
theorem inclusion20 (j : Fin 2) :
    ((slice20.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step182 j
      slice21.row slice20.row)).Included (slice21.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked20 : ScalarTangentTrace.check slice20 certs20 slices20 = true := by
  change (decide (∀ j, ((slice20.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step182 j slice21.row slice20.row)).Included
      (slice21.bounds j)) && ScalarTangentTrace.check slice21 certs21 slices21) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion20), scalar_checked21⟩
theorem integration_checked20 : QuadraticTangentTrace.check Leg6Tangent.Q2.state182 certs20 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step182_accepted integration_checked21
def certs19 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step181 :: certs20
def slices19 : List ScalarTangentTrace.Slice := slice20 :: slices20
theorem inclusion19 (j : Fin 2) :
    ((slice19.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step181 j
      slice20.row slice19.row)).Included (slice20.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked19 : ScalarTangentTrace.check slice19 certs19 slices19 = true := by
  change (decide (∀ j, ((slice19.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step181 j slice20.row slice19.row)).Included
      (slice20.bounds j)) && ScalarTangentTrace.check slice20 certs20 slices20) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion19), scalar_checked20⟩
theorem integration_checked19 : QuadraticTangentTrace.check Leg6Tangent.Q2.state181 certs19 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step181_accepted integration_checked20
def certs18 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step180 :: certs19
def slices18 : List ScalarTangentTrace.Slice := slice19 :: slices19
theorem inclusion18 (j : Fin 2) :
    ((slice18.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step180 j
      slice19.row slice18.row)).Included (slice19.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked18 : ScalarTangentTrace.check slice18 certs18 slices18 = true := by
  change (decide (∀ j, ((slice18.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step180 j slice19.row slice18.row)).Included
      (slice19.bounds j)) && ScalarTangentTrace.check slice19 certs19 slices19) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion18), scalar_checked19⟩
theorem integration_checked18 : QuadraticTangentTrace.check Leg6Tangent.Q2.state180 certs18 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step180_accepted integration_checked19
def certs17 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step179 :: certs18
def slices17 : List ScalarTangentTrace.Slice := slice18 :: slices18
theorem inclusion17 (j : Fin 2) :
    ((slice17.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step179 j
      slice18.row slice17.row)).Included (slice18.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked17 : ScalarTangentTrace.check slice17 certs17 slices17 = true := by
  change (decide (∀ j, ((slice17.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step179 j slice18.row slice17.row)).Included
      (slice18.bounds j)) && ScalarTangentTrace.check slice18 certs18 slices18) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion17), scalar_checked18⟩
theorem integration_checked17 : QuadraticTangentTrace.check Leg6Tangent.Q2.state179 certs17 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step179_accepted integration_checked18
def certs16 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step178 :: certs17
def slices16 : List ScalarTangentTrace.Slice := slice17 :: slices17
theorem inclusion16 (j : Fin 2) :
    ((slice16.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step178 j
      slice17.row slice16.row)).Included (slice17.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked16 : ScalarTangentTrace.check slice16 certs16 slices16 = true := by
  change (decide (∀ j, ((slice16.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step178 j slice17.row slice16.row)).Included
      (slice17.bounds j)) && ScalarTangentTrace.check slice17 certs17 slices17) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion16), scalar_checked17⟩
theorem integration_checked16 : QuadraticTangentTrace.check Leg6Tangent.Q2.state178 certs16 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step178_accepted integration_checked17
def certs15 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step177 :: certs16
def slices15 : List ScalarTangentTrace.Slice := slice16 :: slices16
theorem inclusion15 (j : Fin 2) :
    ((slice15.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step177 j
      slice16.row slice15.row)).Included (slice16.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked15 : ScalarTangentTrace.check slice15 certs15 slices15 = true := by
  change (decide (∀ j, ((slice15.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step177 j slice16.row slice15.row)).Included
      (slice16.bounds j)) && ScalarTangentTrace.check slice16 certs16 slices16) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion15), scalar_checked16⟩
theorem integration_checked15 : QuadraticTangentTrace.check Leg6Tangent.Q2.state177 certs15 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step177_accepted integration_checked16
def certs14 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step176 :: certs15
def slices14 : List ScalarTangentTrace.Slice := slice15 :: slices15
theorem inclusion14 (j : Fin 2) :
    ((slice14.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step176 j
      slice15.row slice14.row)).Included (slice15.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked14 : ScalarTangentTrace.check slice14 certs14 slices14 = true := by
  change (decide (∀ j, ((slice14.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step176 j slice15.row slice14.row)).Included
      (slice15.bounds j)) && ScalarTangentTrace.check slice15 certs15 slices15) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion14), scalar_checked15⟩
theorem integration_checked14 : QuadraticTangentTrace.check Leg6Tangent.Q2.state176 certs14 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step176_accepted integration_checked15
def certs13 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step175 :: certs14
def slices13 : List ScalarTangentTrace.Slice := slice14 :: slices14
theorem inclusion13 (j : Fin 2) :
    ((slice13.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step175 j
      slice14.row slice13.row)).Included (slice14.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked13 : ScalarTangentTrace.check slice13 certs13 slices13 = true := by
  change (decide (∀ j, ((slice13.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step175 j slice14.row slice13.row)).Included
      (slice14.bounds j)) && ScalarTangentTrace.check slice14 certs14 slices14) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion13), scalar_checked14⟩
theorem integration_checked13 : QuadraticTangentTrace.check Leg6Tangent.Q2.state175 certs13 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step175_accepted integration_checked14
def certs12 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step174 :: certs13
def slices12 : List ScalarTangentTrace.Slice := slice13 :: slices13
theorem inclusion12 (j : Fin 2) :
    ((slice12.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step174 j
      slice13.row slice12.row)).Included (slice13.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked12 : ScalarTangentTrace.check slice12 certs12 slices12 = true := by
  change (decide (∀ j, ((slice12.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step174 j slice13.row slice12.row)).Included
      (slice13.bounds j)) && ScalarTangentTrace.check slice13 certs13 slices13) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion12), scalar_checked13⟩
theorem integration_checked12 : QuadraticTangentTrace.check Leg6Tangent.Q2.state174 certs12 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step174_accepted integration_checked13
def certs11 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step173 :: certs12
def slices11 : List ScalarTangentTrace.Slice := slice12 :: slices12
theorem inclusion11 (j : Fin 2) :
    ((slice11.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step173 j
      slice12.row slice11.row)).Included (slice12.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked11 : ScalarTangentTrace.check slice11 certs11 slices11 = true := by
  change (decide (∀ j, ((slice11.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step173 j slice12.row slice11.row)).Included
      (slice12.bounds j)) && ScalarTangentTrace.check slice12 certs12 slices12) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion11), scalar_checked12⟩
theorem integration_checked11 : QuadraticTangentTrace.check Leg6Tangent.Q2.state173 certs11 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step173_accepted integration_checked12
def certs10 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step172 :: certs11
def slices10 : List ScalarTangentTrace.Slice := slice11 :: slices11
theorem inclusion10 (j : Fin 2) :
    ((slice10.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step172 j
      slice11.row slice10.row)).Included (slice11.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked10 : ScalarTangentTrace.check slice10 certs10 slices10 = true := by
  change (decide (∀ j, ((slice10.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step172 j slice11.row slice10.row)).Included
      (slice11.bounds j)) && ScalarTangentTrace.check slice11 certs11 slices11) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion10), scalar_checked11⟩
theorem integration_checked10 : QuadraticTangentTrace.check Leg6Tangent.Q2.state172 certs10 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step172_accepted integration_checked11
def certs9 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step171 :: certs10
def slices9 : List ScalarTangentTrace.Slice := slice10 :: slices10
theorem inclusion9 (j : Fin 2) :
    ((slice9.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step171 j
      slice10.row slice9.row)).Included (slice10.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked9 : ScalarTangentTrace.check slice9 certs9 slices9 = true := by
  change (decide (∀ j, ((slice9.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step171 j slice10.row slice9.row)).Included
      (slice10.bounds j)) && ScalarTangentTrace.check slice10 certs10 slices10) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion9), scalar_checked10⟩
theorem integration_checked9 : QuadraticTangentTrace.check Leg6Tangent.Q2.state171 certs9 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step171_accepted integration_checked10
def certs8 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step170 :: certs9
def slices8 : List ScalarTangentTrace.Slice := slice9 :: slices9
theorem inclusion8 (j : Fin 2) :
    ((slice8.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step170 j
      slice9.row slice8.row)).Included (slice9.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked8 : ScalarTangentTrace.check slice8 certs8 slices8 = true := by
  change (decide (∀ j, ((slice8.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step170 j slice9.row slice8.row)).Included
      (slice9.bounds j)) && ScalarTangentTrace.check slice9 certs9 slices9) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion8), scalar_checked9⟩
theorem integration_checked8 : QuadraticTangentTrace.check Leg6Tangent.Q2.state170 certs8 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step170_accepted integration_checked9
def certs7 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step169 :: certs8
def slices7 : List ScalarTangentTrace.Slice := slice8 :: slices8
theorem inclusion7 (j : Fin 2) :
    ((slice7.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step169 j
      slice8.row slice7.row)).Included (slice8.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked7 : ScalarTangentTrace.check slice7 certs7 slices7 = true := by
  change (decide (∀ j, ((slice7.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step169 j slice8.row slice7.row)).Included
      (slice8.bounds j)) && ScalarTangentTrace.check slice8 certs8 slices8) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion7), scalar_checked8⟩
theorem integration_checked7 : QuadraticTangentTrace.check Leg6Tangent.Q2.state169 certs7 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step169_accepted integration_checked8
def certs6 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step168 :: certs7
def slices6 : List ScalarTangentTrace.Slice := slice7 :: slices7
theorem inclusion6 (j : Fin 2) :
    ((slice6.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step168 j
      slice7.row slice6.row)).Included (slice7.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked6 : ScalarTangentTrace.check slice6 certs6 slices6 = true := by
  change (decide (∀ j, ((slice6.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step168 j slice7.row slice6.row)).Included
      (slice7.bounds j)) && ScalarTangentTrace.check slice7 certs7 slices7) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion6), scalar_checked7⟩
theorem integration_checked6 : QuadraticTangentTrace.check Leg6Tangent.Q2.state168 certs6 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step168_accepted integration_checked7
def certs5 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step167 :: certs6
def slices5 : List ScalarTangentTrace.Slice := slice6 :: slices6
theorem inclusion5 (j : Fin 2) :
    ((slice5.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step167 j
      slice6.row slice5.row)).Included (slice6.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked5 : ScalarTangentTrace.check slice5 certs5 slices5 = true := by
  change (decide (∀ j, ((slice5.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step167 j slice6.row slice5.row)).Included
      (slice6.bounds j)) && ScalarTangentTrace.check slice6 certs6 slices6) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion5), scalar_checked6⟩
theorem integration_checked5 : QuadraticTangentTrace.check Leg6Tangent.Q2.state167 certs5 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step167_accepted integration_checked6
def certs4 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step166 :: certs5
def slices4 : List ScalarTangentTrace.Slice := slice5 :: slices5
theorem inclusion4 (j : Fin 2) :
    ((slice4.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step166 j
      slice5.row slice4.row)).Included (slice5.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked4 : ScalarTangentTrace.check slice4 certs4 slices4 = true := by
  change (decide (∀ j, ((slice4.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step166 j slice5.row slice4.row)).Included
      (slice5.bounds j)) && ScalarTangentTrace.check slice5 certs5 slices5) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion4), scalar_checked5⟩
theorem integration_checked4 : QuadraticTangentTrace.check Leg6Tangent.Q2.state166 certs4 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step166_accepted integration_checked5
def certs3 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step165 :: certs4
def slices3 : List ScalarTangentTrace.Slice := slice4 :: slices4
theorem inclusion3 (j : Fin 2) :
    ((slice3.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step165 j
      slice4.row slice3.row)).Included (slice4.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked3 : ScalarTangentTrace.check slice3 certs3 slices3 = true := by
  change (decide (∀ j, ((slice3.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step165 j slice4.row slice3.row)).Included
      (slice4.bounds j)) && ScalarTangentTrace.check slice4 certs4 slices4) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion3), scalar_checked4⟩
theorem integration_checked3 : QuadraticTangentTrace.check Leg6Tangent.Q2.state165 certs3 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step165_accepted integration_checked4
def certs2 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step164 :: certs3
def slices2 : List ScalarTangentTrace.Slice := slice3 :: slices3
theorem inclusion2 (j : Fin 2) :
    ((slice2.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step164 j
      slice3.row slice2.row)).Included (slice3.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked2 : ScalarTangentTrace.check slice2 certs2 slices2 = true := by
  change (decide (∀ j, ((slice2.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step164 j slice3.row slice2.row)).Included
      (slice3.bounds j)) && ScalarTangentTrace.check slice3 certs3 slices3) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion2), scalar_checked3⟩
theorem integration_checked2 : QuadraticTangentTrace.check Leg6Tangent.Q2.state164 certs2 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step164_accepted integration_checked3
def certs1 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step163 :: certs2
def slices1 : List ScalarTangentTrace.Slice := slice2 :: slices2
theorem inclusion1 (j : Fin 2) :
    ((slice1.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step163 j
      slice2.row slice1.row)).Included (slice2.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked1 : ScalarTangentTrace.check slice1 certs1 slices1 = true := by
  change (decide (∀ j, ((slice1.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step163 j slice2.row slice1.row)).Included
      (slice2.bounds j)) && ScalarTangentTrace.check slice2 certs2 slices2) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion1), scalar_checked2⟩
theorem integration_checked1 : QuadraticTangentTrace.check Leg6Tangent.Q2.state163 certs1 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step163_accepted integration_checked2
def certs0 : List QuadraticTangentStepCertificate := Leg6Tangent.Q2.step162 :: certs1
def slices0 : List ScalarTangentTrace.Slice := slice1 :: slices1
theorem inclusion0 (j : Fin 2) :
    ((slice0.bounds j).add (ScalarTangentStep.defect Leg6Tangent.Q2.step162 j
      slice1.row slice0.row)).Included (slice1.bounds j) := by
  fin_cases j <;> decide +kernel
theorem scalar_checked0 : ScalarTangentTrace.check slice0 certs0 slices0 = true := by
  change (decide (∀ j, ((slice0.bounds j).add
    (ScalarTangentStep.defect Leg6Tangent.Q2.step162 j slice1.row slice0.row)).Included
      (slice1.bounds j)) && ScalarTangentTrace.check slice1 certs1 slices1) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true (inclusion0), scalar_checked1⟩
theorem integration_checked0 : QuadraticTangentTrace.check Leg6Tangent.Q2.state162 certs0 = true :=
  QuadraticTangentTrace.check_cons_of_parts _ _ _ rfl Leg6Tangent.Q2.step162_accepted integration_checked1
def witness : ScalarTangentTrace.Witness := ⟨slice0, slices0⟩
theorem initial_included (j : Fin 2) : (rowBox slice0.row (Leg6Tangent.Q2.state162.tangentBox j)).Included (slice0.bounds j) := by
  fin_cases j <;> decide +kernel
theorem witness_checked : witness.check Leg6Tangent.Q2.state162 certs0 = true := by
  change (decide (∀ j, (rowBox slice0.row (Leg6Tangent.Q2.state162.tangentBox j)).Included (slice0.bounds j)) &&
    ScalarTangentTrace.check slice0 certs0 slices0) = true
  rw [Bool.and_eq_true]
  exact ⟨decide_eq_true initial_included, scalar_checked0⟩
def earlyTrace := (Leg6ProjectedModels.before 2).take 162
theorem split_before : earlyTrace ++ certs0 = Leg6ProjectedModels.before 2 := by rfl
theorem prefix_finish : QuadraticTangentTrace.finish (Leg6ProjectedModels.initial 2) earlyTrace = Leg6Tangent.Q2.state162 := by rfl
theorem finish_eq : QuadraticTangentTrace.finish Leg6Tangent.Q2.state162 certs0 = (Leg6ProjectedModels.step 2).input := by rfl
theorem time_eq : QuadraticTangentTrace.elapsed certs0 + QuadraticTangentTrace.elapsed earlyTrace = left := by
  have h := Leg6ProjectedModels.before_elapsed 2
  rw [← split_before, QuadraticTangentTrace.elapsed_append] at h
  linarith
theorem finish_row : witness.finish.row = terminal 2 0 := by rfl
theorem finish_bounds : witness.finish.bounds = slice27.bounds := by rfl
theorem actual_carries {v : Plane} (hv : v ∈ SourceGrid.cell grid (quarter 2)) (j : Fin 2) :
    ∃ ξ, ScalarTangentStep.Carries (Leg6ProjectedModels.step 2).input (terminal 2 0)
      (slice27.bounds j) ξ (coverFlow (left : ℝ) ((Geometry.rectangles 5).chart v)) j
      (flowDerivative (left : ℝ) ((Geometry.rectangles 5).chart v) (SectionLegWindow.sourceDirection 6 j)) := by
  have hp := QuadraticTangentTrace.sound (Leg6ProjectedModels.initial 2) earlyTrace
    (QuadraticTangentTrace.check_take _ _ (Leg6ProjectedModels.before_checked 2) 162)
    (Leg6ProjectedModels.initial_represents 2 hv j)
  rw [prefix_finish] at hp
  have hs := witness.sound Leg6Tangent.Q2.state162 certs0 integration_checked0 witness_checked hp
  rw [finish_eq, finish_row, finish_bounds] at hs
  rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, ← Flow.map_add] at hs
  have ht : (QuadraticTangentTrace.elapsed certs0 : ℝ) + (QuadraticTangentTrace.elapsed earlyTrace : ℝ) = (left : ℝ) := by
    exact_mod_cast time_eq
  rw [ht] at hs
  exact ⟨_, hs⟩
def baseline : Fin 2 → RationalInterval := ![⟨(-20625586650547/1099511627776 : ℚ), (-4705021913363/274877906944 : ℚ)⟩, ⟨(-11113820304481/1099511627776 : ℚ), (-2944221040981/549755813888 : ℚ)⟩]
def bounds : Fin 2 → Fin 2 → RationalInterval := fun _ j => slice27.bounds j
theorem baseline_included (j : Fin 2) :
    ((Leg6ProjectedModels.model 2).scalarEntry 12 positionTilt rowTilt (terminal 2)
      (fun _ _ => ⟨0,0⟩) winding reflect 0 j).Included (baseline j) := by
  fin_cases j <;> decide +kernel
theorem sum_included (j : Fin 2) : ((baseline j).add (bounds 0 j)).Included
    (if j = 0 then hull.a else hull.b) := by
  fin_cases j <;> decide +kernel
theorem first_row_included (j : Fin 2) :
    ((Leg6ProjectedModels.model 2).scalarEntry 12 positionTilt rowTilt (terminal 2)
      bounds winding reflect 0 j).Included (if j = 0 then hull.a else hull.b) := by
  rw [CanonicalProjectedEvent.Model.scalarEntry_add]
  have hb := baseline_included j
  have hf := sum_included j
  constructor
  · exact hf.1.trans (add_le_add hb.1 le_rfl)
  · exact (add_le_add hb.2 le_rfl).trans hf.2
theorem second_row_included (j : Fin 2) :
    ((Leg6ProjectedModels.model 2).entry 12 positionTilt rowTilt (terminal 2)
      winding reflect 1 j).Included (if j = 0 then hull.c else hull.d) := by
  fin_cases j <;> decide +kernel
theorem actual_encloses : ConeSecants.Encloses legWindow6.mapDerivative (SourceGrid.cell grid (quarter 2)) hull := by
  intro v hv
  have h0 (j : Fin 2) := RationalInterval.mem_of_included (first_row_included j)
    ((Leg6ProjectedModels.model 2).scalarEntry_mem 12 positionTilt rowTilt (terminal 2)
      bounds winding reflect hv 0 j (actual_carries hv j))
  have h1 (j : Fin 2) := RationalInterval.mem_of_included (second_row_included j)
    ((Leg6ProjectedModels.model 2).entry_mem 12 positionTilt rowTilt (terminal 2) winding reflect hv 1 j)
  exact ⟨h0 0, h0 1, h1 0, h1 1⟩
end ABCFlow.Leg6ScalarQuarter2
