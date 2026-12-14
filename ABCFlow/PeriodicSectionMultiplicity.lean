/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FirstReturnChain
import Mathlib.Algebra.Field.Periodic
import Mathlib.Data.Set.Card

/-! A closed chain of n genuine first returns has at most n intersections
with the section on its entire unmarked physical flow orbit. This is the
geometric multiplicity bound required when counting periodic streamlines;
distinct marked section points alone do not give distinct streamlines. -/
set_option autoImplicit false
namespace ABCFlow.FirstReturnChain
open Set

theorem section_hit_in_chain {S : Set Torus} (n : ℕ)
    (x : ℕ → Torus) (τ : ℕ → ℝ)
    (hleg : ∀ i < n, IsFirstReturn S (x i) (τ i))
    (hnext : ∀ i < n, torusFlow (τ i) (x i) = x (i + 1))
    {t : ℝ} (ht : t ∈ Ico 0 (∑ i ∈ Finset.range n, τ i))
    (hS : torusFlow t (x 0) ∈ S) :
    ∃ i < n, torusFlow t (x 0) = x i := by
  induction n generalizing x τ t with
  | zero => simp only [Finset.range_zero, Finset.sum_empty, mem_Ico] at ht; linarith
  | succ n ih =>
    by_cases ht0 : t = 0
    · exact ⟨0, by omega, by simp [ht0]⟩
    by_cases hsmall : t < τ 0
    · exact False.elim ((hleg 0 (by omega)).2.2 t ⟨lt_of_le_of_ne ht.1 (Ne.symm ht0), hsmall⟩ hS)
    have he : torusFlow (t - τ 0) (x 1) = torusFlow t (x 0) := by
      rw [← hnext 0 (by omega), ← Flow.map_add, sub_add_cancel]
    have htime : t - τ 0 ∈ Ico 0 (∑ i ∈ Finset.range n, τ (i + 1)) := by
      have hh := ht.2
      rw [sum_range_head] at hh
      constructor <;> linarith
    obtain ⟨i, hi, hh⟩ := ih (fun i => x (i + 1)) (fun i => τ (i + 1))
      (fun i hi => hleg (i + 1) (by omega))
      (fun i hi => hnext (i + 1) (by omega)) htime (he.symm ▸ hS)
    exact ⟨i + 1, by omega, he.symm.trans hh⟩

theorem totalTime_pos {S : Set Torus} {n : ℕ} (hn : 0 < n)
    (x : ℕ → Torus) (τ : ℕ → ℝ)
    (hleg : ∀ i < n, IsFirstReturn S (x i) (τ i)) :
    0 < ∑ i ∈ Finset.range n, τ i :=
  Finset.sum_pos (fun i hi => (hleg i (Finset.mem_range.mp hi)).1)
    (Finset.nonempty_range_iff.mpr (Nat.ne_of_gt hn))

/-- Every section hit anywhere on the closed physical orbit is among its
first n listed hits, for arbitrary positive or negative real time. -/
theorem section_hit_of_closed_chain {S : Set Torus} {n : ℕ} (hn : 0 < n)
    (x : ℕ → Torus) (τ : ℕ → ℝ)
    (hleg : ∀ i < n, IsFirstReturn S (x i) (τ i))
    (hnext : ∀ i < n, torusFlow (τ i) (x i) = x (i + 1))
    (hclose : x n = x 0) (t : ℝ) (hS : torusFlow t (x 0) ∈ S) :
    ∃ i < n, torusFlow t (x 0) = x i := by
  let T : ℝ := ∑ i ∈ Finset.range n, τ i
  have hT : 0 < T := totalTime_pos hn x τ hleg
  have hperiod : torusFlow T (x 0) = x 0 := (flow_sum n x τ hnext).trans hclose
  have hp : Function.Periodic (fun s : ℝ => torusFlow s (x 0)) T := by
    intro s
    change torusFlow (s + T) (x 0) = torusFlow s (x 0)
    rw [Flow.map_add, hperiod]
  obtain ⟨s, hs, he⟩ := hp.exists_mem_Ico₀ hT t
  obtain ⟨i, hi, hh⟩ := section_hit_in_chain n x τ hleg hnext hs (he ▸ hS)
  exact ⟨i, hi, he.trans hh⟩

def sectionOrbit (S : Set Torus) (x : Torus) : Set Torus :=
  {y | y ∈ S ∧ ∃ t : ℝ, torusFlow t x = y}

theorem sectionOrbit_subset_range {S : Set Torus} {n : ℕ} (hn : 0 < n)
    (x : ℕ → Torus) (τ : ℕ → ℝ)
    (hleg : ∀ i < n, IsFirstReturn S (x i) (τ i))
    (hnext : ∀ i < n, torusFlow (τ i) (x i) = x (i + 1))
    (hclose : x n = x 0) :
    sectionOrbit S (x 0) ⊆ Set.range (fun i : Fin n => x i) := by
  rintro y ⟨hy, t, rfl⟩
  obtain ⟨i, hi, hh⟩ := section_hit_of_closed_chain hn x τ hleg hnext hclose t hy
  exact ⟨⟨i, hi⟩, hh.symm⟩

theorem sectionOrbit_card_le {S : Set Torus} {n : ℕ} (hn : 0 < n)
    (x : ℕ → Torus) (τ : ℕ → ℝ)
    (hleg : ∀ i < n, IsFirstReturn S (x i) (τ i))
    (hnext : ∀ i < n, torusFlow (τ i) (x i) = x (i + 1))
    (hclose : x n = x 0) :
    (sectionOrbit S (x 0)).Finite ∧ (sectionOrbit S (x 0)).ncard ≤ n := by
  have hsub := sectionOrbit_subset_range hn x τ hleg hnext hclose
  have hfin : (Set.range (fun i : Fin n => x i)).Finite := Set.finite_range _
  refine ⟨hfin.subset hsub, ?_⟩
  apply (Set.ncard_le_ncard hsub hfin).trans
  simpa using Set.ncard_image_le (f := fun i : Fin n => x i) (s := Set.univ)

end ABCFlow.FirstReturnChain
