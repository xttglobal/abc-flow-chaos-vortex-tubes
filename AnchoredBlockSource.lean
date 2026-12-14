/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import AnchoredConeSource
import RectangleCover

/-! Initialization for arbitrary rational rectangles with an arbitrary shared
anchor. This is a translation of source parameters, with the original physical
chart, direction columns and exact section-height remainder. -/

set_option autoImplicit false
namespace ABCFlow.AnchoredBlockSource
open AnchoredConeSource RectangleCover

def parameterBox (a : Fin 2 → ℚ) (D : Domain) : Domain :=
  fun j => ⟨(D j).lo - a j, (D j).hi - a j⟩

theorem offsets_mem (a : Fin 2 → ℚ) {D : Domain} {v : Plane} (hv : Mem D v) :
    ∀ j, offsets a v j ∈ parameterBox a D j := by
  intro j
  have hj := hv j
  change ((D j).lo : ℝ) ≤ v j ∧ v j ≤ ((D j).hi : ℝ) at hj
  change (((D j).lo - a j : ℚ) : ℝ) ≤ v j - a j ∧
    v j - a j ≤ (((D j).hi - a j : ℚ) : ℝ)
  push_cast
  exact ⟨sub_le_sub_right hj.1 _, sub_le_sub_right hj.2 _⟩

def initial (r : Fin 8) (a : Fin 2 → ℚ) (D : Domain) : QuadraticTangentState :=
  ⟨QuadraticDoubleton.ofDoubleton
    (reanchor (RectangleSources.affine r) a (parameterBox a D)), RectangleSources.zeroTangents⟩

theorem initial_represents (r : Fin 8) (a : Fin 2 → ℚ) {D : Domain} {v : Plane}
    (hv : v ∈ carrier D) (j : Fin 2) :
    (initial r a D).Represents (offsets a v) ((Geometry.rectangles r).chart v) j
      ((Geometry.rectangles r).chartDerivative (HSet.coordinateDirection j)) := by
  refine ⟨?_, 0, ?_, ?_⟩
  · apply (QuadraticDoubleton.ofDoubleton_memAt _ _ _).mpr
    obtain ⟨_, η, hη, he⟩ := RectangleSources.affine_mem r hv.1
    refine ⟨offsets_mem a hv.2, η, hη, ?_⟩
    rw [reanchor_point]
    exact he
  · intro i
    change (0 : ℝ) ∈ RationalInterval.point 0
    simpa only [Rat.cast_zero] using RationalInterval.mem_point 0
  · change _ = (QuadraticDoubleton.ofDoubleton
      (reanchor (RectangleSources.affine r) a (parameterBox a D))).nominalDirection _ j + _
    rw [QuadraticDoubleton.ofDoubleton_nominalDirection]
    change _ = rationalVector ((RectangleSources.affine r).frame j) + _
    rw [RectangleSources.direction_eq]
    simp [affineCombination]


end ABCFlow.AnchoredBlockSource
