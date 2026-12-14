/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import FastConeStep
import ConeWindowData
import ABCFlow.ConeTraceBounds

/-! Scaled step checking composed with small fixed window metadata. The
separate installed-window identity is proved in `ActualAdmissibleIntegration.lean`;
the reader does not import the large proof and certificate development. -/

set_option autoImplicit false
namespace ABCFlow.FastConeStep
open LocalizedEventBounds

structure PackedBranches where
  before : List PackedStep
  full : PackedStep
  nominal : PackedStep
  localization : PackedStep
  narrow : PackedStep

def PackedBranches.decode (p : PackedBranches) : TraceBranches where
  before := p.before.map PackedStep.decode
  full := p.full.decode
  nominal := p.nominal.decode
  localization := p.localization.decode
  narrow := p.narrow.decode

def PackedBranches.Valid (p : PackedBranches) (initial : QuadraticTangentState) : Prop :=
  traceCheck initial p.before = true ∧
  QuadraticTangentTrace.finish initial p.decode.before = p.full.initial ∧ p.full.check = true ∧
  QuadraticTangentTrace.finish initial p.decode.before = p.nominal.initial ∧ p.nominal.check = true ∧
  QuadraticTangentTrace.finish initial p.decode.before = p.localization.initial ∧ p.localization.check = true ∧
  p.localization.final = p.narrow.initial ∧ p.narrow.check = true

instance (p : PackedBranches) (initial : QuadraticTangentState) : Decidable (p.Valid initial) := by
  unfold PackedBranches.Valid
  infer_instance

theorem PackedBranches.sound (p : PackedBranches) (initial : QuadraticTangentState)
    (h : p.Valid initial) : p.decode.Accepted initial := by
  rcases h with ⟨hb, hfull, hcfull, hnom, hcnom, hlocal, hclocal, hnarrow, hcnarrow⟩
  exact ⟨trace_sound initial p.before hb, hfull, p.full.sound hcfull,
    hnom, p.nominal.sound hcnom, hlocal, p.localization.sound hclocal,
    hnarrow, p.narrow.sound hcnarrow⟩

structure PackedCell where
  traces : PackedBranches
  fullField : FieldBox
  narrowField : FieldBox
  nominalBox : JetChecker.Box
  tilt : Fin 2 → ℚ
  error : ℚ

/-- The output hull and section winding are fixed by the installed actual leg.
The rows use the same narrow field and original-direction tube as the traces. -/
def PackedCell.decode (p : PackedCell) (e : Fin 9) : CellBounds where
  traces := p.traces.decode
  fullField := p.fullField
  narrowField := p.narrowField
  nominalBox := p.nominalBox
  rows := {
    tilt := p.tilt
    fieldBox := p.narrowField.fieldBox
    directionBox := p.traces.narrow.decode.tubeBox
    output := ConeHullCertificate.recorded e }
  winding := (recordedWindow e).winding
  error := p.error

def PackedCell.Valid (p : PackedCell) (e : Fin 9) (n : Fin 2 → ℕ) (k : SourceGrid.Index n) : Prop :=
  (∀ j, 0 < n j) ∧
  p.traces.decode.left = (recordedWindow e).left ∧
  p.traces.decode.right = (recordedWindow e).right ∧
  (p.decode e).Valid e ∧
  p.traces.Valid (RectangleSources.cellInitial (Geometry.source e) n k)

instance (p : PackedCell) (e : Fin 9) (n : Fin 2 → ℕ) (k : SourceGrid.Index n) :
    Decidable (p.Valid e n k) := by
  unfold PackedCell.Valid
  infer_instance

def PackedCell.check (p : PackedCell) (e : Fin 9) (n : Fin 2 → ℕ) (k : SourceGrid.Index n) : Bool :=
  decide (p.Valid e n k)

/-- The reader's checker fixes the small window metadata. Its relation to the
actual installed return is proved once in a proof-only module. -/
theorem PackedCell.encloses (p : PackedCell) (e : Fin 9) (B : SectionLegWindow e)
    (n : Fin 2 → ℕ) (k : SourceGrid.Index n) (h : p.check e n k = true)
    (hleft : B.window.left = ((recordedWindow e).left : ℝ))
    (hright : B.window.right = ((recordedWindow e).right : ℝ))
    (hlevel : B.window.level = sectionLevel (recordedWindow e).winding) :
    ConeSecants.Encloses B.mapDerivative (SourceGrid.cell n k)
      (ConeHullCertificate.recorded e) := by
  have hv : p.Valid e n k := of_decide_eq_true h
  rcases hv with ⟨hn, hl, hr, hc, ht⟩
  apply (p.decode e).encloses B hn k (p.traces.sound _ ht) hc
  · simpa only [PackedCell.decode, hl] using hleft
  · simpa only [PackedCell.decode, hr] using hright
  · exact hlevel

end ABCFlow.FastConeStep
