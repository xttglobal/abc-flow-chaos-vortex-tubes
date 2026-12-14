/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationStripCoordinates
import ABCFlow.GenericSuspensionInvariance

/-! A rotation suspension is the literal invariant embedded topological two-torus. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.CompactReturnData
variable (D : CompactReturnData Circle) (ω : ℝ)

def suspensionCoordinates (hrot : ∀ w, D.baseMap w=w*Circle.exp ω) :
    D.Suspension → Circle × AddCircle (1 : ℝ) :=
  Quotient.lift (D.rotationCoordinates ω)
    (fun p q h => (D.rotationCoordinates_eq_iff ω hrot p q).mpr h)

theorem suspensionCoordinates_continuous (hrot : ∀ w, D.baseMap w=w*Circle.exp ω) :
    Continuous (D.suspensionCoordinates ω hrot) :=
  (D.rotationCoordinates_continuous ω).quotient_lift _

theorem suspensionCoordinates_bijective (hrot : ∀ w, D.baseMap w=w*Circle.exp ω) :
    Function.Bijective (D.suspensionCoordinates ω hrot) := by
  constructor
  · intro p q
    induction p using Quotient.inductionOn with | h p =>
      induction q using Quotient.inductionOn with | h q =>
        intro he
        exact Quotient.sound ((D.rotationCoordinates_eq_iff ω hrot p q).mp he)
  · intro y
    obtain ⟨p,hp⟩ := D.rotationCoordinates_surjective ω y
    exact ⟨Quotient.mk _ p,hp⟩

local instance rotationStripCompact : CompactSpace D.closedStrip :=
  isCompact_iff_compactSpace.mp D.closedStrip_compact

def rotationSuspensionHomeomorph (hrot : ∀ w, D.baseMap w=w*Circle.exp ω) :
    D.Suspension ≃ₜ Circle × AddCircle (1 : ℝ) :=
  (Equiv.ofBijective (D.suspensionCoordinates ω hrot)
    (D.suspensionCoordinates_bijective ω hrot)).toHomeomorphOfContinuousClosed
      (D.suspensionCoordinates_continuous ω hrot)
      (D.suspensionCoordinates_continuous ω hrot).isClosedMap

def torusCoordinatesHomeomorph (hrot : ∀ w, D.baseMap w=w*Circle.exp ω) :
    D.Suspension ≃ₜ Circle × Circle :=
  (D.rotationSuspensionHomeomorph ω hrot).trans
    ((Homeomorph.refl Circle).prodCongr
      (AddCircle.homeomorphCircle (T := (1 : ℝ)) one_ne_zero))

theorem torusCoordinatesHomeomorph_mk (hrot : ∀ w, D.baseMap w=w*Circle.exp ω)
    (p : D.closedStrip) :
    D.torusCoordinatesHomeomorph ω hrot (Quotient.mk _ p)=
      (p.val.1*Circle.exp (D.fraction p*ω),Circle.exp (2*Real.pi*D.fraction p)) := by
  change (p.val.1*Circle.exp (D.fraction p*ω),
    AddCircle.homeomorphCircle (T := (1 : ℝ)) one_ne_zero (D.fraction p : AddCircle (1 : ℝ)))=_
  rw [AddCircle.homeomorphCircle_apply,AddCircle.toCircle_apply_mk,div_one]

def physicalTorusHomeomorph (hrot : ∀ w, D.baseMap w=w*Circle.exp ω) :
    Circle × Circle ≃ₜ D.flowTube :=
  (D.torusCoordinatesHomeomorph ω hrot).symm.trans D.suspensionHomeomorph

def physicalTorusEmbedding (hrot : ∀ w, D.baseMap w=w*Circle.exp ω) :
    Circle × Circle → Torus := fun p => D.physicalTorusHomeomorph ω hrot p

theorem physicalTorusEmbedding_closed (hrot : ∀ w, D.baseMap w=w*Circle.exp ω) :
    Topology.IsClosedEmbedding (D.physicalTorusEmbedding ω hrot) :=
  (continuous_subtype_val.comp (D.physicalTorusHomeomorph ω hrot).continuous).isClosedEmbedding
    (Subtype.val_injective.comp (D.physicalTorusHomeomorph ω hrot).injective)

theorem physicalTorusEmbedding_range (hrot : ∀ w, D.baseMap w=w*Circle.exp ω) :
    range (D.physicalTorusEmbedding ω hrot)=D.flowTube := by
  apply Subset.antisymm
  · rintro p ⟨x,rfl⟩
    exact (D.physicalTorusHomeomorph ω hrot x).property
  · intro p hp
    obtain ⟨x,hx⟩ := (D.physicalTorusHomeomorph ω hrot).surjective ⟨p,hp⟩
    exact ⟨x,congrArg Subtype.val hx⟩

theorem physicalTorusEmbedding_strip (hrot : ∀ w, D.baseMap w=w*Circle.exp ω)
    (p : D.closedStrip) :
    D.physicalTorusEmbedding ω hrot
      (p.val.1*Circle.exp (D.fraction p*ω),Circle.exp (2*Real.pi*D.fraction p))=
      D.stripPoint p := by
  rw [← D.torusCoordinatesHomeomorph_mk ω hrot p]
  change ((D.suspensionHomeomorph
    ((D.torusCoordinatesHomeomorph ω hrot).symm
      (D.torusCoordinatesHomeomorph ω hrot (Quotient.mk _ p)))) : Torus)=D.stripPoint p
  rw [Homeomorph.symm_apply_apply,D.suspensionHomeomorph_mk]
  rfl

theorem physicalTorusEmbedding_invariant (hrot : ∀ w, D.baseMap w=w*Circle.exp ω) (t : ℝ) :
    torusFlow t '' range (D.physicalTorusEmbedding ω hrot)=
      range (D.physicalTorusEmbedding ω hrot) := by
  rw [D.physicalTorusEmbedding_range ω hrot]
  exact D.flowTube_image_eq t

end ABCFlow.CompactReturnData

