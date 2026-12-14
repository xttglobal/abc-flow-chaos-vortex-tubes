/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicHalfSource
import ABCFlow.ShortFlowTube
import ABCFlow.DoubletonTangentSemantic
import ABCFlow.LocalFieldAcceleration
import ABCFlow.ScaledTrigInterval
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def sourceInterval : RationalInterval := ⟨(8046839657889803 : ℚ) / 18014398509481984,(2012610634397925 : ℚ) / 4503599627370496⟩
def domain : Set ℝ := Icc (sourceInterval.lo : ℝ) (sourceInterval.hi : ℝ)
def wideParameters : Fin 2 → RationalInterval := ![⟨(-2748779069439697265625 : ℚ) / 274877906944, (10995116277764892578125 : ℚ) / 1099511627776⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩]
def parameters (a : ℝ) : Fin 2 → ℝ :=
  ![(a-(HyperbolicHalf.sourceMid : ℝ))/(HyperbolicHalf.sourceRadius : ℝ),0]
def state0 : Doubleton 2 := {HyperbolicHalf.state0 with
  parameters := wideParameters
  remainderBox := ![⟨(-1 : ℚ) / 800000000000000000000, (1 : ℚ) / 800000000000000000000⟩, ⟨(-80504425375917 : ℚ) / 36028797018963968000000000000000000, (80504425375917 : ℚ) / 36028797018963968000000000000000000⟩, ⟨(-960359596851189 : ℚ) / 3602879701896396800000000000000000000, (960359596851189 : ℚ) / 3602879701896396800000000000000000000⟩]}
def speedLower : ℚ := (75042183393987439516756432179526351 : ℚ) / 10633823966279326983230456482242756608
theorem speedLower_pos : 0 < speedLower := by decide +kernel

theorem parameters_mem {a : ℝ} (ha : a ∈ domain) :
    ∀ j, parameters a j ∈ wideParameters j := by
  intro j
  change (sourceInterval.lo : ℝ) ≤ a ∧ a ≤ (sourceInterval.hi : ℝ) at ha
  fin_cases j
  · change (wideParameters 0).lo ≤ parameters a 0 ∧ parameters a 0 ≤ (wideParameters 0).hi
    norm_num [wideParameters,parameters,HyperbolicHalf.sourceMid,HyperbolicHalf.sourceRadius,
      sourceInterval] at ha ⊢
    constructor <;> linarith [ha.1,ha.2]
  · change ((wideParameters 1).lo : ℝ) ≤ 0 ∧ (0 : ℝ) ≤ (wideParameters 1).hi
    norm_num [wideParameters]

theorem initial_mem (a : ℝ) (ha : a ∈ domain) :
    state0.MemAt (parameters a) (physicalStart a) := by
  have h := DoubletonPiSource.mem state0 HyperbolicHalf.sourceCenter HyperbolicHalf.sourceFrame
    HyperbolicHalf.piHat (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by intro i; fin_cases i <;> decide +kernel) (parameters_mem ha)
  have he : physicalStart a = Real.pi • (rationalVector HyperbolicHalf.sourceCenter+
      affineCombination HyperbolicHalf.sourceFrame (parameters a)) := by
    ext i
    fin_cases i <;> norm_num [physicalStart,start,parameters,HyperbolicHalf.sourceMid,
      HyperbolicHalf.sourceRadius,HyperbolicHalf.sourceCenter,HyperbolicHalf.sourceFrame,
      affineCombination,rationalVector,Fin.sum_univ_two,Matrix.cons_val_two,
      Matrix.vecHead,Matrix.vecTail] <;> ring
  rw [he]
  exact h
end ABCFlow.HyperbolicWide
