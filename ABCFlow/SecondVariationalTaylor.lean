/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HigherVariationalTaylor
import ABCFlow.FlowHessian

/-!
# A computable tail bound for the actual flow Hessian

The normalized position coefficient of order `k` has second spatial
derivative norm at most `k * 2^k`. Summing this sharper geometric tail
gives an arbitrary-order rational expression for Hessian certificates.
-/

set_option autoImplicit false

namespace ABCFlow.TimeTaylor

noncomputable def secondTail (n : ℕ) (r : ℝ) : ℝ :=
  r ^ (n + 1) * ((n + 1 : ℝ) / (1 - r) + r / (1 - r) ^ 2)

theorem secondTail_nonneg (n : ℕ) {r : ℝ} (hr0 : 0 ≤ r) (hr : r < 1) :
    0 ≤ secondTail n r := by
  unfold secondTail
  have hd : 0 < 1 - r := by linarith
  positivity

theorem secondTail_mono (n : ℕ) {a b : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : b < 1) :
    secondTail n a ≤ secondTail n b := by
  have hb0 : 0 ≤ b := ha.trans hab
  have hda : 0 < 1 - a := by linarith
  have hdb : 0 < 1 - b := by linarith
  unfold secondTail
  apply mul_le_mul (pow_le_pow_left₀ ha hab _) _ (by positivity) (by positivity)
  apply add_le_add
  · exact div_le_div₀ (by positivity) le_rfl hdb (by linarith)
  · exact div_le_div₀ hb0 hab (by positivity) (pow_le_pow_left₀ hdb.le (by linarith) 2)

theorem secondTail_hasSum (n : ℕ) {r : ℝ} (hr : ‖r‖ < 1) :
    HasSum (fun k : ℕ => (k + n + 1 : ℝ) * r ^ (k + (n + 1))) (secondTail n r) := by
  have ha := hasSum_coe_mul_geometric_of_norm_lt_one hr
  have hb := (hasSum_geometric_of_norm_lt_one hr).mul_left (n + 1 : ℝ)
  convert! (ha.add hb).mul_right (r ^ (n + 1)) using 1
  · funext k
    rw [pow_add]
    ring
  · simp only [secondTail]
    ring

theorem second_coefficient_term_norm_le (n : ℕ) (x : Space) (i : Fin 3) (t : ℝ) :
    ‖iteratedFDeriv ℝ 2 (fun y => coefficient (n + 1) y i * t ^ (n + 1)) x‖ ≤
      (n + 1 : ℝ) * (2 * |t|) ^ (n + 1) := by
  have he : (fun y => coefficient (n + 1) y i * t ^ (n + 1)) =
      fun y => t ^ (n + 1) • coefficient (n + 1) y i := by
    funext y
    exact mul_comm _ _
  rw [he, iteratedFDeriv_const_smul_apply'
    (position_coefficient_contDiff (n + 1) i 2).contDiffAt,
    norm_smul, Real.norm_eq_abs, abs_pow]
  calc
    _ ≤ |t| ^ (n + 1) * (((n + 1 : ℝ) ^ 2 * 2 ^ (n + 1)) / (n + 1)) :=
      mul_le_mul_of_nonneg_left (position_coefficient_iteratedFDeriv_norm_le n 2 x i)
        (by positivity)
    _ = _ := by
      have hn : (n + 1 : ℝ) ≠ 0 := by positivity
      field_simp
      rw [mul_pow]
      ring

theorem remainder_second_derivative_bound (n : ℕ) (x : Space) (i : Fin 3)
    {t : ℝ} (ht : |t| < 1 / 2) :
    ‖iteratedFDeriv ℝ 2 (fun y => coverFlow t y i - polynomial n y t i) x‖ ≤
      secondTail n (2 * |t|) := by
  rw [remainder_iteratedFDeriv_eq_tsum n 2 x i ht]
  have hr : ‖2 * |t|‖ < 1 := by rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]; linarith
  have hsum := secondTail_hasSum n hr
  have hb (k : ℕ) :
      ‖iteratedFDeriv ℝ 2 (fun y => coefficient (k + (n + 1)) y i * t ^ (k + (n + 1))) x‖ ≤
        (k + n + 1 : ℝ) * (2 * |t|) ^ (k + (n + 1)) := by
    simpa only [Nat.add_assoc, Nat.cast_add] using second_coefficient_term_norm_le (k + n) x i t
  have hs := Summable.of_nonneg_of_le (fun k => norm_nonneg _) hb hsum.summable
  exact (norm_tsum_le_tsum_norm hs).trans ((hs.tsum_le_tsum hb hsum.summable).trans_eq hsum.tsum_eq)

noncomputable def secondCoefficient (n : ℕ) (x u v : Space) (i : Fin 3) : ℝ :=
  iteratedFDeriv ℝ 2 (fun y => coefficient n y i) x ![u, v]

theorem polynomial_second_derivative (n : ℕ) (x u v : Space) (i : Fin 3) (t : ℝ) :
    iteratedFDeriv ℝ 2 (fun y => polynomial n y t i) x ![u, v] =
      ∑ k ∈ Finset.range (n + 1), t ^ k * secondCoefficient k x u v i := by
  have he : (fun y => polynomial n y t i) =
      fun y => ∑ k ∈ Finset.range (n + 1), t ^ k • coefficient k y i := by
    funext y
    simp only [polynomial, smul_eq_mul]
    apply Finset.sum_congr rfl
    intro k _
    exact mul_comm _ _
  rw [he, iteratedFDeriv_fun_sum_apply
    (fun k _ => ((position_coefficient_contDiff k i 2).const_smul (t ^ k)).contDiffAt), sum_apply]
  apply Finset.sum_congr rfl
  intro k _
  rw [iteratedFDeriv_const_smul_apply' (position_coefficient_contDiff k i 2).contDiffAt]
  rfl

/-- The Hessian in this estimate is the second derivative of the actual
flow, and the bound is valid for every pair of initial directions. -/
theorem coverFlow_hessian_apply_error (n : ℕ) (x u v : Space) (i : Fin 3)
    {t : ℝ} (ht : |t| < 1 / 2) :
    |flowHessian t x u v i - ∑ k ∈ Finset.range (n + 1), t ^ k * secondCoefficient k x u v i| ≤
      secondTail n (2 * |t|) * (‖u‖ * ‖v‖) := by
  have hf : ContDiff ℝ 2 (fun y => coverFlow t y i) :=
    (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff.comp (coverFlow_contDiff_spatial t 2)
  have hp : ContDiff ℝ 2 (fun y => polynomial n y t i) := by
    unfold polynomial
    exact ContDiff.sum fun k _ => (position_coefficient_contDiff k i 2).mul contDiff_const
  have he := (iteratedFDeriv ℝ 2 (fun y => coverFlow t y i - polynomial n y t i) x).le_opNorm ![u, v]
  have hb := mul_le_mul_of_nonneg_right (remainder_second_derivative_bound n x i ht)
    (show 0 ≤ ∏ j : Fin 2, ‖(![u, v] j)‖ from Finset.prod_nonneg fun _ _ => norm_nonneg _)
  have h := he.trans hb
  rw [fun_iteratedFDeriv_sub_apply hf.contDiffAt hp.contDiffAt, sub_apply,
    ← flowHessian_coordinate, polynomial_second_derivative] at h
  simpa only [Real.norm_eq_abs, Fin.prod_univ_succ, Matrix.cons_val_zero, Matrix.cons_val_succ,
    Fin.prod_univ_zero, mul_one] using h

end ABCFlow.TimeTaylor
