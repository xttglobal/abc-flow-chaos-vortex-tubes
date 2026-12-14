/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FourierMajorant
import Mathlib.Tactic.Linarith

/-! Explicit conservative cubic strip-loss estimate, with all delta dependence
proved. This is a scalar bound, not a holomorphy or Newton theorem. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

theorem polynomial_exp_absorb {δ x : ℝ} (hδ : 0<δ) (hx : 0≤x) :
    x^2*Real.exp (-δ*x)≤(8/δ^2)*Real.exp (-δ*x/2) := by
  have ht : 0≤δ*x/2 := by positivity
  have hh := Real.pow_div_factorial_le_exp (δ*x/2) ht 2
  norm_num at hh
  have hpoly : x^2≤(8/δ^2)*Real.exp (δ*x/2) := by
    rw [div_mul_eq_mul_div]
    apply (le_div_iff₀ (sq_pos_of_pos hδ)).mpr
    nlinarith only [hh]
  have he : Real.exp (δ*x/2)*Real.exp (-δ*x)=Real.exp (-δ*x/2) := by
    rw [← Real.exp_add]
    congr 1
    ring
  calc
    _ ≤ ((8/δ^2)*Real.exp (δ*x/2))*Real.exp (-δ*x) :=
      mul_le_mul_of_nonneg_right hpoly (Real.exp_pos _).le
    _ = _ := by rw [mul_assoc,he]

theorem exp_neg_le_linear {x : ℝ} (hx : 0≤x) (hx1 : x≤1) :
    Real.exp (-x)≤1-x/2 := by
  have hp : 0<1+x := by linarith
  calc
    _ = 1/Real.exp x := by rw [Real.exp_neg,one_div]
    _ ≤ 1/(1+x) := one_div_le_one_div_of_le hp (by simpa [add_comm] using Real.add_one_le_exp x)
    _ ≤ 1-x/2 := by
      apply (div_le_iff₀ hp).mpr
      nlinarith [mul_nonneg hx (sub_nonneg.mpr hx1)]

theorem geometric_gap_inv_bound {δ : ℝ} (hδ : 0<δ) (hδ1 : δ≤1) :
    (1-Real.exp (-δ/2))⁻¹≤4/δ := by
  have hh := exp_neg_le_linear (show 0≤δ/2 by positivity) (show δ/2≤1 by linarith)
  have hgap : δ/4≤1-Real.exp (-δ/2) := by
    rw [← neg_div] at hh
    linarith
  calc
    _ = 1/(1-Real.exp (-δ/2)) := by rw [one_div]
    _ ≤ 1/(δ/4) := one_div_le_one_div_of_le (by positivity) hgap
    _ = 4/δ := by field_simp

theorem natural_majorant_bound {δ : ℝ} (hδ : 0<δ) (hδ1 : δ≤1) :
    (∑' n : ℕ, (n : ℝ)^2*Real.exp (-δ*(n : ℝ)))≤32/δ^3 := by
  let q := Real.exp (-δ/2)
  have hq : |q|<1 := by
    rw [abs_of_pos (Real.exp_pos _)]
    exact Real.exp_lt_one_iff.mpr (by linarith)
  have hg := (hasSum_geometric_of_abs_lt_one hq).mul_left (8/δ^2)
  have he (n : ℕ) : Real.exp (-δ*(n : ℝ)/2)=q^n := by
    rw [← Real.exp_nat_mul]
    congr 1
    ring
  have hbound (n : ℕ) : (n : ℝ)^2*Real.exp (-δ*(n : ℝ))≤(8/δ^2)*q^n := by
    rw [← he]
    exact polynomial_exp_absorb hδ (Nat.cast_nonneg n)
  have hn := Real.summable_pow_mul_exp_neg_nat_mul 2 hδ
  calc
    _ ≤ ∑' n : ℕ, (8/δ^2)*q^n := hn.tsum_le_tsum hbound hg.summable
    _ = (8/δ^2)*(1-q)⁻¹ := hg.tsum_eq
    _ ≤ (8/δ^2)*(4/δ) := mul_le_mul_of_nonneg_left (geometric_gap_inv_bound hδ hδ1) (by positivity)
    _ = 32/δ^3 := by field_simp; ring

theorem integer_majorant_bound {δ : ℝ} (hδ : 0<δ) (hδ1 : δ≤1) :
    (∑' k : ℤ, majorant δ k)≤64/δ^3 := by
  have he := tsum_nat_add_neg (majorant_summable hδ)
  have hn (n : ℕ) : majorant δ (n : ℤ)+majorant δ (-(n : ℤ))=
      2*((n : ℝ)^2*Real.exp (-δ*(n : ℝ))) := by
    simp only [majorant,Int.natAbs_neg,Int.natAbs_natCast]
    ring
  have hz : majorant δ 0=0 := by simp [majorant]
  simp only [hn,hz,add_zero] at he
  rw [tsum_mul_left] at he
  rw [← he]
  calc
    _ ≤ 2*(32/δ^3) := mul_le_mul_of_nonneg_left (natural_majorant_bound hδ hδ1) (by norm_num)
    _ = 64/δ^3 := by ring

theorem solution_norm_cubic_loss {a : ℤ → ℂ} {ω r σ K C : ℝ} {z : ℂ}
    (hK : 0≤K) (hC : 0≤C) (hσ : σ<r) (hwidth : r-σ≤1)
    (ha : ∀ k : ℤ, ‖a k‖≤K*Real.exp (-r*(k.natAbs : ℝ)))
    (hd : ∀ k : ℤ, k≠0 → ‖(divisor ω k)⁻¹‖≤C*(k.natAbs : ℝ)^2)
    (hz : |z.im|≤σ) : ‖solution a ω z‖≤64*K*C/(r-σ)^3 := by
  calc
    _ ≤ (K*C)*∑' k : ℤ, majorant (r-σ) k := solution_norm_majorant hK hC hσ ha hd hz
    _ ≤ (K*C)*(64/(r-σ)^3) := mul_le_mul_of_nonneg_left
      (integer_majorant_bound (sub_pos.mpr hσ) hwidth) (mul_nonneg hK hC)
    _ = _ := by ring

end ABCFlow.Cohomological

