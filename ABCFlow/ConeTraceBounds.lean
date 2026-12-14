/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.LocalizedEventBounds
import ABCFlow.QuadraticEvaluation

/-! Closed-cell trace certificates for actual return derivatives.
The nominal root is used only to sharpen the time interval containing the
already constructed first return. Every tube includes its endpoints.
-/

set_option autoImplicit false
namespace ABCFlow
open Set

namespace QuadraticDoubleton

/-- A conservative row hull of the entire represented set, retaining the
nonnegative enclosure for the squared source parameters. -/
def fullRowBox (D : QuadraticDoubleton) (row : RationalVector) : RationalInterval :=
  (((RationalInterval.point (rowValue row D.center)).add
    (frameRowBox row D.linearFrame D.parameters)).add
    (frameRowBox row D.quadraticFrame (monomialBox D.parameters))).add
    (frameRowBox row D.remainderFrame D.remainderBox)

theorem fullRowBox_mem {D : QuadraticDoubleton} {ξ : Fin 2 → ℝ} {x : Space}
    (hx : D.MemAt ξ x) (row : RationalVector) : rationalRow row x ∈ D.fullRowBox row := by
  obtain ⟨hξ, η, hη, rfl⟩ := hx
  have hh := RationalInterval.add_mem
    (RationalInterval.add_mem
      (RationalInterval.add_mem (RationalInterval.mem_point (rowValue row D.center))
        (frameRowBox_mem row D.linearFrame hξ))
      (frameRowBox_mem row D.quadraticFrame (monomials_mem hξ)))
    (frameRowBox_mem row D.remainderFrame hη)
  simpa only [fullRowBox, point, map_add, rowValue_cast] using hh

def fullBox (D : QuadraticDoubleton) : JetChecker.Box :=
  fun i => D.fullRowBox (fun j => if j = i then 1 else 0)

theorem fullBox_mem {D : QuadraticDoubleton} {ξ : Fin 2 → ℝ} {x : Space}
    (hx : D.MemAt ξ x) (i : Fin 3) : x i ∈ D.fullBox i := by
  have hh := fullRowBox_mem hx (fun j => if j = i then 1 else 0)
  simpa [fullBox, rationalRow_apply, apply_ite] using hh

end QuadraticDoubleton

namespace QuadraticTangentTrace

theorem finish_append (initial : QuadraticTangentState)
    (as bs : List QuadraticTangentStepCertificate) :
    finish initial (as ++ bs) = finish (finish initial as) bs := by
  induction as generalizing initial with
  | nil => rfl
  | cons c cs ih => simpa only [List.cons_append, finish_cons] using ih c.output

theorem position_tube_sound (initial : QuadraticTangentState)
    (before : List QuadraticTangentStepCertificate) (last : QuadraticTangentStepCertificate)
    (hc : check initial (before ++ [last]) = true)
    {ξ : Fin 2 → ℝ} {x : Space} (hx : initial.position.MemAt ξ x) {t : ℝ}
    (ht : t ∈ Icc (elapsed before : ℝ)
      ((elapsed before : ℝ) + last.position.base.position.time)) :
    ∀ i, coverFlow t x i ∈ last.position.tubeBox i := by
  have hp := positions_checked initial (before ++ [last]) hc
  have hp' : QuadraticTrace.check initial.position (positions before ++ [last.position]) = true := by
    simpa only [positions, List.map_append, List.map_cons, List.map_nil] using hp
  apply QuadraticTrace.tube_sound initial.position (positions before) [] last.position hp' hx
  simpa only [positions_elapsed] using ht

theorem position_endpoint (initial : QuadraticTangentState)
    (before : List QuadraticTangentStepCertificate) (last : QuadraticTangentStepCertificate)
    (hc : check initial (before ++ [last]) = true)
    {ξ : Fin 2 → ℝ} {x u : Space} {j : Fin 2} (hx : initial.Represents ξ x j u) :
    last.output.position.MemAt ξ
      (coverFlow ((elapsed before : ℝ) + last.position.base.position.time) x) := by
  have hh := (sound initial (before ++ [last]) hc hx).1
  simpa only [finish_append, finish_cons, finish_nil, elapsed_append, elapsed_cons,
    elapsed_nil, add_zero, Rat.cast_add] using hh

end QuadraticTangentTrace

namespace LocalizedEventBounds

structure TraceBranches where
  before : List QuadraticTangentStepCertificate
  full : QuadraticTangentStepCertificate
  nominal : QuadraticTangentStepCertificate
  localization : QuadraticTangentStepCertificate
  narrow : QuadraticTangentStepCertificate

namespace TraceBranches

def Accepted (c : TraceBranches) (initial : QuadraticTangentState) : Prop :=
  QuadraticTangentTrace.check initial c.before = true ∧
  QuadraticTangentTrace.finish initial c.before = c.full.input ∧ c.full.check = true ∧
  QuadraticTangentTrace.finish initial c.before = c.nominal.input ∧ c.nominal.check = true ∧
  QuadraticTangentTrace.finish initial c.before = c.localization.input ∧ c.localization.check = true ∧
  c.localization.output = c.narrow.input ∧ c.narrow.check = true

def beforeNarrow (c : TraceBranches) : List QuadraticTangentStepCertificate :=
  c.before ++ [c.localization]

def left (c : TraceBranches) : ℚ := QuadraticTangentTrace.elapsed c.before
def right (c : TraceBranches) : ℚ := c.left + c.full.position.base.position.time
def sample (c : TraceBranches) : ℚ := c.left + c.nominal.position.base.position.time
def lower (c : TraceBranches) : ℚ := c.left + c.localization.position.base.position.time
def upper (c : TraceBranches) : ℚ := c.lower + c.narrow.position.base.position.time

theorem full_checked (c : TraceBranches) {initial : QuadraticTangentState}
    (hc : c.Accepted initial) :
    QuadraticTangentTrace.check initial (c.before ++ [c.full]) = true := by
  rw [QuadraticTangentTrace.check_append, Bool.and_eq_true]
  exact ⟨hc.1, QuadraticTangentTrace.check_cons_of_parts _ _ _ hc.2.1 hc.2.2.1 rfl⟩

theorem nominal_checked (c : TraceBranches) {initial : QuadraticTangentState}
    (hc : c.Accepted initial) :
    QuadraticTangentTrace.check initial (c.before ++ [c.nominal]) = true := by
  rw [QuadraticTangentTrace.check_append, Bool.and_eq_true]
  exact ⟨hc.1, QuadraticTangentTrace.check_cons_of_parts _ _ _ hc.2.2.2.1 hc.2.2.2.2.1 rfl⟩

theorem narrow_checked (c : TraceBranches) {initial : QuadraticTangentState}
    (hc : c.Accepted initial) :
    QuadraticTangentTrace.check initial (c.beforeNarrow ++ [c.narrow]) = true := by
  rw [beforeNarrow, List.append_assoc, QuadraticTangentTrace.check_append, Bool.and_eq_true]
  refine ⟨hc.1, ?_⟩
  exact QuadraticTangentTrace.check_cons_of_parts _ _ _ hc.2.2.2.2.2.1
    hc.2.2.2.2.2.2.1
    (QuadraticTangentTrace.check_cons_of_parts _ _ _ hc.2.2.2.2.2.2.2.1
      hc.2.2.2.2.2.2.2.2 rfl)

theorem beforeNarrow_elapsed (c : TraceBranches) :
    QuadraticTangentTrace.elapsed c.beforeNarrow = c.lower := by
  simp only [beforeNarrow, QuadraticTangentTrace.elapsed_append,
    QuadraticTangentTrace.elapsed_cons, QuadraticTangentTrace.elapsed_nil, add_zero, lower, left]

end TraceBranches

/-- All remaining checks are exact rational inequalities or equalities of
finite tables. Acceptance of the trace branches is kept separate. -/
structure CellBounds where
  traces : TraceBranches
  fullField : FieldBox
  narrowField : FieldBox
  nominalBox : JetChecker.Box
  rows : RowBounds
  winding : ℤ
  error : ℚ

namespace CellBounds

def speed (c : CellBounds) : ℚ := (c.fullField.fieldBox 2).lo

def Valid (c : CellBounds) (e : Fin 9) : Prop :=
  c.fullField.Valid ∧ c.fullField.position = c.traces.full.position.tubeBox ∧
  c.narrowField.Valid ∧ c.narrowField.position = c.traces.narrow.position.tubeBox ∧
  (∀ i, (c.traces.nominal.output.position.fullBox i).Included (c.nominalBox i)) ∧
  c.rows.Valid e ∧ c.rows.fieldBox = c.narrowField.fieldBox ∧
  c.rows.directionBox = c.traces.narrow.tubeBox ∧
  0 < c.speed ∧ c.traces.left ≤ c.traces.sample ∧ c.traces.sample ≤ c.traces.right ∧
  TrigInterval.magnitude ((c.nominalBox 2).add (sectionLevelBox c.winding).neg) ≤ c.error ∧
  c.traces.lower ≤ max c.traces.left (c.traces.sample - c.error / c.speed) ∧
  min c.traces.right (c.traces.sample + c.error / c.speed) ≤ c.traces.upper

instance (c : CellBounds) (e : Fin 9) : Decidable (c.Valid e) := by
  unfold Valid FieldBox.Valid RowBounds.Valid
  infer_instance

/-- A finite rational certificate encloses the derivative of the existing
first-return map on the entire closed source cell. -/
theorem encloses (c : CellBounds) {e : Fin 9} (B : SectionLegWindow e)
    {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j) (k : SourceGrid.Index n)
    (htrace : c.traces.Accepted (RectangleSources.cellInitial (Geometry.source e) n k))
    (hc : c.Valid e)
    (hleft : B.window.left = (c.traces.left : ℝ))
    (hright : B.window.right = (c.traces.right : ℝ))
    (hlevel : B.window.level = sectionLevel c.winding) :
    ConeSecants.Encloses B.mapDerivative (SourceGrid.cell n k) c.rows.output := by
  rcases hc with ⟨hfull, hfullBox, hnarrow, hnarrowBox, hnominal, hrows, hrowF, hrowU,
    hspeed, hsampleLeft, hsampleRight, herror, hlower, hupper⟩
  have hS := SourceGrid.cell_subset_square hn k
  have hm : (0 : ℝ) < c.speed := by exact_mod_cast hspeed
  have hsample : (c.traces.sample : ℝ) ∈ Icc B.window.left B.window.right := by
    rw [hleft, hright]
    exact ⟨by exact_mod_cast hsampleLeft, by exact_mod_cast hsampleRight⟩
  have full_field (u : Plane) (hu : u ∈ SourceGrid.cell n k)
      (t : ℝ) (ht : t ∈ Icc B.window.left B.window.right) (i : Fin 3) :
      field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u)) i ∈
        c.fullField.fieldBox i := by
    apply c.fullField.sound hfull
    rw [hfullBox]
    apply QuadraticTangentTrace.position_tube_sound _ c.traces.before c.traces.full
      (c.traces.full_checked htrace) (RectangleTrace.cell_memAt _ hn k hu)
    simpa only [hleft, hright, TraceBranches.left, TraceBranches.right, Rat.cast_add] using ht
  have nominal_position (u : Plane) (hu : u ∈ SourceGrid.cell n k) (i : Fin 3) :
      coverFlow (c.traces.sample : ℝ) ((Geometry.rectangles (Geometry.source e)).chart u) i ∈
        c.nominalBox i := by
    apply RationalInterval.mem_of_included (hnominal i)
    apply QuadraticDoubleton.fullBox_mem
    have hh := QuadraticTangentTrace.position_endpoint _ c.traces.before c.traces.nominal
      (c.traces.nominal_checked htrace)
      (RectangleSources.cellInitial_represents (Geometry.source e) hn hu 0)
    simpa only [TraceBranches.sample, TraceBranches.left, Rat.cast_add] using hh
  have hit_time (u : Plane) (hu : u ∈ SourceGrid.cell n k) :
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
      (c.traces.narrow_checked htrace) (RectangleTrace.cell_memAt _ hn k hu)
    simpa only [c.traces.beforeNarrow_elapsed, TraceBranches.upper, Rat.cast_add] using ht
  · intro u hu t ht j i
    rw [hrowU]
    apply cell_direction_tube e hn k c.traces.beforeNarrow c.traces.narrow
      (c.traces.narrow_checked htrace) hu
    simpa only [c.traces.beforeNarrow_elapsed, TraceBranches.upper, Rat.cast_add] using ht

end CellBounds
end LocalizedEventBounds
end ABCFlow

