/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock4
import ABCFlow.HyperbolicHalf.Step20
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state18 : Doubleton 2 := {HyperbolicHalf.state18 with
  parameters := wideParameters
  remainderBox := ![⟨(-232774632639 : ℚ) / 576460752303423488, (232774632639 : ℚ) / 576460752303423488⟩, ⟨(-346655391487 : ℚ) / 1152921504606846976, (346655391487 : ℚ) / 1152921504606846976⟩, ⟨(-198581050937 : ℚ) / 1152921504606846976, (198581050937 : ℚ) / 1152921504606846976⟩]}
def step17 : DoubletonEndpoint 2 := {HyperbolicHalf.step17 with
  input := state17
  output := state18}
theorem step17_valid : step17.Valid := by
  refine ⟨HyperbolicHalf.step17_accepted.2.1.1,?_,
    HyperbolicHalf.step17_accepted.2.1.2.2.1,
    HyperbolicHalf.step17_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step17_accepted : step17.Accepted :=
  ⟨HyperbolicHalf.step17_accepted.1,step17_valid,HyperbolicHalf.step17_accepted.2.2⟩
def tangent17 : DoubletonTangent 2 where
  step := step17
  inputBox := ![⟨(667224149086635883 : ℚ) / 1152921504606846976, (672404851239812153 : ℚ) / 1152921504606846976⟩, ⟨(1670293642141268119 : ℚ) / 1152921504606846976, (1674289056463927853 : ℚ) / 1152921504606846976⟩, ⟨(-543188429365045553 : ℚ) / 1152921504606846976, (-4224818348163211 : ℚ) / 9007199254740992⟩]
  outputBox := ![⟨(365646050967826093 : ℚ) / 576460752303423488, (737223372372618617 : ℚ) / 1152921504606846976⟩, ⟨(854702620054486949 : ℚ) / 576460752303423488, (1713822027325708881 : ℚ) / 1152921504606846976⟩, ⟨(-503394032077036681 : ℚ) / 1152921504606846976, (-500863389251149467 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer17
  offsetRadius := (753608365019065 : ℚ) / 1152921504606846976
  inputRadius := (2402489237326843897 : ℚ) / 1152921504606846976
theorem tangent17_valid : tangent17.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer17_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube17 : JetChecker.Box := ![⟨(1228389262721294380159737 : ℚ) / 1208925819614629174706176, (1236486677681776612412555 : ℚ) / 1208925819614629174706176⟩, ⟨(846703900117023659310585 : ℚ) / 302231454903657293676544, (1727189157889661438193095 : ℚ) / 604462909807314587353088⟩, ⟨(1925629941398021920473747 : ℚ) / 1208925819614629174706176, (1995453525954900980252479 : ℚ) / 1208925819614629174706176⟩]
def sin17 : Fin 3 → ScaledInterval := ![⟨15616447212908923988, 15809965879460288720⟩, ⟨5121880138560960801, 6203577826838568191⟩, ⟨17139026303599680687, 19691268912656211233⟩]
def cos17 : Fin 3 → ScaledInterval := ![⟨9588536241750365806, 9737476322120783715⟩, ⟨-17712054797840853309, -17384967003724497948⟩, ⟨-2098197058088710671, 220962237697127213⟩]
def winding17 : Fin 3 → ℤ := ![0, 0, 0]
def reflect17 : Fin 3 → Bool := ![false, true, true]
def field17 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin17 i).toRational 18446744073709551616)
  (fun i => (cos17 i).toRational 18446744073709551616)
theorem sin17_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube17 i) (winding17 i) (reflect17 i)).Included
      ((sin17 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube17 i) (winding17 i)
    (reflect17 i) (sin17 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos17_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube17 i) (winding17 i) (reflect17 i)).Included
      ((cos17 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube17 i) (winding17 i)
    (reflect17 i) (cos17 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed17 {ξ : Fin 2 → ℝ} {x : Space} (hx : state17.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step17.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step17 step17_accepted
    tangent17_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube17 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin17_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding17 i) (reflect17 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos17_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding17 i) (reflect17 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field17 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field17).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state19 : Doubleton 2 := {HyperbolicHalf.state19 with
  parameters := wideParameters
  remainderBox := ![⟨(-264595179979 : ℚ) / 576460752303423488, (264595179979 : ℚ) / 576460752303423488⟩, ⟨(-5923422073 : ℚ) / 18014398509481984, (5923422073 : ℚ) / 18014398509481984⟩, ⟨(-207747056055 : ℚ) / 1152921504606846976, (207747056055 : ℚ) / 1152921504606846976⟩]}
def step18 : DoubletonEndpoint 2 := {HyperbolicHalf.step18 with
  input := state18
  output := state19}
theorem step18_valid : step18.Valid := by
  refine ⟨HyperbolicHalf.step18_accepted.2.1.1,?_,
    HyperbolicHalf.step18_accepted.2.1.2.2.1,
    HyperbolicHalf.step18_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step18_accepted : step18.Accepted :=
  ⟨HyperbolicHalf.step18_accepted.1,step18_valid,HyperbolicHalf.step18_accepted.2.2⟩
def tangent18 : DoubletonTangent 2 where
  step := step18
  inputBox := ![⟨(365646050967826093 : ℚ) / 576460752303423488, (737223372372618617 : ℚ) / 1152921504606846976⟩, ⟨(854702620054486949 : ℚ) / 576460752303423488, (1713822027325708881 : ℚ) / 1152921504606846976⟩, ⟨(-503394032077036681 : ℚ) / 1152921504606846976, (-500863389251149467 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(393233546697289767 : ℚ) / 576460752303423488, (793209467168114813 : ℚ) / 1152921504606846976⟩, ⟨(1737927173464991637 : ℚ) / 1152921504606846976, (871378820237232119 : ℚ) / 576460752303423488⟩, ⟨(-233693526777007049 : ℚ) / 576460752303423488, (-464739370742778191 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer18
  offsetRadius := (380452869372101 : ℚ) / 576460752303423488
  inputRadius := (1213028946495899391 : ℚ) / 576460752303423488
theorem tangent18_valid : tangent18.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer18_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube18 : JetChecker.Box := ![⟨(1231949896340433318448907 : ℚ) / 1208925819614629174706176, (1238686543151889142802745 : ℚ) / 1208925819614629174706176⟩, ⟨(430925101485553066841805 : ℚ) / 151115727451828646838272, (877773060626477833579151 : ℚ) / 302231454903657293676544⟩, ⟨(1988490815946266108644013 : ℚ) / 1208925819614629174706176, (513609693774516046972853 : ℚ) / 302231454903657293676544⟩]
def sin18 : Fin 3 → ScaledInterval := ![⟨15655564332703854007, 15816857825612649608⟩, ⟨4302295448183876508, 5308233564449288739⟩, ⟨17193727488267559324, 19496900263729830692⟩]
def cos18 : Fin 3 → ScaledInterval := ![⟨9563411706671684918, 9687706307199938570⟩, ⟨-17932858214021723718, -17673642847237545073⟩, ⟨-2900962908374800394, -829310865013350124⟩]
def winding18 : Fin 3 → ℤ := ![0, 0, 0]
def reflect18 : Fin 3 → Bool := ![false, true, true]
def field18 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin18 i).toRational 18446744073709551616)
  (fun i => (cos18 i).toRational 18446744073709551616)
theorem sin18_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube18 i) (winding18 i) (reflect18 i)).Included
      ((sin18 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube18 i) (winding18 i)
    (reflect18 i) (sin18 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos18_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube18 i) (winding18 i) (reflect18 i)).Included
      ((cos18 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube18 i) (winding18 i)
    (reflect18 i) (cos18 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed18 {ξ : Fin 2 → ℝ} {x : Space} (hx : state18.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step18.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step18 step18_accepted
    tangent18_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube18 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin18_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding18 i) (reflect18 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos18_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding18 i) (reflect18 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field18 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field18).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state20 : Doubleton 2 := {HyperbolicHalf.state20 with
  parameters := wideParameters
  remainderBox := ![⟨(-300383174747 : ℚ) / 576460752303423488, (300383174747 : ℚ) / 576460752303423488⟩, ⟨(-205424974215 : ℚ) / 576460752303423488, (205424974215 : ℚ) / 576460752303423488⟩, ⟨(-108379257717 : ℚ) / 576460752303423488, (108379257717 : ℚ) / 576460752303423488⟩]}
def step19 : DoubletonEndpoint 2 := {HyperbolicHalf.step19 with
  input := state19
  output := state20}
theorem step19_valid : step19.Valid := by
  refine ⟨HyperbolicHalf.step19_accepted.2.1.1,?_,
    HyperbolicHalf.step19_accepted.2.1.2.2.1,
    HyperbolicHalf.step19_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step19_accepted : step19.Accepted :=
  ⟨HyperbolicHalf.step19_accepted.1,step19_valid,HyperbolicHalf.step19_accepted.2.2⟩
def tangent19 : DoubletonTangent 2 where
  step := step19
  inputBox := ![⟨(393233546697289767 : ℚ) / 576460752303423488, (793209467168114813 : ℚ) / 1152921504606846976⟩, ⟨(1737927173464991637 : ℚ) / 1152921504606846976, (871378820237232119 : ℚ) / 576460752303423488⟩, ⟨(-233693526777007049 : ℚ) / 576460752303423488, (-464739370742778191 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(208279705018997991 : ℚ) / 288230376151711744, (420386732942474731 : ℚ) / 576460752303423488⟩, ⟨(1757890057583434887 : ℚ) / 1152921504606846976, (1763125435633696133 : ℚ) / 1152921504606846976⟩, ⟨(-217396577867547917 : ℚ) / 576460752303423488, (-54003797205683795 : ℚ) / 144115188075855872⟩]
  transfer := HyperbolicHalf.transfer19
  offsetRadius := (766638402564249 : ℚ) / 1152921504606846976
  inputRadius := (152791138434799203 : ℚ) / 72057594037927936
theorem tangent19_valid : tangent19.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer19_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube19 : JetChecker.Box := ![⟨(308546122556912613389701 : ℚ) / 302231454903657293676544, (1239615445515056946446857 : ℚ) / 1208925819614629174706176⟩, ⟨(3504285944690294498661685 : ℚ) / 1208925819614629174706176, (3564300743583408693803587 : ℚ) / 1208925819614629174706176⟩, ⟨(2047690155279430982918259 : ℚ) / 1208925819614629174706176, (1054997833296088111243907 : ℚ) / 604462909807314587353088⟩]
def sin19 : Fin 3 → ScaledInterval := ![⟨15683731566870781858, 15813894441667056938⟩, ⟨3521214769887425467, 4458929511886873266⟩, ⟨17194164770395639257, 19279622809776451430⟩]
def cos19 : Fin 3 → ScaledInterval := ![⟨9554787655825376601, 9655161748523489506⟩, ⟨-18104887906326640046, -17903560175907692739⟩, ⟨-3661573338737668776, -1805477433104631003⟩]
def winding19 : Fin 3 → ℤ := ![0, 0, 0]
def reflect19 : Fin 3 → Bool := ![false, true, true]
def field19 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin19 i).toRational 18446744073709551616)
  (fun i => (cos19 i).toRational 18446744073709551616)
theorem sin19_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube19 i) (winding19 i) (reflect19 i)).Included
      ((sin19 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube19 i) (winding19 i)
    (reflect19 i) (sin19 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos19_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube19 i) (winding19 i) (reflect19 i)).Included
      ((cos19 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube19 i) (winding19 i)
    (reflect19 i) (cos19 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed19 {ξ : Fin 2 → ℝ} {x : Space} (hx : state19.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step19.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step19 step19_accepted
    tangent19_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube19 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin19_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding19 i) (reflect19 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos19_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding19 i) (reflect19 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field19 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field19).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state21 : Doubleton 2 := {HyperbolicHalf.state21 with
  parameters := wideParameters
  remainderBox := ![⟨(-340457861951 : ℚ) / 576460752303423488, (340457861951 : ℚ) / 576460752303423488⟩, ⟨(-441830065283 : ℚ) / 1152921504606846976, (441830065283 : ℚ) / 1152921504606846976⟩, ⟨(-225595849441 : ℚ) / 1152921504606846976, (225595849441 : ℚ) / 1152921504606846976⟩]}
def step20 : DoubletonEndpoint 2 := {HyperbolicHalf.step20 with
  input := state20
  output := state21}
theorem step20_valid : step20.Valid := by
  refine ⟨HyperbolicHalf.step20_accepted.2.1.1,?_,
    HyperbolicHalf.step20_accepted.2.1.2.2.1,
    HyperbolicHalf.step20_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step20_accepted : step20.Accepted :=
  ⟨HyperbolicHalf.step20_accepted.1,step20_valid,HyperbolicHalf.step20_accepted.2.2⟩
def tangent20 : DoubletonTangent 2 where
  step := step20
  inputBox := ![⟨(208279705018997991 : ℚ) / 288230376151711744, (420386732942474731 : ℚ) / 576460752303423488⟩, ⟨(1757890057583434887 : ℚ) / 1152921504606846976, (1763125435633696133 : ℚ) / 1152921504606846976⟩, ⟨(-217396577867547917 : ℚ) / 576460752303423488, (-54003797205683795 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(217994536144481925 : ℚ) / 288230376151711744, (440327190051722923 : ℚ) / 576460752303423488⟩, ⟨(442731701793229339 : ℚ) / 288230376151711744, (1776557333537801935 : ℚ) / 1152921504606846976⟩, ⟨(-202615493867252943 : ℚ) / 576460752303423488, (-402355305884496101 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer20
  offsetRadius := (385447957778119 : ℚ) / 576460752303423488
  inputRadius := (2458589966990874969 : ℚ) / 1152921504606846976
theorem tangent20_valid : tangent20.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer20_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube20 : JetChecker.Box := ![⟨(308788596995929393964357 : ℚ) / 302231454903657293676544, (309833965616869210031825 : ℚ) / 302231454903657293676544⟩, ⟨(1778832549689846488764477 : ℚ) / 604462909807314587353088, (225887056021869837130841 : ℚ) / 75557863725914323419136⟩, ⟨(1051734247277464073088425 : ℚ) / 604462909807314587353088, (1081184097210793846756039 : ℚ) / 604462909807314587353088⟩]
def sin20 : Fin 3 → ScaledInterval := ![⟨15701451438293312058, 15801690231928936434⟩, ⟨2779819661404223699, 3655744631019546905⟩, ⟨17149611884562170064, 19044511313431845252⟩]
def cos20 : Fin 3 → ScaledInterval := ![⟨9561832785466257022, 9639142752590261844⟩, ⟨-18234839947165834981, -18082774654126070970⟩, ⟨-4380462898550278975, -2712304065778970355⟩]
def winding20 : Fin 3 → ℤ := ![0, 0, 0]
def reflect20 : Fin 3 → Bool := ![false, true, true]
def field20 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin20 i).toRational 18446744073709551616)
  (fun i => (cos20 i).toRational 18446744073709551616)
theorem sin20_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube20 i) (winding20 i) (reflect20 i)).Included
      ((sin20 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube20 i) (winding20 i)
    (reflect20 i) (sin20 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos20_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube20 i) (winding20 i) (reflect20 i)).Included
      ((cos20 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube20 i) (winding20 i)
    (reflect20 i) (cos20 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed20 {ξ : Fin 2 → ℝ} {x : Space} (hx : state20.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step20.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step20 step20_accepted
    tangent20_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube20 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin20_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding20 i) (reflect20 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos20_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding20 i) (reflect20 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field20 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field20).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
