/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SpatialJets
import Mathlib.Analysis.Calculus.ContDiff.Bounds

/-!
# Bounds for all spatial derivatives of the actual time coefficients

Leibniz's rule and the binomial identity give a uniform bound
`(n+1)^m * 2^n` for the spatial derivative of order `m` of either
trigonometric time coefficient of order `n`.
-/

set_option autoImplicit false

namespace ABCFlow

open TimeJets
open scoped ContDiff

private theorem norm_iterated_projection_comp_le (m : ℕ) (i : Fin 3) (x : Space)
    {f : ℝ → ℝ} (hf : ContDiff ℝ m f) (hb : ∀ y, |iteratedDeriv m f y| ≤ 1) :
    ‖iteratedFDeriv ℝ m (fun y : Space => f (y i)) x‖ ≤ 1 := by
  change ‖iteratedFDeriv ℝ m (f ∘ (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ)) x‖ ≤ 1
  rw [(ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).iteratedFDeriv_comp_right hf x le_rfl]
  apply (ContinuousMultilinearMap.norm_compContinuousLinearMap_le _ _).trans
  rw [norm_iteratedFDeriv_eq_norm_iteratedDeriv, Real.norm_eq_abs]
  apply mul_le_one₀ (hb _) (Finset.prod_nonneg fun _ _ => norm_nonneg _)
  exact Finset.prod_le_one (fun _ _ => norm_nonneg _) (fun _ _ => coordinate_projection_norm_le i)

private theorem norm_iterated_product_majorant (m : ℕ) (x : Space) {f g : Space → ℝ}
    (hf : ContDiff ℝ m f) (hg : ContDiff ℝ m g) {a b P Q : ℝ}
    (ha : 0 ≤ a) (_hb : 0 ≤ b) (hP : 0 ≤ P) (_hQ : 0 ≤ Q)
    (hfB : ∀ j ≤ m, ‖iteratedFDeriv ℝ j f x‖ ≤ a ^ j * P)
    (hgB : ∀ j ≤ m, ‖iteratedFDeriv ℝ j g x‖ ≤ b ^ j * Q) :
    ‖iteratedFDeriv ℝ m (fun y => f y * g y) x‖ ≤ (a + b) ^ m * (P * Q) := by
  apply (norm_iteratedFDeriv_mul_le hf hg x le_rfl).trans
  calc
    _ ≤ ∑ j ∈ Finset.range (m + 1),
        (m.choose j : ℝ) * (a ^ j * P) * (b ^ (m - j) * Q) := by
      apply Finset.sum_le_sum
      intro j hj
      gcongr
      · exact hfB j (Nat.le_of_lt_succ (Finset.mem_range.mp hj))
      · exact hgB (m - j) (Nat.sub_le _ _)
    _ = (a + b) ^ m * (P * Q) := by
      rw [add_pow, Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro j _
      ring

private theorem norm_iterated_div_const (m : ℕ) (x : Space) {f : Space → ℝ}
    (hf : ContDiff ℝ m f) (c : ℝ) :
    ‖iteratedFDeriv ℝ m (fun y => f y / c) x‖ = ‖iteratedFDeriv ℝ m f x‖ / |c| := by
  have he : (fun y => f y / c) = fun y => c⁻¹ • f y := by
    funext y
    simp only [smul_eq_mul, div_eq_mul_inv, mul_comm]
  rw [he, iteratedFDeriv_const_smul_apply' hf.contDiffAt, norm_smul, Real.norm_eq_abs, abs_inv]
  ring

theorem trigJet_iteratedFDeriv_norm_le (n m : ℕ) (x : Space) (i : Fin 3) :
    ‖iteratedFDeriv ℝ m (fun y => sinJet n y i) x‖ ≤ (n + 1 : ℝ) ^ m * 2 ^ n ∧
      ‖iteratedFDeriv ℝ m (fun y => cosJet n y i) x‖ ≤ (n + 1 : ℝ) ^ m * 2 ^ n := by
  induction n using Nat.strong_induction_on generalizing m i with
  | h n ih =>
    cases n with
    | zero =>
      simp only [sinJet_zero, cosJet_zero, Nat.cast_zero, zero_add, one_pow, pow_zero, mul_one]
      exact ⟨norm_iterated_projection_comp_le m i x Real.contDiff_sin
        (Real.abs_iteratedDeriv_sin_le_one m),
        norm_iterated_projection_comp_le m i x Real.contDiff_cos
          (Real.abs_iteratedDeriv_cos_le_one m)⟩
    | succ n =>
      have hv (k : ℕ) (hk : k ≤ n) (l : ℕ) (j : Fin 3) :
          ‖iteratedFDeriv ℝ l (fun y => velocityJet k y j) x‖ ≤
            (k + 1 : ℝ) ^ l * 2 ^ (k + 1) := by
        change ‖iteratedFDeriv ℝ l
          (fun y => sinJet k y (sinIndex j) + cosJet k y (cosIndex j)) x‖ ≤ _
        rw [fun_iteratedFDeriv_add_apply
          ((trigJet_contDiff k (sinIndex j) l).1).contDiffAt
          ((trigJet_contDiff k (cosIndex j) l).2).contDiffAt]
        calc
          _ ≤ ‖iteratedFDeriv ℝ l (fun y => sinJet k y (sinIndex j)) x‖ +
              ‖iteratedFDeriv ℝ l (fun y => cosJet k y (cosIndex j)) x‖ := norm_add_le _ _
          _ ≤ (k + 1 : ℝ) ^ l * 2 ^ k + (k + 1 : ℝ) ^ l * 2 ^ k :=
            add_le_add (ih k (by omega) l (sinIndex j)).1 (ih k (by omega) l (cosIndex j)).2
          _ = _ := by rw [pow_succ]; ring
      have hsum (a : ℕ → Space → ℝ)
          (ha : ∀ k, ContDiff ℝ m (a k))
          (hB : ∀ k ≤ n, ∀ l, ‖iteratedFDeriv ℝ l (a k) x‖ ≤ (k + 1 : ℝ) ^ l * 2 ^ k) :
          ‖iteratedFDeriv ℝ m (fun y => ∑ k ∈ Finset.range (n + 1),
            a k y * velocityJet (n - k) y i) x‖ ≤
              (n + 1 : ℝ) * ((n + 2 : ℝ) ^ m * 2 ^ (n + 1)) := by
        rw [iteratedFDeriv_fun_sum_apply (f := fun k y => a k y * velocityJet (n - k) y i)
          (fun k _ => ((ha k).mul (velocityJet_contDiff (n - k) i m)).contDiffAt)]
        apply (norm_sum_le _ _).trans
        calc
          _ ≤ ∑ _k ∈ Finset.range (n + 1), (n + 2 : ℝ) ^ m * 2 ^ (n + 1) := by
            apply Finset.sum_le_sum
            intro k hk
            have hkn : k ≤ n := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
            have h := norm_iterated_product_majorant m x (ha k)
              (velocityJet_contDiff (n - k) i m)
              (by positivity) (by positivity) (by positivity) (by positivity)
              (fun l _ => hB k hkn l)
              (fun l _ => hv (n - k) (Nat.sub_le _ _) l i)
            have he : (k + 1 : ℝ) + ((n - k : ℕ) + 1 : ℝ) = n + 2 := by
              rw [Nat.cast_sub hkn]
              ring
            have hp : (2 : ℝ) ^ k * 2 ^ (n - k + 1) = 2 ^ (n + 1) := by
              rw [← pow_add]
              congr 1
              omega
            simpa only [he, hp] using h
          _ = _ := by simp
      have hs := hsum (fun k y => cosJet k y i)
        (fun k => (trigJet_contDiff k i m).2)
        (fun k hk l => (ih k (by omega) l i).2)
      have hc := hsum (fun k y => sinJet k y i)
        (fun k => (trigJet_contDiff k i m).1)
        (fun k hk l => (ih k (by omega) l i).1)
      have hd (a : ℕ → Space → ℝ) (ha : ∀ k, ContDiff ℝ m (a k)) :
          ContDiff ℝ m (fun y => ∑ k ∈ Finset.range (n + 1),
            a k y * velocityJet (n - k) y i) :=
        ContDiff.sum fun k _ => (ha k).mul (velocityJet_contDiff (n - k) i m)
      have hn : (0 : ℝ) < n + 1 := by positivity
      constructor
      · simp only [sin_recurrence]
        rw [norm_iterated_div_const m x (hd _ (fun k => (trigJet_contDiff k i m).2)),
          abs_of_pos hn, div_le_iff₀ hn]
        convert! hs using 1
        push_cast
        rw [show (n : ℝ) + 1 + 1 = n + 2 by ring, mul_comm]
      · simp only [cos_recurrence]
        rw [norm_iterated_div_const m x
          (f := fun y => -(∑ k ∈ Finset.range (n + 1), sinJet k y i * velocityJet (n - k) y i))
          (hd _ (fun k => (trigJet_contDiff k i m).1)).neg]
        change ‖iteratedFDeriv ℝ m
          (-(fun y => ∑ k ∈ Finset.range (n + 1), sinJet k y i * velocityJet (n - k) y i)) x‖ /
            |(n : ℝ) + 1| ≤ _
        rw [iteratedFDeriv_neg_apply, norm_neg, abs_of_pos hn, div_le_iff₀ hn]
        convert! hc using 1
        push_cast
        rw [show (n : ℝ) + 1 + 1 = n + 2 by ring, mul_comm]

theorem velocityJet_iteratedFDeriv_norm_le (n m : ℕ) (x : Space) (i : Fin 3) :
    ‖iteratedFDeriv ℝ m (fun y => velocityJet n y i) x‖ ≤
      (n + 1 : ℝ) ^ m * 2 ^ (n + 1) := by
  change ‖iteratedFDeriv ℝ m
    (fun y => sinJet n y (sinIndex i) + cosJet n y (cosIndex i)) x‖ ≤ _
  rw [fun_iteratedFDeriv_add_apply
    ((trigJet_contDiff n (sinIndex i) m).1).contDiffAt
    ((trigJet_contDiff n (cosIndex i) m).2).contDiffAt]
  calc
    _ ≤ ‖iteratedFDeriv ℝ m (fun y => sinJet n y (sinIndex i)) x‖ +
        ‖iteratedFDeriv ℝ m (fun y => cosJet n y (cosIndex i)) x‖ := norm_add_le _ _
    _ ≤ (n + 1 : ℝ) ^ m * 2 ^ n + (n + 1 : ℝ) ^ m * 2 ^ n :=
      add_le_add (trigJet_iteratedFDeriv_norm_le n m x (sinIndex i)).1
        (trigJet_iteratedFDeriv_norm_le n m x (cosIndex i)).2
    _ = _ := by rw [pow_succ]; ring

theorem position_coefficient_iteratedFDeriv_norm_le (n m : ℕ) (x : Space) (i : Fin 3) :
    ‖iteratedFDeriv ℝ m (fun y => TimeTaylor.coefficient (n + 1) y i) x‖ ≤
      ((n + 1 : ℝ) ^ m * 2 ^ (n + 1)) / (n + 1) := by
  simp only [position_recurrence]
  rw [norm_iterated_div_const m x (velocityJet_contDiff n i m),
    abs_of_pos (by positivity : (0 : ℝ) < n + 1)]
  exact div_le_div_of_nonneg_right (velocityJet_iteratedFDeriv_norm_le n m x i) (by positivity)

end ABCFlow
