/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationRoofUniqueMeasure
import ABCFlow.KAMTubeMinimality

/-! Every-point averaging and unique invariant probability on the original
KAM tube. Universal roof-packet quantification retains any analytic witness. -/
set_option autoImplicit false
noncomputable section
open Set Filter MeasureTheory
open scoped Topology
namespace ABCFlow
namespace RotationRoofData
variable {D : CompactReturnData Circle} {ω : ℝ}

def UniqueEquidistribution (Q : RotationRoofData D ω) : Prop :=
  (∀ t : ℝ, MeasurePreserving (D.tubeFlow t) Q.equidistributionMeasure Q.equidistributionMeasure) ∧
  (∀ (ν : Measure D.flowTube), IsProbabilityMeasure ν →
    (∀ t : ℝ, MeasurePreserving (D.tubeFlow t) ν ν) → ν=Q.equidistributionMeasure) ∧
  (∀ (x : D.flowTube) (f : C(D.flowTube,ℂ)),
    Tendsto (fun t : ℝ => t⁻¹ • ∫ s in (0:ℝ)..t, f (D.tubeFlow s x)) atTop
      (𝓝 (∫ y, f y ∂Q.equidistributionMeasure))) ∧
  (∀ (x : D.flowTube) (f : C(D.flowTube,ℝ)),
    Tendsto (fun t : ℝ => t⁻¹ * ∫ s in (0:ℝ)..t, f (D.tubeFlow s x)) atTop
      (𝓝 (∫ y, f y ∂Q.equidistributionMeasure)))

theorem uniqueEquidistribution (Q : RotationRoofData D ω) (hω : Irrational (ω/(2*Real.pi))) :
    Q.UniqueEquidistribution := by
  refine ⟨Q.equidistributionMeasure_preserving,?_,Q.equidistribution_complex hω,
    Q.equidistribution_real hω⟩
  intro ν hν hInv
  letI := hν
  exact Q.unique_invariant_probability hω ν hInv

theorem equidistributionMeasure_eq (Q Q' : RotationRoofData D ω)
    (hω : Irrational (ω/(2*Real.pi))) : Q.equidistributionMeasure=Q'.equidistributionMeasure :=
  Q'.unique_invariant_probability hω Q.equidistributionMeasure Q.equidistributionMeasure_preserving

end RotationRoofData

namespace KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}

theorem circle_tube_unique_equidistribution
    (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)
    (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain)
    (hR : range (C.sectionCircle L) ⊆ R.domain)
    (hc : C.HasPositiveRoofCohomology L) (hω : Irrational (ω/(2*Real.pi))) :
    ∃ Q : RotationRoofData (C.circleReturnData L R hρ hL hR) ω,
      Q.mean=C.circleRoofMean L ∧
      (∀ u : ℝ, AnalyticAt ℝ (fun v : ℝ => Q.transfer (Circle.exp v)) u) ∧
      Q.UniqueEquidistribution := by
  obtain ⟨Q,hm,ha⟩ := C.exists_circle_roof_data L R hρ hL hR hc
  exact ⟨Q,hm,ha,Q.uniqueEquidistribution hω⟩

variable {Ω : Set ℝ}

def FamilyUniqueEquidistribution
    (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)
    (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0) (G : C.FamilyGeometry S R.domain) : Prop :=
  ∀ (η : Ω) (Q : RotationRoofData (C.familyCircleReturnData S R hρ G η) (η:ℝ)),
    Q.UniqueEquidistribution

theorem family_unique_equidistribution
    (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)
    (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0) (G : C.FamilyGeometry S R.domain) :
    C.FamilyUniqueEquidistribution S R hρ G := by
  intro η Q
  exact Q.uniqueEquidistribution (S.irrational η)

end KAM.NormalFormChartNeighborhood
end ABCFlow

