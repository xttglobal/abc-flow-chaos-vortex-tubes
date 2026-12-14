/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.WeightedReturnWords

/-!
Concatenation of fixed-length word blocks preserves additive physical roof
costs and gives exact exponential word counts. The resulting bound is on
dynamical nets of the actual time-one ABC map.
-/

set_option autoImplicit false

namespace ABCFlow.ReturnWordBlocks

open ReturnHorseshoe

def concatenate {n L : ℕ} (a : Fin n → Fin L → Fin 2) : Fin (n * L) → Fin 2 := fun i =>
  a ((finProdFinEquiv : Fin n × Fin L ≃ Fin (n * L)).symm i).1
    ((finProdFinEquiv : Fin n × Fin L ≃ Fin (n * L)).symm i).2

theorem concatenate_apply {n L : ℕ} (a : Fin n → Fin L → Fin 2) (i : Fin n) (j : Fin L) :
    concatenate a (finProdFinEquiv (i, j)) = a i j := by simp [concatenate]

theorem concatenate_injective (n L : ℕ) :
    Function.Injective (@concatenate n L) := by
  intro a b h
  funext i j
  simpa only [concatenate_apply] using congrFun h (finProdFinEquiv (i, j))

theorem wordCost_concatenate (upper : Fin 2 → ℝ) {n L : ℕ} (a : Fin n → Fin L → Fin 2) :
    wordCost upper (concatenate a) = ∑ i : Fin n, wordCost upper (a i) := by
  calc
    wordCost upper (concatenate a) = ∑ p : Fin n × Fin L,
        upper (concatenate a (finProdFinEquiv p)) :=
      ((finProdFinEquiv : Fin n × Fin L ≃ Fin (n * L)).sum_comp
        (fun i => upper (concatenate a i))).symm
    _ = ∑ i : Fin n, wordCost upper (a i) := by
      simp only [Fintype.sum_prod_type, concatenate_apply, wordCost]

noncomputable def family {L : ℕ} (W : Finset (Fin L → Fin 2)) (n : ℕ) :
    Finset (Fin (n * L) → Fin 2) := by
  classical
  exact Finset.univ.image (fun a : Fin n → W => concatenate (fun i => (a i).val))

theorem family_card {L : ℕ} (W : Finset (Fin L → Fin 2)) (n : ℕ) :
    (family W n).card = W.card ^ n := by
  classical
  have hi : Function.Injective (fun a : Fin n → W => concatenate (fun i => (a i).val)) := by
    intro a b h
    have hh := concatenate_injective n L h
    funext i
    exact Subtype.ext (congrFun hh i)
  rw [family, Finset.card_image_of_injective _ hi]
  simp

theorem family_cost (upper : Fin 2 → ℝ) {L : ℕ} (W : Finset (Fin L → Fin 2))
    {B : ℝ} (hB : ∀ a ∈ W, wordCost upper a ≤ B) (n : ℕ)
    {a : Fin (n * L) → Fin 2} (ha : a ∈ family W n) : wordCost upper a ≤ n * B := by
  classical
  obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp ha
  rw [wordCost_concatenate]
  calc
    (∑ i : Fin n, wordCost upper (b i).val) ≤ ∑ _i : Fin n, B :=
      Finset.sum_le_sum fun i _ => hB (b i).val (b i).property
    _ = n * B := by simp

end ABCFlow.ReturnWordBlocks

namespace ABCFlow.ReturnHorseshoe

open Set Dynamics
open scoped Uniformity

theorem exists_block_word_bound (S : ReturnHorseshoe) (upper : Fin 2 → ℝ)
    (hupper : ∀ x, S.returnTime x ≤ upper (S.code x 0)) {L : ℕ}
    (W : Finset (Fin L → Fin 2)) {B : ℝ} (hB : ∀ a ∈ W, wordCost upper a ≤ B) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ U : Set (Torus × Torus), U ∈ 𝓤 Torus ∧
      ∀ n N : ℕ, n * B + ε < N →
        ((W.card ^ n : ℕ) : ℕ∞) ≤ netMaxcard (torusFlow 1) univ U N := by
  obtain ⟨ε, hε, U, hU, hwords⟩ := S.exists_weighted_word_bound upper hupper
  refine ⟨ε, hε, U, hU, ?_⟩
  intro n N hn
  have hh := hwords (n * L) N (ReturnWordBlocks.family W n) (fun a ha =>
    (add_le_add (ReturnWordBlocks.family_cost upper W hB n ha) le_rfl).trans_lt hn)
  simpa only [ReturnWordBlocks.family_card] using hh

end ABCFlow.ReturnHorseshoe
