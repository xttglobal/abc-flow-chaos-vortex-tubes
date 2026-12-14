/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.GenericReturnSuspension
import ABCFlow.KAMLocalFirstReturn
import ABCFlow.KAMSectionFamilyGeometry

/-! Literal return-suspension data for each actual section circle contained
in the local-disc first-return neighborhood. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)

theorem circle_roof_continuous (hL : range (L.physicalCircle ρ) ⊆ C.domain) :
    Continuous (fun w : Circle => N.time (C.sectionCircle L w)) := by
  apply continuous_iff_continuousAt.mpr
  intro w
  exact ((C.section_return_event (hL ⟨w,rfl⟩)).1.continuousAt.comp
    (L.physical_circle_continuous ρ).continuousAt)

def circleReturnData (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain)
    (hR : range (C.sectionCircle L) ⊆ R.domain) : CompactReturnData Circle where
  sectionSet := physicalSection c '' Metric.closedBall m R.radius
  point := fun w => physicalSection c (C.sectionCircle L w)
  point_continuous := (physicalSection_continuous c).comp (C.section_circle_continuous L hL)
  point_injective := by
    intro u v he
    apply (C.section_circle_embedding L hρ hL).injective
    exact R.section_injective
      (Metric.ball_subset_closedBall (R.domain_ball (hR ⟨u,rfl⟩)))
      (Metric.ball_subset_closedBall (R.domain_ball (hR ⟨v,rfl⟩))) he
  point_mem := fun w => ⟨C.sectionCircle L w,
    Metric.ball_subset_closedBall (R.domain_ball (hR ⟨w,rfl⟩)),rfl⟩
  baseMap := Homeomorph.mulRight (Circle.exp ω)
  roof := fun w => N.time (C.sectionCircle L w)
  roof_continuous := C.circle_roof_continuous L hL
  firstReturn := fun w => R.first_return _ (hR ⟨w,rfl⟩)
  endpoint := by
    intro w
    rw [R.endpoint _ (hR ⟨w,rfl⟩)]
    exact congrArg (physicalSection c) (C.section_circle_conjugacy L hρ hL w)

theorem circleReturnData_point (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain)
    (hR : range (C.sectionCircle L) ⊆ R.domain) (w : Circle) :
    (C.circleReturnData L R hρ hL hR).point w=physicalSection c (C.sectionCircle L w) := rfl

theorem circleReturnData_roof (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain)
    (hR : range (C.sectionCircle L) ⊆ R.domain) (w : Circle) :
    (C.circleReturnData L R hρ hL hR).roof w=N.time (C.sectionCircle L w) := rfl

end ABCFlow.KAM.NormalFormChartNeighborhood

