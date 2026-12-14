/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SourceGrid
import ABCFlow.DoubletonTangent

/-!
# Source-cell subdivision of a moving-frame initial representation

The cell centre is absorbed into the rational spatial centre, leaving
small symmetric parameter intervals. The original direction columns are
preserved, so the tangent records still refer to original parameters.
-/

set_option autoImplicit false

namespace ABCFlow

def rationalCombination {m : ℕ} (A : Fin m → RationalVector) (ξ : Fin m → ℚ) : RationalVector :=
  fun i => ∑ j, ξ j * A j i

theorem rationalCombination_cast {m : ℕ} (A : Fin m → RationalVector) (ξ : Fin m → ℚ) :
    rationalVector (rationalCombination A ξ) = affineCombination A (fun j => (ξ j : ℝ)) := by
  ext i
  simp [rationalVector, rationalCombination, affineCombination, Finset.sum_apply, Pi.smul_apply]

theorem rationalVector_add (a b : RationalVector) :
    rationalVector (a + b) = rationalVector a + rationalVector b := by
  ext i
  exact Rat.cast_add _ _

theorem affineCombination_add_coefficients {m : ℕ} (A : Fin m → RationalVector) (ξ η : Fin m → ℝ) :
    affineCombination A (ξ + η) = affineCombination A ξ + affineCombination A η := by
  simp only [affineCombination, Pi.add_apply, add_smul, Finset.sum_add_distrib]

namespace Doubleton

def subdivide (D : Doubleton 2) (n : Fin 2 → ℕ) (k : SourceGrid.Index n) : Doubleton 2 where
  center := D.center + rationalCombination D.frame (SourceGrid.parameterCenter n k)
  frame := D.frame
  parameters := SourceGrid.offsetBox n
  remainderFrame := D.remainderFrame
  remainderBox := D.remainderBox

theorem subdivide_point (D : Doubleton 2) (n : Fin 2 → ℕ) (k : SourceGrid.Index n)
    (v : Plane) (η : Fin 3 → ℝ) :
    (D.subdivide n k).point (SourceGrid.offsets n k v) η = D.point v η := by
  have he : (fun j => (SourceGrid.parameterCenter n k j : ℝ)) + SourceGrid.offsets n k v = v := by
    ext j
    simp [SourceGrid.offsets]
  simp only [point, subdivide, rationalVector_add, rationalCombination_cast]
  rw [add_assoc (rationalVector D.center), ← affineCombination_add_coefficients, he]

theorem subdivide_memAt (D : Doubleton 2) {n : Fin 2 → ℕ} {k : SourceGrid.Index n}
    {v : Plane} {y : Space} (hv : v ∈ SourceGrid.cell n k) (hy : D.MemAt v y) :
    (D.subdivide n k).MemAt (SourceGrid.offsets n k v) y := by
  obtain ⟨_, η, hη, he⟩ := hy
  refine ⟨SourceGrid.offsets_mem hv, η, hη, ?_⟩
  rw [D.subdivide_point]
  exact he

/-- Every original parameter point is represented in at least one small
source cell. Closed boundaries are included in the finite coverage proof. -/
theorem exists_subdivision (D : Doubleton 2) {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j)
    {v : Plane} {y : Space} (hv : v ∈ HSet.square) (hy : D.MemAt v y) :
    ∃ k : SourceGrid.Index n, (D.subdivide n k).MemAt (SourceGrid.offsets n k v) y := by
  obtain ⟨k, hk⟩ := SourceGrid.exists_cell hn hv
  exact ⟨k, D.subdivide_memAt hk hy⟩

/-- Subdivision translates parameters but does not rescale the original
direction columns or alter the tangent remainder representation. -/
theorem subdivide_tangent_iff (D : Doubleton 2) (n : Fin 2 → ℕ) (k : SourceGrid.Index n)
    (E : Fin 2 → JetChecker.Box) (j : Fin 2) (u : Space) :
    (D.subdivide n k).TangentMem E j u ↔ D.TangentMem E j u := Iff.rfl

end Doubleton
end ABCFlow
