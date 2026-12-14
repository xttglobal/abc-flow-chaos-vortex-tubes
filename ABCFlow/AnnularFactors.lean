/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularNormalization

/-! Normalized factors of the actual paired extensions retain their literal
Cartesian inputs. Common-domain and denominator hypotheses are explicit. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular
open NormalForm

def plusFactor (F : (ℂ × ℂ) → ℂ) (z : ℂ) (ρ : ℝ) (θ y : ℂ) : ℂ :=
  F (polarCartesian ρ θ y)/(z*((ρ : ℂ)*y*polarPlus θ))

def minusFactor (G : (ℂ × ℂ) → ℂ) (z : ℂ) (ρ : ℝ) (θ y : ℂ) : ℂ :=
  G (polarCartesian ρ θ y)/(star z*((ρ : ℂ)*y*polarMinus θ))

theorem polar_denominators_ne {z θ y : ℂ} {ρ m s : ℝ}
    (hz : ‖z‖=1) (hρ : 0<ρ) (hm : 0 < m) (hy : m ≤ ‖y‖) (hθ : |θ.im| ≤ s) :
    z*((ρ : ℂ)*y*polarPlus θ)≠0 ∧ star z*((ρ : ℂ)*y*polarMinus θ)≠0 := by
  have hh := polar_denominator_lower hz hρ.le hm.le hy hθ
  have hp : 0<ρ*m/Real.exp s := div_pos (mul_pos hρ hm) (Real.exp_pos s)
  exact ⟨norm_pos_iff.mp (hp.trans_le hh.1),norm_pos_iff.mp (hp.trans_le hh.2)⟩

theorem polar_cubic_normalization {z θ y : ℂ} {ρ m s : ℝ} (τ : ℝ)
    (hz : ‖z‖=1) (hρ : 0<ρ) (hm : 0 < m) (hy : m ≤ ‖y‖) (hθ : |θ.im| ≤ s) :
    cartesianCubic z τ (polarCartesian ρ θ y)/(z*((ρ : ℂ)*y*polarPlus θ))=
        1+Complex.I*(τ : ℂ)*(ρ : ℂ)^2*y^2 ∧
    cartesianConjugateCubic z τ (polarCartesian ρ θ y)/(star z*((ρ : ℂ)*y*polarMinus θ))=
        1-Complex.I*(τ : ℂ)*(ρ : ℂ)^2*y^2 := by
  have hd := polar_denominators_ne hz hρ hm hy hθ
  have hp := cubic_plus_div ((ρ : ℂ)*y*polarMinus θ) τ
    (mul_ne_zero_iff.mp hd.1).1 (mul_ne_zero_iff.mp hd.1).2
  have hn := cubic_minus_div ((ρ : ℂ)*y*polarPlus θ) τ
    (mul_ne_zero_iff.mp hd.2).1 (mul_ne_zero_iff.mp hd.2).2
  rw [polar_scaled_product] at hp hn
  constructor
  · simpa only [polarCartesian, mul_assoc] using hp
  · simpa only [polarCartesian, mul_assoc] using hn

theorem actual_factor_error {F G : (ℂ × ℂ) → ℂ} {z θ y : ℂ} {τ C r ρ m M s : ℝ}
    (hF : ∀ Z : ℂ × ℂ, ‖Z‖≤r → ‖F Z-cartesianCubic z τ Z‖≤C*‖Z‖^4)
    (hG : ∀ Z : ℂ × ℂ, ‖Z‖≤r → ‖G Z-cartesianConjugateCubic z τ Z‖≤C*‖Z‖^4)
    (hC : 0≤C) (hz : ‖z‖=1) (hρ : 0<ρ) (hm : 0 < m)
    (hy : m ≤ ‖y‖) (hyM : ‖y‖≤M) (hθ : |θ.im| ≤ s) (hdom : ρ*M*Real.exp s≤r) :
    ‖plusFactor F z ρ θ y-(1+Complex.I*(τ : ℂ)*(ρ : ℂ)^2*y^2)‖≤
        C*ρ^3*M^4*(Real.exp s)^5/m ∧
    ‖minusFactor G z ρ θ y-(1-Complex.I*(τ : ℂ)*(ρ : ℂ)^2*y^2)‖≤
        C*ρ^3*M^4*(Real.exp s)^5/m := by
  have hZ := polarCartesian_norm hρ.le hθ hyM
  have hM := (norm_nonneg y).trans hyM
  have hden := polar_denominator_lower hz hρ.le hm.le hy hθ
  have hpoly := polar_cubic_normalization τ hz hρ hm hy hθ
  have hp := normalized_remainder_bound hC hρ hM (Real.exp_pos s) hm hZ
    (hF _ (hZ.trans hdom)) hden.1
  have hn := normalized_remainder_bound hC hρ hM (Real.exp_pos s) hm hZ
    (hG _ (hZ.trans hdom)) hden.2
  rw [hpoly.1] at hp
  rw [hpoly.2] at hn
  exact ⟨hp,hn⟩

end ABCFlow.Annular

