/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.VectorField
import ABCFlow.GlobalFlow

/-! # The complete ABC flow on its universal cover -/

namespace ABCFlow

noncomputable def boundedField : BoundedLipschitzField Space where
  toFun := field
  K := 2
  L := 2
  lipschitz := field_lipschitz
  norm_le := field_norm_le

/-- The unique complete ABC flow on `ℝ³`, before taking the lattice quotient. -/
noncomputable def coverFlow : Flow ℝ Space := boundedField.flow

theorem coverFlow_hasDerivAt (x : Space) (t : ℝ) :
    HasDerivAt (fun s => coverFlow s x) (field (coverFlow t x)) t :=
  boundedField.trajectory_hasDerivAt x t

theorem coverFlow_unique {f : ℝ → Space} (x : Space)
    (hf : ∀ t, HasDerivAt f (field (f t)) t) (h0 : f 0 = x) :
    f = fun t => coverFlow t x :=
  boundedField.trajectory_unique hf (coverFlow_hasDerivAt x)
    (by simpa using h0)

theorem coverFlow_deck (x : Space) (k : Fin 3 → ℤ) (t : ℝ) :
    coverFlow t (x + deck k) = coverFlow t x + deck k := by
  have h : (fun s => coverFlow s x + deck k) = fun s => coverFlow s (x + deck k) := by
    apply coverFlow_unique
    · intro s
      rw [field_deck]
      exact (coverFlow_hasDerivAt x s).add_const _
    · simp
  exact (congrFun h t).symm

/-- A global, physical-time speed bound in the coordinate sup norm. -/
theorem coverFlow_time_dist_le (x : Space) (s t : ℝ) :
    dist (coverFlow s x) (coverFlow t x) ≤ 2 * |s - t| := by
  simpa [Real.dist_eq] using! (boundedField.trajectory_time_lipschitz x).dist_le_mul s t

end ABCFlow
