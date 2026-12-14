/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.LocalSection
import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas

/-!
# Physical-time Taylor expansion of the actual ABC trajectory

The remainder coefficient is evaluated at an unknown *trajectory state*
inside the step. Thus an enclosure of that coefficient must hold on the
whole Picard tube, not just at the initial state.
-/

namespace ABCFlow

open Set

theorem coverFlow_time_contDiffOn (x : Space) (a b : ℝ) (n : ℕ∞) :
    ContDiffOn ℝ n (fun t => coverFlow t x) (Icc a b) := by
  exact ODE.contDiffOn_enat_Icc_of_hasDerivWithinAt
    (f := fun _ => field) (u := univ)
    (((field_contDiff n).comp contDiff_snd).contDiffOn)
    (fun t _ => (coverFlow_hasDerivAt x t).hasDerivWithinAt)
    (mapsTo_univ _ _)

/-- Smoothness in physical time, obtained from the ODE rather than assumed
as part of the previously constructed continuous flow. -/
theorem coverFlow_time_contDiff (x : Space) (n : ℕ∞) :
    ContDiff ℝ n (fun t => coverFlow t x) := by
  rw [contDiff_iff_contDiffAt]
  intro t
  exact (coverFlow_time_contDiffOn x (t - 1) (t + 1) n).contDiffAt
    (Icc_mem_nhds (by linarith) (by linarith))

theorem coverFlow_coordinate_contDiff (x : Space) (i : Fin 3) (n : ℕ∞) :
    ContDiff ℝ n (fun t => coverFlow t x i) :=
  (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff.comp (coverFlow_time_contDiff x n)

namespace TimeTaylor

/-- Normalized time derivative at the initial state. -/
noncomputable def coefficient (n : ℕ) (x : Space) (i : Fin 3) : ℝ :=
  iteratedDeriv n (fun t => coverFlow t x i) 0 / n.factorial

@[simp] theorem coefficient_zero (x : Space) (i : Fin 3) : coefficient 0 x i = x i := by
  simp [coefficient]

@[simp] theorem coefficient_one (x : Space) (i : Fin 3) : coefficient 1 x i = field x i := by
  simp only [coefficient, iteratedDeriv_one, Nat.factorial_one, Nat.cast_one, div_one]
  simpa using (coverFlow_coordinate_hasDerivAt x 0 i).deriv

/-- Autonomous flow composition transports the Taylor coefficient to the
actual state reached at any intermediate physical time. -/
theorem coefficient_flow (n : ℕ) (x : Space) (t : ℝ) (i : Fin 3) :
    coefficient n (coverFlow t x) i =
      iteratedDeriv n (fun s => coverFlow s x i) t / n.factorial := by
  have hf : (fun s => coverFlow s (coverFlow t x) i) =
      (fun s => coverFlow (s + t) x i) := by
    funext s
    rw [Flow.map_add]
  unfold coefficient
  rw [hf, iteratedDeriv_comp_add_const (f := fun s => coverFlow s x i)]
  simp only [zero_add]

noncomputable def polynomial (n : ℕ) (x : Space) (t : ℝ) (i : Fin 3) : ℝ :=
  ∑ k ∈ Finset.range (n + 1), coefficient k x i * t ^ k

@[simp] theorem polynomial_zero (n : ℕ) (x : Space) (i : Fin 3) : polynomial n x 0 i = x i := by
  simp [polynomial, zero_pow_eq]

theorem polynomial_eq_taylor (n : ℕ) (x : Space) (i : Fin 3) {t : ℝ} (ht : 0 < t) :
    polynomial n x t i = taylorWithinEval (fun s => coverFlow s x i) n (Icc 0 t) 0 t := by
  rw [polynomial, taylor_within_apply]
  apply Finset.sum_congr rfl
  intro k hk
  rw [iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_Icc ht)
    (coverFlow_coordinate_contDiff x i k).contDiffAt (left_mem_Icc.mpr ht.le)]
  simp only [coefficient, sub_zero, smul_eq_mul]
  ring

/-- A Lagrange remainder whose coefficient is evaluated on the actual
trajectory, in physical time and in the requested coordinate. -/
theorem remainder (n : ℕ) (x : Space) (i : Fin 3) {t : ℝ} (ht : 0 < t) :
    ∃ ξ ∈ Ioo 0 t, coverFlow t x i - polynomial n x t i =
      coefficient (n + 1) (coverFlow ξ x) i * t ^ (n + 1) := by
  obtain ⟨ξ, hξ, he⟩ := taylor_mean_remainder_lagrange_iteratedDeriv
    (n := n) ht.ne ((coverFlow_coordinate_contDiff x i (n + 1)).contDiffOn)
  rw [uIoo_of_lt ht] at hξ
  rw [uIcc_of_le ht.le, ← polynomial_eq_taylor n x i ht] at he
  refine ⟨ξ, hξ, ?_⟩
  rw [he, coefficient_flow]
  simp only [sub_zero]
  ring

/-- The same polynomial identity on the unordered interval permits both
forward and backward physical time. -/
theorem polynomial_eq_taylor_signed (n : ℕ) (x : Space) (i : Fin 3)
    {t : ℝ} (ht : t ≠ 0) :
    polynomial n x t i = taylorWithinEval (fun s => coverFlow s x i) n (uIcc 0 t) 0 t := by
  rw [polynomial, taylor_within_apply]
  apply Finset.sum_congr rfl
  intro k hk
  rw [iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_uIcc ht.symm)
    (coverFlow_coordinate_contDiff x i k).contDiffAt left_mem_uIcc]
  simp only [coefficient, sub_zero, smul_eq_mul]
  ring

theorem remainder_signed (n : ℕ) (x : Space) (i : Fin 3) {t : ℝ} (ht : t ≠ 0) :
    ∃ ξ ∈ uIoo 0 t, coverFlow t x i - polynomial n x t i =
      coefficient (n + 1) (coverFlow ξ x) i * t ^ (n + 1) := by
  obtain ⟨ξ, hξ, he⟩ := taylor_mean_remainder_lagrange_iteratedDeriv
    (n := n) ht.symm ((coverFlow_coordinate_contDiff x i (n + 1)).contDiffOn)
  rw [← polynomial_eq_taylor_signed n x i ht] at he
  refine ⟨ξ, hξ, ?_⟩
  rw [he, coefficient_flow]
  simp only [sub_zero]
  ring

/-- A coefficient enclosure on a proved whole-step tube bounds the actual
trajectory throughout the step. A numerical trace must discharge both
the tube and coefficient hypotheses. -/
theorem error_bound (n : ℕ) (x : Space) (i : Fin 3) {Y : Set Space} {T C : ℝ}
    (hY : ∀ s ∈ Icc 0 T, coverFlow s x ∈ Y)
    (hC : ∀ y ∈ Y, |coefficient (n + 1) y i| ≤ C) :
    ∀ t ∈ Icc 0 T, |coverFlow t x i - polynomial n x t i| ≤ C * t ^ (n + 1) := by
  intro t ht
  rcases ht.1.eq_or_lt with he | hp
  · subst t
    simp
  obtain ⟨ξ, hξ, he⟩ := remainder n x i hp
  rw [he, abs_mul, abs_pow, abs_of_nonneg ht.1]
  exact mul_le_mul_of_nonneg_right (hC _ (hY ξ ⟨hξ.1.le, hξ.2.le.trans ht.2⟩))
    (pow_nonneg ht.1 _)

end TimeTaylor

end ABCFlow
