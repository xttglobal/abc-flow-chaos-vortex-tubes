/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import SharedConeCore
import AnchoredConeBounds
import FastConeCell

/-! Shared cores, independently checked cell residuals and exact anchored
sources. The actual-window identities remain explicit; the separate proof-only
final binding in `ActualAdmissibleIntegration.lean` proves them. -/

set_option autoImplicit false
namespace ABCFlow.SharedConeCore
open LocalizedEventBounds FastConeStep

structure Branches (n : ℕ) where
  before : List (Entry n)
  full : Entry n
  nominal : Entry n
  localization : Entry n
  narrow : Entry n

def Branches.fill {n : ℕ} (p : Branches n) (pool : Fin n → StepCore) : PackedBranches where
  before := p.before.map (fun e => e.fill pool)
  full := p.full.fill pool
  nominal := p.nominal.fill pool
  localization := p.localization.fill pool
  narrow := p.narrow.fill pool

def Entry.check {n : ℕ} (pool : Fin n → StepCore) (e : Entry n) : Bool :=
  residualCheck (pool e.core) e.residual

def Branches.Valid {n : ℕ} (p : Branches n) (pool : Fin n → StepCore)
    (initial : QuadraticTangentState) : Prop :=
  SharedConeCore.traceCheck pool initial p.before = true ∧
  QuadraticTangentTrace.finish initial (p.fill pool).decode.before = (p.full.fill pool).initial ∧
    p.full.check pool = true ∧
  QuadraticTangentTrace.finish initial (p.fill pool).decode.before = (p.nominal.fill pool).initial ∧
    p.nominal.check pool = true ∧
  QuadraticTangentTrace.finish initial (p.fill pool).decode.before = (p.localization.fill pool).initial ∧
    p.localization.check pool = true ∧
  (p.localization.fill pool).final = (p.narrow.fill pool).initial ∧ p.narrow.check pool = true

instance {n : ℕ} (p : Branches n) (pool : Fin n → StepCore) (initial : QuadraticTangentState) :
    Decidable (p.Valid pool initial) := by
  unfold Branches.Valid
  infer_instance

theorem Branches.sound {n : ℕ} (p : Branches n) (pool : Fin n → StepCore)
    (hp : poolCheck pool = true) (initial : QuadraticTangentState) (h : p.Valid pool initial) :
    (p.fill pool).decode.Accepted initial := by
  have hc : ∀ i : Fin n, (pool i).check = true := of_decide_eq_true hp
  have hs (e : Entry n) (he : e.check pool = true) : (e.fill pool).decode.check = true :=
    (pool e.core).sound e.residual (hc e.core) he
  rcases h with ⟨hb, hf, hcf, hm, hcm, hl, hcl, hn, hcn⟩
  refine ⟨?_, hf, hs p.full hcf, hm, hs p.nominal hcm, hl, hs p.localization hcl,
    hn, hs p.narrow hcn⟩
  simpa only [Branches.fill, PackedBranches.decode, List.map_map, Function.comp_def] using
    SharedConeCore.trace_sound pool hp initial p.before hb

structure Cell (n : ℕ) where
  anchor : Fin 2 → ℚ
  traces : Branches n
  fullField : FieldBox
  narrowField : FieldBox
  nominalBox : JetChecker.Box
  tilt : Fin 2 → ℚ
  error : ℚ

def Cell.fill {n : ℕ} (p : Cell n) (pool : Fin n → StepCore) : PackedCell where
  traces := p.traces.fill pool
  fullField := p.fullField
  narrowField := p.narrowField
  nominalBox := p.nominalBox
  tilt := p.tilt
  error := p.error

def Cell.Valid {m : ℕ} (p : Cell m) (pool : Fin m → StepCore) (e : Fin 9)
    (n : Fin 2 → ℕ) (k : SourceGrid.Index n) : Prop :=
  (∀ j, 0 < n j) ∧
  (p.fill pool).traces.decode.left = (recordedWindow e).left ∧
  (p.fill pool).traces.decode.right = (recordedWindow e).right ∧
  AnchoredConeBounds.Valid ((p.fill pool).decode e) e ∧
  p.traces.Valid pool (AnchoredConeSource.initial (Geometry.source e) p.anchor n k)

instance {m : ℕ} (p : Cell m) (pool : Fin m → StepCore) (e : Fin 9)
    (n : Fin 2 → ℕ) (k : SourceGrid.Index n) : Decidable (p.Valid pool e n k) := by
  unfold Cell.Valid
  infer_instance

def Cell.check {m : ℕ} (p : Cell m) (pool : Fin m → StepCore) (e : Fin 9)
    (n : Fin 2 → ℕ) (k : SourceGrid.Index n) : Bool := decide (p.Valid pool e n k)

theorem Cell.encloses {m : ℕ} (p : Cell m) (pool : Fin m → StepCore)
    (hp : poolCheck pool = true) (e : Fin 9) (B : SectionLegWindow e)
    (n : Fin 2 → ℕ) (k : SourceGrid.Index n) (h : p.check pool e n k = true)
    (hleft : B.window.left = ((recordedWindow e).left : ℝ))
    (hright : B.window.right = ((recordedWindow e).right : ℝ))
    (hlevel : B.window.level = sectionLevel (recordedWindow e).winding) :
    ConeSecants.Encloses B.mapDerivative (SourceGrid.cell n k) (ConeHullCertificate.recorded e) := by
  have hv : p.Valid pool e n k := of_decide_eq_true h
  rcases hv with ⟨hn, hl, hr, hc, ht⟩
  apply AnchoredConeBounds.encloses_cell ((p.fill pool).decode e) B p.anchor hn k
    (p.traces.sound pool hp _ ht) hc
  · simpa only [PackedCell.decode, hl] using hleft
  · simpa only [PackedCell.decode, hr] using hright
  · exact hlevel

/-- A common pool is checked once; every cell, including boundaries, still
requires its own acceptance. Cells may choose different anchors and cores. -/
theorem encloses_square {m : ℕ} (pool : Fin m → StepCore) (hp : poolCheck pool = true)
    (e : Fin 9) (B : SectionLegWindow e) (n : Fin 2 → ℕ) (hn : ∀ j, 0 < n j)
    (cells : SourceGrid.Index n → Cell m)
    (hc : ∀ k, (cells k).check pool e n k = true)
    (hleft : B.window.left = ((recordedWindow e).left : ℝ))
    (hright : B.window.right = ((recordedWindow e).right : ℝ))
    (hlevel : B.window.level = sectionLevel (recordedWindow e).winding) :
    ConeSecants.Encloses B.mapDerivative HSet.square (ConeHullCertificate.recorded e) := by
  intro u hu
  obtain ⟨k, hk⟩ := SourceGrid.exists_cell hn hu
  exact (cells k).encloses pool hp e B n k (hc k) hleft hright hlevel u hk


end ABCFlow.SharedConeCore
