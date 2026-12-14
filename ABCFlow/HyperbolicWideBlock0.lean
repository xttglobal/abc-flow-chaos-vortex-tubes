/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideSource
import ABCFlow.HyperbolicHalf.Step0
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def state1 : Doubleton 2 := {HyperbolicHalf.state1 with
  parameters := wideParameters
  remainderBox := ![⟨(-4746162745 : ℚ) / 576460752303423488, (4746162745 : ℚ) / 576460752303423488⟩, ⟨(-2296408753 : ℚ) / 288230376151711744, (2296408753 : ℚ) / 288230376151711744⟩, ⟨(-4588543649 : ℚ) / 576460752303423488, (4588543649 : ℚ) / 576460752303423488⟩]}
def step0 : DoubletonEndpoint 2 := {HyperbolicHalf.step0 with
  input := state0
  output := state1}
theorem step0_valid : step0.Valid := by
  refine ⟨HyperbolicHalf.step0_accepted.2.1.1,?_,
    HyperbolicHalf.step0_accepted.2.1.2.2.1,
    HyperbolicHalf.step0_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step0_accepted : step0.Accepted :=
  ⟨HyperbolicHalf.step0_accepted.1,step0_valid,HyperbolicHalf.step0_accepted.2.2⟩
def tangent0 : DoubletonTangent 2 where
  step := step0
  inputBox := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 1, (-1 : ℚ) / 1⟩]
  outputBox := ![⟨(-4928469630224013 : ℚ) / 144115188075855872, (-4913362133222527 : ℚ) / 144115188075855872⟩, ⟨(580263140593647561 : ℚ) / 576460752303423488, (290160809065247215 : ℚ) / 288230376151711744⟩, ⟨(-576124360657796551 : ℚ) / 576460752303423488, (-1152131875074714791 : ℚ) / 1152921504606846976⟩]
  transfer := HyperbolicHalf.transfer0
  offsetRadius := (64028691023199 : ℚ) / 144115188075855872
  inputRadius := (1630477228166597777 : ℚ) / 1152921504606846976
theorem tangent0_valid : tangent0.Valid := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    HyperbolicHalf.transfer0_valid,by intro i; fin_cases i <;> decide +kernel⟩
def tube0 : JetChecker.Box := ![⟨(118546433597000508492353 : ℚ) / 151115727451828646838272, (975706366690218520093851 : ℚ) / 1208925819614629174706176⟩, ⟨(1695557546445615085838473 : ℚ) / 1208925819614629174706176, (1825891559095963883268199 : ℚ) / 1208925819614629174706176⟩, ⟨(100436872803299331501831 : ℚ) / 604462909807314587353088, (331207758256947460433335 : ℚ) / 1208925819614629174706176⟩]
def sin0 : Fin 3 → ScaledInterval := ![⟨12899541150420168067, 13455835434629449775⟩, ⟨16049423345186689213, 20549842597320307663⟩, ⟨3001886752377707582, 5039962682340471277⟩]
def cos0 : Fin 3 → ScaledInterval := ![⟨12722832554514957588, 13090916299151948493⟩, ⟨83556213392388262, 4120245143428433933⟩, ⟨17755023748186902425, 18196427836516656902⟩]
def winding0 : Fin 3 → ℤ := ![0, 0, 0]
def reflect0 : Fin 3 → Bool := ![false, false, false]
def field0 : JetChecker.Box := LocalEventAcceleration.fieldBox
  (fun i => (sin0 i).toRational 18446744073709551616)
  (fun i => (cos0 i).toRational 18446744073709551616)
theorem sin0_included (i : Fin 3) :
    (TrigInterval.reducedSin 32 (tube0 i) (winding0 i) (reflect0 i)).Included
      ((sin0 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedSin_included_iff 32 (tube0 i) (winding0 i)
    (reflect0 i) (sin0 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel
theorem cos0_included (i : Fin 3) :
    (TrigInterval.reducedCos 32 (tube0 i) (winding0 i) (reflect0 i)).Included
      ((cos0 i).toRational 18446744073709551616) := by
  apply (ScaledTrigInterval.reducedCos_included_iff 32 (tube0 i) (winding0 i)
    (reflect0 i) (cos0 i) (by decide +kernel : 0 < 18446744073709551616)).mpr
  fin_cases i <;> decide +kernel

theorem speed0 {ξ : Fin 2 → ℝ} {x : Space} (hx : state0.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (step0.position.time : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t x)) := by
  have hb := ShortFlowTube.tube_mem step0 step0_accepted
    tangent0_valid.1
    (fun i => by fin_cases i <;> decide +kernel)
    (by decide +kernel) hx ht
  have hb' : ∀ i, coverFlow t x i ∈ tube0 i := by
    intro i
    exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (hb i)
  have hs (i : Fin 3) := RationalInterval.mem_of_included (sin0_included i)
    (TrigInterval.reducedSin_mem 32 (hb' i) (winding0 i) (reflect0 i))
  have hc (i : Fin 3) := RationalInterval.mem_of_included (cos0_included i)
    (TrigInterval.reducedCos_mem 32 (hb' i) (winding0 i) (reflect0 i))
  have hf : ∀ i, field (coverFlow t x) i ∈ field0 i := LocalEventAcceleration.field_mem hs hc
  have h := rationalRowBox_mem normalRow hf
  have hg : speedLower ≤ (rationalRowBox normalRow field0).lo := by decide +kernel
  exact (Rat.cast_le.mpr hg).trans h.1
end ABCFlow.HyperbolicWide
