/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularFactors
import ABCFlow.AnnularLogCoordinates
import Mathlib.Tactic.FieldSimp

/-! Scalar sixth-order estimates for normalized annular factors.
The domain, factor-error, and smallness gates remain explicit. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular
open NormalForm

private theorem scale_power_drop {t : ℝ} (ht : 0≤t) (ht1 : t≤1) (n : ℕ) :
    t^(n+2)≤t^n := by
  have ht2 : t^2≤1 := by nlinarith
  calc
    t^(n+2) = t^n*t^2 := by rw [pow_add]
    _ ≤ t^n*1 := mul_le_mul_of_nonneg_left ht2 (pow_nonneg ht n)
    _ = t^n := mul_one _

theorem scaled_factor_near_one {A b : ℂ} {t T B : ℝ}
    (ht : 0≤t) (ht1 : t≤1) (hB : 0≤B)
    (hb : ‖b‖≤T*t^4) (herr : ‖A-(1+b)‖≤B*t^6) :
    ‖A-1‖≤(T+B)*t^4 := by
  have hid : A-1=(A-(1+b))+b := by ring
  have hpow : t^6≤t^4 := scale_power_drop ht ht1 4
  calc
    ‖A-1‖ ≤ ‖A-(1+b)‖+‖b‖ := by rw [hid]; exact norm_add_le _ _
    _ ≤ B*t^6+T*t^4 := add_le_add herr hb
    _ ≤ B*t^4+T*t^4 := add_le_add (mul_le_mul_of_nonneg_left hpow hB) (le_refl _)
    _ = (T+B)*t^4 := by ring

theorem scaled_factor_log_error {A b : ℂ} {t T B : ℝ}
    (ht : 0≤t) (ht1 : t≤1) (hB : 0≤B)
    (hb : ‖b‖≤T*t^4) (herr : ‖A-(1+b)‖≤B*t^6)
    (hsmall : (T+B)*t^4≤1/2) :
    ‖Complex.log A-b‖≤(B+(T+B)^2)*t^6 := by
  have hnear := scaled_factor_near_one ht ht1 hB hb herr
  have hlog := log_factor_error hnear hsmall herr
  have hpow : t^8≤t^6 := scale_power_drop ht ht1 6
  calc
    ‖Complex.log A-b‖ ≤ B*t^6+((T+B)*t^4)^2 := hlog
    _ = B*t^6+(T+B)^2*t^8 := by ring
    _ ≤ B*t^6+(T+B)^2*t^6 :=
      add_le_add (le_refl _) (mul_le_mul_of_nonneg_left hpow (sq_nonneg _))
    _ = (B+(T+B)^2)*t^6 := by ring

theorem angle_log_error {A B b : ℂ} {ε : ℝ}
    (hA : ‖Complex.log A-b‖≤ε) (hB : ‖Complex.log B+b‖≤ε) :
    ‖angleIncrement A B-b/Complex.I‖≤ε := by
  have hid : angleIncrement A B-b/Complex.I=
      (Complex.log A-Complex.log B-2*b)/(2*Complex.I) := by
    unfold angleIncrement
    field_simp
    <;> ring
  rw [hid, norm_div, norm_mul, Complex.norm_two, Complex.norm_I, mul_one]
  apply (div_le_iff₀ (by norm_num : (0 : ℝ)<2)).mpr
  have hh := (paired_log_cancellation hA hB).2
  nlinarith

theorem scaled_pair_coordinates {A D b : ℂ} {t T B : ℝ}
    (ht : 0≤t) (ht1 : t≤1) (hB : 0≤B)
    (hb : ‖b‖≤T*t^4)
    (hA : ‖A-(1+b)‖≤B*t^6) (hD : ‖D-(1-b)‖≤B*t^6)
    (hsmall : (T+B)*t^4≤1/2) :
    ‖A-1‖≤1/2 ∧ ‖D-1‖≤1/2 ∧
      ‖radialLog A D‖≤(B+(T+B)^2)*t^6 ∧
      ‖angleIncrement A D-b/Complex.I‖≤(B+(T+B)^2)*t^6 := by
  have hbneg : ‖-b‖≤T*t^4 := by simpa only [norm_neg] using hb
  have hDneg : ‖D-(1+ -b)‖≤B*t^6 := by simpa only [sub_eq_add_neg] using hD
  have hlogA := scaled_factor_log_error ht ht1 hB hb hA hsmall
  have hlogD : ‖Complex.log D+b‖≤(B+(T+B)^2)*t^6 := by
    simpa only [sub_neg_eq_add] using
      scaled_factor_log_error ht ht1 hB hbneg hDneg hsmall
  refine ⟨(scaled_factor_near_one ht ht1 hB hb hA).trans hsmall,
    (scaled_factor_near_one ht ht1 hB hbneg hDneg).trans hsmall,?_,?_⟩
  · exact half_sum_log_bound hlogA hlogD
  · exact angle_log_error hlogA hlogD

theorem scaled_radial_displacement {A D y : ℂ} {t L M : ℝ}
    (ht : 0≤t) (hL : 0≤L) (hy : ‖y‖≤M)
    (hlog : ‖radialLog A D‖≤L*t^6) (hsmall : L*t^6≤1) :
    ‖y*Complex.exp (radialLog A D)-y‖≤2*M*L*t^6 := by
  have hM : 0≤M := (norm_nonneg y).trans hy
  have hexp := Complex.norm_exp_sub_one_le (hlog.trans hsmall)
  have hid : y*Complex.exp (radialLog A D)-y=
      y*(Complex.exp (radialLog A D)-1) := by ring
  rw [hid, norm_mul]
  calc
    ‖y‖*‖Complex.exp (radialLog A D)-1‖ ≤ M*(2*‖radialLog A D‖) :=
      mul_le_mul hy hexp (norm_nonneg _) hM
    _ ≤ M*(2*(L*t^6)) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hlog (by norm_num)) hM
    _ = 2*M*L*t^6 := by ring

theorem scaled_twist_norm {τ t M : ℝ} {y : ℂ}
    (ht : 0≤t) (hy : ‖y‖≤M) :
    ‖Complex.I*(τ : ℂ)*(t : ℂ)^4*y^2‖≤(|τ| * M^2)*t^4 := by
  have hM : 0≤M := (norm_nonneg y).trans hy
  have hysq : ‖y‖^2≤M^2 := by nlinarith [norm_nonneg y]
  rw [norm_mul, norm_mul, norm_mul, Complex.norm_I, one_mul,
    Complex.norm_real, Real.norm_eq_abs, norm_pow, norm_pow,
    Complex.norm_of_nonneg ht]
  calc
    |τ| * t^4*‖y‖^2 ≤ |τ| * t^4*M^2 :=
      mul_le_mul_of_nonneg_left hysq (by positivity)
    _ = (|τ| * M^2)*t^4 := by ring

theorem actual_factor_error_scaled
    {F G : (ℂ × ℂ) → ℂ} {z θ y : ℂ} {τ C r t m M s : ℝ}
    (hF : ∀ Z : ℂ × ℂ, ‖Z‖≤r → ‖F Z-cartesianCubic z τ Z‖≤C*‖Z‖^4)
    (hG : ∀ Z : ℂ × ℂ, ‖Z‖≤r → ‖G Z-cartesianConjugateCubic z τ Z‖≤C*‖Z‖^4)
    (hC : 0≤C) (hz : ‖z‖=1) (ht : 0<t) (hm : 0 < m)
    (hy : m ≤ ‖y‖) (hyM : ‖y‖≤M) (hθ : |θ.im| ≤ s) (hdom : t^2*M*Real.exp s≤r) :
    ‖plusFactor F z (t^2) θ y-(1+Complex.I*(τ : ℂ)*(t : ℂ)^4*y^2)‖≤
        (C*M^4*(Real.exp s)^5/m)*t^6 ∧
    ‖minusFactor G z (t^2) θ y-(1-Complex.I*(τ : ℂ)*(t : ℂ)^4*y^2)‖≤
        (C*M^4*(Real.exp s)^5/m)*t^6 := by
  have hh := actual_factor_error hF hG hC hz (pow_pos ht 2) hm hy hyM hθ hdom
  have hc : ((t^2 : ℝ) : ℂ)^2=(t : ℂ)^4 := by rw [Complex.ofReal_pow]; ring
  have hr : C*(t^2)^3*M^4*(Real.exp s)^5/m=(C*M^4*(Real.exp s)^5/m)*t^6 := by ring
  simpa only [hc, hr] using hh

end ABCFlow.Annular

