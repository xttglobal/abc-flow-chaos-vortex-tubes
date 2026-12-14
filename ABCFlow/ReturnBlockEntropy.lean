/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ReturnWordBlocks

/-!
Convert exponential counts of bounded-cost return-word blocks into a lower
bound for mathlib's entropy of the physical time-one map. A fixed initial
observation margin disappears in the exponential growth rate.
-/

set_option autoImplicit false

namespace ABCFlow.ReturnHorseshoe

open Set Dynamics ExpGrowth Filter
open scoped Uniformity NNReal ENNReal

theorem block_entropy_bound (S : ReturnHorseshoe) (upper : Fin 2 → ℝ)
    (hupper : ∀ x, S.returnTime x ≤ upper (S.code x 0)) {L : ℕ}
    (W : Finset (Fin L → Fin 2)) (hW : 0 < W.card) {B : ℕ} (hB : 0 < B)
    (hcost : ∀ a ∈ W, wordCost upper a ≤ (B : ℝ)) :
    (Real.log (W.card : ℝ) : EReal) ≤ (B : EReal) * flowEntropy := by
  obtain ⟨ε, hε, U, hU, hwords⟩ := S.exists_block_word_bound upper hupper W hcost
  have hB' : (0 : ℝ) < B := by exact_mod_cast hB
  obtain ⟨C, hC⟩ := exists_nat_gt (ε / B)
  have hmargin : ε < (C : ℝ) * B := (div_lt_iff₀ hB').mp hC
  let u : ℕ → ℝ≥0∞ := fun n => (netMaxcard (torusFlow 1) univ U n).toENNReal
  have hu : Monotone u := fun n m hnm =>
    ENat.toENNReal_mono (netMaxcard_monotone_time (torusFlow 1) univ U hnm)
  have hdom : ∀ᶠ n in atTop, (W.card : ℝ≥0∞) ^ n ≤ (W.card : ℝ≥0∞) ^ C * u (B * n) := by
    filter_upwards [eventually_ge_atTop C] with n hn
    have htime : ((n - C : ℕ) : ℝ) * B + ε < ((B * n : ℕ) : ℝ) := by
      rw [Nat.cast_sub hn, Nat.cast_mul]
      nlinarith
    have hh := ENat.toENNReal_mono (hwords (n - C) (B * n) htime)
    have hh' : (W.card : ℝ≥0∞) ^ (n - C) ≤ u (B * n) := by simpa [u] using hh
    calc
      (W.card : ℝ≥0∞) ^ n = (W.card : ℝ≥0∞) ^ C * (W.card : ℝ≥0∞) ^ (n - C) := by
        rw [← pow_add, show C + (n - C) = n by omega]
      _ ≤ (W.card : ℝ≥0∞) ^ C * u (B * n) :=
        mul_le_mul_of_nonneg_left hh' (by positivity)
  have hg : ENNReal.log (W.card : ℝ≥0∞) ≤ (B : EReal) * netEntropyEntourage (torusFlow 1) univ U := by
    calc
      ENNReal.log (W.card : ℝ≥0∞) = expGrowthSup (fun n => (W.card : ℝ≥0∞) ^ n) :=
        expGrowthSup_pow.symm
      _ ≤ expGrowthSup (fun n => u (B * n)) :=
        expGrowthSup_le_of_eventually_le (by finiteness) hdom
      _ = (B : EReal) * expGrowthSup u := hu.expGrowthSup_comp_mul (Nat.ne_of_gt hB)
      _ = (B : EReal) * netEntropyEntourage (torusFlow 1) univ U := rfl
  have hlog : ENNReal.log (W.card : ℝ≥0∞) = (Real.log (W.card : ℝ) : EReal) := by
    simpa using ENNReal.log_ofReal_of_pos (show (0 : ℝ) < W.card by exact_mod_cast hW)
  rw [hlog] at hg
  exact hg.trans (mul_le_mul_of_nonneg_left
    (netEntropyEntourage_le_coverEntropy (torusFlow 1) univ hU) (by positivity))

theorem entropy_gt_of_block (S : ReturnHorseshoe) (upper : Fin 2 → ℝ)
    (hupper : ∀ x, S.returnTime x ≤ upper (S.code x 0)) {L : ℕ}
    (W : Finset (Fin L → Fin 2)) (hW : 0 < W.card) {B : ℕ} (hB : 0 < B)
    (hcost : ∀ a ∈ W, wordCost upper a ≤ (B : ℝ)) {c : ℝ}
    (hrate : c * B < Real.log (W.card : ℝ)) : (c : EReal) < flowEntropy := by
  have hg := S.block_entropy_bound upper hupper W hW hB hcost
  by_contra h
  have hh := mul_le_mul_of_nonneg_left (le_of_not_gt h) (show (0 : EReal) ≤ B by positivity)
  have hle : (Real.log (W.card : ℝ) : EReal) ≤ ((B : ℝ) * c : ℝ) := by
    simpa only [EReal.coe_mul, EReal.coe_natCast] using hg.trans hh
  have hreal : Real.log (W.card : ℝ) ≤ (B : ℝ) * c := by exact_mod_cast hle
  linarith

end ABCFlow.ReturnHorseshoe
