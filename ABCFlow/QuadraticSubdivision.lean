/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticEvaluation

/-! Exact subdivision of a retained quadratic source model. Translating
the source parameters preserves both the represented points and the
original chart-direction tangents; the remainder is carried unchanged. -/

set_option autoImplicit false

namespace ABCFlow.QuadraticDoubleton

def shiftedLinear (D : QuadraticDoubleton) (γ : Fin 2 → ℚ) : Fin 2 → RationalVector :=
  ![D.linearFrame 0 + (2 * γ 0) • D.quadraticFrame 0 + γ 1 • D.quadraticFrame 1,
    D.linearFrame 1 + γ 0 • D.quadraticFrame 1 + (2 * γ 1) • D.quadraticFrame 2]

def subdivide (D : QuadraticDoubleton) (n : Fin 2 → ℕ) (k : SourceGrid.Index n) : QuadraticDoubleton where
  center := D.parameterPoint (SourceGrid.parameterCenter n k)
  linearFrame := D.shiftedLinear (SourceGrid.parameterCenter n k)
  quadraticFrame := D.quadraticFrame
  parameters := SourceGrid.offsetBox n
  remainderFrame := D.remainderFrame
  remainderBox := D.remainderBox

theorem subdivide_point (D : QuadraticDoubleton) (n : Fin 2 → ℕ) (k : SourceGrid.Index n)
    (v : Plane) (η : Fin 3 → ℝ) :
    (D.subdivide n k).point (SourceGrid.offsets n k v) η = D.point v η := by
  ext i
  simp [point, subdivide, shiftedLinear, parameterPoint, rationalCombination,
    rationalMonomials, rationalVector, affineCombination, monomials, SourceGrid.offsets,
    Fin.sum_univ_succ, Pi.smul_apply]
  ring

theorem subdivide_memAt (D : QuadraticDoubleton) {n : Fin 2 → ℕ} {k : SourceGrid.Index n}
    {v : Plane} {y : Space} (hv : v ∈ SourceGrid.cell n k) (hy : D.MemAt v y) :
    (D.subdivide n k).MemAt (SourceGrid.offsets n k v) y := by
  obtain ⟨_, η, hη, he⟩ := hy
  refine ⟨SourceGrid.offsets_mem hv, η, hη, ?_⟩
  rw [D.subdivide_point]
  exact he

theorem exists_subdivision (D : QuadraticDoubleton) {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j)
    {v : Plane} {y : Space} (hv : v ∈ HSet.square) (hy : D.MemAt v y) :
    ∃ k : SourceGrid.Index n, (D.subdivide n k).MemAt (SourceGrid.offsets n k v) y := by
  obtain ⟨k, hk⟩ := SourceGrid.exists_cell hn hv
  exact ⟨k, D.subdivide_memAt hk hy⟩

theorem subdivide_nominalDirection (D : QuadraticDoubleton) (n : Fin 2 → ℕ)
    (k : SourceGrid.Index n) (v : Plane) (j : Fin 2) :
    (D.subdivide n k).nominalDirection (SourceGrid.offsets n k v) j = D.nominalDirection v j := by
  fin_cases j <;> ext i <;>
    simp [nominalDirection, subdivide, shiftedLinear, rationalVector, affineCombination,
      monomialDirection, SourceGrid.offsets, Fin.sum_univ_succ, Pi.smul_apply] <;> ring

theorem subdivide_tangent_iff (D : QuadraticDoubleton) (n : Fin 2 → ℕ) (k : SourceGrid.Index n)
    (E : Fin 2 → JetChecker.Box) (v : Plane) (j : Fin 2) (u : Space) :
    (D.subdivide n k).TangentMem E (SourceGrid.offsets n k v) j u ↔ D.TangentMem E v j u := by
  simp only [TangentMem, subdivide_nominalDirection]
  rfl

end ABCFlow.QuadraticDoubleton
