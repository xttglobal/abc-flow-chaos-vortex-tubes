/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock26
import ABCFlow.HyperbolicHalf.Step108
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state106 : Doubleton 2 := {HyperbolicHalf.state106 with
  parameters := wideParameters
  remainderBox := ![⟨(-69281342703101 : ℚ) / 1152921504606846976, (69281342703101 : ℚ) / 1152921504606846976⟩, ⟨(-10722417044193 : ℚ) / 288230376151711744, (10722417044193 : ℚ) / 288230376151711744⟩, ⟨(-12824838700047 : ℚ) / 1152921504606846976, (12824838700047 : ℚ) / 1152921504606846976⟩]}
def step105 : DoubletonEndpoint 2 := {HyperbolicHalf.step105 with
  input := state105
  output := state106}
theorem step105_valid : step105.Valid := by
  refine ⟨HyperbolicHalf.step105_accepted.2.1.1,?_,
    HyperbolicHalf.step105_accepted.2.1.2.2.1,
    HyperbolicHalf.step105_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step105_accepted : step105.Accepted :=
  ⟨HyperbolicHalf.step105_accepted.1,step105_valid,HyperbolicHalf.step105_accepted.2.2⟩
def tangent105 : DoubletonTangent 2 where
  step := step105
  inputBox := ![⟨(3164060904816822395 : ℚ) / 1152921504606846976, (2021775464471020107 : ℚ) / 576460752303423488⟩, ⟨(788851138705904155 : ℚ) / 1152921504606846976, (1326888227715721109 : ℚ) / 1152921504606846976⟩, ⟨(-168760560962908375 : ℚ) / 1152921504606846976, (7369004626634153 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1583328302673219207 : ℚ) / 576460752303423488, (2033025650844062007 : ℚ) / 576460752303423488⟩, ⟨(100676758112157607 : ℚ) / 144115188075855872, (1364644826064076835 : ℚ) / 1152921504606846976⟩, ⟨(-76751144989769659 : ℚ) / 576460752303423488, (14029233731276849 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer105
  offsetRadius := (1529458590531827 : ℚ) / 1152921504606846976
  inputRadius := (5343105693451433663 : ℚ) / 1152921504606846976
theorem tangent105_valid : tangent105.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer105_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube105 : JetChecker.Box := ![⟨(-1362015048330058802653837 : ℚ) / 604462909807314587353088, (-2705175683772812619735753 : ℚ) / 1208925819614629174706176⟩, ⟨(778981703910242152755005 : ℚ) / 604462909807314587353088, (393451977546836947738101 : ℚ) / 302231454903657293676544⟩, ⟨(1762379385964740261665697 : ℚ) / 302231454903657293676544, (442617096779678277687447 : ℚ) / 75557863725914323419136⟩]
def sin105 : Fin 3 → ScaledInterval := ![⟨-14610437991883976025, -14199282369777219476⟩, ⟨17513307326554367809, 17987877778676504215⟩, ⟨-8103759280901216716, -7561780378327397544⟩]
def cos105 : Fin 3 → ScaledInterval := ![⟨-11669091470262423018, -11375359344159956320⟩, ⟨4814203933280437313, 5222572088816102018⟩, ⟨16587601820316132043, 16811149600193954052⟩]
def winding105 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect105 : Fin 3 → Bool := ![true, false, false]
def field105 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin105 i).toRational 18446744073709551616)
  (fun i => (cos105 i).toRational 18446744073709551616)
theorem sin105_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube105 i) (winding105 i) (reflect105 i)).Included
      ((sin105 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube105 i) (winding105 i)
    (reflect105 i) (sin105 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos105_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube105 i) (winding105 i) (reflect105 i)).Included
      ((cos105 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube105 i) (winding105 i)
    (reflect105 i) (cos105 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed105 {ξ : Fin 2 → ℝ} {x : Space} (hx : state105.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step105.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step105 step105_accepted
    tangent105_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube105 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin105_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding105 i) (reflect105 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos105_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding105 i) (reflect105 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field105 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field105).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state107 : Doubleton 2 := {HyperbolicHalf.state107 with
  parameters := wideParameters
  remainderBox := ![⟨(-70977571040841 : ℚ) / 1152921504606846976, (70977571040841 : ℚ) / 1152921504606846976⟩, ⟨(-46384341813159 : ℚ) / 1152921504606846976, (46384341813159 : ℚ) / 1152921504606846976⟩, ⟨(-2923130124079 : ℚ) / 288230376151711744, (2923130124079 : ℚ) / 288230376151711744⟩]}
def step106 : DoubletonEndpoint 2 := {HyperbolicHalf.step106 with
  input := state106
  output := state107}
theorem step106_valid : step106.Valid := by
  refine ⟨HyperbolicHalf.step106_accepted.2.1.1,?_,
    HyperbolicHalf.step106_accepted.2.1.2.2.1,
    HyperbolicHalf.step106_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step106_accepted : step106.Accepted :=
  ⟨HyperbolicHalf.step106_accepted.1,step106_valid,HyperbolicHalf.step106_accepted.2.2⟩
def tangent106 : DoubletonTangent 2 where
  step := step106
  inputBox := ![⟨(1583328302673219207 : ℚ) / 576460752303423488, (2033025650844062007 : ℚ) / 576460752303423488⟩, ⟨(100676758112157607 : ℚ) / 144115188075855872, (1364644826064076835 : ℚ) / 1152921504606846976⟩, ⟨(-76751144989769659 : ℚ) / 576460752303423488, (14029233731276849 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1584048462010988861 : ℚ) / 576460752303423488, (4089689279653677711 : ℚ) / 1152921504606846976⟩, ⟨(429765557026721529 : ℚ) / 576460752303423488, (91526643959880975 : ℚ) / 72057594037927936⟩, ⟨(-69724155448069517 : ℚ) / 576460752303423488, (3346367227910583 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer106
  offsetRadius := (1561604390296859 : ℚ) / 1152921504606846976
  inputRadius := (5463144069569526129 : ℚ) / 1152921504606846976
theorem tangent106_valid : tangent106.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer106_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube106 : JetChecker.Box := ![⟨(-2734740985186016515488879 : ℚ) / 1208925819614629174706176, (-2716669089140616016441943 : ℚ) / 1208925819614629174706176⟩, ⟨(195912764551411792571465 : ℚ) / 151115727451828646838272, (792186210619611086311859 : ℚ) / 604462909807314587353088⟩, ⟨(3537493718678861609888241 : ℚ) / 604462909807314587353088, (7107043628546253365648169 : ℚ) / 1208925819614629174706176⟩]
def sin106 : Fin 3 → ScaledInterval := ![⟨-14494236505654230216, -14102714392090469043⟩, ⟨17533777047973501054, 18048702040357083705⟩, ⟨-7747552447978238344, -7215117070094794718⟩]
def cos106 : Fin 3 → ScaledInterval := ![⟨-11793020132966025488, -11515086342979472509⟩, ⟨4649991061730693644, 5094176680188419254⟩, ⟨16754641206511056217, 16964919080758815774⟩]
def winding106 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect106 : Fin 3 → Bool := ![true, false, false]
def field106 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin106 i).toRational 18446744073709551616)
  (fun i => (cos106 i).toRational 18446744073709551616)
theorem sin106_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube106 i) (winding106 i) (reflect106 i)).Included
      ((sin106 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube106 i) (winding106 i)
    (reflect106 i) (sin106 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos106_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube106 i) (winding106 i) (reflect106 i)).Included
      ((cos106 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube106 i) (winding106 i)
    (reflect106 i) (cos106 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed106 {ξ : Fin 2 → ℝ} {x : Space} (hx : state106.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step106.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step106 step106_accepted
    tangent106_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube106 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin106_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding106 i) (reflect106 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos106_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding106 i) (reflect106 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field106 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field106).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state108 : Doubleton 2 := {HyperbolicHalf.state108 with
  parameters := wideParameters
  remainderBox := ![⟨(-72848928100095 : ℚ) / 1152921504606846976, (72848928100095 : ℚ) / 1152921504606846976⟩, ⟨(-6408993747643 : ℚ) / 144115188075855872, (6408993747643 : ℚ) / 144115188075855872⟩, ⟨(-10666175176363 : ℚ) / 1152921504606846976, (10666175176363 : ℚ) / 1152921504606846976⟩]}
def step107 : DoubletonEndpoint 2 := {HyperbolicHalf.step107 with
  input := state107
  output := state108}
theorem step107_valid : step107.Valid := by
  refine ⟨HyperbolicHalf.step107_accepted.2.1.1,?_,
    HyperbolicHalf.step107_accepted.2.1.2.2.1,
    HyperbolicHalf.step107_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step107_accepted : step107.Accepted :=
  ⟨HyperbolicHalf.step107_accepted.1,step107_valid,HyperbolicHalf.step107_accepted.2.2⟩
def tangent107 : DoubletonTangent 2 where
  step := step107
  inputBox := ![⟨(1584048462010988861 : ℚ) / 576460752303423488, (4089689279653677711 : ℚ) / 1152921504606846976⟩, ⟨(429765557026721529 : ℚ) / 576460752303423488, (91526643959880975 : ℚ) / 72057594037927936⟩, ⟨(-69724155448069517 : ℚ) / 576460752303423488, (3346367227910583 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1584046526647415687 : ℚ) / 576460752303423488, (514271254967214829 : ℚ) / 144115188075855872⟩, ⟨(470364447461184341 : ℚ) / 576460752303423488, (804734183214288049 : ℚ) / 576460752303423488⟩, ⟨(-126697637944520827 : ℚ) / 1152921504606846976, (6409169411802233 : ℚ) / 576460752303423488⟩]
  transfer := HyperbolicHalf.transfer107
  offsetRadius := (398667480322939 : ℚ) / 288230376151711744
  inputRadius := (2793178959711158935 : ℚ) / 576460752303423488
theorem tangent107_valid : tangent107.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer107_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube107 : JetChecker.Box := ![⟨(-2744688653927693114569987 : ℚ) / 1208925819614629174706176, (-85228683815890073184295 : ℚ) / 37778931862957161709568⟩, ⟨(394432827757826940619325 : ℚ) / 302231454903657293676544, (1595965673130287384094953 : ℚ) / 1208925819614629174706176⟩, ⟨(7100079047878495389791525 : ℚ) / 1208925819614629174706176, (7131901204230390694378585 : ℚ) / 1208925819614629174706176⟩]
def sin107 : Fin 3 → ScaledInterval := ![⟨-14385748085253046185, -14011677976982576260⟩, ⟨17557622565204672463, 18112006470201733849⟩, ⟨-7393648604752831865, -6869300465978775942⟩]
def cos107 : Fin 3 → ScaledInterval := ![⟨-11907432798852402227, -11643478154851713278⟩, ⟨4470067185284276700, 4949572898633847338⟩, ⟨16911812846527610799, 17109680201788584451⟩]
def winding107 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect107 : Fin 3 → Bool := ![true, false, false]
def field107 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin107 i).toRational 18446744073709551616)
  (fun i => (cos107 i).toRational 18446744073709551616)
theorem sin107_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube107 i) (winding107 i) (reflect107 i)).Included
      ((sin107 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube107 i) (winding107 i)
    (reflect107 i) (sin107 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos107_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube107 i) (winding107 i) (reflect107 i)).Included
      ((cos107 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube107 i) (winding107 i)
    (reflect107 i) (cos107 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed107 {ξ : Fin 2 → ℝ} {x : Space} (hx : state107.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step107.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step107 step107_accepted
    tangent107_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube107 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin107_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding107 i) (reflect107 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos107_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding107 i) (reflect107 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field107 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field107).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state109 : Doubleton 2 := {HyperbolicHalf.state109 with
  parameters := wideParameters
  remainderBox := ![⟨(-18724694643811 : ℚ) / 288230376151711744, (18724694643811 : ℚ) / 288230376151711744⟩, ⟨(-56285123657943 : ℚ) / 1152921504606846976, (56285123657943 : ℚ) / 1152921504606846976⟩, ⟨(-9746070717583 : ℚ) / 1152921504606846976, (9746070717583 : ℚ) / 1152921504606846976⟩]}
def step108 : DoubletonEndpoint 2 := {HyperbolicHalf.step108 with
  input := state108
  output := state109}
theorem step108_valid : step108.Valid := by
  refine ⟨HyperbolicHalf.step108_accepted.2.1.1,?_,
    HyperbolicHalf.step108_accepted.2.1.2.2.1,
    HyperbolicHalf.step108_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step108_accepted : step108.Accepted :=
  ⟨HyperbolicHalf.step108_accepted.1,step108_valid,HyperbolicHalf.step108_accepted.2.2⟩
def tangent108 : DoubletonTangent 2 where
  step := step108
  inputBox := ![⟨(1584046526647415687 : ℚ) / 576460752303423488, (514271254967214829 : ℚ) / 144115188075855872⟩, ⟨(470364447461184341 : ℚ) / 576460752303423488, (804734183214288049 : ℚ) / 576460752303423488⟩, ⟨(-126697637944520827 : ℚ) / 1152921504606846976, (6409169411802233 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(12368065795050771 : ℚ) / 4503599627370496, (517389846327727655 : ℚ) / 144115188075855872⟩, ⟨(64071555025724927 : ℚ) / 72057594037927936, (1759383253844714571 : ℚ) / 1152921504606846976⟩, ⟨(-115249555162071399 : ℚ) / 1152921504606846976, (12332709006076117 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer108
  offsetRadius := (407154002909681 : ℚ) / 288230376151711744
  inputRadius := (2856483969370095561 : ℚ) / 576460752303423488
theorem tangent108_valid : tangent108.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer108_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube108 : JetChecker.Box := ![⟨(-688484824038314619645327 : ℚ) / 302231454903657293676544, (-342149270647636428788371 : ℚ) / 151115727451828646838272⟩, ⟨(99324083160319880144537 : ℚ) / 75557863725914323419136, (1608525731767379098395835 : ℚ) / 1208925819614629174706176⟩, ⟨(3562423667304204130850573 : ℚ) / 604462909807314587353088, (7156493805543101364343195 : ℚ) / 1208925819614629174706176⟩]
def sin108 : Fin 3 → ScaledInterval := ![⟨-14284440985043140101, -13925845530935691710⟩, ⟨17584102330947125103, 18177194530397035904⟩, ⟨-7041513676854374856, -6523969357939491816⟩]
def cos108 : Fin 3 → ScaledInterval := ![⟨-12013230983152929839, -11761627961507799988⟩, ⟨4275210881049191316, 4789667814956887684⟩, ⟨17059713595543628701, 17245883197784872825⟩]
def winding108 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect108 : Fin 3 → Bool := ![true, false, false]
def field108 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin108 i).toRational 18446744073709551616)
  (fun i => (cos108 i).toRational 18446744073709551616)
theorem sin108_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube108 i) (winding108 i) (reflect108 i)).Included
      ((sin108 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube108 i) (winding108 i)
    (reflect108 i) (sin108 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos108_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube108 i) (winding108 i) (reflect108 i)).Included
      ((cos108 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube108 i) (winding108 i)
    (reflect108 i) (cos108 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed108 {ξ : Fin 2 → ℝ} {x : Space} (hx : state108.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step108.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step108 step108_accepted
    tangent108_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube108 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin108_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding108 i) (reflect108 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos108_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding108 i) (reflect108 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field108 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field108).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
