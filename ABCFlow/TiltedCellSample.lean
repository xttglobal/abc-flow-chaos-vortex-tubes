/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TiltedEventCellBoxes
import ABCFlow.QuadraticPointDoubleton

/-!
# Fine event cells inside a coarse source cell

A long leg is traced one coarse source cell at a time. The covering
inequalities are then checked on a much finer grid whose cells refine the
coarse ones. This module contains the single bridge that turns

* the retained quadratic model of one coarse cell at the left endpoint,
* an affine point sample of the fine cell centre from that model, and
* the whole-window field and original-direction tubes of the coarse cell

into `TiltedEventCell.Certificate.Encloses` for the fine cell. Nothing here is
numerical: every hypothesis is about the actual flow, and the sample soundness
is the existing `QuadraticAffinePointSample.shifted_sound`.
-/

set_option autoImplicit false

namespace ABCFlow.SourceGrid

theorem cell_subset_of_included {n m : Fin 2 → ℕ} {kq : Index n} {κ : Index m}
    (h : ∀ j, (interval (m j) (κ j)).Included (interval (n j) (kq j))) :
    cell m κ ⊆ cell n kq :=
  fun _ hv j => RationalInterval.mem_of_included (h j) (hv j)

theorem offsets_parameterCenter {n m : Fin 2 → ℕ} (kq : Index n) (κ : Index m) :
    offsets n kq (fun j => (parameterCenter m κ j : ℝ)) =
      fun j => ((parameterCenter m κ j - parameterCenter n kq j : ℚ) : ℝ) := by
  funext j
  simp [offsets]

end ABCFlow.SourceGrid

namespace ABCFlow.TiltedEventCell

open Set SectionLegWindow

theorem Certificate.encloses_of_cell_sample (c : Certificate) {e : Fin 9}
    (B : SectionLegWindow e) {n m : Fin 2 → ℕ} (hn : ∀ j, 0 < n j) (hm : ∀ j, 0 < m j)
    (kq : SourceGrid.Index n) (κ : SourceGrid.Index m)
    (hsub : ∀ j, (SourceGrid.interval (m j) (κ j)).Included (SourceGrid.interval (n j) (kq j)))
    (state : QuadraticDoubleton) (left : ℚ)
    (hstate : ∀ v ∈ SourceGrid.cell n kq, state.MemAt (SourceGrid.offsets n kq v)
      (coverFlow (left : ℝ) ((Geometry.rectangles (Geometry.source e)).chart v)))
    (F : JetChecker.Box) (U : Fin 2 → JetChecker.Box)
    (hFU : ∀ v ∈ SourceGrid.cell n kq, ∀ t ∈ Icc B.window.left B.window.right,
      (∀ i, field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart v)) i ∈ F i) ∧
      ∀ j i, flowDerivative t ((Geometry.rectangles (Geometry.source e)).chart v)
        (sourceDirection e j) i ∈ U j i)
    (sample : QuadraticAffinePointSample) (hsample : sample.check state = true)
    (hparam : sample.parameter =
      fun j => SourceGrid.parameterCenter m κ j - SourceGrid.parameterCenter n kq j)
    (hnominal : c.data.nominalTime = left + sample.step.position.time)
    (hbox : c.AffineBoxValid e B.offset sample.step.output F U)
    (htime : (c.data.nominalTime : ℝ) ∈ Icc B.window.left B.window.right)
    (hspeed : (c.data.speed : ℝ) ≤ B.window.speed) : c.Encloses B m κ := by
  have hcell : SourceGrid.cell m κ ⊆ SourceGrid.cell n kq := SourceGrid.cell_subset_of_included hsub
  have hcentre : (fun j => (SourceGrid.parameterCenter m κ j : ℝ)) ∈ SourceGrid.cell n kq :=
    hcell (SourceGrid.center_mem_cell κ)
  have hx : state.MemAt (fun j => (sample.parameter j : ℝ))
      (coverFlow (left : ℝ) ((Geometry.rectangles (Geometry.source e)).chart
        (fun j => (SourceGrid.parameterCenter m κ j : ℝ)))) := by
    have hh := hstate _ hcentre
    rw [SourceGrid.offsets_parameterCenter] at hh
    rw [hparam]
    exact hh
  have hsound := sample.shifted_sound state hsample hx
  refine c.encloses_of_affine B m κ sample.step.output F U hbox htime hspeed ?_ ?_
  · rw [hnominal]
    simpa only [Rat.cast_add] using! hsound
  · intro v hv t ht
    exact hFU v (hcell hv) t ht

end ABCFlow.TiltedEventCell

namespace ABCFlow.TiltedEventCell

/-- One accepted cell of a covering family: its certificate, its rational check
and its enclosure of the actual leg map on that closed cell. -/
structure CellRecord {e : Fin 9} (B : SectionLegWindow e) (n : Fin 2 → ℕ)
    (k : SourceGrid.Index n) where
  certificate : Certificate
  check : certificate.data.check n = true
  encloses : certificate.Encloses B n k

end ABCFlow.TiltedEventCell
