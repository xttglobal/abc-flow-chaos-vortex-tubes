/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RectangleSources

/-!
Exact translation of source parameters to a common rational anchor.
No domain enlargement or numerical acceptance is asserted. The original closed
cell and original chart derivatives are retained.
-/

set_option autoImplicit false
namespace ABCFlow.AnchoredConeSource

def offsets (a : Fin 2 → ℚ) (v : Plane) : Fin 2 → ℝ := fun j => v j - a j

def parameterBox (a : Fin 2 → ℚ) (n : Fin 2 → ℕ) (k : SourceGrid.Index n) :
    Fin 2 → RationalInterval := fun j =>
  ⟨(SourceGrid.interval (n j) (k j)).lo - a j,
    (SourceGrid.interval (n j) (k j)).hi - a j⟩

theorem offsets_mem (a : Fin 2 → ℚ) {n : Fin 2 → ℕ} {k : SourceGrid.Index n}
    {v : Plane} (hv : v ∈ SourceGrid.cell n k) :
    ∀ j, offsets a v j ∈ parameterBox a n k j := by
  intro j
  have hj := hv j
  change ((SourceGrid.interval (n j) (k j)).lo : ℝ) ≤ v j ∧
    v j ≤ ((SourceGrid.interval (n j) (k j)).hi : ℝ) at hj
  change (((SourceGrid.interval (n j) (k j)).lo - a j : ℚ) : ℝ) ≤ v j - a j ∧
    v j - a j ≤ (((SourceGrid.interval (n j) (k j)).hi - a j : ℚ) : ℝ)
  push_cast
  exact ⟨sub_le_sub_right hj.1 _, sub_le_sub_right hj.2 _⟩

def reanchor (D : Doubleton 2) (a : Fin 2 → ℚ) (P : Fin 2 → RationalInterval) :
    Doubleton 2 where
  center := D.center + rationalCombination D.frame a
  frame := D.frame
  parameters := P
  remainderFrame := D.remainderFrame
  remainderBox := D.remainderBox

theorem reanchor_point (D : Doubleton 2) (a : Fin 2 → ℚ)
    (P : Fin 2 → RationalInterval) (v : Plane) (η : Fin 3 → ℝ) :
    (reanchor D a P).point (offsets a v) η = D.point v η := by
  have he : (fun j => (a j : ℝ)) + offsets a v = v := by
    ext j
    simp [offsets]
  simp only [Doubleton.point, reanchor, rationalVector_add, rationalCombination_cast]
  rw [add_assoc (rationalVector D.center), ← affineCombination_add_coefficients, he]

theorem reanchor_memAt (D : Doubleton 2) (a : Fin 2 → ℚ)
    {n : Fin 2 → ℕ} {k : SourceGrid.Index n} {v : Plane} {x : Space}
    (hv : v ∈ SourceGrid.cell n k) (hx : D.MemAt v x) :
    (reanchor D a (parameterBox a n k)).MemAt (offsets a v) x := by
  obtain ⟨_, η, hη, he⟩ := hx
  refine ⟨offsets_mem a hv, η, hη, ?_⟩
  rw [reanchor_point]
  exact he

def initial (r : Fin 8) (a : Fin 2 → ℚ) (n : Fin 2 → ℕ) (k : SourceGrid.Index n) :
    QuadraticTangentState :=
  ⟨QuadraticDoubleton.ofDoubleton
    (reanchor (RectangleSources.affine r) a (parameterBox a n k)), RectangleSources.zeroTangents⟩

theorem initial_represents (r : Fin 8) (a : Fin 2 → ℚ)
    {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j) {k : SourceGrid.Index n} {v : Plane}
    (hv : v ∈ SourceGrid.cell n k) (j : Fin 2) :
    (initial r a n k).Represents (offsets a v) ((Geometry.rectangles r).chart v) j
      ((Geometry.rectangles r).chartDerivative (HSet.coordinateDirection j)) := by
  refine ⟨?_, 0, ?_, ?_⟩
  · exact (QuadraticDoubleton.ofDoubleton_memAt _ _ _).mpr
      (reanchor_memAt _ a hv (RectangleSources.affine_mem r
        (SourceGrid.cell_subset_square hn k hv)))
  · intro i
    change (0 : ℝ) ∈ RationalInterval.point 0
    simpa only [Rat.cast_zero] using RationalInterval.mem_point 0
  · change _ = (QuadraticDoubleton.ofDoubleton
      (reanchor (RectangleSources.affine r) a (parameterBox a n k))).nominalDirection _ j + _
    rw [QuadraticDoubleton.ofDoubleton_nominalDirection]
    change _ = rationalVector ((RectangleSources.affine r).frame j) + _
    rw [RectangleSources.direction_eq]
    simp [affineCombination]

/-- Every closed-cell boundary is retained, regardless of the choice of anchor
for that cell. This permits different anchor groups in one complete cover. -/
theorem exists_initial_represents (r : Fin 8) {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j)
    (anchors : SourceGrid.Index n → Fin 2 → ℚ) {v : Plane} (hv : v ∈ HSet.square) :
    ∃ k : SourceGrid.Index n, ∀ j : Fin 2,
      (initial r (anchors k) n k).Represents (offsets (anchors k) v)
        ((Geometry.rectangles r).chart v) j
        ((Geometry.rectangles r).chartDerivative (HSet.coordinateDirection j)) := by
  obtain ⟨k, hk⟩ := SourceGrid.exists_cell hn hv
  exact ⟨k, initial_represents r (anchors k) hn hk⟩


end ABCFlow.AnchoredConeSource
