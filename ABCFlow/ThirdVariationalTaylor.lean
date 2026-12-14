/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ThirdSpatialBounds

/-! Exact rational tails for third spatial derivatives of the physical-time
Taylor series. No numerical flow certificate is asserted in this module. -/

set_option autoImplicit false

namespace ABCFlow.TimeTaylor

noncomputable def thirdTail (n : ℕ) (r : ℝ) : ℝ :=
  r ^ (n + 1) * ((n + 1 : ℝ) ^ 2 / (1 - r) +
    2 * (n + 1 : ℝ) * r / (1 - r) ^ 2 + r * (1 + r) / (1 - r) ^ 3)

theorem thirdTail_nonneg (n : ℕ) {r : ℝ} (hr0 : 0 ≤ r) (hr : r < 1) :
    0 ≤ thirdTail n r := by
  unfold thirdTail
  have hd : 0 < 1 - r := by linarith
  positivity

theorem thirdTail_mono (n : ℕ) {a b : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : b < 1) :
    thirdTail n a ≤ thirdTail n b := by
  have hb0 := ha.trans hab
  have hda : 0 < 1 - a := by linarith
  have hdb : 0 < 1 - b := by linarith
  unfold thirdTail
  apply mul_le_mul (pow_le_pow_left₀ ha hab _) _ (by positivity) (by positivity)
  apply add_le_add
  · apply add_le_add
    · exact div_le_div₀ (by positivity) le_rfl hdb (by linarith)
    · exact div_le_div₀ (by positivity)
        (mul_le_mul_of_nonneg_left hab (by positivity)) (by positivity)
        (pow_le_pow_left₀ hdb.le (by linarith) 2)
  · exact thirdSpatialMajorant_mono ha hab hb

theorem thirdTail_hasSum (n : ℕ) {r : ℝ} (hr : ‖r‖ < 1) :
    HasSum (fun k : ℕ => (k + n + 1 : ℝ) ^ 2 * r ^ (k + (n + 1)))
      (thirdTail n r) := by
  have hsq := thirdSpatialMajorant_hasSum hr
  have hlin := (hasSum_choose_mul_geometric_of_norm_lt_one 1 hr).mul_right r
  have hzero := (hasSum_geometric_of_norm_lt_one hr).mul_right r
  have hd : 1 - r ≠ 0 := by
    have hh := le_abs_self r
    rw [← Real.norm_eq_abs] at hh
    linarith
  convert! ((hsq.add (hlin.mul_left (2 * (n : ℝ)))).add
    (hzero.mul_left ((n : ℝ) ^ 2))).mul_right (r ^ n) using 1
  · funext k
    simp only [Nat.choose_one_right, Nat.cast_add, Nat.cast_one, pow_add, pow_one]
    ring
  · unfold thirdTail thirdSpatialMajorant
    simp only [pow_succ]
    field_simp
    ring

theorem remainder_third_derivative_bound (n : ℕ) (x : Space) (i : Fin 3)
    {t : ℝ} (ht : |t| < 1 / 2) :
    ‖iteratedFDeriv ℝ 3 (fun y => coverFlow t y i - polynomial n y t i) x‖ ≤
      thirdTail n (2 * |t|) := by
  rw [remainder_iteratedFDeriv_eq_tsum n 3 x i ht]
  have hr : ‖2 * |t|‖ < 1 := by
    rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    linarith
  have hsum := thirdTail_hasSum n hr
  have hb (k : ℕ) :
      ‖iteratedFDeriv ℝ 3 (fun y => coefficient (k + (n + 1)) y i * t ^ (k + (n + 1))) x‖ ≤
        (k + n + 1 : ℝ) ^ 2 * (2 * |t|) ^ (k + (n + 1)) := by
    simpa only [Nat.add_assoc, Nat.cast_add] using third_coefficient_term_norm_le (k + n) x i t
  have hs := Summable.of_nonneg_of_le (fun k => norm_nonneg _) hb hsum.summable
  exact (norm_tsum_le_tsum_norm hs).trans
    ((hs.tsum_le_tsum hb hsum.summable).trans_eq hsum.tsum_eq)

noncomputable def thirdCoefficient (n : ℕ) (x u v w : Space) (i : Fin 3) : ℝ :=
  iteratedFDeriv ℝ 3 (fun y => coefficient n y i) x ![u, v, w]

theorem polynomial_third_derivative (n : ℕ) (x u v w : Space) (i : Fin 3) (t : ℝ) :
    iteratedFDeriv ℝ 3 (fun y => polynomial n y t i) x ![u, v, w] =
      ∑ k ∈ Finset.range (n + 1), t ^ k * thirdCoefficient k x u v w i := by
  have he : (fun y => polynomial n y t i) =
      fun y => ∑ k ∈ Finset.range (n + 1), t ^ k • coefficient k y i := by
    funext y
    simp only [polynomial, smul_eq_mul]
    apply Finset.sum_congr rfl
    intro k _
    exact mul_comm _ _
  rw [he, iteratedFDeriv_fun_sum_apply
    (fun k _ => ((position_coefficient_contDiff k i 3).const_smul (t ^ k)).contDiffAt), sum_apply]
  apply Finset.sum_congr rfl
  intro k _
  rw [iteratedFDeriv_const_smul_apply' (position_coefficient_contDiff k i 3).contDiffAt]
  rfl

/-- Error of the actual third spatial derivative, for every source point and
every three real directions, with no unproved numerical premises. -/
theorem coverFlow_third_apply_error (n : ℕ) (x u v w : Space) (i : Fin 3)
    {t : ℝ} (ht : |t| < 1 / 2) :
    |iteratedFDeriv ℝ 3 (fun y => coverFlow t y i) x ![u, v, w] -
      ∑ k ∈ Finset.range (n + 1), t ^ k * thirdCoefficient k x u v w i| ≤
      thirdTail n (2 * |t|) * (‖u‖ * (‖v‖ * ‖w‖)) := by
  have hf : ContDiff ℝ 3 (fun y => coverFlow t y i) :=
    (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff.comp (coverFlow_contDiff_spatial t 3)
  have hp : ContDiff ℝ 3 (fun y => polynomial n y t i) := by
    unfold polynomial
    exact ContDiff.sum fun k _ => (position_coefficient_contDiff k i 3).mul contDiff_const
  have he := (iteratedFDeriv ℝ 3
    (fun y => coverFlow t y i - polynomial n y t i) x).le_opNorm ![u, v, w]
  have hb := mul_le_mul_of_nonneg_right (remainder_third_derivative_bound n x i ht)
    (show 0 ≤ ∏ j : Fin 3, ‖(![u, v, w] j)‖ from Finset.prod_nonneg fun _ _ => norm_nonneg _)
  have h := he.trans hb
  rw [fun_iteratedFDeriv_sub_apply hf.contDiffAt hp.contDiffAt, sub_apply,
    polynomial_third_derivative] at h
  simpa only [Real.norm_eq_abs, Fin.prod_univ_succ, Matrix.cons_val_zero, Matrix.cons_val_succ,
    Fin.prod_univ_zero, mul_one] using h

end ABCFlow.TimeTaylor

