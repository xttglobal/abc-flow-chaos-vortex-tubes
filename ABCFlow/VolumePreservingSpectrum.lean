/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EllipticMatrix

/-! Spectrum of an actual three-dimensional volume-preserving linear map
with a nonzero fixed vector. No auxiliary two-dimensional matrix is substituted. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.VolumePreservingSpectrum
open Polynomial Matrix
abbrev Mat3 := Matrix (Fin 3) (Fin 3) ℝ

def principalSum (M : Mat3) : ℝ :=
  M 0 0 * M 1 1 + M 0 0 * M 2 2 + M 1 1 * M 2 2 -
  M 0 1 * M 1 0 - M 0 2 * M 2 0 - M 1 2 * M 2 1

theorem charpoly_three (M : Mat3) :
    M.charpoly = X^3 - C M.trace * X^2 + C (principalSum M) * X - C M.det := by
  simp [Matrix.charpoly, Matrix.det_fin_three, Matrix.charmatrix_apply,
    Matrix.diagonal_apply, Matrix.trace, Fin.sum_univ_three, principalSum,
    map_add, map_sub, map_mul]
  <;> ring

theorem charpoly_fixed (M : Mat3) (hd : M.det = 1)
    (v : Fin 3 → ℝ) (hv : v ≠ 0) (hf : M *ᵥ v = v) :
    M.charpoly = (X - 1) * (X^2 - C (M.trace - 1) * X + 1) := by
  have he : Module.End.HasEigenvalue M.toLin' 1 :=
    Module.End.hasEigenvalue_of_hasEigenvector
      ⟨Module.End.mem_eigenspace_iff.mpr (by simpa [Matrix.toLin'_apply] using hf), hv⟩
  have hr := (Module.End.hasEigenvalue_iff_isRoot_charpoly _ _).mp he
  rw [Matrix.charpoly_toLin', charpoly_three, hd] at hr
  have hs : principalSum M = M.trace := by
    simp only [Polynomial.IsRoot, eval_add, eval_sub, eval_mul, eval_pow,
      eval_X, eval_C, one_pow, mul_one] at hr
    linarith
  rw [charpoly_three, hs, hd]
  simp only [map_sub, map_one]
  ring

/-- The expanding root and its reciprocal are the complete nontrivial spectrum. -/
theorem multipliers (M : Mat3) (hd : M.det = 1)
    (v : Fin 3 → ℝ) (hv : v ≠ 0) (hf : M *ᵥ v = v) (ht : 3 < M.trace) :
    ∃ u : ℝ, 1 < u ∧ 0 < u⁻¹ ∧ u⁻¹ < 1 ∧
      u + u⁻¹ = M.trace - 1 ∧
      ∀ z : ℂ, Module.End.HasEigenvalue ((M.map Complex.ofReal).toLin') z ↔
        z = 1 ∨ z = (u : ℂ) ∨ z = (u⁻¹ : ℝ) := by
  let s := M.trace - 1
  have hs : 2 < s := by dsimp [s]; linarith
  have hdisc : 0 ≤ s^2 - 4 := by nlinarith
  let b := Real.sqrt (s^2 - 4)
  have hb : 0 ≤ b := Real.sqrt_nonneg _
  have hb2 : b^2 = s^2 - 4 := Real.sq_sqrt hdisc
  let u := (s + b) / 2
  have hu : 1 < u := by dsimp [u]; linarith
  have hu0 : u ≠ 0 := ne_of_gt (lt_trans (by norm_num) hu)
  have hroot : u^2 - s*u + 1 = 0 := by dsimp [u]; nlinarith only [hb2]
  have hsum : u + u⁻¹ = s := by
    apply (mul_right_cancel₀ hu0)
    rw [add_mul, inv_mul_cancel₀ hu0]
    nlinarith only [hroot]
  have hip : 0 < u⁻¹ := inv_pos.mpr (by linarith)
  have hil : u⁻¹ < 1 := by
    rw [inv_lt_one₀ (by linarith : 0 < u)]
    exact hu
  have hpoly : (M.map Complex.ofReal).charpoly =
      (X-1)*(X-C (u : ℂ))*(X-C ((u⁻¹ : ℝ) : ℂ)) := by
    change (M.map (Complex.ofRealHom : ℝ →+* ℂ)).charpoly = _
    rw [Matrix.charpoly_map, charpoly_fixed M hd v hv hf]
    simp only [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_sub, Polynomial.map_one,
      Polynomial.map_pow, Polynomial.map_X, Polynomial.map_C]
    have hsumC : (u : ℂ) + (u⁻¹ : ℝ) = (M.trace - 1 : ℝ) := by exact_mod_cast hsum
    have hprodC : (u : ℂ) * (u⁻¹ : ℝ) = 1 := by exact_mod_cast mul_inv_cancel₀ hu0
    calc
      (X-1)*(X^2-C (↑(M.trace-1) : ℂ)*X+1) =
        (X-1)*(X^2-C ((u : ℂ)+(u⁻¹ : ℝ))*X+C ((u : ℂ)*(u⁻¹ : ℝ))) := by
          rw [hsumC, hprodC]; simp
      _ = _ := by simp only [map_add, map_mul]; ring
  refine ⟨u, hu, hip, hil, hsum, ?_⟩
  intro z
  rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin', hpoly]
  simp only [Polynomial.IsRoot, eval_mul, eval_sub, eval_X, eval_C,
    eval_one, mul_eq_zero, sub_eq_zero, or_assoc]

/-- The root comparison uses the exact increasing function x + 1/x on x > 1. -/
theorem reciprocal_sum_strict {x y : ℝ} (hx : 1 < x) (hxy : x < y) :
    x + x⁻¹ < y + y⁻¹ := by
  have hx0 : 0 < x := by linarith
  have hy0 : 0 < y := by linarith
  have hp : 0 < (y-x)*(x*y-1) := by
    apply mul_pos (sub_pos.mpr hxy)
    have : 0 < (x-1)*(y-1) := mul_pos (by linarith) (by linarith)
    nlinarith
  have hi : (y+y⁻¹-x-x⁻¹)*x*y = (y-x)*(x*y-1) := by
    field_simp
    <;> ring
  have h : 0 < (y+y⁻¹-x-x⁻¹)*x*y := by rw [hi]; exact hp
  have hz' : 0 < y+y⁻¹-x-x⁻¹ := by
    exact (mul_pos_iff_of_pos_right hx0).mp ((mul_pos_iff_of_pos_right hy0).mp h)
  linarith

theorem root_bounds {u L U a b : ℝ} (hu : 1 < u) (hL : 1 < L)
    (hU : 1 < U) (hsL : a ≤ u+u⁻¹) (hsU : u+u⁻¹ ≤ b)
    (hgateL : L+L⁻¹ ≤ a) (hgateU : b ≤ U+U⁻¹) : L ≤ u ∧ u ≤ U := by
  constructor
  · by_contra h
    have := reciprocal_sum_strict hu (lt_of_not_ge h)
    linarith
  · by_contra h
    have := reciprocal_sum_strict hU (lt_of_not_ge h)
    linarith

end ABCFlow.VolumePreservingSpectrum
