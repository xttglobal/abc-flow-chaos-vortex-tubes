/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock11
import ABCFlow.HyperbolicHalf.Step48
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state46 : Doubleton 2 := {HyperbolicHalf.state46 with
  parameters := wideParameters
  remainderBox := ![⟨(-1024451410873 : ℚ) / 144115188075855872, (1024451410873 : ℚ) / 144115188075855872⟩, ⟨(-104795851223 : ℚ) / 144115188075855872, (104795851223 : ℚ) / 144115188075855872⟩, ⟨(-98147392925 : ℚ) / 288230376151711744, (98147392925 : ℚ) / 288230376151711744⟩]}
def step45 : DoubletonEndpoint 2 := {HyperbolicHalf.step45 with
  input := state45
  output := state46}
theorem step45_valid : step45.Valid := by
  refine ⟨HyperbolicHalf.step45_accepted.2.1.1,?_,
    HyperbolicHalf.step45_accepted.2.1.2.2.1,
    HyperbolicHalf.step45_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step45_accepted : step45.Accepted :=
  ⟨HyperbolicHalf.step45_accepted.1,step45_valid,HyperbolicHalf.step45_accepted.2.2⟩
def tangent45 : DoubletonTangent 2 where
  step := step45
  inputBox := ![⟨(857494193075904545 : ℚ) / 576460752303423488, (1810928940103632253 : ℚ) / 1152921504606846976⟩, ⟨(599176569710109291 : ℚ) / 576460752303423488, (37776946059893955 : ℚ) / 36028797018963968⟩, ⟨(-99220187860553095 : ℚ) / 1152921504606846976, (-94344110363486379 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1821603752149240221 : ℚ) / 1152921504606846976, (1926153394632321025 : ℚ) / 1152921504606846976⟩, ⟨(580371605516478117 : ℚ) / 576460752303423488, (292867453814186407 : ℚ) / 288230376151711744⟩, ⟨(-94199789266008725 : ℚ) / 1152921504606846976, (-89164982438769593 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer45
  offsetRadius := (230572552219793 : ℚ) / 288230376151711744
  inputRadius := (92861192558234405 : ℚ) / 36028797018963968
theorem tangent45_valid : tangent45.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer45_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube45 : JetChecker.Box := ![⟨(113089382794022227420103 : ℚ) / 151115727451828646838272, (936570089181039712840355 : ℚ) / 1208925819614629174706176⟩, ⟨(1018666579421879738689219 : ℚ) / 302231454903657293676544, (1021675210112492755879315 : ℚ) / 302231454903657293676544⟩, ⟨(2996073624023340727689449 : ℚ) / 1208925819614629174706176, (3037097120126333470107883 : ℚ) / 1208925819614629174706176⟩]
def sin45 : Fin 3 → ScaledInterval := ![⟨12410809295771912027, 13044786856000318159⟩, ⟨-4369200723387672724, -4180522883227171850⟩, ⟨10727491161735430438, 11488859598070464515⟩]
def cos45 : Fin 3 → ScaledInterval := ![⟨13146647311801293512, 13553649366465172549⟩, ⟨-17966013705638741542, -17922674949863383850⟩, ⟨-14940570962319132362, -14507203608419206405⟩]
def winding45 : Fin 3 → ℤ := ![0, 0, 0]
def reflect45 : Fin 3 → Bool := ![false, true, true]
def field45 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin45 i).toRational 18446744073709551616)
  (fun i => (cos45 i).toRational 18446744073709551616)
theorem sin45_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube45 i) (winding45 i) (reflect45 i)).Included
      ((sin45 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube45 i) (winding45 i)
    (reflect45 i) (sin45 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos45_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube45 i) (winding45 i) (reflect45 i)).Included
      ((cos45 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube45 i) (winding45 i)
    (reflect45 i) (cos45 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed45 {ξ : Fin 2 → ℝ} {x : Space} (hx : state45.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step45.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step45 step45_accepted
    tangent45_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube45 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin45_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding45 i) (reflect45 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos45_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding45 i) (reflect45 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field45 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field45).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state47 : Doubleton 2 := {HyperbolicHalf.state47 with
  parameters := wideParameters
  remainderBox := ![⟨(-8926666062017 : ℚ) / 1152921504606846976, (8926666062017 : ℚ) / 1152921504606846976⟩, ⟨(-107293369579 : ℚ) / 144115188075855872, (107293369579 : ℚ) / 144115188075855872⟩, ⟨(-406983880605 : ℚ) / 1152921504606846976, (406983880605 : ℚ) / 1152921504606846976⟩]}
def step46 : DoubletonEndpoint 2 := {HyperbolicHalf.step46 with
  input := state46
  output := state47}
theorem step46_valid : step46.Valid := by
  refine ⟨HyperbolicHalf.step46_accepted.2.1.1,?_,
    HyperbolicHalf.step46_accepted.2.1.2.2.1,
    HyperbolicHalf.step46_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step46_accepted : step46.Accepted :=
  ⟨HyperbolicHalf.step46_accepted.1,step46_valid,HyperbolicHalf.step46_accepted.2.2⟩
def tangent46 : DoubletonTangent 2 where
  step := step46
  inputBox := ![⟨(1821603752149240221 : ℚ) / 1152921504606846976, (1926153394632321025 : ℚ) / 1152921504606846976⟩, ⟨(580371605516478117 : ℚ) / 576460752303423488, (292867453814186407 : ℚ) / 288230376151711744⟩, ⟨(-94199789266008725 : ℚ) / 1152921504606846976, (-89164982438769593 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(969520056858173667 : ℚ) / 576460752303423488, (2052921668148904021 : ℚ) / 1152921504606846976⟩, ⟨(561756991046515651 : ℚ) / 576460752303423488, (1134500272175427901 : ℚ) / 1152921504606846976⟩, ⟨(-89478770968583577 : ℚ) / 1152921504606846976, (-84257062086699423 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer46
  offsetRadius := (482239909595563 : ℚ) / 576460752303423488
  inputRadius := (3108114333840514253 : ℚ) / 1152921504606846976
theorem tangent46_valid : tangent46.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer46_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube46 : JetChecker.Box := ![⟨(437292020426138962531395 : ℚ) / 604462909807314587353088, (908671906847485503415107 : ℚ) / 1208925819614629174706176⟩, ⟨(4063683128995785841584499 : ℚ) / 1208925819614629174706176, (4078623167138656974397315 : ℚ) / 1208925819614629174706176⟩, ⟨(758285068946032036741021 : ℚ) / 302231454903657293676544, (3076154857741402908838441 : ℚ) / 1208925819614629174706176⟩]
def sin46 : Fin 3 → ScaledInterval := ![⟨12069519427901677320, 12737679203110681649⟩, ⟨-4250147655074829937, -4016333348097703976⟩, ⟨10246817048858159819, 11031229280184620912⟩]
def cos46 : Fin 3 → ScaledInterval := ![⟨13441886593745958264, 13861260414084546548⟩, ⟨-18003344936408341132, -17951387593067220374⟩, ⟨-15280794829842727220, -14851305356822683966⟩]
def winding46 : Fin 3 → ℤ := ![0, 0, 0]
def reflect46 : Fin 3 → Bool := ![false, true, true]
def field46 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin46 i).toRational 18446744073709551616)
  (fun i => (cos46 i).toRational 18446744073709551616)
theorem sin46_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube46 i) (winding46 i) (reflect46 i)).Included
      ((sin46 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube46 i) (winding46 i)
    (reflect46 i) (sin46 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos46_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube46 i) (winding46 i) (reflect46 i)).Included
      ((cos46 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube46 i) (winding46 i)
    (reflect46 i) (cos46 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed46 {ξ : Fin 2 → ℝ} {x : Space} (hx : state46.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step46.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step46 step46_accepted
    tangent46_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube46 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin46_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding46 i) (reflect46 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos46_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding46 i) (reflect46 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field46 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field46).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state48 : Doubleton 2 := {HyperbolicHalf.state48 with
  parameters := wideParameters
  remainderBox := ![⟨(-9718574239867 : ℚ) / 1152921504606846976, (9718574239867 : ℚ) / 1152921504606846976⟩, ⟨(-882333429707 : ℚ) / 1152921504606846976, (882333429707 : ℚ) / 1152921504606846976⟩, ⟨(-423971620887 : ℚ) / 1152921504606846976, (423971620887 : ℚ) / 1152921504606846976⟩]}
def step47 : DoubletonEndpoint 2 := {HyperbolicHalf.step47 with
  input := state47
  output := state48}
theorem step47_valid : step47.Valid := by
  refine ⟨HyperbolicHalf.step47_accepted.2.1.1,?_,
    HyperbolicHalf.step47_accepted.2.1.2.2.1,
    HyperbolicHalf.step47_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step47_accepted : step47.Accepted :=
  ⟨HyperbolicHalf.step47_accepted.1,step47_valid,HyperbolicHalf.step47_accepted.2.2⟩
def tangent47 : DoubletonTangent 2 where
  step := step47
  inputBox := ![⟨(969520056858173667 : ℚ) / 576460752303423488, (2052921668148904021 : ℚ) / 1152921504606846976⟩, ⟨(561756991046515651 : ℚ) / 576460752303423488, (1134500272175427901 : ℚ) / 1152921504606846976⟩, ⟨(-89478770968583577 : ℚ) / 1152921504606846976, (-84257062086699423 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2067831789882236357 : ℚ) / 1152921504606846976, (547955718532752383 : ℚ) / 288230376151711744⟩, ⟨(1086741210652544969 : ℚ) / 1152921504606846976, (1098039063494859887 : ℚ) / 1152921504606846976⟩, ⟨(-85039735481469917 : ℚ) / 1152921504606846976, (-19899386660116873 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer47
  offsetRadius := (506650937451675 : ℚ) / 576460752303423488
  inputRadius := (816729606180026517 : ℚ) / 288230376151711744
theorem tangent47_valid : tangent47.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer47_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube47 : JetChecker.Box := ![⟨(421103228212728752507447 : ℚ) / 604462909807314587353088, (878731753629353151861309 : ℚ) / 1208925819614629174706176⟩, ⟨(4049821776730214111434871 : ℚ) / 1208925819614629174706176, (2033915424153071620841461 : ℚ) / 604462909807314587353088⟩, ⟨(3072007145072982370200573 : ℚ) / 1208925819614629174706176, (1558633843014131069317461 : ℚ) / 604462909807314587353088⟩]
def sin47 : Fin 3 → ScaledInterval := ![⟨11695188326882970553, 12399782595904342251⟩, ⟨-4090299128159309113, -3809077053963132000⟩, ⟨9729317719067463531, 10540191820516748965⟩]
def cos47 : Fin 3 → ScaledInterval := ![⟨13750960066070147135, 14182017734373660513⟩, ⟨-18048299891782812453, -17988539756398508442⟩, ⟨-15621837663204179889, -15196980435249649281⟩]
def winding47 : Fin 3 → ℤ := ![0, 0, 0]
def reflect47 : Fin 3 → Bool := ![false, true, true]
def field47 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin47 i).toRational 18446744073709551616)
  (fun i => (cos47 i).toRational 18446744073709551616)
theorem sin47_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube47 i) (winding47 i) (reflect47 i)).Included
      ((sin47 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube47 i) (winding47 i)
    (reflect47 i) (sin47 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos47_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube47 i) (winding47 i) (reflect47 i)).Included
      ((cos47 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube47 i) (winding47 i)
    (reflect47 i) (cos47 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed47 {ξ : Fin 2 → ℝ} {x : Space} (hx : state47.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step47.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step47 step47_accepted
    tangent47_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube47 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin47_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding47 i) (reflect47 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos47_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding47 i) (reflect47 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field47 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field47).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state49 : Doubleton 2 := {HyperbolicHalf.state49 with
  parameters := wideParameters
  remainderBox := ![⟨(-1321956394621 : ℚ) / 144115188075855872, (1321956394621 : ℚ) / 144115188075855872⟩, ⟨(-911159809587 : ℚ) / 1152921504606846976, (911159809587 : ℚ) / 1152921504606846976⟩, ⟨(-443988152821 : ℚ) / 1152921504606846976, (443988152821 : ℚ) / 1152921504606846976⟩]}
def step48 : DoubletonEndpoint 2 := {HyperbolicHalf.step48 with
  input := state48
  output := state49}
theorem step48_valid : step48.Valid := by
  refine ⟨HyperbolicHalf.step48_accepted.2.1.1,?_,
    HyperbolicHalf.step48_accepted.2.1.2.2.1,
    HyperbolicHalf.step48_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step48_accepted : step48.Accepted :=
  ⟨HyperbolicHalf.step48_accepted.1,step48_valid,HyperbolicHalf.step48_accepted.2.2⟩
def tangent48 : DoubletonTangent 2 where
  step := step48
  inputBox := ![⟨(2067831789882236357 : ℚ) / 1152921504606846976, (547955718532752383 : ℚ) / 288230376151711744⟩, ⟨(1086741210652544969 : ℚ) / 1152921504606846976, (1098039063494859887 : ℚ) / 1152921504606846976⟩, ⟨(-85039735481469917 : ℚ) / 1152921504606846976, (-19899386660116873 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(2208477043313157037 : ℚ) / 1152921504606846976, (2343410686448993581 : ℚ) / 1152921504606846976⟩, ⟨(1050480910942217603 : ℚ) / 1152921504606846976, (531076558014981499 : ℚ) / 576460752303423488⟩, ⟨(-80866330402701579 : ℚ) / 1152921504606846976, (-75164340962349017 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer48
  offsetRadius := (1069054736879129 : ℚ) / 1152921504606846976
  inputRadius := (1724400724339539095 : ℚ) / 576460752303423488
theorem tangent48_valid : tangent48.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer48_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube48 : JetChecker.Box := ![⟨(403695781656385367117075 : ℚ) / 604462909807314587353088, (211643371159590276293993 : ℚ) / 302231454903657293676544⟩, ⟨(4032935062717856099895593 : ℚ) / 1208925819614629174706176, (4054188811602906627996185 : ℚ) / 1208925819614629174706176⟩, ⟨(1556450328424742140142123 : ℚ) / 604462909807314587353088, (3160671636964756553645929 : ℚ) / 1208925819614629174706176⟩]
def sin48 : Fin 3 → ScaledInterval := ![⟨11284185762223935364, 12027511958281755069⟩, ⟨-3887344412925781113, -3556317692626201678⟩, ⟨9170900452347959580, 10011639384743614726⟩]
def cos48 : Fin 3 → ScaledInterval := ![⟨14073725928991648440, 14515376914759254100⟩, ⟨-18099826804560213524, -18033484559939746476⟩, ⟨-15962429100390988857, -15543576155667882959⟩]
def winding48 : Fin 3 → ℤ := ![0, 0, 0]
def reflect48 : Fin 3 → Bool := ![false, true, true]
def field48 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin48 i).toRational 18446744073709551616)
  (fun i => (cos48 i).toRational 18446744073709551616)
theorem sin48_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube48 i) (winding48 i) (reflect48 i)).Included
      ((sin48 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube48 i) (winding48 i)
    (reflect48 i) (sin48 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos48_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube48 i) (winding48 i) (reflect48 i)).Included
      ((cos48 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube48 i) (winding48 i)
    (reflect48 i) (cos48 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed48 {ξ : Fin 2 → ℝ} {x : Space} (hx : state48.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step48.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step48 step48_accepted
    tangent48_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube48 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin48_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding48 i) (reflect48 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos48_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding48 i) (reflect48 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field48 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field48).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
