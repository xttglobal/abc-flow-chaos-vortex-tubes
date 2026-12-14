/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationVector

/-!
Exact graph-to-deck bridge. For every closed admissible word, all
non-loop terms are a vertex coboundary and telescope. No choice of a starting
vertex at N0 and no unproved word-decomposition algorithm is needed.
-/
set_option autoImplicit false
namespace ABCFlow.ClosedWordDeck
open Finset Fin.NatCast

def count {n : ℕ} (w : Fin n → Fin 9) (e : Fin 9) : ℕ :=
  ∑ j, if w j = e then 1 else 0

def potential : Fin 8 → Fin 3 → ℤ :=
  ![![0, 0, 0], ![2, -4, -7], ![2, -4, -6], ![2, -4, -5],
    ![2, -4, -4], ![2, -4, -3], ![2, -4, -2], ![2, -4, -1]]

theorem offset_coboundary (e : Fin 9) (i : Fin 3) :
    Geometry.deckOffset e i =
      (if e = 0 then Geometry.loopA i else 0) +
      (if e = 1 then Geometry.loopB i else 0) +
      (potential (Geometry.target e) i - potential (Geometry.source e) i) := by
  rw [Geometry.loopA_eq, Geometry.loopB_eq]
  fin_cases e <;> fin_cases i <;> decide

theorem sum_coboundary {n : ℕ} [NeZero n] (w : Fin n → Fin 9)
    (hw : ∀ j, Geometry.target (w j) = Geometry.source (w (j + 1)))
    (f : Fin 8 → ℤ) :
    (∑ j, (f (Geometry.target (w j)) - f (Geometry.source (w j)))) = 0 := by
  rw [sum_sub_distrib]
  have he : (∑ j, f (Geometry.target (w j))) =
      ∑ j, f (Geometry.source (w (j + 1))) := by
    apply sum_congr rfl
    intro j _
    rw [hw j]
  rw [he]
  have hrot := Equiv.sum_comp (Equiv.addRight (1 : Fin n))
    (fun j => f (Geometry.source (w j)))
  change (∑ j, f (Geometry.source (w (j + 1)))) =
    ∑ j, f (Geometry.source (w j)) at hrot
  rw [hrot, sub_self]

theorem sum_indicator {n : ℕ} (w : Fin n → Fin 9) (e : Fin 9) (a : ℤ) :
    (∑ j, if w j = e then a else 0) = (count w e : ℤ) * a := by
  simp only [count, Nat.cast_sum, Nat.cast_ite, Nat.cast_one, Nat.cast_zero, sum_mul]
  apply sum_congr rfl
  intro j _
  split_ifs <;> simp

theorem sum_offsets {n : ℕ} [NeZero n] (w : Fin n → Fin 9)
    (hw : ∀ j, Geometry.target (w j) = Geometry.source (w (j + 1))) :
    (∑ j, Geometry.deckOffset (w j)) =
      fun i => (count w 0 : ℤ) * Geometry.loopA i +
        (count w 1 : ℤ) * Geometry.loopB i := by
  funext i
  simp only [Finset.sum_apply]
  simp_rw [offset_coboundary]
  rw [sum_add_distrib, sum_add_distrib, sum_coboundary w hw (fun v => potential v i),
    sum_indicator, sum_indicator, add_zero]

theorem offset_vertical (e : Fin 9) : Geometry.deckOffset e 2 = 1 := by
  fin_cases e <;> rfl

theorem length_eq {n : ℕ} [NeZero n] (w : Fin n → Fin 9)
    (hw : ∀ j, Geometry.target (w j) = Geometry.source (w (j + 1))) :
    n = count w 0 + 8 * count w 1 := by
  have h := congrFun (sum_offsets w hw) 2
  simp only [Finset.sum_apply, offset_vertical] at h
  rw [Geometry.rotation_vertical] at h
  have h' : (n : ℤ) = (count w 0 : ℤ) + 8 * (count w 1 : ℤ) := by simpa using h
  exact_mod_cast h'

theorem counts_nonempty {n : ℕ} [NeZero n] (w : Fin n → Fin 9)
    (hw : ∀ j, Geometry.target (w j) = Geometry.source (w (j + 1))) :
    count w 0 + count w 1 ≠ 0 := by
  have hn := length_eq w hw
  have hpos := NeZero.pos n
  omega

theorem sum_offsets_ne_zero {n : ℕ} [NeZero n] (w : Fin n → Fin 9)
    (hw : ∀ j, Geometry.target (w j) = Geometry.source (w (j + 1))) :
    (∑ j, Geometry.deckOffset (w j)) ≠ 0 := by
  rw [sum_offsets w hw]
  exact Geometry.rotation_ne_zero (counts_nonempty w hw)

end ABCFlow.ClosedWordDeck

