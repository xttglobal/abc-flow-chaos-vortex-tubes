/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import AnchoredConeSource
import ABCFlow.ConeTraceBounds
import TightNominalBox

/-!
The existing event argument with its source representation made explicit.
Every time, field, localization and row obligation is unchanged. The
specialization retains the entire original closed cell.
-/

set_option autoImplicit false
namespace ABCFlow.AnchoredConeBounds
open Set LocalizedEventBounds

/-- Same event obligations as the installed predicate, with the nominal
position evaluated using a proved sharp square hull. Vertical error and both
localization inequalities remain unchanged. -/
def Valid (c : CellBounds) (e : Fin 9) : Prop :=
  c.fullField.Valid ∧ c.fullField.position = c.traces.full.position.tubeBox ∧
  c.narrowField.Valid ∧ c.narrowField.position = c.traces.narrow.position.tubeBox ∧
  (∀ i, (TightNominalBox.fullBox c.traces.nominal.output.position i).Included (c.nominalBox i)) ∧
  c.rows.Valid e ∧ c.rows.fieldBox = c.narrowField.fieldBox ∧
  c.rows.directionBox = c.traces.narrow.tubeBox ∧
  0 < c.speed ∧ c.traces.left ≤ c.traces.sample ∧ c.traces.sample ≤ c.traces.right ∧
  TrigInterval.magnitude ((c.nominalBox 2).add (sectionLevelBox c.winding).neg) ≤ c.error ∧
  c.traces.lower ≤ max c.traces.left (c.traces.sample - c.error / c.speed) ∧
  min c.traces.right (c.traces.sample + c.error / c.speed) ≤ c.traces.upper

instance (c : CellBounds) (e : Fin 9) : Decidable (Valid c e) := by
  unfold Valid FieldBox.Valid RowBounds.Valid
  infer_instance

theorem encloses_on (c : CellBounds) {e : Fin 9} (B : SectionLegWindow e)
    {S : Set Plane} (hS : S ⊆ HSet.square) (initial : QuadraticTangentState)
    (ξ : Plane → Fin 2 → ℝ)
    (hrep : ∀ u ∈ S, ∀ j, initial.Represents (ξ u)
      ((Geometry.rectangles (Geometry.source e)).chart u) j
      (SectionLegWindow.sourceDirection e j))
    (htrace : c.traces.Accepted initial) (hc : Valid c e)
    (hleft : B.window.left = (c.traces.left : ℝ))
    (hright : B.window.right = (c.traces.right : ℝ))
    (hlevel : B.window.level = sectionLevel c.winding) :
    ConeSecants.Encloses B.mapDerivative S c.rows.output := by
  rcases hc with ⟨hfull, hfullBox, hnarrow, hnarrowBox, hnominal, hrows, hrowF, hrowU,
    hspeed, hsampleLeft, hsampleRight, herror, hlower, hupper⟩
  have hm : (0 : ℝ) < c.speed := by exact_mod_cast hspeed
  have hsample : (c.traces.sample : ℝ) ∈ Icc B.window.left B.window.right := by
    rw [hleft, hright]
    exact ⟨by exact_mod_cast hsampleLeft, by exact_mod_cast hsampleRight⟩
  have full_field (u : Plane) (hu : u ∈ S)
      (t : ℝ) (ht : t ∈ Icc B.window.left B.window.right) (i : Fin 3) :
      field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u)) i ∈
        c.fullField.fieldBox i := by
    apply c.fullField.sound hfull
    rw [hfullBox]
    apply QuadraticTangentTrace.position_tube_sound _ c.traces.before c.traces.full
      (c.traces.full_checked htrace) (hrep u hu 0).1
    simpa only [hleft, hright, TraceBranches.left, TraceBranches.right, Rat.cast_add] using ht
  have nominal_position (u : Plane) (hu : u ∈ S) (i : Fin 3) :
      coverFlow (c.traces.sample : ℝ) ((Geometry.rectangles (Geometry.source e)).chart u) i ∈
        c.nominalBox i := by
    apply RationalInterval.mem_of_included (hnominal i)
    apply TightNominalBox.fullBox_mem
    have hh := QuadraticTangentTrace.position_endpoint _ c.traces.before c.traces.nominal
      (c.traces.nominal_checked htrace) (hrep u hu 0)
    simpa only [TraceBranches.sample, TraceBranches.left, Rat.cast_add] using hh
  have hit_time (u : Plane) (hu : u ∈ S) :
      B.time ⟨u, hS hu⟩ ∈ Icc (c.traces.lower : ℝ) (c.traces.upper : ℝ) := by
    apply B.window.hitTime_mem_refined (B.input ⟨u, hS hu⟩) hsample hm
    · intro t ht
      exact (full_field u hu t ht 2).1
    · have hh := TrigInterval.abs_le_magnitude
        (RationalInterval.add_mem (nominal_position u hu 2)
          (RationalInterval.neg_mem (sectionLevel_mem c.winding)))
      have he : ((TrigInterval.magnitude
          ((c.nominalBox 2).add (sectionLevelBox c.winding).neg) : ℚ) : ℝ) ≤ c.error := by
        exact_mod_cast herror
      simpa only [hlevel, SectionLegWindow.input, sub_eq_add_neg] using hh.trans he
    · rw [hleft]
      exact_mod_cast hlower
    · rw [hright]
      exact_mod_cast hupper
  apply c.rows.encloses_on B hrows hS hit_time
  · intro u hu t ht i
    rw [hrowF]
    apply c.narrowField.sound hnarrow
    rw [hnarrowBox]
    apply QuadraticTangentTrace.position_tube_sound _ c.traces.beforeNarrow c.traces.narrow
      (c.traces.narrow_checked htrace) (hrep u hu 0).1
    simpa only [c.traces.beforeNarrow_elapsed, TraceBranches.upper, Rat.cast_add] using ht
  · intro u hu t ht j i
    rw [hrowU]
    apply QuadraticTangentTrace.tube_sound initial c.traces.beforeNarrow [] c.traces.narrow
      (c.traces.narrow_checked htrace) (hrep u hu j)
    simpa only [c.traces.beforeNarrow_elapsed, TraceBranches.upper, Rat.cast_add] using ht

theorem encloses_cell (c : CellBounds) {e : Fin 9} (B : SectionLegWindow e)
    (a : Fin 2 → ℚ) {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j) (k : SourceGrid.Index n)
    (htrace : c.traces.Accepted (AnchoredConeSource.initial (Geometry.source e) a n k))
    (hc : Valid c e)
    (hleft : B.window.left = (c.traces.left : ℝ))
    (hright : B.window.right = (c.traces.right : ℝ))
    (hlevel : B.window.level = sectionLevel c.winding) :
    ConeSecants.Encloses B.mapDerivative (SourceGrid.cell n k) c.rows.output :=
  encloses_on c B (SourceGrid.cell_subset_square hn k) _ (AnchoredConeSource.offsets a)
    (fun _ hu j => AnchoredConeSource.initial_represents (Geometry.source e) a hn hu j)
    htrace hc hleft hright hlevel


end ABCFlow.AnchoredConeBounds
