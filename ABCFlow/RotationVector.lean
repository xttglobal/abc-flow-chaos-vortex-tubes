/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Geometry
import ABCFlow.VectorField

/-!
# Lattice displacement of closed loop words

Theorem A.2 of the paper, displacement part (Section 3.5.3): a closed streamline
built from the two loops of the transition graph has lattice displacement a nonnegative
integer combination of `2π(-1,1,1)` (loop a, the N₀ self-loop) and `2π(-6,8,8)`
(loop b, N₀ → M₋₃ → ⋯ → M₃ → N₀), and that combination is never zero. So such a
streamline closes on `T³` but never in `ℝ³`: it is a helical, ballistically
drifting orbit in physical space, periodic only modulo the `2π` lattice.

The nine deck offsets are the frozen ones: `map.lattice_offset` for `x` and `y`
and `map.winding[2]` for `z` in `data/03_covering.json`, whose SHA-256 is
recorded in `ABCFlow/Geometry.lean`.

Everything here is unconditional. It does not use the closed-chain theorem of
`ABCFlow/PlanarLoop.lean`: it is the arithmetic that turns a closed loop word into
a non-closing lift, and it applies to whatever periodic points that theorem supplies.
-/

set_option autoImplicit false

namespace ABCFlow.Geometry

open Finset

/-- The frozen deck offset of each of the nine legs, in the edge order of
`Geometry.source` and `Geometry.target`. -/
def deckOffset : Fin 9 → Fin 3 → ℤ :=
  ![![-1, 1, 1], ![-4, 4, 1], ![0, 0, 1], ![0, 0, 1], ![0, 0, 1], ![0, 0, 1],
    ![0, 0, 1], ![0, 0, 1], ![-2, 4, 1]]

/-- Loop a: the N₀ self-loop, edge 0, one section return. -/
def loopA : Fin 3 → ℤ := deckOffset 0

/-- Loop b: N₀ → M₋₃ → ⋯ → M₃ → N₀, edges 1 … 8, eight section returns. -/
def loopB : Fin 3 → ℤ := fun i => ∑ e : Fin 8, deckOffset e.succ i

theorem loopA_eq : loopA = ![-1, 1, 1] := rfl

theorem loopB_eq : loopB = ![-6, 8, 8] := by
  funext i
  fin_cases i <;> simp [loopB, deckOffset, Fin.sum_univ_succ]

/-- Every leg crosses exactly one section level upward, so a loop word of `p`
copies of a and `q` of b crosses `p + 8q` levels. -/
theorem rotation_vertical (p q : ℕ) :
    (p : ℤ) * loopA 2 + (q : ℤ) * loopB 2 = (p : ℤ) + 8 * q := by
  have ha : loopA 2 = 1 := by simp [loopA, deckOffset]
  have hb : loopB 2 = 8 := by simp [loopB, deckOffset, Fin.sum_univ_succ]
  rw [ha, hb]
  ring

/-- The lattice displacement of a nonempty loop word never vanishes (Theorem A.2).
Its vertical component is already positive. -/
theorem rotation_ne_zero {p q : ℕ} (h : p + q ≠ 0) :
    (fun i => (p : ℤ) * loopA i + (q : ℤ) * loopB i) ≠ (0 : Fin 3 → ℤ) := by
  intro hz
  have h2 := congrFun hz 2
  rw [rotation_vertical] at h2
  simp only [Pi.zero_apply] at h2
  omega

/-- A nonzero lattice vector is a nonzero translation of the cover. -/
theorem deck_ne_zero {k : Fin 3 → ℤ} (hk : k ≠ 0) : deck k ≠ 0 := by
  intro hz
  refine hk (funext fun i => ?_)
  have hi : (k i : ℝ) * (2 * Real.pi) = 0 := congrFun hz i
  have hpi : (2 : ℝ) * Real.pi ≠ 0 := by positivity
  have : (k i : ℝ) = 0 := by
    rcases mul_eq_zero.mp hi with h | h
    · exact h
    · exact absurd h hpi
  exact_mod_cast this

/-- A streamline that closes on `T³` with a nonzero rotation vector does not
close in `ℝ³`: the lift is displaced by the lattice vector, so it is not
periodic. This is the "helical, ballistically drifting" statement. -/
theorem cover_not_periodic {x : Space} {T : ℝ} {k : Fin 3 → ℤ}
    (h : coverFlow T x = x + deck k) (hk : k ≠ 0) : coverFlow T x ≠ x := by
  rw [h]
  intro hz
  refine deck_ne_zero hk (funext fun i => ?_)
  have hi := congrFun hz i
  simp only [Pi.add_apply, Pi.zero_apply] at hi ⊢
  linarith

end ABCFlow.Geometry
