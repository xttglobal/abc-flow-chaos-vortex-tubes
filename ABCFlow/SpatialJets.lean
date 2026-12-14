/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.UniformTaylor

/-!
# Spatial regularity of the physical-time coefficients

The recurrence expresses each finite time coefficient as a smooth function
of the initial state. Bounds on its spatial derivative justify
differentiating the convergent position series, without assuming smooth
dependence for the flow used to define the coefficients.
-/

set_option autoImplicit false

namespace ABCFlow

open TimeJets
open scoped ContDiff

theorem trigJet_contDiff (n : ℕ) (i : Fin 3) (r : ℕ∞ω) :
    ContDiff ℝ r (fun x => sinJet n x i) ∧
      ContDiff ℝ r (fun x => cosJet n x i) := by
  induction n using Nat.strong_induction_on generalizing i with
  | h n ih =>
    cases n with
    | zero =>
      simpa only [sinJet_zero, cosJet_zero] using!
        And.intro (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff.sin
          (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff.cos
    | succ n =>
      have hv (k : ℕ) (hk : k ≤ n) : ContDiff ℝ r (fun x => velocityJet k x i) :=
        ((ih k (by omega) (sinIndex i)).1).add ((ih k (by omega) (cosIndex i)).2)
      constructor
      · simp only [sin_recurrence]
        exact (ContDiff.sum fun k hk =>
          ((ih k (Finset.mem_range.mp hk) i).2).mul
            (hv (n - k) (Nat.sub_le _ _))).div_const _
      · simp only [cos_recurrence]
        exact (ContDiff.sum fun k hk =>
          ((ih k (Finset.mem_range.mp hk) i).1).mul
            (hv (n - k) (Nat.sub_le _ _))).neg.div_const _

theorem velocityJet_contDiff (n : ℕ) (i : Fin 3) (r : ℕ∞ω) :
    ContDiff ℝ r (fun x => velocityJet n x i) :=
  ((trigJet_contDiff n (sinIndex i) r).1).add ((trigJet_contDiff n (cosIndex i) r).2)

theorem position_coefficient_contDiff (n : ℕ) (i : Fin 3) (r : ℕ∞ω) :
    ContDiff ℝ r (fun x => TimeTaylor.coefficient n x i) := by
  cases n with
  | zero =>
    simpa only [TimeTaylor.coefficient_zero] using!
      (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff
  | succ n =>
    simp only [position_recurrence]
    exact (velocityJet_contDiff n i r).div_const _

theorem trigJet_differentiable (n : ℕ) (i : Fin 3) :
    Differentiable ℝ (fun x => sinJet n x i) ∧
      Differentiable ℝ (fun x => cosJet n x i) :=
  ⟨((trigJet_contDiff n i 1).1).differentiable (by simp),
    ((trigJet_contDiff n i 1).2).differentiable (by simp)⟩

theorem velocityJet_differentiable (n : ℕ) (i : Fin 3) :
    Differentiable ℝ (fun x => velocityJet n x i) :=
  (velocityJet_contDiff n i 1).differentiable (by simp)

theorem position_coefficient_differentiable (n : ℕ) (i : Fin 3) :
    Differentiable ℝ (fun x => TimeTaylor.coefficient n x i) :=
  (position_coefficient_contDiff n i 1).differentiable (by simp)

theorem coordinate_projection_norm_le (i : Fin 3) :
    ‖(ContinuousLinearMap.proj i : Space →L[ℝ] ℝ)‖ ≤ 1 := by
  apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
  intro x
  simpa using norm_le_pi_norm x i

private theorem norm_fderiv_div_const {f : Space → ℝ} {x : Space}
    (hf : DifferentiableAt ℝ f x) (c : ℝ) :
    ‖fderiv ℝ (fun y => f y / c) x‖ = ‖fderiv ℝ f x‖ / |c| := by
  simp only [div_eq_mul_inv, fderiv_mul_const hf, norm_smul, Real.norm_eq_abs, abs_inv]
  ring

private theorem norm_fderiv_product_le {f g : Space → ℝ} {x : Space}
    (hf : DifferentiableAt ℝ f x) (hg : DifferentiableAt ℝ g x) :
    ‖fderiv ℝ (fun y => f y * g y) x‖ ≤
      |f x| * ‖fderiv ℝ g x‖ + |g x| * ‖fderiv ℝ f x‖ := by
  rw [fderiv_fun_mul hf hg]
  simpa only [norm_smul, Real.norm_eq_abs] using
    norm_add_le (f x • fderiv ℝ g x) (g x • fderiv ℝ f x)

/-- Uniform operator-norm bounds in the sup norm on `Space`. -/
theorem trigJet_fderiv_norm_le (n : ℕ) (x : Space) (i : Fin 3) :
    ‖fderiv ℝ (fun y => sinJet n y i) x‖ ≤ (n + 1 : ℝ) * 2 ^ n ∧
      ‖fderiv ℝ (fun y => cosJet n y i) x‖ ≤ (n + 1 : ℝ) * 2 ^ n := by
  induction n using Nat.strong_induction_on generalizing i with
  | h n ih =>
    cases n with
    | zero =>
      have hs := (hasFDerivAt_apply i x).sin.fderiv
      have hc := (hasFDerivAt_apply i x).cos.fderiv
      simp only [sinJet_zero, cosJet_zero, Nat.cast_zero, zero_add, pow_zero, mul_one]
      constructor
      · rw [hs, norm_smul, Real.norm_eq_abs]
        exact mul_le_one₀ (Real.abs_cos_le_one _) (norm_nonneg _)
          (coordinate_projection_norm_le i)
      · rw [hc, norm_smul, Real.norm_eq_abs, abs_neg]
        exact mul_le_one₀ (Real.abs_sin_le_one _) (norm_nonneg _)
          (coordinate_projection_norm_le i)
    | succ n =>
      have hv (k : ℕ) (hk : k ≤ n) (j : Fin 3) :
          ‖fderiv ℝ (fun y => velocityJet k y j) x‖ ≤ (k + 1 : ℝ) * 2 ^ (k + 1) := by
        rw [show (fun y => velocityJet k y j) =
          (fun y => sinJet k y (sinIndex j) + cosJet k y (cosIndex j)) from rfl,
          fderiv_fun_add ((trigJet_differentiable k (sinIndex j)).1 x)
            ((trigJet_differentiable k (cosIndex j)).2 x)]
        calc
          _ ≤ ‖fderiv ℝ (fun y => sinJet k y (sinIndex j)) x‖ +
              ‖fderiv ℝ (fun y => cosJet k y (cosIndex j)) x‖ := norm_add_le _ _
          _ ≤ (k + 1 : ℝ) * 2 ^ k + (k + 1 : ℝ) * 2 ^ k :=
            add_le_add (ih k (by omega) (sinIndex j)).1 (ih k (by omega) (cosIndex j)).2
          _ = _ := by rw [pow_succ]; ring
      have hsum (a : ℕ → Space → ℝ)
          (ha : ∀ k ≤ n, Differentiable ℝ (a k))
          (hval : ∀ k ≤ n, |a k x| ≤ (2 : ℝ) ^ k)
          (hder : ∀ k ≤ n, ‖fderiv ℝ (a k) x‖ ≤ (k + 1 : ℝ) * 2 ^ k) :
          ‖fderiv ℝ (fun y => ∑ k ∈ Finset.range (n + 1),
            a k y * velocityJet (n - k) y i) x‖ ≤
              (n + 1 : ℝ) * ((n + 2 : ℝ) * 2 ^ (n + 1)) := by
        rw [fderiv_fun_sum (A := fun k y => a k y * velocityJet (n - k) y i)
          (u := Finset.range (n + 1)) (fun k hk =>
          (ha k (Nat.le_of_lt_succ (Finset.mem_range.mp hk)) x).mul
            (velocityJet_differentiable (n - k) i x))]
        calc
          _ ≤ ∑ k ∈ Finset.range (n + 1),
              ‖fderiv ℝ (fun y => a k y * velocityJet (n - k) y i) x‖ := norm_sum_le _ _
          _ ≤ ∑ _k ∈ Finset.range (n + 1), (n + 2 : ℝ) * 2 ^ (n + 1) := by
            apply Finset.sum_le_sum
            intro k hk
            have hkn : k ≤ n := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
            have he : (k : ℝ) + (n - k : ℕ) = n := by exact_mod_cast Nat.add_sub_of_le hkn
            calc
              _ ≤ |a k x| * ‖fderiv ℝ (fun y => velocityJet (n - k) y i) x‖ +
                  |velocityJet (n - k) x i| * ‖fderiv ℝ (a k) x‖ :=
                norm_fderiv_product_le (ha k hkn x) (velocityJet_differentiable _ i x)
              _ ≤ (2 : ℝ) ^ k * ((n - k + 1 : ℝ) * 2 ^ (n - k + 1)) +
                  2 ^ (n - k + 1) * ((k + 1 : ℝ) * 2 ^ k) := by
                have hc : ((n - k : ℕ) : ℝ) = n - k := Nat.cast_sub hkn
                simpa only [hc] using add_le_add
                  (mul_le_mul (hval k hkn) (hv (n - k) (Nat.sub_le _ _) i)
                    (norm_nonneg _) (by positivity))
                  (mul_le_mul (velocityJet_abs_le (n - k) x i) (hder k hkn)
                    (norm_nonneg _) (by positivity))
              _ = (n + 2 : ℝ) * 2 ^ (n + 1) := by
                have hp : (2 : ℝ) ^ k * 2 ^ (n - k + 1) = 2 ^ (n + 1) := by
                  rw [← pow_add]; congr 1; omega
                nlinarith [hp]
          _ = _ := by simp
      have hs := hsum (fun k y => cosJet k y i)
        (fun k _ => (trigJet_differentiable k i).2)
        (fun k _ => (trigJet_abs_le k x i).2)
        (fun k hk => (ih k (by omega) i).2)
      have hc := hsum (fun k y => sinJet k y i)
        (fun k _ => (trigJet_differentiable k i).1)
        (fun k _ => (trigJet_abs_le k x i).1)
        (fun k hk => (ih k (by omega) i).1)
      have hd (a : ℕ → Space → ℝ) (ha : ∀ k, Differentiable ℝ (a k)) :
          DifferentiableAt ℝ (fun y => ∑ k ∈ Finset.range (n + 1),
            a k y * velocityJet (n - k) y i) x :=
        DifferentiableAt.fun_sum fun k _ => (ha k x).mul (velocityJet_differentiable _ i x)
      have hn : (0 : ℝ) < n + 1 := by positivity
      constructor
      · simp only [sin_recurrence]
        rw [norm_fderiv_div_const (hd _ (fun k => (trigJet_differentiable k i).2)),
          abs_of_pos hn, div_le_iff₀ hn]
        convert! hs using 1
        push_cast
        ring
      · simp only [cos_recurrence]
        rw [norm_fderiv_div_const
          (f := fun y => -(∑ k ∈ Finset.range (n + 1), sinJet k y i * velocityJet (n - k) y i))
          (hd _ (fun k => (trigJet_differentiable k i).1)).neg,
          fderiv_fun_neg, norm_neg, abs_of_pos hn, div_le_iff₀ hn]
        convert! hc using 1
        push_cast
        ring

theorem velocityJet_fderiv_norm_le (n : ℕ) (x : Space) (i : Fin 3) :
    ‖fderiv ℝ (fun y => velocityJet n y i) x‖ ≤ (n + 1 : ℝ) * 2 ^ (n + 1) := by
  change ‖fderiv ℝ (fun y => sinJet n y (sinIndex i) + cosJet n y (cosIndex i)) x‖ ≤ _
  rw [fderiv_fun_add ((trigJet_differentiable n (sinIndex i)).1 x)
    ((trigJet_differentiable n (cosIndex i)).2 x)]
  calc
    _ ≤ ‖fderiv ℝ (fun y => sinJet n y (sinIndex i)) x‖ +
        ‖fderiv ℝ (fun y => cosJet n y (cosIndex i)) x‖ := norm_add_le _ _
    _ ≤ (n + 1 : ℝ) * 2 ^ n + (n + 1 : ℝ) * 2 ^ n :=
      add_le_add (trigJet_fderiv_norm_le n x (sinIndex i)).1
        (trigJet_fderiv_norm_le n x (cosIndex i)).2
    _ = _ := by rw [pow_succ]; ring

theorem position_coefficient_fderiv_norm_le (n : ℕ) (x : Space) (i : Fin 3) :
    ‖fderiv ℝ (fun y => TimeTaylor.coefficient n y i) x‖ ≤ (2 : ℝ) ^ n := by
  cases n with
  | zero =>
    simpa only [TimeTaylor.coefficient_zero, (hasFDerivAt_apply i x).fderiv, pow_zero] using
      coordinate_projection_norm_le i
  | succ n =>
    simp only [position_recurrence]
    have hn : (0 : ℝ) < n + 1 := by positivity
    rw [norm_fderiv_div_const (velocityJet_differentiable n i x), abs_of_pos hn,
      div_le_iff₀ hn]
    simpa only [mul_comm] using velocityJet_fderiv_norm_le n x i

end ABCFlow
