/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ReturnBlockEntropy
import Mathlib.Data.Finset.Powerset

/-! Binary words with a prescribed number of long-return symbols. -/

set_option autoImplicit false

namespace ABCFlow.FixedWeightWords

open Finset ReturnHorseshoe

def ofSubset {L : ℕ} (s : Finset (Fin L)) : Fin L → Fin 2 :=
  fun i => if i ∈ s then 1 else 0

theorem ofSubset_injective {L : ℕ} : Function.Injective (@ofSubset L) := by
  intro s t h
  ext i
  have hi := congrFun h i
  by_cases hs : i ∈ s <;> by_cases ht : i ∈ t <;> simp_all [ofSubset]

def family (L k : ℕ) : Finset (Fin L → Fin 2) :=
  (univ.powersetCard k).image ofSubset

theorem family_card (L k : ℕ) : (family L k).card = L.choose k := by
  simp [family, card_image_of_injective _ ofSubset_injective]

theorem ofSubset_cost {L : ℕ} (upper : Fin 2 → ℝ) (s : Finset (Fin L)) :
    wordCost upper (ofSubset s) = (s.card : ℝ) * upper 1 + ((L - s.card : ℕ) : ℝ) * upper 0 := by
  classical
  unfold wordCost ofSubset
  simp_rw [apply_ite]
  rw [sum_ite]
  have he : (univ.filter (fun x : Fin L => x ∉ s)) = sᶜ := by ext i; simp
  simp [he, compl_eq_univ_sdiff, card_sdiff_of_subset (subset_univ s)]

theorem family_cost {L k : ℕ} (upper : Fin 2 → ℝ) {a : Fin L → Fin 2}
    (ha : a ∈ family L k) :
    wordCost upper a = (k : ℝ) * upper 1 + ((L - k : ℕ) : ℝ) * upper 0 := by
  obtain ⟨s, hs, rfl⟩ := mem_image.mp ha
  rw [ofSubset_cost, (mem_powersetCard.mp hs).2]

end ABCFlow.FixedWeightWords
