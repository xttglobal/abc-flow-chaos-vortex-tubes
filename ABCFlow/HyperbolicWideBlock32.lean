/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock31
import ABCFlow.HyperbolicHalf.Step126
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state126 : Doubleton 2 := {HyperbolicHalf.state126 with
  parameters := wideParameters
  remainderBox := ![⟨(-5248232061515 : ℚ) / 36028797018963968, (5248232061515 : ℚ) / 36028797018963968⟩, ⟨(-93537916999261 : ℚ) / 576460752303423488, (93537916999261 : ℚ) / 576460752303423488⟩, ⟨(-1952455725709 : ℚ) / 576460752303423488, (1952455725709 : ℚ) / 576460752303423488⟩]}
def step125 : DoubletonEndpoint 2 := {HyperbolicHalf.step125 with
  input := state125
  output := state126}
theorem step125_valid : step125.Valid := by
  refine ⟨HyperbolicHalf.step125_accepted.2.1.1,?_,
    HyperbolicHalf.step125_accepted.2.1.2.2.1,
    HyperbolicHalf.step125_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step125_accepted : step125.Accepted :=
  ⟨HyperbolicHalf.step125_accepted.1,step125_valid,HyperbolicHalf.step125_accepted.2.2⟩
def tangent125 : DoubletonTangent 2 where
  step := step125
  inputBox := ![⟨(973183608761386081 : ℚ) / 576460752303423488, (3982268865538870539 : ℚ) / 1152921504606846976⟩, ⟨(761197802771595303 : ℚ) / 288230376151711744, (5353507875082137057 : ℚ) / 1152921504606846976⟩, ⟨(-4979141186288969 : ℚ) / 144115188075855872, (3515233639426201 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1679387096230261371 : ℚ) / 1152921504606846976, (3871285578945979609 : ℚ) / 1152921504606846976⟩, ⟨(3217403806397555877 : ℚ) / 1152921504606846976, (2832240548346984837 : ℚ) / 576460752303423488⟩, ⟨(-38703297885631079 : ℚ) / 1152921504606846976, (3689828029081445 : ℚ) / 288230376151711744⟩]
  transfer := HyperbolicHalf.transfer125
  offsetRadius := (1250284087410441 : ℚ) / 576460752303423488
  inputRadius := (9256345045968387429 : ℚ) / 1152921504606846976
theorem tangent125_valid : tangent125.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer125_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube125 : JetChecker.Box := ![⟨(-2851180042887664908332181 : ℚ) / 1208925819614629174706176, (-2836546945361921921649241 : ℚ) / 1208925819614629174706176⟩, ⟨(472707498378182749096325 : ℚ) / 302231454903657293676544, (240395996408839708520805 : ℚ) / 151115727451828646838272⟩, ⟨(7521720036456195122218067 : ℚ) / 1208925819614629174706176, (3777363389290357014071829 : ℚ) / 604462909807314587353088⟩]
def sin125 : Fin 3 → ScaledInterval := ![⟨-13241377506758498325, -12944872239152869383⟩, ⟨17829361512277362217, 19060014577667729836⟩, ⟨-1131850541115391726, -627618575336279311⟩]
def cos125 : Fin 3 → ScaledInterval := ![⟨-13091388070307153013, -12896300112436282727⟩, ⟨-686101156022861533, 441290086053495798⟩, ⟨18412013763842577166, 18436053969512747249⟩]
def winding125 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect125 : Fin 3 → Bool := ![true, true, false]
def field125 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin125 i).toRational 18446744073709551616)
  (fun i => (cos125 i).toRational 18446744073709551616)
theorem sin125_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube125 i) (winding125 i) (reflect125 i)).Included
      ((sin125 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube125 i) (winding125 i)
    (reflect125 i) (sin125 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos125_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube125 i) (winding125 i) (reflect125 i)).Included
      ((cos125 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube125 i) (winding125 i)
    (reflect125 i) (cos125 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed125 {ξ : Fin 2 → ℝ} {x : Space} (hx : state125.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step125.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step125 step125_accepted
    tangent125_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube125 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin125_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding125 i) (reflect125 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos125_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding125 i) (reflect125 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field125 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field125).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
def state127 : Doubleton 2 := {HyperbolicHalf.state127 with
  parameters := wideParameters
  remainderBox := ![⟨(-88096037875249 : ℚ) / 576460752303423488, (88096037875249 : ℚ) / 576460752303423488⟩, ⟨(-96865232845627 : ℚ) / 576460752303423488, (96865232845627 : ℚ) / 576460752303423488⟩, ⟨(-3873095109005 : ℚ) / 1152921504606846976, (3873095109005 : ℚ) / 1152921504606846976⟩]}
def step126 : DoubletonEndpoint 2 := {HyperbolicHalf.step126 with
  input := state126
  output := state127}
theorem step126_valid : step126.Valid := by
  refine ⟨HyperbolicHalf.step126_accepted.2.1.1,?_,
    HyperbolicHalf.step126_accepted.2.1.2.2.1,
    HyperbolicHalf.step126_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step126_accepted : step126.Accepted :=
  ⟨HyperbolicHalf.step126_accepted.1,step126_valid,HyperbolicHalf.step126_accepted.2.2⟩
def tangent126 : DoubletonTangent 2 where
  step := step126
  inputBox := ![⟨(1679387096230261371 : ℚ) / 1152921504606846976, (3871285578945979609 : ℚ) / 1152921504606846976⟩, ⟨(3217403806397555877 : ℚ) / 1152921504606846976, (2832240548346984837 : ℚ) / 576460752303423488⟩, ⟨(-38703297885631079 : ℚ) / 1152921504606846976, (3689828029081445 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(744727575894184807 : ℚ) / 576460752303423488, (3789528347200035747 : ℚ) / 1152921504606846976⟩, ⟨(1663107634148516057 : ℚ) / 576460752303423488, (2930322479200583109 : ℚ) / 576460752303423488⟩, ⟨(-19018929754979767 : ℚ) / 576460752303423488, (15155278796050975 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer126
  offsetRadius := (2590985317799087 : ℚ) / 1152921504606846976
  inputRadius := (9630033720131003247 : ℚ) / 1152921504606846976
theorem tangent126_valid : tangent126.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer126_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube126 : JetChecker.Box := ![⟨(-2853901185988599860513527 : ℚ) / 1208925819614629174706176, (-355059758375097830543851 : ℚ) / 151115727451828646838272⟩, ⟨(478121128911809949795743 : ℚ) / 302231454903657293676544, (121068626699081985606309 : ℚ) / 75557863725914323419136⟩, ⟨(1885978745441440650783839 : ℚ) / 302231454903657293676544, (1892172999720561841026511 : ℚ) / 302231454903657293676544⟩]
def sin126 : Fin 3 → ScaledInterval := ![⟨-13193111303635099374, -12921615001523454034⟩, ⟨17979507228556020860, 18903658691719358414⟩, ⟨-793268872834831191, -414992112424465162⟩]
def cos126 : Fin 3 → ScaledInterval := ![⟨-13118960345346415373, -12940751599863421877⟩, ⟨-816051407032666403, 28339758939525222⟩, ⟨18429686217110644888, 18442073209474184117⟩]
def winding126 : Fin 3 → ℤ := ![-1, 0, 1]
def reflect126 : Fin 3 → Bool := ![true, true, false]
def field126 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin126 i).toRational 18446744073709551616)
  (fun i => (cos126 i).toRational 18446744073709551616)
theorem sin126_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube126 i) (winding126 i) (reflect126 i)).Included
      ((sin126 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube126 i) (winding126 i)
    (reflect126 i) (sin126 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos126_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube126 i) (winding126 i) (reflect126 i)).Included
      ((cos126 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube126 i) (winding126 i)
    (reflect126 i) (cos126 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed126 {ξ : Fin 2 → ℝ} {x : Space} (hx : state126.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step126.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step126 step126_accepted
    tangent126_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube126 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin126_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding126 i) (reflect126 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos126_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding126 i) (reflect126 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field126 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field126).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
