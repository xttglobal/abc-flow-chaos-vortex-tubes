/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import SharedConeCell
import AnchoredBlockSource

/-! One residual certificate may cover an arbitrary rational rectangle.
Every block is checked for the SAME leg before a coverage tree assembles its
whole closed source square. Core arithmetic is checked only once per pool. -/

set_option autoImplicit false
namespace ABCFlow.SharedConeCore
open LocalizedEventBounds FastConeStep RectangleCover

structure Block (n : ℕ) where
  domain : Domain
  payload : Cell n

def Block.Valid {m : ℕ} (p : Block m) (pool : Fin m → StepCore) (e : Fin 9) : Prop :=
  (∀ j, (p.domain j).lo ≤ (p.domain j).hi) ∧
  (p.payload.fill pool).traces.decode.left = (recordedWindow e).left ∧
  (p.payload.fill pool).traces.decode.right = (recordedWindow e).right ∧
  AnchoredConeBounds.Valid ((p.payload.fill pool).decode e) e ∧
  p.payload.traces.Valid pool
    (AnchoredBlockSource.initial (Geometry.source e) p.payload.anchor p.domain)

instance {m : ℕ} (p : Block m) (pool : Fin m → StepCore) (e : Fin 9) :
    Decidable (p.Valid pool e) := by
  unfold Block.Valid
  infer_instance

def Block.check {m : ℕ} (p : Block m) (pool : Fin m → StepCore) (e : Fin 9) : Bool :=
  decide (p.Valid pool e)

theorem Block.encloses {m : ℕ} (p : Block m) (pool : Fin m → StepCore)
    (hp : poolCheck pool = true) (e : Fin 9) (B : SectionLegWindow e)
    (h : p.check pool e = true)
    (hleft : B.window.left = ((recordedWindow e).left : ℝ))
    (hright : B.window.right = ((recordedWindow e).right : ℝ))
    (hlevel : B.window.level = sectionLevel (recordedWindow e).winding) :
    ConeSecants.Encloses B.mapDerivative (carrier p.domain) (ConeHullCertificate.recorded e) := by
  have hv : p.Valid pool e := of_decide_eq_true h
  rcases hv with ⟨_, hl, hr, hc, ht⟩
  apply AnchoredConeBounds.encloses_on ((p.payload.fill pool).decode e) B
    (fun _ hu => hu.1) _ (AnchoredConeSource.offsets p.payload.anchor)
    (fun _ hu j => AnchoredBlockSource.initial_represents (Geometry.source e) p.payload.anchor hu j)
    (p.payload.traces.sound pool hp _ ht) hc
  · simpa only [PackedCell.decode, hl] using hleft
  · simpa only [PackedCell.decode, hr] using hright
  · exact hlevel

/-- In particular, leaf indices cannot silently refer to certificates for
another source rectangle: the same `e` occurs in EVERY block acceptance. -/
def blocksCheck {m n : ℕ} (pool : Fin m → StepCore) (e : Fin 9)
    (blocks : Fin n → Block m) : Bool := decide (∀ i, (blocks i).check pool e = true)

theorem blocks_enclose_square {m n : ℕ} (pool : Fin m → StepCore)
    (hp : poolCheck pool = true) (e : Fin 9) (B : SectionLegWindow e)
    (blocks : Fin n → Block m) (hb : blocksCheck pool e blocks = true)
    (tree : Tree n) (ht : tree.check (fun i => (blocks i).domain) root = true)
    (hleft : B.window.left = ((recordedWindow e).left : ℝ))
    (hright : B.window.right = ((recordedWindow e).right : ℝ))
    (hlevel : B.window.level = sectionLevel (recordedWindow e).winding) :
    ConeSecants.Encloses B.mapDerivative HSet.square (ConeHullCertificate.recorded e) := by
  have hc : ∀ i, (blocks i).check pool e = true := of_decide_eq_true hb
  intro u hu
  obtain ⟨i, hi⟩ := tree.covers_square (fun i => (blocks i).domain) ht hu
  exact (blocks i).encloses pool hp e B (hc i) hleft hright hlevel u hi


end ABCFlow.SharedConeCore
