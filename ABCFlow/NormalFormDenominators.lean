/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RationalSpectralGaps

/-! Exact quadratic and nonresonant cubic denominators and squared gaps.
Indices are p20,p11,p02,conjugate-p11,conjugate-p02,cubic30,cubic12,cubic03. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.NormalForm
open EllipticSpectralGaps

def denominator (z : ℂ) : Fin 8 → ℂ :=
  ![z^2-z, 1-z, (star z)^2-z, 1-star z, z^2-star z,
    z^3-z, z*(star z)^2-z, (star z)^3-z]

def gapIndex : Fin 8 → Fin 4 := ![0,0,2,0,2,1,1,3]

theorem denominator_gap_norm (z : ℂ) (hz : ‖z‖=1) (j : Fin 8) :
    ‖denominator z j‖ = ‖1-z^((gapIndex j).val+1)‖ := by
  have hp := unit_mul_star z hz
  have h20 : z^2-z=z*(z-1) := by ring
  have h02 : (star z)^2-z=(star z)^2*(1-z^3) := by
    linear_combination z*(z*star z+1)*hp
  have h02c : z^2-star z=star z*(z^3-1) := by
    linear_combination -z^2*hp
  have h30 : z^3-z=z*(z^2-1) := by ring
  have h12 : z*(star z)^2-z=star z*(1-z^2) := by
    linear_combination (z+star z)*hp
  have h03 : (star z)^3-z=(star z)^3*(1-z^4) := by
    linear_combination z*((z*star z)^2+z*star z+1)*hp
  fin_cases j
  · change ‖z^2-z‖=‖1-z^1‖
    rw [h20, norm_mul, hz, one_mul, pow_one, norm_sub_rev z 1]
  · change ‖1-z‖=‖1-z^1‖
    rw [pow_one]
  · change ‖(star z)^2-z‖=‖1-z^3‖
    rw [h02, norm_mul, norm_pow, norm_star, hz, one_pow, one_mul]
  · change ‖1-star z‖=‖1-z^1‖
    simpa only [pow_one, star_sub, star_one] using norm_star (1-z)
  · change ‖z^2-star z‖=‖1-z^3‖
    rw [h02c, norm_mul, norm_star, hz, one_mul, norm_sub_rev (z^3) 1]
  · change ‖z^3-z‖=‖1-z^2‖
    rw [h30, norm_mul, hz, one_mul, norm_sub_rev (z^2) 1]
  · change ‖z*(star z)^2-z‖=‖1-z^2‖
    rw [h12, norm_mul, norm_star, hz, one_mul]
  · change ‖(star z)^3-z‖=‖1-z^4‖
    rw [h03, norm_mul, norm_pow, norm_star, hz, one_pow, one_mul]

theorem denominator_normSq (t : ℝ) (z : ℂ) (hz : ‖z‖=1)
    (ht : z+star z=(t : ℂ)) (j : Fin 8) :
    Complex.normSq (denominator z j) = gapPolynomial t (gapIndex j) := by
  rw [Complex.normSq_eq_norm_sq, denominator_gap_norm z hz, unit_gap_sq t z hz ht]

/-- The resonant coefficient is retained; no division is attempted here. -/
theorem resonant_denominator_zero (z : ℂ) (hz : ‖z‖=1) : z^2*star z-z=0 := by
  have hp := unit_mul_star z hz
  linear_combination z*hp

theorem matrix_denominator_lower {B : RationalInterval} {r : Fin 4 → ℚ} (h : Valid B r)
    (M : Matrix (Fin 2) (Fin 2) ℝ) (hd : M.det=1) (ht : M.trace ∈ B)
    (z : ℂ) (hz : Module.End.HasEigenvalue ((M.map Complex.ofReal).toLin') z) (j : Fin 8) :
    (r (gapIndex j) : ℝ) ≤ Complex.normSq (denominator z j) := by
  have hlo : (-2 : ℝ) < (B.lo : ℝ) := by exact_mod_cast h.1
  have hhi : (B.hi : ℝ) < 2 := by exact_mod_cast h.2.1
  obtain ⟨w, _, hw, _, he⟩ := elliptic_matrix_multipliers M hd (hlo.trans_le ht.1) (ht.2.trans_lt hhi)
  have hn : ‖z‖=1 := by
    rcases (he z).mp hz with rfl | rfl
    · exact hw
    · simpa only [norm_star] using hw
  rw [Complex.normSq_eq_norm_sq, denominator_gap_norm z hn]
  exact h.matrix_gap_lower M hd ht z hz (gapIndex j)

theorem matrix_denominator_ne_zero {B : RationalInterval} {r : Fin 4 → ℚ} (h : Valid B r)
    (M : Matrix (Fin 2) (Fin 2) ℝ) (hd : M.det=1) (ht : M.trace ∈ B)
    (z : ℂ) (hz : Module.End.HasEigenvalue ((M.map Complex.ofReal).toLin') z) (j : Fin 8) :
    denominator z j ≠ 0 := by
  have hr : (0 : ℝ) < (r (gapIndex j) : ℝ) := Rat.cast_pos.mpr (h.2.2 (gapIndex j)).1
  have hg := matrix_denominator_lower h M hd ht z hz j
  intro he
  rw [he, Complex.normSq_zero] at hg
  linarith

end ABCFlow.NormalForm

