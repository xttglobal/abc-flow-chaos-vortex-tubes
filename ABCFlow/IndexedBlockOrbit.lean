/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Group.Action.Pi
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic
import Mathlib.Data.Fin.Basic

/-! Concatenating a two-sided sequence of nonempty finite relation paths.
The input specifies actual consecutive links and matching endpoints; the
output is one bi-infinite unit-step orbit through the prescribed initial
point. This is the combinatorial foundation for expanding induced returns. -/
set_option autoImplicit false
namespace IndexedBlockOrbit
variable (length : ℤ → ℕ) (hpos : ∀ k, 0 < length k)
abbrev State := (k : ℤ) × Fin (length k)

def next (x : State length) : State length :=
  if h : x.2.val + 1 < length x.1 then ⟨x.1, ⟨x.2.val + 1, h⟩⟩
  else ⟨x.1 + 1, ⟨0, hpos _⟩⟩

def prev (x : State length) : State length :=
  if h : x.2.val = 0 then ⟨x.1 - 1, ⟨length (x.1 - 1) - 1, by have := hpos (x.1 - 1); omega⟩⟩
  else ⟨x.1, ⟨x.2.val - 1, by have := x.2.isLt; omega⟩⟩

theorem prev_next (x : State length) : prev length hpos (next length hpos x) = x := by
  rcases x with ⟨k, ⟨i, hi⟩⟩
  dsimp [next]
  split_ifs with hn
  · simp [prev]
  · have he : length k - 1 = i := by omega
    simp [prev, he]
    exact (Fin.heq_ext_iff (by congr 1 <;> omega)).mpr rfl

theorem next_prev (x : State length) : next length hpos (prev length hpos x) = x := by
  rcases x with ⟨k, ⟨i, hi⟩⟩
  dsimp [prev]
  split_ifs with hz
  · subst i
    have hh := hpos (k - 1)
    simp [next, Nat.sub_add_cancel (show 1 ≤ length (k - 1) by omega)]
    exact (Fin.heq_ext_iff (by congr 1 <;> omega)).mpr rfl
  · have he : i - 1 + 1 = i := by omega
    simp [next, he, hi]

def step : Equiv.Perm (State length) where
  toFun := next length hpos
  invFun := prev length hpos
  left_inv := prev_next length hpos
  right_inv := next_prev length hpos

include hpos

/-- A path includes its endpoint at index length k. Each endpoint is the
next block's initial point, and only indices below length k need a link. -/
theorem exists_orbit {X : Type*} (R : X → X → Prop) (point : ℤ → ℕ → X)
    (hlink : ∀ k i, i < length k → R (point k i) (point k (i + 1)))
    (hclose : ∀ k, point k (length k) = point (k + 1) 0) :
    ∃ q : ℤ → X, q 0 = point 0 0 ∧ ∀ k, R (q k) (q (k + 1)) := by
  let s0 : State length := ⟨0, ⟨0, hpos 0⟩⟩
  let eval : State length → X := fun s => point s.1 s.2.val
  let q : ℤ → X := fun k => eval ((step length hpos ^ k) s0)
  have hs (s : State length) : R (eval s) (eval (step length hpos s)) := by
    change R (point s.1 s.2.val) (eval (next length hpos s))
    dsimp [next]
    split_ifs with hn
    · exact hlink _ _ s.2.isLt
    · have he : s.2.val + 1 = length s.1 := by have := s.2.isLt; omega
      have h := hlink s.1 s.2.val s.2.isLt
      rw [he, hclose] at h
      exact h
  refine ⟨q, ?_, ?_⟩
  · change eval ((step length hpos ^ (0 : ℤ)) s0) = point 0 0
    rw [zpow_zero]
    rfl
  intro k
  change R (eval ((step length hpos ^ k) s0)) (eval ((step length hpos ^ (k + 1)) s0))
  rw [add_comm k 1, zpow_add, zpow_one, Equiv.Perm.mul_apply]
  exact hs _

end IndexedBlockOrbit
