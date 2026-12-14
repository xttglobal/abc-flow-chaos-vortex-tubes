/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationRoofSurjective
import ABCFlow.GenericSuspensionInvariance

/-! Corrected coordinates give a homeomorphism of the ORIGINAL return
suspension and physical tube. Physical-time equivariance is proved separately. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.RotationRoofData
variable {D : CompactReturnData Circle} {ω : ℝ} (Q : RotationRoofData D ω)

def suspensionCoordinates : D.Suspension → Circle × AddCircle (1 : ℝ) :=
  Quotient.lift Q.coordinates (fun p q h => (Q.coordinates_eq_iff p q).mpr h)

theorem suspensionCoordinates_continuous : Continuous Q.suspensionCoordinates :=
  Q.coordinates_continuous.quotient_lift _

theorem suspensionCoordinates_bijective : Function.Bijective Q.suspensionCoordinates := by
  constructor
  · intro p q
    induction p using Quotient.inductionOn with | h p =>
      induction q using Quotient.inductionOn with | h q =>
        intro he
        exact Quotient.sound ((Q.coordinates_eq_iff p q).mp he)
  · intro y
    obtain ⟨p,hp⟩ := Q.coordinates_surjective y
    exact ⟨Quotient.mk _ p,hp⟩

local instance : CompactSpace D.closedStrip :=
  isCompact_iff_compactSpace.mp D.closedStrip_compact

def suspensionHomeomorph : D.Suspension ≃ₜ Circle × AddCircle (1 : ℝ) :=
  (Equiv.ofBijective Q.suspensionCoordinates Q.suspensionCoordinates_bijective).toHomeomorphOfContinuousClosed
    Q.suspensionCoordinates_continuous
      Q.suspensionCoordinates_continuous.isClosedMap

theorem suspensionHomeomorph_mk (p : D.closedStrip) :
    Q.suspensionHomeomorph (Quotient.mk _ p)=Q.coordinates p := rfl

def tubeCoordinates : D.flowTube ≃ₜ Circle × AddCircle (1 : ℝ) :=
  D.suspensionHomeomorph.symm.trans Q.suspensionHomeomorph

theorem tubeCoordinates_closedPoint (p : D.closedStrip) :
    Q.tubeCoordinates (D.closedPoint p)=Q.coordinates p := by
  change Q.suspensionHomeomorph (D.suspensionHomeomorph.symm (D.closedPoint p))=_
  rw [← D.suspensionHomeomorph_mk p,Homeomorph.symm_apply_apply]
  rfl

theorem tubeCoordinates_symm_coordinates (p : D.closedStrip) :
    Q.tubeCoordinates.symm (Q.coordinates p)=D.closedPoint p := by
  rw [← Q.tubeCoordinates_closedPoint p,Homeomorph.symm_apply_apply]

end ABCFlow.RotationRoofData

