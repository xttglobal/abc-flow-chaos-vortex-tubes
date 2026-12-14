/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0EventSource

/-! Checked numerical cell data, with an explicit bridge from a shared
actual-flow trace to the hypotheses of the event-image theorem. -/

set_option autoImplicit false

namespace ABCFlow.M0EventCells

open Set M0EventSource

def index (s t : Fin 8) : SourceGrid.Index grid :=
  fun j => ⟨![s.val, t.val] j, by fin_cases j; exact s.isLt; exact t.isLt⟩

structure VerifiedCell (k : SourceGrid.Index grid) where
  sample : QuadraticPointSample
  certificate : EventCellData.Certificate
  sample_accepted : sample.check state = true
  parameter_eq : sample.parameter = SourceGrid.parameterCenter grid k
  nominal_time_eq : certificate.nominalTime = left + sample.step.time
  accepted : certificate.check grid = true
  box_valid : certificate.BoxValid 5 offset sample.step.outputBox fieldBox tangentTube
  time_mem : certificate.nominalTime ∈ Icc left right
  speed_le : certificate.speed ≤ (fieldBox 2).lo

theorem VerifiedCell.encloses {k : SourceGrid.Index grid} (c : VerifiedCell k)
    (B : SectionLegWindow 5) (hoffset : B.offset = offset)
    (hleft : B.window.left = (left : ℝ)) (hright : B.window.right = (right : ℝ))
    (hspeed : B.window.speed = ((fieldBox 2).lo : ℝ))
    (hsource : ∀ v ∈ HSet.square, state.MemAt v
      (coverFlow (left : ℝ) ((Geometry.rectangles 4).chart v)))
    (hFU : ∀ v ∈ HSet.square, ∀ t ∈ Icc (left : ℝ) (right : ℝ),
      (∀ i, field (coverFlow t ((Geometry.rectangles 4).chart v)) i ∈ fieldBox i) ∧
      ∀ j i, flowDerivative t ((Geometry.rectangles 4).chart v)
        ((Geometry.rectangles 4).chartDerivative (HSet.coordinateDirection j)) i ∈ tangentTube j i) :
    c.certificate.Encloses B grid k := by
  apply c.certificate.encloses_of_boxes B grid k c.sample.step.outputBox fieldBox tangentTube
  · simpa only [hoffset] using c.box_valid
  · rw [hleft, hright]
    exact ⟨by exact_mod_cast c.time_mem.1, by exact_mod_cast c.time_mem.2⟩
  · rw [hspeed]
    exact_mod_cast c.speed_le
  · have hc := hsource (fun j => (SourceGrid.parameterCenter grid k j : ℝ))
      (SourceGrid.cell_subset_square grid_pos k (SourceGrid.center_mem_cell k))
    have hp : state.MemAt (fun j => (c.sample.parameter j : ℝ))
        (coverFlow (left : ℝ) ((Geometry.rectangles 4).chart
          (fun j => (SourceGrid.parameterCenter grid k j : ℝ)))) := by
      simpa only [c.parameter_eq] using hc
    have hh := c.sample.shifted_sound state c.sample_accepted hp
    simpa only [c.nominal_time_eq, Rat.cast_add] using! hh
  · intro v hv t ht
    apply hFU v (SourceGrid.cell_subset_square grid_pos k hv) t
    simpa only [hleft, hright] using ht

end ABCFlow.M0EventCells
