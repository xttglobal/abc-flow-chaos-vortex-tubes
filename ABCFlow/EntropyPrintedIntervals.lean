/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EntropyConstants

/-! Exact rational interpretations of the narrow decimal intervals printed
in the paper (Section 3.1, Theorem A.3 and Appendix A.2), with exact rational
decimal semantics.
No numerical integration or measure-theoretic interpretation is asserted. -/
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

namespace ABCFlow.EntropyPrintedIntervals
open EntropyConstants

noncomputable def tightLower : ℝ := 12320546314285722 / 10000000000000000
noncomputable def tightUpper : ℝ := 12320546314285723 / 10000000000000000

theorem root_tight_bounds : tightLower ≤ root ∧ root ≤ tightUpper := by
  have he : renewalPolynomial root = 0 := by
    unfold renewalPolynomial
    linarith [root_equation]
  constructor
  · by_contra hn
    have h := polynomial_strictMonoOn root_gt_one.le
      (by norm_num [tightLower]) (lt_of_not_ge hn)
    have hl : renewalPolynomial tightLower < 0 := by
      norm_num [renewalPolynomial, tightLower]
    rw [he] at h
    linarith
  · by_contra hn
    have h := polynomial_strictMonoOn (by norm_num [tightUpper])
      root_gt_one.le (lt_of_not_ge hn)
    have hu : 0 < renewalPolynomial tightUpper := by
      norm_num [renewalPolynomial, tightUpper]
    rw [he] at h
    linarith

theorem root_printed_bounds :
    (12320546314285716 : ℝ) / 10000000000000000 ≤ root ∧
    root ≤ (12320546314285727 : ℝ) / 10000000000000000 := by
  have h := root_tight_bounds
  dsimp [tightLower, tightUpper] at h
  constructor <;> linarith

theorem log_root_printed_lower :
    (208683207820198 : ℝ) / 1000000000000000 ≤ Real.log root := by
  let z : ℝ := (tightLower - 1) / (tightLower + 1)
  have h := Real.sum_range_le_log_div
    (show (0 : ℝ) ≤ z by norm_num [z, tightLower])
    (show z < 1 by norm_num [z, tightLower]) 10
  have hz : (1 + z) / (1 - z) = tightLower := by
    norm_num [z, tightLower]
  rw [hz] at h
  have hr := Real.log_le_log (by norm_num [tightLower] : (0 : ℝ) < tightLower)
    root_tight_bounds.1
  norm_num [Finset.sum_range_succ, z, tightLower] at h
  norm_num [tightLower] at hr
  linarith

theorem log_root_printed_upper :
    Real.log root ≤ (20868320782019895 : ℝ) / 100000000000000000 := by
  let z : ℝ := (tightUpper - 1) / (tightUpper + 1)
  have h := Real.log_div_le_sum_range_add
    (show (0 : ℝ) ≤ z by norm_num [z, tightUpper])
    (show z < 1 by norm_num [z, tightUpper]) 10
  have hz : (1 + z) / (1 - z) = tightUpper := by
    norm_num [z, tightUpper]
  rw [hz] at h
  have hr := Real.log_le_log (lt_trans (by norm_num) root_gt_one)
    root_tight_bounds.2
  norm_num [Finset.sum_range_succ, z, tightUpper] at h
  norm_num [tightUpper] at hr
  linarith

theorem mean_lower : (158919274029660239 : ℝ) / 10000000000000000 ≤ meanTime := by
  have hr0 : 0 < root := lt_trans (by norm_num) root_gt_one
  have hp : root ^ 7 ≤ tightUpper ^ 7 := pow_le_pow_left₀ hr0.le root_tight_bounds.2 7
  have hd : 0 < root ^ 7 + 8 := by positivity
  unfold meanTime
  apply (le_div_iff₀ hd).mpr
  have hc : 0 ≤ (158919274029660239 : ℝ) / 10000000000000000 - selfTime := by
    norm_num [selfTime]
  have hm := mul_le_mul_of_nonneg_right hp hc
  have hn : tightUpper ^ 7 *
      ((158919274029660239 : ℝ) / 10000000000000000 - selfTime) ≤
      longTime - 8 * ((158919274029660239 : ℝ) / 10000000000000000) := by
    norm_num [tightUpper, selfTime, longTime]
  nlinarith

theorem mean_upper : meanTime ≤ (15891927402966024 : ℝ) / 1000000000000000 := by
  have hr0 : 0 < root := lt_trans (by norm_num) root_gt_one
  have hp : tightLower ^ 7 ≤ root ^ 7 :=
    pow_le_pow_left₀ (by norm_num [tightLower]) root_tight_bounds.1 7
  have hd : 0 < root ^ 7 + 8 := by positivity
  unfold meanTime
  apply (div_le_iff₀ hd).mpr
  have hc : 0 ≤ (15891927402966024 : ℝ) / 1000000000000000 - selfTime := by
    norm_num [selfTime]
  have hm := mul_le_mul_of_nonneg_right hp hc
  have hn : longTime - 8 * ((15891927402966024 : ℝ) / 1000000000000000) ≤
      tightLower ^ 7 * ((15891927402966024 : ℝ) / 1000000000000000 - selfTime) := by
    norm_num [tightLower, selfTime, longTime]
  nlinarith

theorem rate_printed_bounds :
    (13131396999790547 : ℝ) / 1000000000000000000 ≤ Real.log root / meanTime ∧
    Real.log root / meanTime ≤ (13131396999790702 : ℝ) / 1000000000000000000 := by
  constructor
  · apply (le_div_iff₀ meanTime_pos).mpr
    nlinarith [mean_upper, log_root_printed_lower]
  · apply (div_le_iff₀ meanTime_pos).mpr
    nlinarith [mean_lower, log_root_printed_upper]

end ABCFlow.EntropyPrintedIntervals

