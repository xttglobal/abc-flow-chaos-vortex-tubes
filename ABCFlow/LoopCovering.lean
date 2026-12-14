/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ReturnCovering

/-!
The frozen graph has one single-leg N0 return and one eight-leg N0 return.
Their rectangular covering relations supply both symbolic branches. The
actual-return identifications are explicit premises, to be discharged by
the section-return certificates and the compact branch construction.
-/

set_option autoImplicit false

namespace ABCFlow.LoopCovering

open Set PlanarCrossing

def longMap (f : Fin 9 → Plane → Plane) (i : ℕ) : Plane → Plane :=
  if hi : i < 8 then f ⟨i + 1, by omega⟩ else f 0

def longRelation (f : Fin 9 → Plane → Plane) : Plane → Plane → Prop :=
  chain (fun i x y => longMap f i x = y) 8

theorem longRelation_crosses (f : Fin 9 → Plane → Plane) (h : ∀ e, Covers (f e)) :
    CrossesRelation (longRelation f) := by
  apply crosses_chain
  intro i hi
  simpa only [longMap, dif_pos hi] using (h ⟨i + 1, by omega⟩).crossesRelation

theorem longRelation_closed (f : Fin 9 → Plane → Plane) (h : ∀ e, Covers (f e)) :
    ClosedRelation (longRelation f) := by
  apply closed_chain
  intro i hi
  simpa only [longMap, dif_pos hi] using (h ⟨i + 1, by omega⟩).closedRelation

theorem longRelation_iff (f : Fin 9 → Plane → Plane) {x y : Plane}
    (hx : x ∈ HSet.square) (hy : y ∈ HSet.square) :
    longRelation f x y ↔ ∃ p : ℕ → Plane, p 0 = x ∧ p 8 = y ∧
      (∀ i ≤ 8, p i ∈ HSet.square) ∧
      ∀ i (hi : i < 8), f ⟨i + 1, by omega⟩ (p i) = p (i + 1) := by
  rw [longRelation, chain_iff _ _ hx hy]
  constructor <;> rintro ⟨p, hp0, hp8, hmem, hlink⟩ <;> refine ⟨p, hp0, hp8, hmem, ?_⟩
  · intro i hi
    simpa only [longMap, dif_pos hi] using hlink i hi
  · intro i hi
    simpa only [longMap, dif_pos hi] using hlink i hi

/-- The finite-realization obligation is reduced to the nine original
covering inequalities and the actual physical interpretation of each
return branch. All eight intermediate-square constraints are retained. -/
theorem finiteRealization_of_nine_covers (D : CompactReturnData) (label : D.domain → Fin 2)
    (hl : Continuous label) (f : Fin 9 → Plane → Plane) (hcover : ∀ e, Covers (f e))
    (hself : ∀ u ∈ HSet.square, ∀ v ∈ HSet.square, f 0 u = v → D.coordinateRelation label 0 u v)
    (hlong : ∀ p : ℕ → Plane, (∀ i ≤ 8, p i ∈ HSet.square) →
      (∀ i (hi : i < 8), f ⟨i + 1, by omega⟩ (p i) = p (i + 1)) →
      D.coordinateRelation label 1 (p 0) (p 8)) :
    D.FiniteRealization label := by
  apply D.finiteRealization_of_crossings label hl
  intro b
  fin_cases b
  · exact (hcover 0).crossesRelation.mono hself
  · apply (longRelation_crosses f hcover).mono
    intro x hx y hy hxy
    obtain ⟨p, hp0, hp8, hmem, hlink⟩ := (longRelation_iff f hx hy).mp hxy
    simpa only [hp0, hp8] using! hlong p hmem hlink

theorem fullShiftClaim_of_nine_covers (D : CompactReturnData) (label : D.domain → Fin 2)
    (hl : Continuous label) (f : Fin 9 → Plane → Plane) (hcover : ∀ e, Covers (f e))
    (hself : ∀ u ∈ HSet.square, ∀ v ∈ HSet.square, f 0 u = v → D.coordinateRelation label 0 u v)
    (hlong : ∀ p : ℕ → Plane, (∀ i ≤ 8, p i ∈ HSet.square) →
      (∀ i (hi : i < 8), f ⟨i + 1, by omega⟩ (p i) = p (i + 1)) →
      D.coordinateRelation label 1 (p 0) (p 8)) : FullShiftClaim :=
  D.fullShiftClaim_of_finite_returns label hl
    (finiteRealization_of_nine_covers D label hl f hcover hself hlong)

end ABCFlow.LoopCovering
