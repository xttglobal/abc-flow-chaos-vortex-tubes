/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.DiscStripCoordinates
import ABCFlow.GenericSuspensionInvariance

/-! The actual disc return suspension is an embedded solid torus.
Product boundary and core subsets are retained; ambient frontier is separate. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.CompactReturnData
open DiscGeometry
variable (D : CompactReturnData Disc) {ω : ℝ} (J : RotatingIsotopy D.baseMap ω)

def discSuspensionCoordinates : D.Suspension → Disc × AddCircle (1 : ℝ) :=
  Quotient.lift (D.discCoordinates J) (fun p q h => (D.discCoordinates_eq_iff J p q).mpr h)

theorem discSuspensionCoordinates_continuous : Continuous (D.discSuspensionCoordinates J) :=
  (D.discCoordinates_continuous J).quotient_lift _

theorem discSuspensionCoordinates_bijective : Function.Bijective (D.discSuspensionCoordinates J) := by
  constructor
  · intro p q
    induction p using Quotient.inductionOn with | h p =>
      induction q using Quotient.inductionOn with | h q =>
        intro he
        exact Quotient.sound ((D.discCoordinates_eq_iff J p q).mp he)
  · intro y
    obtain ⟨p,hp⟩ := D.discCoordinates_surjective J y
    exact ⟨Quotient.mk _ p,hp⟩

local instance discStripCompact : CompactSpace D.closedStrip :=
  isCompact_iff_compactSpace.mp D.closedStrip_compact

def discSuspensionHomeomorph : D.Suspension ≃ₜ Disc × AddCircle (1 : ℝ) :=
  (Equiv.ofBijective (D.discSuspensionCoordinates J) (D.discSuspensionCoordinates_bijective J)).toHomeomorphOfContinuousClosed
    (D.discSuspensionCoordinates_continuous J) (D.discSuspensionCoordinates_continuous J).isClosedMap

def solidCoordinatesHomeomorph : D.Suspension ≃ₜ Disc × Circle :=
  (D.discSuspensionHomeomorph J).trans
    ((Homeomorph.refl Disc).prodCongr (AddCircle.homeomorphCircle (T := (1 : ℝ)) one_ne_zero))

def solidStripCoordinates (p : D.closedStrip) : Disc × Circle :=
  (J.map (D.fractionPoint p) p.val.1,Circle.exp (2*Real.pi*D.normalizedFraction p))

theorem solidCoordinatesHomeomorph_mk (p : D.closedStrip) :
    D.solidCoordinatesHomeomorph J (Quotient.mk _ p)=D.solidStripCoordinates J p := by
  change (J.map (D.fractionPoint p) p.val.1,
    AddCircle.homeomorphCircle (T := (1 : ℝ)) one_ne_zero (D.normalizedFraction p : AddCircle (1 : ℝ)))=_
  rw [AddCircle.homeomorphCircle_apply,AddCircle.toCircle_apply_mk,div_one]
  rfl

theorem solidStripCoordinates_surjective : Function.Surjective (D.solidStripCoordinates J) := by
  intro y
  obtain ⟨p,hp⟩ := Quotient.exists_rep ((D.solidCoordinatesHomeomorph J).symm y)
  refine ⟨p,?_⟩
  rw [← D.solidCoordinatesHomeomorph_mk J p,hp,Homeomorph.apply_symm_apply]

def physicalSolidTorusHomeomorph : Disc × Circle ≃ₜ D.flowTube :=
  (D.solidCoordinatesHomeomorph J).symm.trans D.suspensionHomeomorph

def physicalSolidTorusEmbedding : Disc × Circle → Torus := fun p => D.physicalSolidTorusHomeomorph J p

theorem physicalSolidTorusEmbedding_closed : Topology.IsClosedEmbedding (D.physicalSolidTorusEmbedding J) :=
  (continuous_subtype_val.comp (D.physicalSolidTorusHomeomorph J).continuous).isClosedEmbedding
    (Subtype.val_injective.comp (D.physicalSolidTorusHomeomorph J).injective)

theorem physicalSolidTorusEmbedding_range : range (D.physicalSolidTorusEmbedding J)=D.flowTube := by
  apply Subset.antisymm
  · rintro p ⟨x,rfl⟩
    exact (D.physicalSolidTorusHomeomorph J x).property
  · intro p hp
    obtain ⟨x,hx⟩ := (D.physicalSolidTorusHomeomorph J).surjective ⟨p,hp⟩
    exact ⟨x,congrArg Subtype.val hx⟩

theorem physicalSolidTorusEmbedding_strip (p : D.closedStrip) :
    D.physicalSolidTorusEmbedding J (D.solidStripCoordinates J p)=D.stripPoint p := by
  rw [← D.solidCoordinatesHomeomorph_mk J p]
  change ((D.suspensionHomeomorph ((D.solidCoordinatesHomeomorph J).symm
    (D.solidCoordinatesHomeomorph J (Quotient.mk _ p)))) : Torus)=D.stripPoint p
  rw [Homeomorph.symm_apply_apply,D.suspensionHomeomorph_mk]
  rfl

theorem physicalSolidTorusEmbedding_invariant (t : ℝ) :
    torusFlow t '' range (D.physicalSolidTorusEmbedding J)=range (D.physicalSolidTorusEmbedding J) := by
  rw [D.physicalSolidTorusEmbedding_range J]
  exact D.flowTube_image_eq t

theorem physicalSolidTorusEmbedding_boundary :
    D.physicalSolidTorusEmbedding J '' {x | x.1 ∈ range boundary}=
      D.stripPoint '' {p | p.val.1 ∈ range boundary} := by
  apply Subset.antisymm
  · rintro _ ⟨x,hx,rfl⟩
    obtain ⟨p,rfl⟩ := D.solidStripCoordinates_surjective J x
    exact ⟨p,(J.map_mem_boundary_iff (D.fractionPoint p) p.val.1).mp hx,
      (D.physicalSolidTorusEmbedding_strip J p).symm⟩
  · rintro _ ⟨p,hp,rfl⟩
    exact ⟨D.solidStripCoordinates J p,(J.map_mem_boundary_iff (D.fractionPoint p) p.val.1).mpr hp,
      D.physicalSolidTorusEmbedding_strip J p⟩

theorem physicalSolidTorusEmbedding_core :
    D.physicalSolidTorusEmbedding J '' {x | x.1=DiscGeometry.center}=
      D.stripPoint '' {p | p.val.1=DiscGeometry.center} := by
  apply Subset.antisymm
  · rintro _ ⟨x,hx,rfl⟩
    obtain ⟨p,rfl⟩ := D.solidStripCoordinates_surjective J x
    exact ⟨p,(J.map_eq_center_iff (D.fractionPoint p) p.val.1).mp hx,
      (D.physicalSolidTorusEmbedding_strip J p).symm⟩
  · rintro _ ⟨p,hp,rfl⟩
    exact ⟨D.solidStripCoordinates J p,(J.map_eq_center_iff (D.fractionPoint p) p.val.1).mpr hp,
      D.physicalSolidTorusEmbedding_strip J p⟩

end ABCFlow.CompactReturnData
