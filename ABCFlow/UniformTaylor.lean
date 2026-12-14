/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TimeJets

/-!
# Uniform global bounds for the physical-time remainder

The normalized sine and cosine jets are bounded by `2^n` at every real
state. This follows from the exact convolution recurrence. Consequently
the position remainder is bounded globally and does not require a
separate enclosure of the intermediate state for this particular bound.
-/

namespace ABCFlow

open TimeJets

theorem trigJet_abs_le (n : ℕ) (x : Space) (i : Fin 3) :
    |sinJet n x i| ≤ (2 : ℝ) ^ n ∧ |cosJet n x i| ≤ (2 : ℝ) ^ n := by
  induction n using Nat.strong_induction_on generalizing i with
  | h n ih =>
    cases n with
    | zero =>
      simpa only [sinJet_zero, cosJet_zero, pow_zero] using
        And.intro (Real.abs_sin_le_one (x i)) (Real.abs_cos_le_one (x i))
    | succ n =>
      have hv (k : ℕ) (hk : k ≤ n) (j : Fin 3) : |velocityJet k x j| ≤ (2 : ℝ) ^ (k + 1) := by
        have hs := (ih k (by omega) (sinIndex j)).1
        have hc := (ih k (by omega) (cosIndex j)).2
        calc
          _ ≤ |sinJet k x (sinIndex j)| + |cosJet k x (cosIndex j)| := abs_add_le _ _
          _ ≤ (2 : ℝ) ^ k + 2 ^ k := add_le_add hs hc
          _ = 2 ^ (k + 1) := by rw [pow_succ]; ring
      have hsum (a : ℕ → ℝ) (ha : ∀ k ≤ n, |a k| ≤ (2 : ℝ) ^ k) :
          |∑ k ∈ Finset.range (n + 1), a k * velocityJet (n - k) x i| ≤
            (n + 1 : ℝ) * 2 ^ (n + 1) := by
        calc
          _ ≤ ∑ k ∈ Finset.range (n + 1), |a k * velocityJet (n - k) x i| :=
            Finset.abs_sum_le_sum_abs _ _
          _ ≤ ∑ _k ∈ Finset.range (n + 1), (2 : ℝ) ^ (n + 1) := by
            apply Finset.sum_le_sum
            intro k hk
            have hkn : k ≤ n := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
            rw [abs_mul]
            calc
              _ ≤ (2 : ℝ) ^ k * 2 ^ (n - k + 1) :=
                mul_le_mul (ha k hkn) (hv (n - k) (Nat.sub_le _ _) i) (abs_nonneg _) (by positivity)
              _ = 2 ^ (n + 1) := by rw [← pow_add]; congr 1; omega
          _ = (n + 1 : ℝ) * 2 ^ (n + 1) := by simp
      have hn : (0 : ℝ) < n + 1 := by positivity
      constructor
      · rw [sin_recurrence, abs_div, abs_of_pos hn, div_le_iff₀ hn]
        simpa only [mul_comm] using hsum (fun k => cosJet k x i)
          (fun k hk => (ih k (by omega) i).2)
      · rw [cos_recurrence, abs_div, abs_neg, abs_of_pos hn, div_le_iff₀ hn]
        simpa only [mul_comm] using hsum (fun k => sinJet k x i)
          (fun k hk => (ih k (by omega) i).1)

theorem velocityJet_abs_le (n : ℕ) (x : Space) (i : Fin 3) :
    |velocityJet n x i| ≤ (2 : ℝ) ^ (n + 1) := by
  have hs := (trigJet_abs_le n x (sinIndex i)).1
  have hc := (trigJet_abs_le n x (cosIndex i)).2
  calc
    _ ≤ |sinJet n x (sinIndex i)| + |cosJet n x (cosIndex i)| := abs_add_le _ _
    _ ≤ (2 : ℝ) ^ n + 2 ^ n := add_le_add hs hc
    _ = 2 ^ (n + 1) := by rw [pow_succ]; ring

theorem position_coefficient_abs_le (n : ℕ) (x : Space) (i : Fin 3) :
    |TimeTaylor.coefficient (n + 1) x i| ≤ (2 : ℝ) ^ (n + 1) / (n + 1) := by
  rw [position_recurrence, abs_div, abs_of_pos (by positivity : (0 : ℝ) < n + 1)]
  exact div_le_div_of_nonneg_right (velocityJet_abs_le n x i) (by positivity)

/-- A completely unconditional physical-time position remainder bound,
valid for every initial state, order, coordinate and nonnegative time. -/
theorem coverFlow_uniform_taylor_error (n : ℕ) (x : Space) (i : Fin 3) {t : ℝ} (ht : 0 ≤ t) :
    |coverFlow t x i - TimeTaylor.polynomial n x t i| ≤
      (2 : ℝ) ^ (n + 1) / (n + 1) * t ^ (n + 1) :=
  TimeTaylor.error_bound n x i (Y := Set.univ) (T := t)
    (fun _ _ => Set.mem_univ _) (fun y _ => position_coefficient_abs_le n y i) t ⟨ht, le_rfl⟩

theorem coverFlow_uniform_taylor_error_signed (n : ℕ) (x : Space) (i : Fin 3) (t : ℝ) :
    |coverFlow t x i - TimeTaylor.polynomial n x t i| ≤
      (2 : ℝ) ^ (n + 1) / (n + 1) * |t| ^ (n + 1) := by
  by_cases ht : t = 0
  · subst t
    simp
  obtain ⟨ξ, _, he⟩ := TimeTaylor.remainder_signed n x i ht
  rw [he, abs_mul, abs_pow]
  exact mul_le_mul_of_nonneg_right (position_coefficient_abs_le n (coverFlow ξ x) i)
    (by positivity)

end ABCFlow
