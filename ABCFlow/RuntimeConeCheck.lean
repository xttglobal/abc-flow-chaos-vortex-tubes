/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ConeTraceBounds
import ABCFlow.ABCGoal

/-! A finite checker for a complete closed-cell derivative certificate.
The soundness theorem is kernel checked. Executing `check` with `#eval` does
not produce its `check = true` premise inside Lean. The event-window
identifications remain explicit premises of the soundness theorem. -/

set_option autoImplicit false
namespace ABCFlow.RuntimeConeCheck
open LocalizedEventBounds

deriving instance DecidableEq for ConeHullCertificate.Box

instance (c : TraceBranches) (s : QuadraticTangentState) : Decidable (c.Accepted s) := by
  unfold TraceBranches.Accepted
  infer_instance

def Valid (e : Fin 9) (n : Fin 2 → ℕ) (k : SourceGrid.Index n)
    (left right : ℚ) (winding : ℤ) (c : CellBounds) : Prop :=
  (∀ j, 0 < n j) ∧ c.traces.left = left ∧ c.traces.right = right ∧
  c.winding = winding ∧ c.rows.output = ConeHullCertificate.recorded e ∧
  c.Valid e ∧ c.traces.Accepted (RectangleSources.cellInitial (Geometry.source e) n k)

instance (e : Fin 9) (n : Fin 2 → ℕ) (k : SourceGrid.Index n)
    (left right : ℚ) (winding : ℤ) (c : CellBounds) :
    Decidable (Valid e n k left right winding c) := by
  unfold Valid
  infer_instance

def check (e : Fin 9) (n : Fin 2 → ℕ) (k : SourceGrid.Index n)
    (left right : ℚ) (winding : ℤ) (c : CellBounds) : Bool :=
  decide (Valid e n k left right winding c)

theorem sound (e : Fin 9) (B : SectionLegWindow e)
    (n : Fin 2 → ℕ) (k : SourceGrid.Index n)
    (left right : ℚ) (winding : ℤ) (c : CellBounds)
    (hc : check e n k left right winding c = true)
    (hleft : B.window.left = (left : ℝ))
    (hright : B.window.right = (right : ℝ))
    (hlevel : B.window.level = sectionLevel winding) :
    ConeSecants.Encloses B.mapDerivative (SourceGrid.cell n k)
      (ConeHullCertificate.recorded e) := by
  have h : Valid e n k left right winding c := of_decide_eq_true hc
  rcases h with ⟨hn, hl, hr, hw, ho, hv, ht⟩
  rw [← ho]
  apply c.encloses B hn k ht hv
  · simpa only [hl] using hleft
  · simpa only [hr] using hright
  · simpa only [hw] using hlevel

end ABCFlow.RuntimeConeCheck

namespace ABCFlow.RuntimeConeCheck
open LocalizedEventBounds

/-- Fixed metadata of the installed actual first-return windows. -/
def recordedEvent : Fin 9 → EventWindowCertificate
  | 0 => N0Return.event
  | 1 => N0Return.event
  | 2 => Leg2.event
  | 3 => Leg3.event
  | 4 => Leg4.event
  | 5 => M0QuadraticWindow.event
  | 6 => Leg6.event
  | 7 => Leg7.event
  | 8 => Leg8.event

theorem recordedEvent_left (e : Fin 9) :
    (legWindows e).window.left = ((recordedEvent e).left : ℝ) := by
  fin_cases e <;> rfl

theorem recordedEvent_right (e : Fin 9) :
    (legWindows e).window.right = ((recordedEvent e).right : ℝ) := by
  fin_cases e <;> rfl

theorem recordedEvent_level (e : Fin 9) :
    (legWindows e).window.level = sectionLevel (recordedEvent e).winding := by
  fin_cases e <;> rfl

/-- The caller cannot supply a replacement time window or section winding. -/
def actualCheck (e : Fin 9) (n : Fin 2 → ℕ) (k : SourceGrid.Index n)
    (c : CellBounds) : Bool :=
  check e n k (recordedEvent e).left (recordedEvent e).right
    (recordedEvent e).winding c

theorem actual_sound (e : Fin 9) (n : Fin 2 → ℕ) (k : SourceGrid.Index n)
    (c : CellBounds) (hc : actualCheck e n k c = true) :
    ConeSecants.Encloses (legWindows e).mapDerivative (SourceGrid.cell n k)
      (ConeHullCertificate.recorded e) :=
  sound e (legWindows e) n k _ _ _ c hc
    (recordedEvent_left e) (recordedEvent_right e) (recordedEvent_level e)

end ABCFlow.RuntimeConeCheck
