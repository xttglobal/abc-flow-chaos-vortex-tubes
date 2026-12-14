/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BinomialMode
import ABCFlow.EntropyConstants

/-!
Exact logarithmic and physical-time estimates for blocks with 80,000 short
returns and 20,000 long returns. The binomial coefficient is kept symbolic.
-/

set_option autoImplicit false

namespace ABCFlow.BlockEntropyConstants

theorem log_five_lower : (16094 : ℝ) / 10000 < Real.log 5 := by
  have h := Real.sum_range_le_log_div
    (show (0 : ℝ) ≤ 2 / 3 by norm_num) (show (2 : ℝ) / 3 < 1 by norm_num) 10
  norm_num [Finset.sum_range_succ] at h
  linarith

theorem log_two_upper : Real.log 2 < (69315 : ℝ) / 100000 := by
  have h := Real.log_div_le_sum_range_add
    (show (0 : ℝ) ≤ 1 / 3 by norm_num) (show (1 : ℝ) / 3 < 1 by norm_num) 6
  norm_num [Finset.sum_range_succ] at h
  linarith

theorem log_four_upper : Real.log 4 < (13863 : ℝ) / 10000 := by
  have he : Real.log 4 = 2 * Real.log 2 := by
    simpa only [show (2 : ℝ) ^ 2 = 4 by norm_num, Nat.cast_ofNat] using
      Real.log_pow (2 : ℝ) 2
  rw [he]
  linarith [log_two_upper]

theorem log_length_upper : Real.log 100001 < 17 * ((69315 : ℝ) / 100000) := by
  have h := Real.log_le_log (by norm_num : (0 : ℝ) < 100001)
    (by norm_num : (100001 : ℝ) ≤ 2 ^ (17 : ℕ))
  rw [Real.log_pow] at h
  norm_num only [Nat.cast_ofNat] at h
  linarith [log_two_upper]

theorem log_card_lower :
    (131 : ℝ) / 10000 * 3814436 < Real.log ((Nat.choose 100000 20000 : ℕ) : ℝ) := by
  have h := BinomialMode.log_choose_lower 20000
  have h' : 100000 * Real.log 5 - 80000 * Real.log 4 - Real.log 100001 ≤
      Real.log ((Nat.choose 100000 20000 : ℕ) : ℝ) := by
    convert! h using 1
    norm_num
  linarith [log_five_lower, log_four_upper, log_length_upper]

theorem block_cost_le :
    20000 * EntropyConstants.longTime + 80000 * EntropyConstants.selfTime ≤ (3814436 : ℝ) := by
  norm_num [EntropyConstants.longTime, EntropyConstants.selfTime]

end ABCFlow.BlockEntropyConstants
