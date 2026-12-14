/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Ergodic.Convergence

/-! # Fixed offsets in averaged Markov transitions

The matrix convergence also controls every fixed bridge length offset in the
cylinder correlation formula.
-/
noncomputable section
open scoped BigOperators Topology
open Matrix Filter
namespace Foundations.Entropy.Markov.Ergodic
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]

theorem projection_power (D : Data I) (q : ℕ) :
    stationaryProjection D * transitionMatrix D ^ q = stationaryProjection D := by
  induction q with
  | zero => simp
  | succ q ih => rw [pow_succ, ← mul_assoc, ih, projection_transition]

@[simp] theorem transitionAverage_zero (D : Data I) : transitionAverage D 0 = 0 := by
  simp [transitionAverage]

/-- The offset average is multiplication of the actual average by a fixed power. -/
theorem shifted_average_eq (D : Data I) (N q : ℕ) :
    (N : ℝ)⁻¹ • (∑ k ∈ Finset.range N, transitionMatrix D ^ (k+q)) =
      transitionAverage D N * transitionMatrix D ^ q := by
  simp only [transitionAverage, smul_mul_assoc, Finset.sum_mul, pow_add]

/-- Every fixed bridge offset has the same stationary matrix limit. -/
theorem shifted_average_tendsto (D : Data I)
    (hP : Matrix.IsIrreducible (transitionMatrix D)) (q : ℕ) :
    Tendsto (fun N : ℕ => (N : ℝ)⁻¹ •
      (∑ k ∈ Finset.range N, transitionMatrix D ^ (k+q))) atTop (𝓝 (stationaryProjection D)) := by
  have hc : Continuous (fun M : Matrix I I ℝ => M * transitionMatrix D ^ q) := by fun_prop
  have h := hc.continuousAt.tendsto.comp (transitionAverage_tendsto D hP)
  simpa only [Function.comp_def, shifted_average_eq, projection_power] using h

/-- The same limit in the scalar entry convention used by cylinders. -/
theorem shifted_average_tendsto_entry (D : Data I)
    (hP : Matrix.IsIrreducible (transitionMatrix D)) (q : ℕ) (i j : I) :
    Tendsto (fun N : ℕ => (N : ℝ)⁻¹ *
      (∑ k ∈ Finset.range N, (transitionMatrix D ^ (k+q)) i j)) atTop (𝓝 (D.pi j)) := by
  have h := ((continuous_apply j).comp (continuous_apply i)).continuousAt.tendsto.comp
    (shifted_average_tendsto D hP q)
  simpa [Function.comp_def, stationaryProjection, Matrix.smul_apply, Matrix.sum_apply] using h

end Foundations.Entropy.Markov.Ergodic
