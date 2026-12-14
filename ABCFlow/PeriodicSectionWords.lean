/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PlanarLoop

/-!
Physical realization of a closed word in the nine-leg graph.
The chart-coordinate loop theorem alone does not assert an ABC orbit:
source/target adjacency and the certified flow identities are essential.
-/
set_option autoImplicit false

namespace ABCFlow
open Set Fin.NatCast

/-- A finite nonempty word whose successive actual rectangles agree,
including its last-to-first edge. -/
def ClosedLegWord {k : ℕ} [NeZero k] (w : Fin k → Fin 9) : Prop :=
  ∀ j, Geometry.target (w j) = Geometry.source (w (j + 1))

/-- Every closed admissible word is realized by actual first section returns,
with the recorded physical-time bounds and a positive closing time. This
asserts existence, not uniqueness or minimality of the word period. -/
theorem SectionLegData.exists_physical_periodic_word
    (L : SectionLegData) {k : ℕ} [NeZero k]
    (w : Fin k → Fin 9) (hw : ClosedLegWord w) :
    ∃ (x : Fin k → Torus) (τ : Fin k → ℝ),
      (∀ j, x j ∈ (Geometry.rectangles (Geometry.source (w j))).carrier) ∧
      (∀ j, IsFirstReturn sectionPlane (x j) (τ j)) ∧
      (∀ j, torusFlow (τ j) (x j) = x (j + 1)) ∧
      (∀ j, τ j ∈ Icc (Geometry.lowerTime (w j)) (Geometry.upperTime (w j))) ∧
      0 < (∑ i ∈ Finset.range k, τ (i : Fin k)) ∧
      torusFlow (∑ i ∈ Finset.range k, τ (i : Fin k)) (x 0) = x 0 ∧
      ∃ s ∈ Ioo 0 (τ 0), torusFlow s (x 0) ≠ x 0 := by
  obtain ⟨u, hu, hstep⟩ := L.exists_periodic_word w
  let x : Fin k → Torus := fun j => rectanglePoint (Geometry.source (w j)) (u j)
  let τ : Fin k → ℝ := fun j => L.time (w j) ⟨u j, hu j⟩
  have hfirst (j : Fin k) : IsFirstReturn sectionPlane (x j) (τ j) :=
    L.firstReturn (w j) ⟨u j, hu j⟩
  have hflow (j : Fin k) : torusFlow (τ j) (x j) = x (j + 1) := by
    change torusFlow (L.time (w j) ⟨u j, hu j⟩)
      (rectanglePoint (Geometry.source (w j)) (u j)) = _
    rw [L.map_eq_flow (w j) ⟨u j, hu j⟩, hstep j, hw j]
  refine ⟨x, τ, (fun j => rectanglePoint_mem _ (hu j)), hfirst, hflow,
    (fun j => L.time_bounds (w j) ⟨u j, hu j⟩), ?_, ?_, ?_⟩
  · apply Finset.sum_pos
    · intro i _
      exact (hfirst (i : Fin k)).1
    · exact ⟨0, Finset.mem_range.mpr (NeZero.pos k)⟩
  · have h := FirstReturnChain.flow_sum k (fun n => x (n : Fin k))
      (fun n => τ (n : Fin k)) (fun i _ => by simpa using hflow (i : Fin k))
    simpa using h
  · have hhalf : τ 0 / 2 ∈ Ioo 0 (τ 0) := by
      constructor <;> linarith [(hfirst 0).1]
    refine ⟨τ 0 / 2, hhalf, ?_⟩
    intro he
    apply (hfirst 0).2.2 (τ 0 / 2) hhalf
    rw [he]
    exact (Geometry.rectangles (Geometry.source (w 0))).carrier_section
      (rectanglePoint_mem _ (hu 0))

/-- Every bi-infinite admissible edge word has an actual physical realization.
This is the existence component needed for the full eight-state SFT factor. -/
theorem SectionLegData.exists_physical_full_itinerary
    (L : SectionLegData) (w : ℤ → Fin 9)
    (hw : ∀ n, Geometry.target (w n) = Geometry.source (w (n + 1))) :
    ∃ (x : ℤ → Torus) (τ : ℤ → ℝ),
      (∀ n, x n ∈ (Geometry.rectangles (Geometry.source (w n))).carrier) ∧
      (∀ n, IsFirstReturn sectionPlane (x n) (τ n)) ∧
      (∀ n, torusFlow (τ n) (x n) = x (n + 1)) ∧
      (∀ n, τ n ∈ Icc (Geometry.lowerTime (w n)) (Geometry.upperTime (w n))) := by
  obtain ⟨u, hu⟩ := PlanarCrossing.exists_full_itinerary
    (fun n => L.map (w n)) (fun n => L.covers (w n))
  refine ⟨(fun n => rectanglePoint (Geometry.source (w n)) (u n)),
    (fun n => L.time (w n) (u n)),
    (fun n => rectanglePoint_mem _ (u n).property),
    (fun n => L.firstReturn (w n) (u n)), ?_,
    (fun n => L.time_bounds (w n) (u n))⟩
  intro n
  have h := L.map_eq_flow (w n) (u n)
  rw [hu n, hw n] at h
  exact h

/-- Vertex itineraries are read in the paper's eight exact rectangles. -/
theorem SectionLegData.exists_physical_vertex_itinerary
    (L : SectionLegData) (a : ℤ → Fin 8)
    (ha : ∀ n, ∃ e : Fin 9, Geometry.source e = a n ∧ Geometry.target e = a (n + 1)) :
    ∃ (x : ℤ → Torus) (τ : ℤ → ℝ),
      (∀ n, x n ∈ (Geometry.rectangles (a n)).carrier) ∧
      (∀ n, IsFirstReturn sectionPlane (x n) (τ n)) ∧
      (∀ n, torusFlow (τ n) (x n) = x (n + 1)) := by
  choose w hs ht using ha
  obtain ⟨x, τ, hx, hfirst, hflow, _⟩ := L.exists_physical_full_itinerary w
    (fun n => (ht n).trans (hs (n + 1)).symm)
  exact ⟨x, τ, (fun n => by simpa only [hs n] using hx n), hfirst, hflow⟩

end ABCFlow


