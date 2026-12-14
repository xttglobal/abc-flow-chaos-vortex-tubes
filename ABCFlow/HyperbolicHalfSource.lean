/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicHalf.Step0
import ABCFlow.DoubletonPiSource
import ABCFlow.HyperbolicOrbitShooting
set_option autoImplicit false
set_option maxHeartbeats 32000000
set_option maxRecDepth 65536
noncomputable section
namespace ABCFlow.HyperbolicHalf
open Set HyperbolicOrbit
def sourceCenter : RationalVector := ![(1 : ℚ) / 4, (8048641097740751 : ℚ) / 18014398509481984, (958558157000241 : ℚ) / 18014398509481984]
def sourceFrame : Fin 2 → RationalVector := ![![(0 : ℚ) / 1, (1 : ℚ) / 100000000000000, (-1 : ℚ) / 100000000000000], ![(0 : ℚ) / 1, (0 : ℚ) / 1, (0 : ℚ) / 1]]
def piHat : ℚ := (628318530717958647693 : ℚ) / 200000000000000000000
def sourceMid : ℚ := (8048641097740751 : ℚ) / 18014398509481984
def sourceRadius : ℚ := (1 : ℚ) / 100000000000000
def parameter (u : ℝ) : ℝ := sourceMid+(sourceRadius : ℝ)*u
def parameters (u : ℝ) : Fin 2 → ℝ := ![u,0]
def source (u : ℝ) : Space := physicalStart (parameter u)
def sourceParameters : Fin 2 → RationalInterval := ![⟨-1,1⟩,⟨0,0⟩]

theorem parameters_mem {u : ℝ} (hu : u ∈ Icc (-1 : ℝ) 1) :
    ∀ j, parameters u j ∈ sourceParameters j := by
  intro j
  fin_cases j
  · change ((-1 : ℚ) : ℝ) ≤ u ∧ u ≤ ((1 : ℚ) : ℝ)
    norm_num only [Rat.cast_neg,Rat.cast_one]
    exact hu
  · change ((0 : ℚ) : ℝ) ≤ 0 ∧ (0 : ℝ) ≤ ((0 : ℚ) : ℝ)
    norm_num

theorem initial_mem (u : ℝ) (hu : u ∈ Icc (-1 : ℝ) 1) :
    state0.MemAt (parameters u) (source u) := by
  have hp : ∀ j, parameters u j ∈ state0.parameters j := by
    intro j
    have h := parameters_mem hu j
    fin_cases j <;> simpa [state0,sourceParameters] using h
  have h := DoubletonPiSource.mem state0 sourceCenter sourceFrame piHat
    (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by intro i; fin_cases i <;> decide +kernel) hp
  have he : source u = Real.pi • (rationalVector sourceCenter+
      affineCombination sourceFrame (parameters u)) := by
    ext i
    fin_cases i <;> norm_num [source,physicalStart,start,parameter,sourceMid,sourceRadius,
      sourceCenter,sourceFrame,parameters,affineCombination,rationalVector,Fin.sum_univ_two,
      Matrix.vecHead,Matrix.vecTail] <;> ring
  rw [he]
  exact h

@[fun_prop] theorem source_continuous : Continuous source := by
  unfold source parameter
  exact physicalStart_continuous.comp (by fun_prop)

end ABCFlow.HyperbolicHalf
