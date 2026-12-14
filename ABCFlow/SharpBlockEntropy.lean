/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BinomialMode
import ABCFlow.EntropyConstants
import ABCFlow.FixedWeightWords
import ABCFlow.SectionHorseshoe

/-! A direct physical entropy bound using 3/16 long-return frequency.
Binomial coefficients and large powers remain symbolic throughout.
-/
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

namespace ABCFlow.WeightedBinomialMode

def term (m k : ℕ) : ℕ := (16 * m).choose k * 3 ^ k * 13 ^ (16 * m - k)

theorem recurrence (m k : ℕ) (hk : k < 16 * m) :
    13 * (k + 1) * term m (k + 1) = 3 * (16 * m - k) * term m k := by
  have h := Nat.choose_succ_right_eq (16 * m) k
  have he : 16 * m - k = (16 * m - (k + 1)) + 1 := by omega
  have hp : 13 ^ (16 * m - k) = 13 ^ (16 * m - (k + 1)) * 13 := by
    rw [he, pow_succ]
  unfold term
  rw [hp, pow_succ]
  nlinarith [congrArg (fun a : ℕ => a * 3 ^ k * 13 ^ (16 * m - (k + 1)) * 3 * 13) h]

theorem increasing (m k : ℕ) (hk : k < 3 * m) : term m k ≤ term m (k + 1) := by
  have hr := recurrence m k (by omega)
  have hc : 13 * (k + 1) ≤ 3 * (16 * m - k) := by omega
  have hh := Nat.mul_le_mul_right (term m k) hc
  nlinarith

theorem decreasing (m k : ℕ) (hm : 3 * m ≤ k) (hk : k < 16 * m) :
    term m (k + 1) ≤ term m k := by
  have hr := recurrence m k hk
  have hc : 3 * (16 * m - k) ≤ 13 * (k + 1) := by omega
  have hh := Nat.mul_le_mul_right (term m k) hc
  nlinarith

theorem le_peak (m k : ℕ) (hk : k ≤ 16 * m) : term m k ≤ term m (3 * m) := by
  by_cases hkm : k ≤ 3 * m
  · have hh : ∀ d, k + d ≤ 3 * m → term m k ≤ term m (k + d) := by
      intro d
      induction d with
      | zero => simp
      | succ d ih =>
        intro hd
        exact (ih (by omega)).trans (increasing m (k + d) (by omega))
    simpa [Nat.add_sub_of_le hkm] using hh (3 * m - k) (by omega)
  · have hh : ∀ d, 3 * m + d ≤ 16 * m → term m (3 * m + d) ≤ term m (3 * m) := by
      intro d
      induction d with
      | zero => simp
      | succ d ih =>
        intro hd
        exact (decreasing m (3 * m + d) (by omega) (by omega)).trans (ih (by omega))
    simpa [Nat.add_sub_of_le (by omega : 3 * m ≤ k)] using hh (k - 3 * m) (by omega)

theorem peak_bound (m : ℕ) :
    16 ^ (16 * m) ≤ (16 * m + 1) *
      ((16 * m).choose (3 * m) * 3 ^ (3 * m) * 13 ^ (13 * m)) := by
  have hs : 16 ^ (16 * m) = ∑ k ∈ Finset.range (16 * m + 1), term m k := by
    simpa [term, mul_comm, mul_left_comm, mul_assoc] using (add_pow (3 : ℕ) 13 (16 * m))
  rw [hs]
  calc
    _ ≤ ∑ _k ∈ Finset.range (16 * m + 1), term m (3 * m) :=
      Finset.sum_le_sum (fun k hk => le_peak m k (by simpa using Finset.mem_range.mp hk))
    _ = _ := by simp [term, show 16 * m - 3 * m = 13 * m by omega]

theorem log_choose_lower (m : ℕ) :
    (16 * m : ℝ) * Real.log 16 - (3 * m : ℝ) * Real.log 3 -
      (13 * m : ℝ) * Real.log 13 - Real.log (16 * m + 1) ≤
      Real.log (((16 * m).choose (3 * m) : ℕ) : ℝ) := by
  have hp : 0 < ((16 * m).choose (3 * m) : ℝ) := by
    exact_mod_cast Nat.choose_pos (show 3 * m ≤ 16 * m by omega)
  have hb : (16 : ℝ) ^ (16 * m) ≤ (16 * m + 1 : ℝ) *
      (((16 * m).choose (3 * m) : ℝ) * (3 : ℝ) ^ (3 * m) * (13 : ℝ) ^ (13 * m)) := by
    exact_mod_cast peak_bound m
  have hl := Real.log_le_log (by positivity) hb
  rw [Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity)
    (by positivity), Real.log_mul (by positivity) (by positivity),
    Real.log_pow, Real.log_pow, Real.log_pow] at hl
  push_cast at hl
  linarith

end ABCFlow.WeightedBinomialMode

namespace ABCFlow.SharpBlockEntropy

theorem log_two_lower : (693147180559 : ℝ) / 1000000000000 < Real.log 2 := by
  have h := Real.sum_range_le_log_div
    (show (0 : ℝ) ≤ 1 / 3 by norm_num) (show (1 : ℝ) / 3 < 1 by norm_num) 14
  norm_num [Finset.sum_range_succ] at h
  linarith

theorem log_two_upper : Real.log 2 < (693147180560 : ℝ) / 1000000000000 := by
  have h := Real.log_div_le_sum_range_add
    (show (0 : ℝ) ≤ 1 / 3 by norm_num) (show (1 : ℝ) / 3 < 1 by norm_num) 14
  norm_num [Finset.sum_range_succ] at h
  linarith

theorem log_three_upper : Real.log 3 < (1098612288669 : ℝ) / 1000000000000 := by
  have h := Real.log_div_le_sum_range_add
    (show (0 : ℝ) ≤ 1 / 2 by norm_num) (show (1 : ℝ) / 2 < 1 by norm_num) 24
  norm_num [Finset.sum_range_succ] at h
  linarith

theorem log_thirteen_upper : Real.log 13 < (2564949357462 : ℝ) / 1000000000000 := by
  have h := Real.log_div_le_sum_range_add
    (show (0 : ℝ) ≤ 5 / 21 by norm_num) (show (5 : ℝ) / 21 < 1 by norm_num) 12
  norm_num [Finset.sum_range_succ] at h
  have he : Real.log ((13 : ℝ) / 8) = Real.log 13 - 3 * Real.log 2 := by
    rw [Real.log_div (by norm_num) (by norm_num)]
    congr 1
    have hlog := Real.log_pow (2 : ℝ) 3
    norm_num at hlog
    exact hlog
  rw [he] at h
  linarith [log_two_upper]

theorem log_length_upper :
    Real.log 1600000001 < 32 * ((693147180560 : ℝ) / 1000000000000) := by
  have h := Real.log_le_log (by norm_num : (0 : ℝ) < 1600000001)
    (by norm_num : (1600000001 : ℝ) ≤ 2 ^ (32 : ℕ))
  rw [Real.log_pow] at h
  norm_num only [Nat.cast_ofNat] at h
  linarith [log_two_upper]

theorem log_card_lower :
    (1313142 : ℝ) / 100000000 * 58799697325 <
      Real.log ((Nat.choose 1600000000 300000000 : ℕ) : ℝ) := by
  have h := WeightedBinomialMode.log_choose_lower 100000000
  have h' : 1600000000 * Real.log 16 - 300000000 * Real.log 3 -
      1300000000 * Real.log 13 - Real.log 1600000001 ≤
      Real.log ((Nat.choose 1600000000 300000000 : ℕ) : ℝ) := by
    simp only [show (16 * 100000000 : ℕ) = 1600000000 by decide,
      show (3 * 100000000 : ℕ) = 300000000 by decide, Nat.cast_ofNat] at h
    convert h using 1 <;> ring
  have he : Real.log 16 = 4 * Real.log 2 := by
    have hlog := Real.log_pow (2 : ℝ) 4
    norm_num at hlog
    exact hlog
  rw [he] at h'
  linarith [log_two_lower, log_three_upper, log_thirteen_upper, log_length_upper]

theorem block_cost_le :
    300000000 * EntropyConstants.longTime + 1300000000 * EntropyConstants.selfTime ≤
      (58799697325 : ℝ) := by
  norm_num [EntropyConstants.longTime, EntropyConstants.selfTime]

/-- A coarse upper bound, used only to compare the direct block rate with
    the paper's exact Perron-weighted numerical expression. -/
theorem log_root_upper :
    Real.log EntropyConstants.root < (208683208 : ℝ) / 1000000000 := by
  let z : ℝ := (EntropyConstants.upperRoot - 1) / (EntropyConstants.upperRoot + 1)
  have h := Real.log_div_le_sum_range_add
    (show (0 : ℝ) ≤ z by norm_num [z, EntropyConstants.upperRoot])
    (show z < 1 by norm_num [z, EntropyConstants.upperRoot]) 8
  have hz : (1 + z) / (1 - z) = EntropyConstants.upperRoot := by
    norm_num [z, EntropyConstants.upperRoot]
  rw [hz] at h
  norm_num [Finset.sum_range_succ, z, EntropyConstants.upperRoot] at h
  have hr := Real.log_le_log
    (lt_trans (by norm_num : (0 : ℝ) < 1) EntropyConstants.root_gt_one)
    EntropyConstants.root_bounds.2
  norm_num [EntropyConstants.upperRoot] at hr
  linarith

theorem meanTime_lower : (1589192 : ℝ) / 100000 ≤ EntropyConstants.meanTime := by
  have hr0 : 0 < EntropyConstants.root := lt_trans (by norm_num) EntropyConstants.root_gt_one
  have hp : EntropyConstants.root ^ 7 ≤ EntropyConstants.upperRoot ^ 7 :=
    pow_le_pow_left₀ hr0.le EntropyConstants.root_bounds.2 7
  have hd : 0 < EntropyConstants.root ^ 7 + 8 := by positivity
  unfold EntropyConstants.meanTime
  apply (le_div_iff₀ hd).mpr
  have hc : 0 ≤ (1589192 : ℝ) / 100000 - EntropyConstants.selfTime := by
    norm_num [EntropyConstants.selfTime]
  have hm := mul_le_mul_of_nonneg_right hp hc
  have hn : EntropyConstants.upperRoot ^ 7 *
      ((1589192 : ℝ) / 100000 - EntropyConstants.selfTime) ≤
      EntropyConstants.longTime - 8 * ((1589192 : ℝ) / 100000) := by
    norm_num [EntropyConstants.upperRoot, EntropyConstants.selfTime, EntropyConstants.longTime]
  nlinarith

theorem parry_expression_lt_block_rate :
    Real.log EntropyConstants.root / EntropyConstants.meanTime <
      (1313142 : ℝ) / 100000000 := by
  apply (div_lt_iff₀ EntropyConstants.meanTime_pos).mpr
  nlinarith [log_root_upper, meanTime_lower]

end ABCFlow.SharpBlockEntropy

namespace ABCFlow

theorem ReturnHorseshoe.entropy_gt_sharper_block (S : ReturnHorseshoe)
    (hupper : ∀ x, S.returnTime x ≤ SectionLegData.roofUpper (S.code x 0)) :
    (((1313142 : ℝ) / 100000000 : ℝ) : EReal) < flowEntropy := by
  let W := FixedWeightWords.family 1600000000 300000000
  have hW : 0 < W.card := by
    rw [FixedWeightWords.family_card]
    exact Nat.choose_pos (by norm_num)
  have hc : ∀ a ∈ W, ReturnHorseshoe.wordCost SectionLegData.roofUpper a ≤
      (58799697325 : ℝ) := by
    intro a ha
    rw [FixedWeightWords.family_cost SectionLegData.roofUpper ha]
    simpa [SectionLegData.roofUpper] using SharpBlockEntropy.block_cost_le
  have hr : (1313142 : ℝ) / 100000000 * 58799697325 < Real.log (W.card : ℝ) := by
    rw [FixedWeightWords.family_card]
    exact SharpBlockEntropy.log_card_lower
  simpa only [flowEntropy] using!
    S.entropy_gt_of_block SectionLegData.roofUpper hupper W hW (by norm_num) hc hr

/-- The manuscript's stronger Perron-weighted bound follows from the
    independent direct-block lower bound, without assuming an entropy formula. -/
theorem ReturnHorseshoe.entropy_ge_parry_expression (S : ReturnHorseshoe)
    (hupper : ∀ x, S.returnTime x ≤ SectionLegData.roofUpper (S.code x 0)) :
    ((Real.log EntropyConstants.root / EntropyConstants.meanTime : ℝ) : EReal) ≤
      flowEntropy := by
  have h : ((Real.log EntropyConstants.root / EntropyConstants.meanTime : ℝ) : EReal) <
      (((1313142 : ℝ) / 100000000 : ℝ) : EReal) := by
    exact EReal.coe_lt_coe_iff.mpr SharpBlockEntropy.parry_expression_lt_block_rate
  exact (h.trans (S.entropy_gt_sharper_block hupper)).le

end ABCFlow


