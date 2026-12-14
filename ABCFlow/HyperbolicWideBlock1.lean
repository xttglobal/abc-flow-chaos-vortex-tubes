/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock0
import ABCFlow.HyperbolicHalf.Step4
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state2 : Doubleton 2 := {HyperbolicHalf.state2 with
  parameters := wideParameters
  remainderBox := ![⟨(-2492541821 : ℚ) / 144115188075855872, (2492541821 : ℚ) / 144115188075855872⟩, ⟨(-9492804783 : ℚ) / 576460752303423488, (9492804783 : ℚ) / 576460752303423488⟩, ⟨(-9364444717 : ℚ) / 576460752303423488, (9364444717 : ℚ) / 576460752303423488⟩]}
def step1 : DoubletonEndpoint 2 := {HyperbolicHalf.step1 with
  input := state1
  output := state2}
theorem step1_valid : step1.Valid := by
  refine ⟨HyperbolicHalf.step1_accepted.2.1.1,?_,
    HyperbolicHalf.step1_accepted.2.1.2.2.1,
    HyperbolicHalf.step1_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step1_accepted : step1.Accepted :=
  ⟨HyperbolicHalf.step1_accepted.1,step1_valid,HyperbolicHalf.step1_accepted.2.2⟩
def tangent1 : DoubletonTangent 2 where
  step := step1
  inputBox := ![⟨(-4928469630224013 : ℚ) / 144115188075855872, (-4913362133222527 : ℚ) / 144115188075855872⟩, ⟨(580263140593647561 : ℚ) / 576460752303423488, (290160809065247215 : ℚ) / 288230376151711744⟩, ⟨(-576124360657796551 : ℚ) / 576460752303423488, (-1152131875074714791 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(-73906030250559485 : ℚ) / 1152921504606846976, (-73652138482962459 : ℚ) / 1152921504606846976⟩, ⟨(295780399034129851 : ℚ) / 288230376151711744, (1183363331748254293 : ℚ) / 1152921504606846976⟩, ⟨(-1149901356329058363 : ℚ) / 1152921504606846976, (-574831444697589235 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer1
  offsetRadius := (514452890235075 : ℚ) / 1152921504606846976
  inputRadius := (1637600590663411019 : ℚ) / 1152921504606846976
theorem tangent1_valid : tangent1.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer1_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube1 : JetChecker.Box := ![⟨(973342441534200422582641 : ℚ) / 1208925819614629174706176, (500343001599711432932119 : ℚ) / 604462909807314587353088⟩, ⟨(1822811499071122992220219 : ℚ) / 1208925819614629174706176, (976465478122506014267679 : ℚ) / 604462909807314587353088⟩, ⟨(41056212126109454421377 : ℚ) / 151115727451828646838272, (114697896199610792026113 : ℚ) / 302231454903657293676544⟩]
def sin1 : Fin 3 → ScaledInterval := ![⟨13159402733784566321, 13723599322294138360⟩, ⟨15948005894382814178, 20890515830755838080⟩, ⟨4843926822566142367, 6940157605397247704⟩]
def cos1 : Fin 3 → ScaledInterval := ![⟨12442012053757548441, 12821788036204720544⟩, ⟨-2093679871886136491, 2432082461461640662⟩, ⟨17122478464686980632, 17781863536409763432⟩]
def winding1 : Fin 3 → ℤ := ![0, 0, 0]
def reflect1 : Fin 3 → Bool := ![false, false, false]
def field1 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin1 i).toRational 18446744073709551616)
  (fun i => (cos1 i).toRational 18446744073709551616)
theorem sin1_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube1 i) (winding1 i) (reflect1 i)).Included
      ((sin1 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube1 i) (winding1 i)
    (reflect1 i) (sin1 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos1_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube1 i) (winding1 i) (reflect1 i)).Included
      ((cos1 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube1 i) (winding1 i)
    (reflect1 i) (cos1 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed1 {ξ : Fin 2 → ℝ} {x : Space} (hx : state1.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step1.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step1 step1_accepted
    tangent1_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube1 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin1_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding1 i) (reflect1 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos1_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding1 i) (reflect1 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field1 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field1).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state3 : Doubleton 2 := {HyperbolicHalf.state3 with
  parameters := wideParameters
  remainderBox := ![⟨(-15604748447 : ℚ) / 576460752303423488, (15604748447 : ℚ) / 576460752303423488⟩, ⟨(-29733029363 : ℚ) / 1152921504606846976, (29733029363 : ℚ) / 1152921504606846976⟩, ⟨(-7213478907 : ℚ) / 288230376151711744, (7213478907 : ℚ) / 288230376151711744⟩]}
def step2 : DoubletonEndpoint 2 := {HyperbolicHalf.step2 with
  input := state2
  output := state3}
theorem step2_valid : step2.Valid := by
  refine ⟨HyperbolicHalf.step2_accepted.2.1.1,?_,
    HyperbolicHalf.step2_accepted.2.1.2.2.1,
    HyperbolicHalf.step2_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step2_accepted : step2.Accepted :=
  ⟨HyperbolicHalf.step2_accepted.1,step2_valid,HyperbolicHalf.step2_accepted.2.2⟩
def tangent2 : DoubletonTangent 2 where
  step := step2
  inputBox := ![⟨(-73906030250559485 : ℚ) / 1152921504606846976, (-73652138482962459 : ℚ) / 1152921504606846976⟩, ⟨(295780399034129851 : ℚ) / 288230376151711744, (1183363331748254293 : ℚ) / 1152921504606846976⟩, ⟨(-1149901356329058363 : ℚ) / 1152921504606846976, (-574831444697589235 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(-24684502125422311 : ℚ) / 288230376151711744, (-49170312204898111 : ℚ) / 576460752303423488⟩, ⟨(609715808313243867 : ℚ) / 576460752303423488, (1219810200838727615 : ℚ) / 1152921504606846976⟩, ⟨(-572492647792972635 : ℚ) / 576460752303423488, (-1144617904690625325 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer2
  offsetRadius := (260479500248331 : ℚ) / 576460752303423488
  inputRadius := (829184363880781079 : ℚ) / 576460752303423488
theorem tangent2_valid : tangent2.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer2_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube2 : JetChecker.Box := ![⟨(998057004900490846931023 : ℚ) / 1208925819614629174706176, (1025172025843210727614425 : ℚ) / 1208925819614629174706176⟩, ⟨(1949015146216261690465027 : ℚ) / 1208925819614629174706176, (1039039904253791655631727 : ℚ) / 604462909807314587353088⟩, ⟨(455287492812952921073999 : ℚ) / 1208925819614629174706176, (585008841477219566054557 : ℚ) / 1208925819614629174706176⟩]
def sin2 : Fin 3 → ScaledInterval := ![⟨13412129862965974257, 13979390421670744859⟩, ⟨16069955334122703151, 20605662087457342600⟩, ⟨6599894782150734408, 8766381404110080278⟩]
def cos2 : Fin 3 → ScaledInterval := ![⟨12161764706429130058, 12549829912192936154⟩, ⟨-3785818522462444448, 299586061433719826⟩, ⟨16302068149552583171, 17180655666873353098⟩]
def winding2 : Fin 3 → ℤ := ![0, 0, 0]
def reflect2 : Fin 3 → Bool := ![false, true, false]
def field2 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin2 i).toRational 18446744073709551616)
  (fun i => (cos2 i).toRational 18446744073709551616)
theorem sin2_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube2 i) (winding2 i) (reflect2 i)).Included
      ((sin2 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube2 i) (winding2 i)
    (reflect2 i) (sin2 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos2_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube2 i) (winding2 i) (reflect2 i)).Included
      ((cos2 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube2 i) (winding2 i)
    (reflect2 i) (cos2 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed2 {ξ : Fin 2 → ℝ} {x : Space} (hx : state2.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step2.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step2 step2_accepted
    tangent2_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube2 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin2_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding2 i) (reflect2 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos2_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding2 i) (reflect2 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field2 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field2).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state4 : Doubleton 2 := {HyperbolicHalf.state4 with
  parameters := wideParameters
  remainderBox := ![⟨(-43114628917 : ℚ) / 1152921504606846976, (43114628917 : ℚ) / 1152921504606846976⟩, ⟨(-41736273121 : ℚ) / 1152921504606846976, (41736273121 : ℚ) / 1152921504606846976⟩, ⟨(-19855329295 : ℚ) / 576460752303423488, (19855329295 : ℚ) / 576460752303423488⟩]}
def step3 : DoubletonEndpoint 2 := {HyperbolicHalf.step3 with
  input := state3
  output := state4}
theorem step3_valid : step3.Valid := by
  refine ⟨HyperbolicHalf.step3_accepted.2.1.1,?_,
    HyperbolicHalf.step3_accepted.2.1.2.2.1,
    HyperbolicHalf.step3_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step3_accepted : step3.Accepted :=
  ⟨HyperbolicHalf.step3_accepted.1,step3_valid,HyperbolicHalf.step3_accepted.2.2⟩
def tangent3 : DoubletonTangent 2 where
  step := step3
  inputBox := ![⟨(-24684502125422311 : ℚ) / 288230376151711744, (-49170312204898111 : ℚ) / 576460752303423488⟩, ⟨(609715808313243867 : ℚ) / 576460752303423488, (1219810200838727615 : ℚ) / 1152921504606846976⟩, ⟨(-572492647792972635 : ℚ) / 576460752303423488, (-1144617904690625325 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(-54904407043672605 : ℚ) / 576460752303423488, (-6828739564681479 : ℚ) / 72057594037927936⟩, ⟨(1267033724511684287 : ℚ) / 1152921504606846976, (633782576847108997 : ℚ) / 576460752303423488⟩, ⟨(-1135969024183103771 : ℚ) / 1152921504606846976, (-567731693101144691 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer3
  offsetRadius := (132838689533371 : ℚ) / 288230376151711744
  inputRadius := (211441663328683597 : ℚ) / 144115188075855872
theorem tangent3_valid : tangent3.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer3_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube3 : JetChecker.Box := ![⟨(255568649285296107209389 : ℚ) / 302231454903657293676544, (1048930207267518792990367 : ℚ) / 1208925819614629174706176⟩, ⟨(518343586993885958804105 : ℚ) / 302231454903657293676544, (2200583089935191515640353 : ℚ) / 1208925819614629174706176⟩, ⟨(580681347216818437896813 : ℚ) / 1208925819614629174706176, (708957796709152887516999 : ℚ) / 1208925819614629174706176⟩]
def sin3 : Fin 3 → ScaledInterval := ![⟨13655580599063321134, 14220909569944339118⟩, ⟨16024426892795143092, 20106341084507462486⟩, ⟨8244281649372754507, 10487769750948535529⟩]
def cos3 : Fin 3 → ScaledInterval := ![⟨11885337410869927127, 12277968220870865240⟩, ⟨-5398415700097382226, -1808030564790077485⟩, ⟨15314630794133366160, 16409368299776524104⟩]
def winding3 : Fin 3 → ℤ := ![0, 0, 0]
def reflect3 : Fin 3 → Bool := ![false, true, false]
def field3 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin3 i).toRational 18446744073709551616)
  (fun i => (cos3 i).toRational 18446744073709551616)
theorem sin3_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube3 i) (winding3 i) (reflect3 i)).Included
      ((sin3 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube3 i) (winding3 i)
    (reflect3 i) (sin3 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos3_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube3 i) (winding3 i) (reflect3 i)).Included
      ((cos3 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube3 i) (winding3 i)
    (reflect3 i) (cos3 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed3 {ξ : Fin 2 → ℝ} {x : Space} (hx : state3.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step3.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step3 step3_accepted
    tangent3_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube3 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin3_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding3 i) (reflect3 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos3_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding3 i) (reflect3 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field3 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field3).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state5 : Doubleton 2 := {HyperbolicHalf.state5 with
  parameters := wideParameters
  remainderBox := ![⟨(-55901056251 : ℚ) / 1152921504606846976, (55901056251 : ℚ) / 1152921504606846976⟩, ⟨(-27691941033 : ℚ) / 576460752303423488, (27691941033 : ℚ) / 576460752303423488⟩, ⟨(-51334321861 : ℚ) / 1152921504606846976, (51334321861 : ℚ) / 1152921504606846976⟩]}
def step4 : DoubletonEndpoint 2 := {HyperbolicHalf.step4 with
  input := state4
  output := state5}
theorem step4_valid : step4.Valid := by
  refine ⟨HyperbolicHalf.step4_accepted.2.1.1,?_,
    HyperbolicHalf.step4_accepted.2.1.2.2.1,
    HyperbolicHalf.step4_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step4_accepted : step4.Accepted :=
  ⟨HyperbolicHalf.step4_accepted.1,step4_valid,HyperbolicHalf.step4_accepted.2.2⟩
def tangent4 : DoubletonTangent 2 where
  step := step4
  inputBox := ![⟨(-54904407043672605 : ℚ) / 576460752303423488, (-6828739564681479 : ℚ) / 72057594037927936⟩, ⟨(1267033724511684287 : ℚ) / 1152921504606846976, (633782576847108997 : ℚ) / 576460752303423488⟩, ⟨(-1135969024183103771 : ℚ) / 1152921504606846976, (-567731693101144691 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(-104015857711624721 : ℚ) / 1152921504606846976, (-25826012255800843 : ℚ) / 288230376151711744⟩, ⟨(1322192118499772673 : ℚ) / 1152921504606846976, (661448669437321583 : ℚ) / 576460752303423488⟩, ⟨(-1120977021271670145 : ℚ) / 1152921504606846976, (-1120323362576065185 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer4
  offsetRadius := (545051644458273 : ℚ) / 1152921504606846976
  inputRadius := (1735223726635161681 : ℚ) / 1152921504606846976
theorem tangent4_valid : tangent4.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer4_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube4 : JetChecker.Box := ![⟨(1045769355820871902331535 : ℚ) / 1208925819614629174706176, (1071747522646405771837467 : ℚ) / 1208925819614629174706176⟩, ⟨(1097579829049784634121343 : ℚ) / 604462909807314587353088, (2319778557016892362583507 : ℚ) / 1208925819614629174706176⟩, ⟨(175966868114904629474217 : ℚ) / 302231454903657293676544, (829928395890294464310949 : ℚ) / 1208925819614629174706176⟩]
def sin4 : Fin 3 → ScaledInterval := ![⟨13887936208708663609, 14446327895393904460⟩, ⟨15784445338701456423, 19451925970846084271⟩, ⟨9755489112024657964, 12080264981602753677⟩]
def cos4 : Fin 3 → ScaledInterval := ![⟨11615874712756251189, 12009150623131743065⟩, ⟨-6950942571978219837, -3815439163441554399⟩, ⟨14185570959041089351, 15489884681722027951⟩]
def winding4 : Fin 3 → ℤ := ![0, 0, 0]
def reflect4 : Fin 3 → Bool := ![false, true, false]
def field4 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin4 i).toRational 18446744073709551616)
  (fun i => (cos4 i).toRational 18446744073709551616)
theorem sin4_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube4 i) (winding4 i) (reflect4 i)).Included
      ((sin4 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube4 i) (winding4 i)
    (reflect4 i) (sin4 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos4_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube4 i) (winding4 i) (reflect4 i)).Included
      ((cos4 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube4 i) (winding4 i)
    (reflect4 i) (cos4 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed4 {ξ : Fin 2 → ℝ} {x : Space} (hx : state4.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step4.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step4 step4_accepted
    tangent4_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube4 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin4_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding4 i) (reflect4 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos4_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding4 i) (reflect4 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field4 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field4).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
