/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularCartesian
import ABCFlow.ComplexCubicCompanion

/-! Exact normalization of both actual cubic polynomials and a shared
quartic-to-cubic error estimate, with all denominator gates explicit. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular
open NormalForm

theorem cubic_plus_div {z W : ℂ} (V : ℂ) (τ : ℝ) (hz : z≠0) (hW : W≠0) :
    cartesianCubic z τ (cartesianOfPair W V)/(z*W)=1+Complex.I*(τ : ℂ)*(W*V) := by
  unfold cartesianCubic
  rw [(cartesianOfPair_coordinates W V).1,(cartesianOfPair_coordinates W V).2]
  have he : z*W+Complex.I*z*(τ : ℂ)*W^2*V=
      (z*W)*(1+Complex.I*(τ : ℂ)*(W*V)) := by ring
  rw [he, mul_div_cancel_left₀ _ (mul_ne_zero hz hW)]

theorem cubic_minus_div {z V : ℂ} (W : ℂ) (τ : ℝ) (hz : star z≠0) (hV : V≠0) :
    cartesianConjugateCubic z τ (cartesianOfPair W V)/(star z*V)=
      1-Complex.I*(τ : ℂ)*(W*V) := by
  unfold cartesianConjugateCubic
  rw [(cartesianOfPair_coordinates W V).1,(cartesianOfPair_coordinates W V).2]
  have he : star z*V-Complex.I*star z*(τ : ℂ)*V^2*W=
      (star z*V)*(1-Complex.I*(τ : ℂ)*(W*V)) := by ring
  rw [he, mul_div_cancel_left₀ _ (mul_ne_zero hz hV)]

theorem polar_scaled_product (ρ : ℝ) (θ y : ℂ) :
    ((ρ : ℂ)*y*polarPlus θ)*((ρ : ℂ)*y*polarMinus θ)=(ρ : ℂ)^2*y^2 := by
  calc
    _ = (ρ : ℂ)^2*y^2*(polarPlus θ*polarMinus θ) := by ring
    _ = _ := by rw [polar_factors_product, mul_one]

theorem normalized_remainder_bound {F P d : ℂ} {Z : ℂ × ℂ} {C ρ M E m : ℝ}
    (hC : 0 ≤ C) (hρ : 0 < ρ) (hM : 0 ≤ M) (hE : 0 < E) (hm : 0 < m)
    (hZ : ‖Z‖≤ρ*M*E) (herr : ‖F-P‖≤C*‖Z‖^4)
    (hden : ρ*m/E≤‖d‖) :
    ‖F/d-P/d‖≤C*ρ^3*M^4*E^5/m := by
  rw [← sub_div, norm_div]
  have hpow : ‖Z‖^4≤(ρ*M*E)^4 := pow_le_pow_left₀ (norm_nonneg _) hZ 4
  have hnum : ‖F-P‖≤C*(ρ*M*E)^4 :=
    herr.trans (mul_le_mul_of_nonneg_left hpow hC)
  calc
    _ ≤ C*(ρ*M*E)^4/(ρ*m/E) := div_le_div₀ (by positivity) hnum (by positivity) hden
    _ = C*ρ^3*M^4*E^5/m := by
      field_simp
      <;> ring

theorem polar_factors_norm_lower {θ : ℂ} {s : ℝ} (hθ : |θ.im| ≤ s) :
    Real.exp (-s)≤‖polarPlus θ‖ ∧ Real.exp (-s)≤‖polarMinus θ‖ := by
  have hh := abs_le.mp hθ
  constructor
  · rw [polarPlus, Complex.norm_exp]
    apply Real.exp_le_exp_of_le
    have hn : -s≤-θ.im := by linarith [hh.2]
    simpa [Complex.mul_re] using hn
  · rw [polarMinus, Complex.norm_exp]
    apply Real.exp_le_exp_of_le
    simpa [Complex.mul_re] using hh.1

theorem polar_denominator_lower {z θ y : ℂ} {ρ m s : ℝ}
    (hz : ‖z‖ = 1) (hρ : 0 ≤ ρ) (hm : 0 ≤ m) (hy : m ≤ ‖y‖) (hθ : |θ.im| ≤ s) :
    ρ*m/Real.exp s≤‖z*((ρ : ℂ)*y*polarPlus θ)‖ ∧
      ρ*m/Real.exp s≤‖star z*((ρ : ℂ)*y*polarMinus θ)‖ := by
  have hf := polar_factors_norm_lower hθ
  have hb {u : ℂ} (hu : Real.exp (-s)≤‖u‖) : ρ*m/Real.exp s≤ρ*‖y‖*‖u‖ := by
    have hh := mul_le_mul (mul_le_mul_of_nonneg_left hy hρ) hu
      (Real.exp_pos (-s)).le (mul_nonneg hρ (hm.trans hy))
    simpa only [Real.exp_neg, div_eq_mul_inv] using hh
  constructor
  · simpa only [norm_mul, hz, one_mul, Complex.norm_of_nonneg hρ] using hb hf.1
  · simpa only [norm_mul, norm_star, hz, one_mul, Complex.norm_of_nonneg hρ] using hb hf.2

end ABCFlow.Annular

