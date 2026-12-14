/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock30
import ABCFlow.HyperbolicHalf.Step124
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state122 : Doubleton 2 := {HyperbolicHalf.state122 with
  parameters := wideParameters
  remainderBox := ![⟨(-128368506042715 : ℚ) / 1152921504606846976, (128368506042715 : ℚ) / 1152921504606846976⟩, ⟨(-73320664561411 : ℚ) / 576460752303423488, (73320664561411 : ℚ) / 576460752303423488⟩, ⟨(-2131267696465 : ℚ) / 576460752303423488, (2131267696465 : ℚ) / 576460752303423488⟩]}
def step121 : DoubletonEndpoint 2 := {HyperbolicHalf.step121 with
  input := state121
  output := state122}
theorem step121_valid : step121.Valid := by
  refine ⟨HyperbolicHalf.step121_accepted.2.1.1,?_,
    HyperbolicHalf.step121_accepted.2.1.2.2.1,
    HyperbolicHalf.step121_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step121_accepted : step121.Accepted :=
  ⟨HyperbolicHalf.step121_accepted.1,step121_valid,HyperbolicHalf.step121_accepted.2.2⟩
def tangent121 : DoubletonTangent 2 where
  step := step121
  inputBox := ![⟨(1327547566913899337 : ℚ) / 576460752303423488, (4234635176461974783 : ℚ) / 1152921504606846976⟩, ⟨(2399731866321404569 : ℚ) / 1152921504606846976, (4195588727549389057 : ℚ) / 1152921504606846976⟩, ⟨(-183974567418097 : ℚ) / 4503599627370496, (755219201402495 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(2522116444879166579 : ℚ) / 1152921504606846976, (2097583660444762619 : ℚ) / 576460752303423488⟩, ⟨(1276239454232170523 : ℚ) / 576460752303423488, (4469212490696989527 : ℚ) / 1152921504606846976⟩, ⟨(-22419028690527257 : ℚ) / 576460752303423488, (12469858438901019 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer121
  offsetRadius := (1104410869609097 : ℚ) / 576460752303423488
  inputRadius := (2010440642480013193 : ℚ) / 288230376151711744
theorem tangent121_valid : tangent121.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer121_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube121 : JetChecker.Box := ![⟨(-1416926421019914915466993 : ℚ) / 604462909807314587353088, (-2820006174179361855783741 : ℚ) / 1208925819614629174706176⟩, ⟨(903491086846029954453869 : ℚ) / 604462909807314587353088, (918438362962849653910883 : ℚ) / 604462909807314587353088⟩, ⟨(3715719718843154168331391 : ℚ) / 604462909807314587353088, (7463754473289319082588761 : ℚ) / 1208925819614629174706176⟩]
def sin121 : Fin 3 → ScaledInterval := ![⟨-13415462378108989695, -13132279002313404800⟩, ⟨17867897511986036570, 18947876312164706104⟩, ⟨-2505535848066804909, -2008717657519111668⟩]
def cos121 : Fin 3 → ScaledInterval := ![⟨-12903474154543770490, -12714922655201883258⟩, ⟨685299736640529090, 1664210624175898109⟩, ⟨18276151074136121413, 18336795561780152287⟩]
def winding121 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect121 : Fin 3 → Bool := ![true, false, false]
def field121 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin121 i).toRational 18446744073709551616)
  (fun i => (cos121 i).toRational 18446744073709551616)
theorem sin121_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube121 i) (winding121 i) (reflect121 i)).Included
      ((sin121 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube121 i) (winding121 i)
    (reflect121 i) (sin121 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos121_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube121 i) (winding121 i) (reflect121 i)).Included
      ((cos121 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube121 i) (winding121 i)
    (reflect121 i) (cos121 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed121 {ξ : Fin 2 → ℝ} {x : Space} (hx : state121.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step121.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step121 step121_accepted
    tangent121_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube121 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin121_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding121 i) (reflect121 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos121_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding121 i) (reflect121 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field121 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field121).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state123 : Doubleton 2 := {HyperbolicHalf.state123 with
  parameters := wideParameters
  remainderBox := ![⟨(-17055759653231 : ℚ) / 144115188075855872, (17055759653231 : ℚ) / 144115188075855872⟩, ⟨(-78129040894537 : ℚ) / 576460752303423488, (78129040894537 : ℚ) / 576460752303423488⟩, ⟨(-4134672144699 : ℚ) / 1152921504606846976, (4134672144699 : ℚ) / 1152921504606846976⟩]}
def step122 : DoubletonEndpoint 2 := {HyperbolicHalf.step122 with
  input := state122
  output := state123}
theorem step122_valid : step122.Valid := by
  refine ⟨HyperbolicHalf.step122_accepted.2.1.1,?_,
    HyperbolicHalf.step122_accepted.2.1.2.2.1,
    HyperbolicHalf.step122_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step122_accepted : step122.Accepted :=
  ⟨HyperbolicHalf.step122_accepted.1,step122_valid,HyperbolicHalf.step122_accepted.2.2⟩
def tangent122 : DoubletonTangent 2 where
  step := step122
  inputBox := ![⟨(2522116444879166579 : ℚ) / 1152921504606846976, (2097583660444762619 : ℚ) / 576460752303423488⟩, ⟨(1276239454232170523 : ℚ) / 576460752303423488, (4469212490696989527 : ℚ) / 1152921504606846976⟩, ⟨(-22419028690527257 : ℚ) / 576460752303423488, (12469858438901019 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2362593622574023851 : ℚ) / 1152921504606846976, (129422195632804917 : ℚ) / 36028797018963968⟩, ⟨(2711313591033404773 : ℚ) / 1152921504606846976, (1188527925019007691 : ℚ) / 288230376151711744⟩, ⟨(-21443575484927725 : ℚ) / 576460752303423488, (3231059842681169 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer122
  offsetRadius := (2272985252341031 : ℚ) / 1152921504606846976
  inputRadius := (4154655292588492959 : ℚ) / 576460752303423488
theorem tangent122_valid : tangent122.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer122_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube122 : JetChecker.Box := ![⟨(-709570465345998276638011 : ℚ) / 302231454903657293676544, (-706079253893932507427469 : ℚ) / 302231454903657293676544⟩, ⟨(228433333492131963931181 : ℚ) / 151115727451828646838272, (1857981294424845772539021 : ℚ) / 1208925819614629174706176⟩, ⟨(232944788912531753540659 : ℚ) / 37778931862957161709568, (7486707426542967023400975 : ℚ) / 1208925819614629174706176⟩]
def sin122 : Fin 3 → ScaledInterval := ![⟨-13369936060988856205, -13085021270939010192⟩, ⟨17865444439556887235, 18985176678824106275⟩, ⟨-2159476286936194409, -1661274981671119211⟩]
def cos122 : Fin 3 → ScaledInterval := ![⟨-12951657166978788724, -12762527534074450363⟩, ⟨348799670356924028, 1367126870099092405⟩, ⟨18320130166156357922, 18371637376548843826⟩]
def winding122 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect122 : Fin 3 → Bool := ![true, false, false]
def field122 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin122 i).toRational 18446744073709551616)
  (fun i => (cos122 i).toRational 18446744073709551616)
theorem sin122_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube122 i) (winding122 i) (reflect122 i)).Included
      ((sin122 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube122 i) (winding122 i)
    (reflect122 i) (sin122 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos122_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube122 i) (winding122 i) (reflect122 i)).Included
      ((cos122 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube122 i) (winding122 i)
    (reflect122 i) (cos122 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed122 {ξ : Fin 2 → ℝ} {x : Space} (hx : state122.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step122.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step122 step122_accepted
    tangent122_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube122 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin122_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding122 i) (reflect122 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos122_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding122 i) (reflect122 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field122 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field122).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state124 : Doubleton 2 := {HyperbolicHalf.state124 with
  parameters := wideParameters
  remainderBox := ![⟨(-72807427939367 : ℚ) / 576460752303423488, (72807427939367 : ℚ) / 576460752303423488⟩, ⟨(-10389850541835 : ℚ) / 72057594037927936, (10389850541835 : ℚ) / 72057594037927936⟩, ⟨(-2016480664141 : ℚ) / 576460752303423488, (2016480664141 : ℚ) / 576460752303423488⟩]}
def step123 : DoubletonEndpoint 2 := {HyperbolicHalf.step123 with
  input := state123
  output := state124}
theorem step123_valid : step123.Valid := by
  refine ⟨HyperbolicHalf.step123_accepted.2.1.1,?_,
    HyperbolicHalf.step123_accepted.2.1.2.2.1,
    HyperbolicHalf.step123_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step123_accepted : step123.Accepted :=
  ⟨HyperbolicHalf.step123_accepted.1,step123_valid,HyperbolicHalf.step123_accepted.2.2⟩
def tangent123 : DoubletonTangent 2 where
  step := step123
  inputBox := ![⟨(2362593622574023851 : ℚ) / 1152921504606846976, (129422195632804917 : ℚ) / 36028797018963968⟩, ⟨(2711313591033404773 : ℚ) / 1152921504606846976, (1188527925019007691 : ℚ) / 288230376151711744⟩, ⟨(-21443575484927725 : ℚ) / 576460752303423488, (3231059842681169 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1086142989562963249 : ℚ) / 576460752303423488, (4071394260571509661 : ℚ) / 1152921504606846976⟩, ⟨(2875696274993833801 : ℚ) / 1152921504606846976, (5049358788854350953 : ℚ) / 1152921504606846976⟩, ⟨(-41224075662425381 : ℚ) / 1152921504606846976, (1681527157638113 : ℚ) / 144115188075855872⟩]
  transfer := HyperbolicHalf.transfer123
  offsetRadius := (2342462079103845 : ℚ) / 1152921504606846976
  inputRadius := (8599041582896169237 : ℚ) / 1152921504606846976
theorem tangent123_valid : tangent123.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer123_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube123 : JetChecker.Box := ![⟨(-2842627240855001983644991 : ℚ) / 1208925819614629174706176, (-1414246818359332520355955 : ℚ) / 604462909807314587353088⟩, ⟨(231036430951620520628671 : ℚ) / 151115727451828646838272, (1879416762728397380373817 : ℚ) / 1208925819614629174706176⟩, ⟨(1869222547843615910353717 : ℚ) / 302231454903657293676544, (7509532140907012691901707 : ℚ) / 1208925819614629174706176⟩]
def sin123 : Fin 3 → ScaledInterval := ![⟨-13325917432083662734, -13038232422734676850⟩, ⟨17857195420430866182, 19017668438792442605⟩, ⟨-1814901231812464591, -1315011314483760802⟩]
def cos123 : Fin 3 → ScaledInterval := ![⟨-12998828970382438917, -12808428936728653065⟩, ⟨6386104446523788, 1065216721181661802⟩, ⟨18357373438649338214, 18399735396048164399⟩]
def winding123 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect123 : Fin 3 → Bool := ![true, false, false]
def field123 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin123 i).toRational 18446744073709551616)
  (fun i => (cos123 i).toRational 18446744073709551616)
theorem sin123_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube123 i) (winding123 i) (reflect123 i)).Included
      ((sin123 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube123 i) (winding123 i)
    (reflect123 i) (sin123 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos123_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube123 i) (winding123 i) (reflect123 i)).Included
      ((cos123 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube123 i) (winding123 i)
    (reflect123 i) (cos123 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed123 {ξ : Fin 2 → ℝ} {x : Space} (hx : state123.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step123.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step123 step123_accepted
    tangent123_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube123 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin123_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding123 i) (reflect123 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos123_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding123 i) (reflect123 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field123 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field123).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state125 : Doubleton 2 := {HyperbolicHalf.state125 with
  parameters := wideParameters
  remainderBox := ![⟨(-78024002178615 : ℚ) / 576460752303423488, (78024002178615 : ℚ) / 576460752303423488⟩, ⟨(-176532840277297 : ℚ) / 1152921504606846976, (176532840277297 : ℚ) / 1152921504606846976⟩, ⟨(-123641118779 : ℚ) / 36028797018963968, (123641118779 : ℚ) / 36028797018963968⟩]}
def step124 : DoubletonEndpoint 2 := {HyperbolicHalf.step124 with
  input := state124
  output := state125}
theorem step124_valid : step124.Valid := by
  refine ⟨HyperbolicHalf.step124_accepted.2.1.1,?_,
    HyperbolicHalf.step124_accepted.2.1.2.2.1,
    HyperbolicHalf.step124_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step124_accepted : step124.Accepted :=
  ⟨HyperbolicHalf.step124_accepted.1,step124_valid,HyperbolicHalf.step124_accepted.2.2⟩
def tangent124 : DoubletonTangent 2 where
  step := step124
  inputBox := ![⟨(1086142989562963249 : ℚ) / 576460752303423488, (4071394260571509661 : ℚ) / 1152921504606846976⟩, ⟨(2875696274993833801 : ℚ) / 1152921504606846976, (5049358788854350953 : ℚ) / 1152921504606846976⟩, ⟨(-41224075662425381 : ℚ) / 1152921504606846976, (1681527157638113 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(973183608761386081 : ℚ) / 576460752303423488, (3982268865538870539 : ℚ) / 1152921504606846976⟩, ⟨(761197802771595303 : ℚ) / 288230376151711744, (5353507875082137057 : ℚ) / 1152921504606846976⟩, ⟨(-4979141186288969 : ℚ) / 144115188075855872, (3515233639426201 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer124
  offsetRadius := (2418036728931177 : ℚ) / 1152921504606846976
  inputRadius := (4456864124594275479 : ℚ) / 576460752303423488
theorem tangent124_valid : tangent124.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer124_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube124 : JetChecker.Box := ![⟨(-355864662638591879756495 : ℚ) / 151115727451828646838272, (-177035120339911972952929 : ℚ) / 75557863725914323419136⟩, ⟨(116838950895616356917421 : ℚ) / 75557863725914323419136, (1901154596181129823219075 : ℚ) / 1208925819614629174706176⟩, ⟨(937424068528941658777483 : ℚ) / 151115727451828646838272, (470763225766069014783139 : ℚ) / 75557863725914323419136⟩]
def sin124 : Fin 3 → ScaledInterval := ![⟨-13283148366241399662, -12991615998709229335⟩, ⟨17842774872161120614, 19045171793128052802⟩, ⟨-1472213211303363483, -970318930336762287⟩]
def cos124 : Fin 3 → ScaledInterval := ![⟨-13045303647833549104, -12852924956018897381⟩, ⟨-341468497251590620, 759127813540356629⟩, ⟨18387966326579668278, 18421173028201078225⟩]
def winding124 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect124 : Fin 3 → Bool := ![true, false, false]
def field124 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin124 i).toRational 18446744073709551616)
  (fun i => (cos124 i).toRational 18446744073709551616)
theorem sin124_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube124 i) (winding124 i) (reflect124 i)).Included
      ((sin124 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube124 i) (winding124 i)
    (reflect124 i) (sin124 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos124_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube124 i) (winding124 i) (reflect124 i)).Included
      ((cos124 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube124 i) (winding124 i)
    (reflect124 i) (cos124 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed124 {ξ : Fin 2 → ℝ} {x : Space} (hx : state124.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step124.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step124 step124_accepted
    tangent124_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube124 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin124_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding124 i) (reflect124 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos124_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding124 i) (reflect124 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field124 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field124).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
