/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ReadConeCover
import ABCFlow.ConeGraphTransform

/-! Explicit admissible target hulls. Every block in a cover uses the SAME
convex hull. These checks preserve the existing cone margin, positive
determinant bound and graph-transform rates; the recorded hulls
`ConeHullCertificate.recorded` are unchanged. Wider membership is never asserted
to imply the recorded-hull predicate. -/

set_option autoImplicit false
namespace ABCFlow.SharedConeCore
open FastConeStep LocalizedEventBounds RectangleCover

def Admissible (D : ConeHullCertificate.Box) : Prop :=
  ConeHullCertificate.Check D (3 / 10) ∧ ConeGraphTransform.Box.Check D ∧
    (1 / 3 : ℚ) < (ConeHullCertificate.sub (RationalInterval.mul D.a D.d)
      (RationalInterval.mul D.b D.c)).lo

instance (D : ConeHullCertificate.Box) : Decidable (Admissible D) := by
  unfold Admissible ConeGraphTransform.Box.Check
  infer_instance

def admissibleCheck (D : ConeHullCertificate.Box) : Bool := decide (Admissible D)

theorem admissible_matrix (D : ConeHullCertificate.Box) (h : admissibleCheck D = true)
    (A : ConeGraphTransform.Mat) (ha : A.a ∈ D.a) (hb : A.b ∈ D.b)
    (hc : A.c ∈ D.c) (hd : A.d ∈ D.d) :
    ConeGraphTransform.Bounds A ∧ (1 / 3 : ℝ) < ConeGraphTransform.determinant A := by
  have hv : Admissible D := of_decide_eq_true h
  refine ⟨ConeGraphTransform.Box.sound hv.2.1 A ha hb hc hd, ?_⟩
  have hi := ConeHullCertificate.sub_mem (RationalInterval.mul_mem ha hd) (RationalInterval.mul_mem hb hc)
  have hl : (((1 / 3 : ℚ) : ℝ)) < ((ConeHullCertificate.sub (RationalInterval.mul D.a D.d)
      (RationalInterval.mul D.b D.c)).lo : ℝ) := Rat.cast_lt.mpr hv.2.2
  norm_num only [Rat.cast_div] at hl
  exact hl.trans_le hi.1

def decodeTo (p : PackedCell) (e : Fin 9) (D : ConeHullCertificate.Box) : CellBounds :=
  { p.decode e with rows := { (p.decode e).rows with output := D } }

def Block.ValidTo {m : ℕ} (p : Block m) (pool : Fin m → StepCore)
    (e : Fin 9) (D : ConeHullCertificate.Box) : Prop :=
  (∀ j, (p.domain j).lo ≤ (p.domain j).hi) ∧
  (p.payload.fill pool).traces.decode.left = (recordedWindow e).left ∧
  (p.payload.fill pool).traces.decode.right = (recordedWindow e).right ∧
  AnchoredConeBounds.Valid (decodeTo (p.payload.fill pool) e D) e ∧
  p.payload.traces.Valid pool
    (AnchoredBlockSource.initial (Geometry.source e) p.payload.anchor p.domain)

instance {m : ℕ} (p : Block m) (pool : Fin m → StepCore) (e : Fin 9) (D : ConeHullCertificate.Box) :
    Decidable (p.ValidTo pool e D) := by
  unfold Block.ValidTo
  infer_instance

def Block.checkTo {m : ℕ} (p : Block m) (pool : Fin m → StepCore)
    (e : Fin 9) (D : ConeHullCertificate.Box) : Bool := decide (p.ValidTo pool e D)

theorem Block.enclosesTo {m : ℕ} (p : Block m) (pool : Fin m → StepCore)
    (hp : poolCheck pool = true) (e : Fin 9) (B : SectionLegWindow e)
    (D : ConeHullCertificate.Box) (h : p.checkTo pool e D = true)
    (hleft : B.window.left = ((recordedWindow e).left : ℝ))
    (hright : B.window.right = ((recordedWindow e).right : ℝ))
    (hlevel : B.window.level = sectionLevel (recordedWindow e).winding) :
    ConeSecants.Encloses B.mapDerivative (carrier p.domain) D := by
  have hv : p.ValidTo pool e D := of_decide_eq_true h
  rcases hv with ⟨_, hl, hr, hc, ht⟩
  apply AnchoredConeBounds.encloses_on (decodeTo (p.payload.fill pool) e D) B
    (fun _ hu => hu.1) _ (AnchoredConeSource.offsets p.payload.anchor)
    (fun _ hu j => AnchoredBlockSource.initial_represents (Geometry.source e) p.payload.anchor hu j)
    (p.payload.traces.sound pool hp _ ht) hc
  · simpa only [decodeTo, PackedCell.decode, hl] using hleft
  · simpa only [decodeTo, PackedCell.decode, hr] using hright
  · exact hlevel

namespace CoverReader

def ParsedCover.blocksCheckTo (p : ParsedCover) (D : ConeHullCertificate.Box) : Bool :=
  decide (∀ i : Fin p.blocks.size, (p.blocks[i]).checkTo p.pool p.leg D = true)

def ParsedCover.checkTo (p : ParsedCover) (D : ConeHullCertificate.Box) : Bool :=
  admissibleCheck D && (poolCheck p.pool && (p.blocksCheckTo D && p.coverageCheck))

theorem ParsedCover.encloses_squareTo (p : ParsedCover) (D : ConeHullCertificate.Box)
    (B : SectionLegWindow p.leg) (h : p.checkTo D = true)
    (hleft : B.window.left = ((recordedWindow p.leg).left : ℝ))
    (hright : B.window.right = ((recordedWindow p.leg).right : ℝ))
    (hlevel : B.window.level = sectionLevel (recordedWindow p.leg).winding) :
    ConeSecants.Encloses B.mapDerivative HSet.square D := by
  change (admissibleCheck D && (poolCheck p.pool && (p.blocksCheckTo D && p.coverageCheck))) = true at h
  simp only [Bool.and_eq_true] at h
  have hc : ∀ i : Fin p.blocks.size, (p.blocks[i]).checkTo p.pool p.leg D = true := of_decide_eq_true h.2.2.1
  intro u hu
  obtain ⟨i, hi⟩ := p.coverage.covers_square (fun i => (p.blockPool i).domain) h.2.2.2 hu
  exact (p.blocks[i]).enclosesTo p.pool h.2.1 p.leg B D (hc i) hleft hright hlevel u hi

theorem ParsedCover.secant_coneTo (p : ParsedCover) (D : ConeHullCertificate.Box)
    (B : SectionLegWindow p.leg) (h : p.checkTo D = true)
    (hleft : B.window.left = ((recordedWindow p.leg).left : ℝ))
    (hright : B.window.right = ((recordedWindow p.leg).right : ℝ))
    (hlevel : B.window.level = sectionLevel (recordedWindow p.leg).winding)
    (u v : HSet.square) :
    ((3 / 10 : ℚ) : ℝ) * ConeUniqueness.energy ((v : Plane) - u) ≤
      ConeUniqueness.quadratic (B.map v - B.map u) - ConeUniqueness.quadratic ((v : Plane) - u) := by
  have ha : admissibleCheck D = true := by
    change (admissibleCheck D && _) = true at h
    simp only [Bool.and_eq_true] at h
    exact h.1
  have hv : Admissible D := of_decide_eq_true ha
  exact ConeSecants.event_secant_cone B D (3 / 10) hv.1
    (p.encloses_squareTo D B h hleft hright hlevel) u v

end CoverReader


end ABCFlow.SharedConeCore
