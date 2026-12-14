/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Geometry
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic

/-! Compress an actual two-sided renewal-graph path at every zero-vertex visit.
The next and previous visit are one or eight steps away. No itinerary is
replaced by another realization. -/
set_option autoImplicit false
namespace ABCFlow.RenewalZeroVisits

def Edge (i j : Fin 8) : Prop :=
  ∃ e : Fin 9, Geometry.source e = i ∧ Geometry.target e = j

theorem edge_next {i j : Fin 8} (h : Edge i j) (hi : i ≠ 0) : j = i + 1 := by
  obtain ⟨e, rfl, rfl⟩ := h
  fin_cases e <;> norm_num [Geometry.source, Geometry.target, Fin.ext_iff] at * <;> decide +kernel

theorem edge_prev {i j : Fin 8} (h : Edge i j) (hj : j ≠ 0) : i = j - 1 := by
  obtain ⟨e, rfl, rfl⟩ := h
  fin_cases e <;> norm_num [Geometry.source, Geometry.target, Fin.ext_iff] at * <;> decide +kernel

theorem edge_from_zero {j : Fin 8} (h : Edge 0 j) : j = 0 ∨ j = 1 := by
  obtain ⟨e, hs, rfl⟩ := h
  fin_cases e <;> norm_num [Geometry.source, Geometry.target, Fin.ext_iff] at * <;> decide +kernel

theorem edge_to_zero {i : Fin 8} (h : Edge i 0) : i = 0 ∨ i = 7 := by
  obtain ⟨e, rfl, ht⟩ := h
  fin_cases e <;> norm_num [Geometry.source, Geometry.target, Fin.ext_iff] at * <;> decide +kernel

variable (a : ℤ → Fin 8) (ha : ∀ n, Edge (a n) (a (n + 1)))
include ha

theorem long_forward (n : ℤ) (h0 : a n = 0) (h1 : a (n + 1) = 1)
    (k : ℕ) (hk : k ≤ 8) : a (n + k) = Fin.ofNat 8 k := by
  have h2 : a (n + 2) = 2 := by
    simpa [add_assoc, h1] using edge_next (ha (n + 1)) (by rw [h1]; decide)
  have h3 : a (n + 3) = 3 := by
    simpa [add_assoc, h2] using edge_next (ha (n + 2)) (by rw [h2]; decide)
  have h4 : a (n + 4) = 4 := by
    simpa [add_assoc, h3] using edge_next (ha (n + 3)) (by rw [h3]; decide)
  have h5 : a (n + 5) = 5 := by
    simpa [add_assoc, h4] using edge_next (ha (n + 4)) (by rw [h4]; decide)
  have h6 : a (n + 6) = 6 := by
    simpa [add_assoc, h5] using edge_next (ha (n + 5)) (by rw [h5]; decide)
  have h7 : a (n + 7) = 7 := by
    simpa [add_assoc, h6] using edge_next (ha (n + 6)) (by rw [h6]; decide)
  have h8 : a (n + 8) = 0 := by
    simpa [add_assoc, h7] using edge_next (ha (n + 7)) (by rw [h7]; decide)
  interval_cases k <;> norm_num at * <;> assumption

theorem long_backward (n : ℤ) (h0 : a n = 0) (h7 : a (n - 1) = 7)
    (k : ℕ) (hk : k ≤ 8) : a (n - k) = Fin.ofNat 8 (8 - k) := by
  have h6 : a (n - 2) = 6 := by
    have h := edge_prev (ha (n - 2)) (by simpa [show n - 2 + 1 = n - 1 by omega, h7])
    simpa [show n - 2 + 1 = n - 1 by omega, h7] using h
  have h5 : a (n - 3) = 5 := by
    have h := edge_prev (ha (n - 3)) (by simpa [show n - 3 + 1 = n - 2 by omega, h6])
    simpa [show n - 3 + 1 = n - 2 by omega, h6] using h
  have h4 : a (n - 4) = 4 := by
    have h := edge_prev (ha (n - 4)) (by simpa [show n - 4 + 1 = n - 3 by omega, h5])
    simpa [show n - 4 + 1 = n - 3 by omega, h5] using h
  have h3 : a (n - 5) = 3 := by
    have h := edge_prev (ha (n - 5)) (by simpa [show n - 5 + 1 = n - 4 by omega, h4])
    simpa [show n - 5 + 1 = n - 4 by omega, h4] using h
  have h2 : a (n - 6) = 2 := by
    have h := edge_prev (ha (n - 6)) (by simpa [show n - 6 + 1 = n - 5 by omega, h3])
    simpa [show n - 6 + 1 = n - 5 by omega, h3] using h
  have h1 : a (n - 7) = 1 := by
    have h := edge_prev (ha (n - 7)) (by simpa [show n - 7 + 1 = n - 6 by omega, h2])
    simpa [show n - 7 + 1 = n - 6 by omega, h2] using h
  have hz : a (n - 8) = 0 := by
    have h := edge_prev (ha (n - 8)) (by simpa [show n - 8 + 1 = n - 7 by omega, h1])
    simpa [show n - 8 + 1 = n - 7 by omega, h1] using h
  interval_cases k <;> norm_num at * <;> assumption

abbrev Visit := {n : ℤ // a n = 0}

def next (n : Visit a) : Visit a :=
  if h : a (n.val + 1) = 0 then ⟨n.val + 1, h⟩
  else ⟨n.val + 8, by
    have he : Edge 0 (a (n.val + 1)) := by simpa only [n.property] using ha n.val
    have h1 := (edge_from_zero he).resolve_left h
    simpa using long_forward a ha n.val n.property h1 8 le_rfl⟩

def prev (n : Visit a) : Visit a :=
  if h : a (n.val - 1) = 0 then ⟨n.val - 1, h⟩
  else ⟨n.val - 8, by
    have he : Edge (a (n.val - 1)) 0 := by
      simpa [n.property] using ha (n.val - 1)
    have h7 := (edge_to_zero he).resolve_left h
    simpa using long_backward a ha n.val n.property h7 8 le_rfl⟩

theorem prev_next (n : Visit a) : prev a ha (next a ha n) = n := by
  apply Subtype.ext
  by_cases h : a (n.val + 1) = 0
  · simp [next, h, prev, n.property]
  · have he : Edge 0 (a (n.val + 1)) := by simpa only [n.property] using ha n.val
    have h1 := (edge_from_zero he).resolve_left h
    have h7 := long_forward a ha n.val n.property h1 7 (by norm_num)
    norm_num at h7
    have hz : a (n.val + 8 - 1) ≠ 0 := by
      simpa [show n.val + 8 - 1 = n.val + 7 by omega, h7]
    simp [next, h, prev, hz]

theorem next_prev (n : Visit a) : next a ha (prev a ha n) = n := by
  apply Subtype.ext
  by_cases h : a (n.val - 1) = 0
  · simp [prev, h, next, n.property]
  · have he : Edge (a (n.val - 1)) 0 := by simpa [n.property] using ha (n.val - 1)
    have h7 := (edge_to_zero he).resolve_left h
    have h1 := long_backward a ha n.val n.property h7 7 (by norm_num)
    norm_num at h1
    have hz : a (n.val - 8 + 1) ≠ 0 := by
      simpa [show n.val - 8 + 1 = n.val - 7 by omega, h1]
    simp [prev, h, next, hz]

def step : Equiv.Perm (Visit a) where
  toFun := next a ha
  invFun := prev a ha
  left_inv := prev_next a ha
  right_inv := next_prev a ha

end ABCFlow.RenewalZeroVisits

