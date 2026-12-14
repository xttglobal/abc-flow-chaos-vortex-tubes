/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

/-!
A lower bound on one binomial coefficient, obtained from the largest term
of `(1 + 4)^(5*m)`. No large binomial coefficient is evaluated.
-/

set_option autoImplicit false

namespace ABCFlow.BinomialMode

def term (m k : ℕ) : ℕ := (5 * m).choose k * 4 ^ (5 * m - k)

theorem recurrence (m k : ℕ) (hk : k < 5 * m) :
    4 * (k + 1) * term m (k + 1) = (5 * m - k) * term m k := by
  have h := Nat.choose_succ_right_eq (5 * m) k
  have he : 5 * m - k = (5 * m - (k + 1)) + 1 := by omega
  unfold term
  nth_rw 2 [he]
  rw [pow_succ]
  nlinarith [congrArg (fun a : ℕ => a * 4 ^ (5 * m - (k + 1)) * 4) h]

theorem increasing (m k : ℕ) (hk : k < m) : term m k ≤ term m (k + 1) := by
  have hr := recurrence m k (by omega)
  have hc : 4 * (k + 1) ≤ 5 * m - k := by omega
  have hh := Nat.mul_le_mul_right (term m k) hc
  nlinarith

theorem decreasing (m k : ℕ) (hm : m ≤ k) (hk : k < 5 * m) :
    term m (k + 1) ≤ term m k := by
  have hr := recurrence m k hk
  have hc : 5 * m - k ≤ 4 * (k + 1) := by omega
  have hh := Nat.mul_le_mul_right (term m k) hc
  nlinarith

theorem le_peak (m k : ℕ) (hk : k ≤ 5 * m) : term m k ≤ term m m := by
  by_cases hkm : k ≤ m
  · have hh : ∀ d, k + d ≤ m → term m k ≤ term m (k + d) := by
      intro d
      induction d with
      | zero => simp
      | succ d ih =>
        intro hd
        exact (ih (by omega)).trans (increasing m (k + d) (by omega))
    simpa [Nat.add_sub_of_le hkm] using hh (m - k) (by omega)
  · have hh : ∀ d, m + d ≤ 5 * m → term m (m + d) ≤ term m m := by
      intro d
      induction d with
      | zero => simp
      | succ d ih =>
        intro hd
        exact (decreasing m (m + d) (by omega) (by omega)).trans (ih (by omega))
    simpa [Nat.add_sub_of_le (by omega : m ≤ k)] using hh (k - m) (by omega)

theorem peak_bound (m : ℕ) :
    5 ^ (5 * m) ≤ (5 * m + 1) * ((5 * m).choose m * 4 ^ (4 * m)) := by
  have hs : 5 ^ (5 * m) = ∑ k ∈ Finset.range (5 * m + 1), term m k := by
    simpa [term, mul_comm] using (add_pow (1 : ℕ) 4 (5 * m))
  rw [hs]
  calc
    _ ≤ ∑ _k ∈ Finset.range (5 * m + 1), term m m :=
      Finset.sum_le_sum (fun k hk => le_peak m k (by simpa using Finset.mem_range.mp hk))
    _ = (5 * m + 1) * ((5 * m).choose m * 4 ^ (4 * m)) := by
      simp [term, show 5 * m - m = 4 * m by omega]

theorem log_choose_lower (m : ℕ) :
    (5 * m : ℝ) * Real.log 5 - (4 * m : ℝ) * Real.log 4 - Real.log (5 * m + 1) ≤
      Real.log (((5 * m).choose m : ℕ) : ℝ) := by
  have hp : 0 < ((5 * m).choose m : ℝ) := by
    exact_mod_cast Nat.choose_pos (show m ≤ 5 * m by omega)
  have hb : (5 : ℝ) ^ (5 * m) ≤ (5 * m + 1 : ℝ) *
      (((5 * m).choose m : ℝ) * (4 : ℝ) ^ (4 * m)) := by
    exact_mod_cast peak_bound m
  have hl := Real.log_le_log (by positivity) hb
  rw [Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity)
    (by positivity), Real.log_pow, Real.log_pow] at hl
  push_cast at hl
  linarith

end ABCFlow.BinomialMode
