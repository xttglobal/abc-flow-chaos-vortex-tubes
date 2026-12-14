/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ReturnBlockEntropy
import Mathlib.Dynamics.TopologicalEntropy.Semiconj

/-! Physical block entropy localized to any set containing the certified
return invariant set. The points of every dynamical net already lie there;
no enlargement to the full torus is necessary for the lower bound.
-/
set_option autoImplicit false
namespace ABCFlow.ReturnHorseshoe
open Set Dynamics ExpGrowth Filter
open scoped Uniformity NNReal ENNReal

theorem wordNet_subset (S : ReturnHorseshoe) {L : ℕ}
    (W : Finset (Fin L → Fin 2)) : (S.wordNet W : Set Torus) ⊆ S.invariantSet := by
  classical
  intro x hx
  simp only [wordNet, Finset.mem_coe] at hx
  obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp hx
  exact (S.pointOfWord a).property

theorem exists_weighted_word_bound_on (S : ReturnHorseshoe)
    (K : Set Torus) (hK : S.invariantSet ⊆ K) (upper : Fin 2 → ℝ)
    (hupper : ∀ x, S.returnTime x ≤ upper (S.code x 0)) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ U : Set (Torus × Torus), U ∈ 𝓤 Torus ∧
      ∀ L N : ℕ, ∀ W : Finset (Fin L → Fin 2),
        (∀ a ∈ W, wordCost upper a + ε < N) →
        (W.card : ℕ∞) ≤ netMaxcard (torusFlow 1) K U N := by
  obtain ⟨ε, hε, δ, hδ, hcontrol⟩ := S.exists_discrete_symbol_control
  refine ⟨ε, hε, metricEntourage δ, metricEntourage_mem hδ, ?_⟩
  intro L N W hcost
  have hnet : IsDynNetIn (torusFlow 1) K (metricEntourage δ) N (S.wordNet W) :=
    ⟨(S.wordNet_subset W).trans hK,
      (S.wordNet_isDynNetIn upper hupper hcontrol W hcost).2⟩
  simpa only [S.wordNet_card] using hnet.card_le_netMaxcard

theorem exists_block_word_bound_on (S : ReturnHorseshoe)
    (K : Set Torus) (hK : S.invariantSet ⊆ K) (upper : Fin 2 → ℝ)
    (hupper : ∀ x, S.returnTime x ≤ upper (S.code x 0)) {L : ℕ}
    (W : Finset (Fin L → Fin 2)) {B : ℝ} (hB : ∀ a ∈ W, wordCost upper a ≤ B) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ U : Set (Torus × Torus), U ∈ 𝓤 Torus ∧
      ∀ n N : ℕ, n * B + ε < N →
        ((W.card ^ n : ℕ) : ℕ∞) ≤ netMaxcard (torusFlow 1) K U N := by
  obtain ⟨ε, hε, U, hU, hwords⟩ := S.exists_weighted_word_bound_on K hK upper hupper
  refine ⟨ε, hε, U, hU, ?_⟩
  intro n N hn
  have hh := hwords (n * L) N (ReturnWordBlocks.family W n) (fun a ha =>
    (add_le_add (ReturnWordBlocks.family_cost upper W hB n ha) le_rfl).trans_lt hn)
  simpa only [ReturnWordBlocks.family_card] using hh


theorem block_entropy_bound_on (S : ReturnHorseshoe)
    (K : Set Torus) (hK : S.invariantSet ⊆ K) (upper : Fin 2 → ℝ)
    (hupper : ∀ x, S.returnTime x ≤ upper (S.code x 0)) {L : ℕ}
    (W : Finset (Fin L → Fin 2)) (hW : 0 < W.card) {B : ℕ} (hB : 0 < B)
    (hcost : ∀ a ∈ W, wordCost upper a ≤ (B : ℝ)) :
    (Real.log (W.card : ℝ) : EReal) ≤ (B : EReal) * (coverEntropy (torusFlow 1) K) := by
  obtain ⟨ε, hε, U, hU, hwords⟩ := S.exists_block_word_bound_on K hK upper hupper W hcost
  have hB' : (0 : ℝ) < B := by exact_mod_cast hB
  obtain ⟨C, hC⟩ := exists_nat_gt (ε / B)
  have hmargin : ε < (C : ℝ) * B := (div_lt_iff₀ hB').mp hC
  let u : ℕ → ℝ≥0∞ := fun n => (netMaxcard (torusFlow 1) K U n).toENNReal
  have hu : Monotone u := fun n m hnm =>
    ENat.toENNReal_mono (netMaxcard_monotone_time (torusFlow 1) K U hnm)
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
  have hg : ENNReal.log (W.card : ℝ≥0∞) ≤ (B : EReal) * netEntropyEntourage (torusFlow 1) K U := by
    calc
      ENNReal.log (W.card : ℝ≥0∞) = expGrowthSup (fun n => (W.card : ℝ≥0∞) ^ n) :=
        expGrowthSup_pow.symm
      _ ≤ expGrowthSup (fun n => u (B * n)) :=
        expGrowthSup_le_of_eventually_le (by finiteness) hdom
      _ = (B : EReal) * expGrowthSup u := hu.expGrowthSup_comp_mul (Nat.ne_of_gt hB)
      _ = (B : EReal) * netEntropyEntourage (torusFlow 1) K U := rfl
  have hlog : ENNReal.log (W.card : ℝ≥0∞) = (Real.log (W.card : ℝ) : EReal) := by
    simpa using ENNReal.log_ofReal_of_pos (show (0 : ℝ) < W.card by exact_mod_cast hW)
  rw [hlog] at hg
  exact hg.trans (mul_le_mul_of_nonneg_left
    (netEntropyEntourage_le_coverEntropy (torusFlow 1) K hU) (by positivity))

theorem entropy_gt_of_block_on (S : ReturnHorseshoe)
    (K : Set Torus) (hK : S.invariantSet ⊆ K) (upper : Fin 2 → ℝ)
    (hupper : ∀ x, S.returnTime x ≤ upper (S.code x 0)) {L : ℕ}
    (W : Finset (Fin L → Fin 2)) (hW : 0 < W.card) {B : ℕ} (hB : 0 < B)
    (hcost : ∀ a ∈ W, wordCost upper a ≤ (B : ℝ)) {c : ℝ}
    (hrate : c * B < Real.log (W.card : ℝ)) : (c : EReal) < (coverEntropy (torusFlow 1) K) := by
  have hg := S.block_entropy_bound_on K hK upper hupper W hW hB hcost
  by_contra h
  have hh := mul_le_mul_of_nonneg_left (le_of_not_gt h) (show (0 : EReal) ≤ B by positivity)
  have hle : (Real.log (W.card : ℝ) : EReal) ≤ ((B : ℝ) * c : ℝ) := by
    simpa only [EReal.coe_mul, EReal.coe_natCast] using hg.trans hh
  have hreal : Real.log (W.card : ℝ) ≤ (B : ℝ) * c := by exact_mod_cast hle
  linarith


/-- When K is invariant, the lower bound is also the standard entropy
of the time-one map restricted to the subtype K. -/
theorem entropy_gt_restrict_of_block (S : ReturnHorseshoe)
    (K : Set Torus) (hK : S.invariantSet ⊆ K)
    (hinv : MapsTo (torusFlow 1) K K) (upper : Fin 2 → ℝ)
    (hupper : ∀ x, S.returnTime x ≤ upper (S.code x 0)) {L : ℕ}
    (W : Finset (Fin L → Fin 2)) (hW : 0 < W.card) {B : ℕ} (hB : 0 < B)
    (hcost : ∀ a ∈ W, wordCost upper a ≤ (B : ℝ)) {c : ℝ}
    (hrate : c * B < Real.log (W.card : ℝ)) :
    (c : EReal) < coverEntropy (hinv.restrict (torusFlow 1) K K) univ := by
  rw [coverEntropy_restrict hinv]
  exact S.entropy_gt_of_block_on K hK upper hupper W hW hB hcost hrate

end ABCFlow.ReturnHorseshoe

