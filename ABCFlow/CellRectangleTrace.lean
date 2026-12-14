/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RectangleTrace

/-!
# Traces started from a closed source cell

`RectangleTrace` propagates a whole frozen rectangle. When a single whole-source
trace is not accurate enough to isolate the declared return window, the source
square is split into finitely many closed cells of a coarse grid and one trace is
run per cell. These are the cell analogues of the whole-rectangle statements,
plus the combination lemma that assembles one crossing-window certificate for
the whole rectangle out of the individual cell enclosures.

Nothing here weakens a conclusion: every statement still concerns the actual
flow started at the actual chart points of the frozen rectangle.
-/

set_option autoImplicit false

namespace ABCFlow

namespace EventWindowCertificate

/-- One certificate encloses a union of pieces as soon as it encloses each piece. -/
theorem Encloses.of_forall_exists {c : EventWindowCertificate} {D : Set Space} {ι : Type*}
    (E : ι → Set Space) (hE : ∀ i, c.Encloses (E i)) (hD : ∀ x ∈ D, ∃ i, x ∈ E i) :
    c.Encloses D where
  left x hx i := by
    obtain ⟨j, hj⟩ := hD x hx
    exact (hE j).left x hj i
  right x hx i := by
    obtain ⟨j, hj⟩ := hD x hx
    exact (hE j).right x hj i
  tube x hx t ht i := by
    obtain ⟨j, hj⟩ := hD x hx
    exact (hE j).tube x hj t ht i

end EventWindowCertificate

namespace RectangleTrace

open Set

theorem cell_memAt (r : Fin 8) {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j) (k : SourceGrid.Index n)
    {v : Plane} (hv : v ∈ SourceGrid.cell n k) :
    (RectangleSources.cellInitial r n k).position.MemAt (SourceGrid.offsets n k v)
      ((Geometry.rectangles r).chart v) :=
  (RectangleSources.cellInitial_represents r hn hv 0).1

theorem cell_position (r : Fin 8) {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j) (k : SourceGrid.Index n)
    (cs : List QuadraticStepCertificate)
    (hc : QuadraticTrace.check (RectangleSources.cellInitial r n k).position cs = true)
    {v : Plane} (hv : v ∈ SourceGrid.cell n k) :
    (QuadraticTrace.finish (RectangleSources.cellInitial r n k).position cs).MemAt
      (SourceGrid.offsets n k v)
      (coverFlow (QuadraticTrace.elapsed cs : ℝ) ((Geometry.rectangles r).chart v)) :=
  QuadraticTrace.sound _ _ hc (cell_memAt r hn k hv)

/-- The crossing-window enclosure over the chart image of one closed source cell. -/
theorem cell_eventEncloses (r : Fin 8) {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j)
    (k : SourceGrid.Index n) (before window : List QuadraticStepCertificate)
    (hp : QuadraticTrace.check (RectangleSources.cellInitial r n k).position before = true)
    (c : EventWindowCertificate) (ht : QuadraticTrace.elapsed before = c.left)
    (hw : c.traceCheck
      (QuadraticTrace.finish (RectangleSources.cellInitial r n k).position before) window = true) :
    c.Encloses ((Geometry.rectangles r).chart '' SourceGrid.cell n k) := by
  apply c.traceEncloses _ _ hw
  rintro _ ⟨v, hv, rfl⟩
  refine ⟨SourceGrid.offsets n k v, ?_⟩
  simpa only [ht] using cell_position r hn k before hp hv

/-- The cell enclosures of a grid assemble into the whole-rectangle enclosure. -/
theorem eventEncloses_of_cells (r : Fin 8) {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j)
    (c : EventWindowCertificate)
    (h : ∀ k : SourceGrid.Index n, c.Encloses ((Geometry.rectangles r).chart '' SourceGrid.cell n k)) :
    c.Encloses ((Geometry.rectangles r).chart '' HSet.square) := by
  refine EventWindowCertificate.Encloses.of_forall_exists
    (fun k : SourceGrid.Index n => (Geometry.rectangles r).chart '' SourceGrid.cell n k) h ?_
  rintro _ ⟨v, hv, rfl⟩
  obtain ⟨k, hk⟩ := SourceGrid.exists_cell hn hv
  exact ⟨k, v, hk, rfl⟩

theorem cell_no_section_return (r : Fin 8) {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j)
    (k : SourceGrid.Index n) (departure corridor : List QuadraticStepCertificate)
    (hd : QuadraticTrace.check (RectangleSources.cellInitial r n k).position departure = true)
    (hc : QuadraticTrace.check
      (QuadraticTrace.finish (RectangleSources.cellInitial r n k).position departure)
      corridor = true)
    (hne : corridor ≠ [])
    (hquarter : (QuadraticTrace.elapsed departure : ℝ) ≤ 1 / 4)
    (winding : QuadraticStepCertificate → ℤ)
    (hslab : ∀ c ∈ corridor, EventTrace.SlabValid (winding c) c.tubeBox)
    {v : Plane} (hv : v ∈ SourceGrid.cell n k) {t : ℝ}
    (ht : t ∈ Ioc 0 ((QuadraticTrace.elapsed departure : ℝ) + QuadraticTrace.elapsed corridor)) :
    torusFlow t (project ((Geometry.rectangles r).chart v)) ∉ sectionPlane := by
  by_cases hsmall : t ≤ 1 / 4
  · exact rectangle_no_section_return r ⟨v, SourceGrid.cell_subset_square hn k hv, rfl⟩
      ⟨ht.1, hsmall⟩
  · apply EventTrace.no_section_of_trace _ corridor hc hne winding hslab
      (cell_position r hn k departure hd hv)
    exact ⟨hquarter.trans (le_of_not_ge hsmall), ht.2⟩

end RectangleTrace
end ABCFlow
