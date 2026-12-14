/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMRecordedRateBounds
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Analysis.Real.Sqrt

/-! Euclidean speed of the limiting drift vector, explicitly using the
sum of squares. The existing norm on Space is not the Euclidean norm. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.KAM.RecordedRate

def euclideanDriftSpeed (c : Core) (mean : ℝ) : ℝ :=
  Real.sqrt (∑ j : Fin 3, (deck (winding c) j/mean)^2)

def euclideanFactor : Core → ℝ
  | .i => 1
  | .ii => Real.sqrt 3

theorem drift_squares_i (mean : ℝ) :
    (∑ j : Fin 3, (deck (winding .i) j/mean)^2)=(2*Real.pi/mean)^2 := by
  simp [Fin.sum_univ_three,deck,winding]

theorem drift_squares_ii (mean : ℝ) :
    (∑ j : Fin 3, (deck (winding .ii) j/mean)^2)=3*(2*Real.pi/mean)^2 := by
  simp [Fin.sum_univ_three,deck,winding]
  <;> ring

theorem euclidean_drift_speed_eq (c : Core) {mean : ℝ} (hm : 0 < mean) :
    euclideanDriftSpeed c mean=euclideanFactor c*(2*Real.pi/mean) := by
  have hp : 0 ≤ 2*Real.pi/mean := div_nonneg (by positivity) hm.le
  cases c
  · simp only [euclideanDriftSpeed,drift_squares_i,Real.sqrt_sq hp,euclideanFactor,one_mul]
  · rw [euclideanDriftSpeed,drift_squares_ii,Real.sqrt_mul (by norm_num : (0:ℝ) ≤ 3),
      Real.sqrt_sq hp]
    rfl

theorem euclidean_drift_speed_bounds {c : Core} {narrow : Bool} {mean : ℝ}
    (hm : mean ∈ Icc (roofLo c narrow) (roofHi c narrow)) :
    euclideanDriftSpeed c mean ∈
      Icc (euclideanFactor c*speedLo c) (euclideanFactor c*speedHi c) := by
  rw [euclidean_drift_speed_eq c ((roofLo_pos c narrow).trans_le hm.1)]
  have hf : 0 ≤ euclideanFactor c := by
    cases c <;> simp [euclideanFactor,Real.sqrt_nonneg]
  exact ⟨mul_le_mul_of_nonneg_left (scalar_speed_bounds hm).1 hf,
    mul_le_mul_of_nonneg_left (scalar_speed_bounds hm).2 hf⟩

end ABCFlow.KAM.RecordedRate

