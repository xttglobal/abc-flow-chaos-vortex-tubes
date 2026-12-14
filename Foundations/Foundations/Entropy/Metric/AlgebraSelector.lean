/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.Observables
import Mathlib.MeasureTheory.Measure.MeasuredSets

/-! Finite Boolean disjointization of approximating sets; Walters,
Chapter 4, approximation of finite measurable partitions by an algebra. -/
noncomputable section
open scoped Classical BigOperators symmDiff
open MeasureTheory Set
namespace Foundations.Entropy.Metric
variable {X : Type*} [MeasurableSpace X]

/-- Choose the first true label, with label zero as the uncovered fallback. -/
def selectLabel (q : ℕ) (b : Fin (q+1) → Bool) : Fin (q+1) :=
  if h : (Finset.univ.filter (fun j => b j = true)).Nonempty then
    (Finset.univ.filter (fun j => b j = true)).min' h else 0

theorem selectLabel_true (q : ℕ) (b : Fin (q+1) → Bool) (h : ∃ j, b j = true) :
    b (selectLabel q b) = true := by
  have hn : (Finset.univ.filter (fun j => b j = true)).Nonempty := by
    obtain ⟨j, hj⟩ := h
    exact ⟨j, Finset.mem_filter.mpr ⟨Finset.mem_univ j, hj⟩⟩
  simp only [selectLabel, dif_pos hn]
  exact (Finset.mem_filter.mp (Finset.min'_mem _ hn)).2

theorem selectLabel_unique (q : ℕ) (b : Fin (q+1) → Bool) (j : Fin (q+1))
    (h : ∀ k, b k = true ↔ k = j) : selectLabel q b = j :=
  (h _).mp (selectLabel_true q b ⟨j, (h j).mpr rfl⟩)

/-- Actual Boolean membership patterns of the approximating sets. -/
def membershipPattern {J : Type*} (A : J → Set X) (x : X) (j : J) : Bool :=
  decide (x ∈ A j)

/-- An actual finite observable, even when the approximating sets overlap or fail to cover. -/
def algebraSelector (q : ℕ) (A : Fin (q+1) → Set X) : X → Fin (q+1) :=
  selectLabel q ∘ membershipPattern A

theorem measurable_membershipPattern {J : Type*} [Fintype J] (A : J → Set X)
    (hA : ∀ j, MeasurableSet (A j)) : Measurable (membershipPattern A) := by
  apply measurable_pi_lambda
  intro j
  apply measurable_to_bool
  convert hA j using 1
  ext x
  simp [membershipPattern]

theorem measurable_algebraSelector (q : ℕ) (A : Fin (q+1) → Set X)
    (hA : ∀ j, MeasurableSet (A j)) : Measurable (algebraSelector q A) :=
  (measurable_of_finite (selectLabel q)).comp (measurable_membershipPattern A hA)

/-- Correct membership for every original fibre forces the selected label to be correct. -/
theorem algebraSelector_eq (q : ℕ) (A : Fin (q+1) → Set X) (η : X → Fin (q+1))
    (x : X) (h : ∀ j, x ∈ A j ↔ η x = j) : algebraSelector q A x = η x := by
  apply selectLabel_unique
  intro j
  simpa [membershipPattern, eq_comm] using h j

/-- The disagreement set is contained in the union of the individual symmetric differences. -/
theorem algebraSelector_disagreement_subset (q : ℕ) (A : Fin (q+1) → Set X)
    (η : X → Fin (q+1)) :
    {x | η x ≠ algebraSelector q A x} ⊆ ⋃ j, A j ∆ (η ⁻¹' {j}) := by
  intro x hx
  by_contra hn
  have hall : ∀ j, x ∉ A j ∆ (η ⁻¹' {j}) := by simpa using hn
  apply hx
  symm
  apply algebraSelector_eq
  intro j
  have hj := hall j
  simp only [Set.mem_symmDiff, Set.mem_sdiff, Set.mem_preimage, Set.mem_singleton_iff,
    not_or, not_and] at hj
  exact ⟨fun h => by_contra fun he => hj.1 h he, fun h => by_contra fun he => hj.2 h he⟩

/-- Boolean pattern fibres are finite intersections of sets or their complements. -/
theorem membershipPattern_fibre_mem {J : Type*} [Fintype J] [Nonempty J]
    (C : Set (Set X)) (hC : IsSetRing C) (hu : Set.univ ∈ C)
    (A : J → Set X) (hA : ∀ j, A j ∈ C) (b : J → Bool) :
    (membershipPattern A ⁻¹' {b}) ∈ C := by
  have he : membershipPattern A ⁻¹' {b} = ⋂ j,
      if b j = true then A j else (A j)ᶜ := by
    ext x
    simp only [Set.mem_preimage, Set.mem_singleton_iff, funext_iff, Set.mem_iInter]
    apply forall_congr'
    intro j
    cases hb : b j <;> simp [membershipPattern, hb]
  rw [he]
  have h := hC.biInter_mem Finset.univ Finset.univ_nonempty (fun j _ =>
    show (if b j = true then A j else (A j)ᶜ) ∈ C from by
      split_ifs
      · exact hA j
      · convert hC.sdiff_mem hu (hA j) using 1
        ext x
        simp)
  simpa using h

/-- Every selected fibre belongs to the same algebra, by finite Boolean operations. -/
theorem algebraSelector_fibre_mem (q : ℕ) (C : Set (Set X)) (hC : IsSetRing C)
    (hu : Set.univ ∈ C) (A : Fin (q+1) → Set X) (hA : ∀ j, A j ∈ C)
    (j : Fin (q+1)) : (algebraSelector q A ⁻¹' {j}) ∈ C := by
  have he : algebraSelector q A ⁻¹' {j} =
      ⋃ b ∈ Finset.univ.filter (fun b : Fin (q+1) → Bool => selectLabel q b = j),
        membershipPattern A ⁻¹' {b} := by
    ext x
    simp only [Set.mem_preimage, Set.mem_singleton_iff, Set.mem_iUnion, Finset.mem_filter,
      Finset.mem_univ, true_and, exists_prop]
    constructor
    · intro hx
      exact ⟨membershipPattern A x, hx, rfl⟩
    · rintro ⟨b, hb, hx⟩
      simpa [algebraSelector, hx] using hb
  rw [he]
  exact hC.biUnion_mem _ (fun b _ => membershipPattern_fibre_mem C hC hu A hA b)

end Foundations.Entropy.Metric
