/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SourceGrid

/-! Exact adaptive coverage of the closed source square. Leaves name certified
domains; inclusion, not a leaf count or a presumed partition, proves coverage.
This module has no dynamical or numerical acceptance assumptions. -/

set_option autoImplicit false
namespace ABCFlow.RectangleCover

abbrev Domain := Fin 2 → RationalInterval

def Mem (D : Domain) (u : Plane) : Prop := ∀ j, u j ∈ D j

def carrier (D : Domain) : Set Plane := {u | u ∈ HSet.square ∧ Mem D u}

def root : Domain := fun _ => ⟨-1, 1⟩

theorem root_mem {u : Plane} (hu : u ∈ HSet.square) : Mem root u := by
  intro j
  change ((-1 : ℚ) : ℝ) ≤ u j ∧ u j ≤ ((1 : ℚ) : ℝ)
  simpa only [Rat.cast_neg, Rat.cast_one, Pi.neg_apply, Pi.one_apply] using
    And.intro (hu.1 j) (hu.2 j)

def leftBox (D : Domain) (axis : Fin 2) (cut : ℚ) : Domain :=
  fun j => if j = axis then ⟨(D j).lo, cut⟩ else D j

def rightBox (D : Domain) (axis : Fin 2) (cut : ℚ) : Domain :=
  fun j => if j = axis then ⟨cut, (D j).hi⟩ else D j

theorem left_mem {D : Domain} {axis : Fin 2} {cut : ℚ} {u : Plane}
    (hu : Mem D u) (h : u axis ≤ (cut : ℝ)) : Mem (leftBox D axis cut) u := by
  intro j
  by_cases hj : j = axis
  · subst j
    simp only [leftBox, if_pos rfl, ite_true]
    exact ⟨(hu axis).1, h⟩
  · simpa only [leftBox, if_neg hj] using hu j

theorem right_mem {D : Domain} {axis : Fin 2} {cut : ℚ} {u : Plane}
    (hu : Mem D u) (h : (cut : ℝ) ≤ u axis) : Mem (rightBox D axis cut) u := by
  intro j
  by_cases hj : j = axis
  · subst j
    simp only [rightBox, if_pos rfl, ite_true]
    exact ⟨h, (hu axis).2⟩
  · simpa only [rightBox, if_neg hj] using hu j

inductive Tree (n : ℕ) where
  | leaf : Fin n → Tree n
  | split : Fin 2 → ℚ → Tree n → Tree n → Tree n

def Tree.check {n : ℕ} (domains : Fin n → Domain) (D : Domain) : Tree n → Bool
  | .leaf i => decide (∀ j, (D j).Included (domains i j))
  | .split axis cut l r =>
      decide ((D axis).lo < cut ∧ cut < (D axis).hi) &&
        (l.check domains (leftBox D axis cut) && r.check domains (rightBox D axis cut))

theorem Tree.covers {n : ℕ} (t : Tree n) (domains : Fin n → Domain)
    (D : Domain) (h : t.check domains D = true) {u : Plane} (hu : Mem D u) :
    ∃ i, Mem (domains i) u := by
  induction t generalizing D with
  | leaf i =>
      have hi : ∀ j, (D j).Included (domains i j) := of_decide_eq_true h
      exact ⟨i, fun j => RationalInterval.mem_of_included (hi j) (hu j)⟩
  | split axis cut l r ihl ihr =>
      simp only [Tree.check, Bool.and_eq_true] at h
      by_cases hs : u axis ≤ (cut : ℝ)
      · exact ihl _ h.2.1 (left_mem hu hs)
      · exact ihr _ h.2.2 (right_mem hu (le_of_not_ge hs))

/-- Retaining the square intersection prevents a leaf that extends outside the
square from asserting that the actual return map exists there. -/
theorem Tree.covers_square {n : ℕ} (t : Tree n) (domains : Fin n → Domain)
    (h : t.check domains root = true) {u : Plane} (hu : u ∈ HSet.square) :
    ∃ i, u ∈ carrier (domains i) := by
  obtain ⟨i, hi⟩ := t.covers domains root h (root_mem hu)
  exact ⟨i, hu, hi⟩


end ABCFlow.RectangleCover
