/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Calculus.ContDiff.Operations

/-!
# The exact ABC vector field at A = B = C = 1

The covering computations take place in the universal cover of the three-torus.
Coordinates use the sup norm; the equations and physical time are unscaled.
-/

namespace ABCFlow

open scoped ContDiff

abbrev Space := Fin 3 → ℝ

/-- The lift of the ABC vector field with all three parameters equal to one. -/
noncomputable def field (x : Space) : Space :=
  ![Real.sin (x 2) + Real.cos (x 1),
    Real.sin (x 0) + Real.cos (x 2),
    Real.sin (x 1) + Real.cos (x 0)]

@[simp] theorem field_zero (x : Space) :
    field x 0 = Real.sin (x 2) + Real.cos (x 1) := rfl

@[simp] theorem field_one (x : Space) :
    field x 1 = Real.sin (x 0) + Real.cos (x 2) := rfl

@[simp] theorem field_two (x : Space) :
    field x 2 = Real.sin (x 1) + Real.cos (x 0) := rfl

theorem field_lipschitz : LipschitzWith 2 field := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  apply (dist_pi_le_iff (by positivity)).mpr
  intro i
  have h (j k : Fin 3) : LipschitzWith 2
      (fun x : Space => Real.sin (x j) + Real.cos (x k)) := by
    have hs : LipschitzWith 1 (fun x : Space => Real.sin (x j)) := by
      simpa [Function.comp_def, Function.eval, Space] using! Real.lipschitzWith_sin.comp
        (LipschitzWith.eval (α := fun _ : Fin 3 => ℝ) j)
    have hc : LipschitzWith 1 (fun x : Space => Real.cos (x k)) := by
      simpa [Function.comp_def, Function.eval, Space] using! Real.lipschitzWith_cos.comp
        (LipschitzWith.eval (α := fun _ : Fin 3 => ℝ) k)
    convert! hs.add hc using 1
    norm_num
  fin_cases i
  · exact (h 2 1).dist_le_mul x y
  · exact (h 0 2).dist_le_mul x y
  · exact (h 1 0).dist_le_mul x y

theorem field_continuous : Continuous field := field_lipschitz.continuous

theorem field_contDiff (n : ℕ∞ω) : ContDiff ℝ n field := by
  apply contDiff_pi.mpr
  intro i
  have h (j k : Fin 3) : ContDiff ℝ n
      (fun x : Space => Real.sin (x j) + Real.cos (x k)) :=
    (contDiff_apply ℝ ℝ j).sin.add (contDiff_apply ℝ ℝ k).cos
  fin_cases i
  · exact h 2 1
  · exact h 0 2
  · exact h 1 0

theorem field_norm_le (x : Space) : ‖field x‖ ≤ 2 := by
  rw [pi_norm_le_iff_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
  intro i
  have h (a b : ℝ) : ‖Real.sin a + Real.cos b‖ ≤ 2 :=
    (norm_add_le _ _).trans (by
      have := Real.abs_sin_le_one a
      have := Real.abs_cos_le_one b
      simpa only [Real.norm_eq_abs] using (show
        |Real.sin a| + |Real.cos b| ≤ 2 by linarith))
  fin_cases i
  · exact h _ _
  · exact h _ _
  · exact h _ _

/-- A deck transformation in the cover, with independent integer windings. -/
noncomputable def deck (k : Fin 3 → ℤ) : Space :=
  fun i => (k i : ℝ) * (2 * Real.pi)

theorem field_deck (x : Space) (k : Fin 3 → ℤ) : field (x + deck k) = field x := by
  ext i
  fin_cases i <;>
    simp [field, deck, Real.sin_add_int_mul_two_pi, Real.cos_add_int_mul_two_pi]

end ABCFlow
