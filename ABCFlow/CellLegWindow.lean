/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CellRectangleTrace
import ABCFlow.EventLegData

/-!
# A leg window assembled from one trace per source cell

`M0QuadraticWindow` builds its `SectionLegWindow` from a single trace of the
whole frozen rectangle. For the long legs one whole-source trace is not accurate
enough to separate the declared crossing bracket from the section level, so the
source square is split into the closed cells of a coarse grid and one trace is
run per cell. This module assembles those traces into the same object: a single
`EventWindowCertificate` whose boxes contain every cell trace, an earlier
corridor proved cell by cell, and the resulting actual first return of the whole
rectangle in the original declared time bracket.
-/

set_option autoImplicit false

namespace ABCFlow

open Set

/-- The actual first-return window of a whole frozen rectangle, from one
position trace per closed cell of a coarse source grid. -/
noncomputable def sectionLegWindowOfCells {e : Fin 9} {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j)
    (c : EventWindowCertificate) (hc : c.check = true)
    (before window departure corridor : SourceGrid.Index n → List QuadraticStepCertificate)
    (hbefore : ∀ k, QuadraticTrace.check
      (RectangleSources.cellInitial (Geometry.source e) n k).position (before k) = true)
    (hleft : ∀ k, QuadraticTrace.elapsed (before k) = c.left)
    (hwindow : ∀ k, c.traceCheck (QuadraticTrace.finish
      (RectangleSources.cellInitial (Geometry.source e) n k).position (before k)) (window k) = true)
    (hdeparture : ∀ k, QuadraticTrace.check
      (RectangleSources.cellInitial (Geometry.source e) n k).position (departure k) = true)
    (hcorridor : ∀ k, QuadraticTrace.check (QuadraticTrace.finish
      (RectangleSources.cellInitial (Geometry.source e) n k).position (departure k))
      (corridor k) = true)
    (hne : ∀ k, corridor k ≠ [])
    (hquarter : ∀ k, QuadraticTrace.elapsed (departure k) ≤ 1 / 4)
    (winding : ℤ)
    (hslab : ∀ k, ∀ s ∈ corridor k, EventTrace.SlabValid winding s.tubeBox)
    (hsum : ∀ k, QuadraticTrace.elapsed (departure k) + QuadraticTrace.elapsed (corridor k) = c.left)
    (offset : Fin 3 → ℤ) (hoffset : c.winding = offset 2)
    (hlower : Geometry.lowerTime e ≤ (c.left : ℝ))
    (hupper : (c.right : ℝ) ≤ Geometry.upperTime e) : SectionLegWindow e := by
  refine SectionLegWindow.ofCertificate c hc
    ((Geometry.rectangles (Geometry.source e)).chart '' HSet.square) ?_ offset hoffset
    (fun u => ⟨u, u.property, rfl⟩) ?_ hlower hupper
  · refine RectangleTrace.eventEncloses_of_cells (Geometry.source e) hn c (fun k => ?_)
    exact RectangleTrace.cell_eventEncloses (Geometry.source e) hn k (before k) (window k)
      (hbefore k) c (hleft k) (hwindow k)
  · intro u t ht
    obtain ⟨k, hk⟩ := SourceGrid.exists_cell hn u.property
    have hq : (QuadraticTrace.elapsed (departure k) : ℝ) ≤ 1 / 4 := by
      rw [show (1 : ℝ) / 4 = ((1 / 4 : ℚ) : ℝ) by norm_num]
      exact_mod_cast hquarter k
    have hs : (QuadraticTrace.elapsed (departure k) : ℝ) +
        (QuadraticTrace.elapsed (corridor k) : ℝ) = (c.left : ℝ) := by
      exact_mod_cast hsum k
    exact RectangleTrace.cell_no_section_return (Geometry.source e) hn k (departure k) (corridor k)
      (hdeparture k) (hcorridor k) (hne k) hq (fun _ => winding) (hslab k) hk
      ⟨ht.1, by rw [hs]; exact ht.2.le⟩

end ABCFlow
