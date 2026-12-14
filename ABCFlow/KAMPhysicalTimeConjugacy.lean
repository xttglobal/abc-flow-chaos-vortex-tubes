/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCircleRoofData
import ABCFlow.RotationRoofEquivariance

/-! Actual KAM-circle topological conjugacy in unchanged physical time,
with the literal integral mean and analytic angle trace of its transfer.
Analytic compatibility of the physical and target atlases is separate. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)

theorem exists_physical_time_conjugacy (R : LocalDiscReturnNeighborhood N)
    (hρ : ρ ≠ 0) (hL : range (L.physicalCircle ρ) ⊆ C.domain)
    (hR : range (C.sectionCircle L) ⊆ R.domain) (hc : C.HasPositiveRoofCohomology L) :
    0 < C.circleRoofMean L ∧
    ∃ E : (C.circleReturnData L R hρ hL hR).flowTube ≃ₜ Circle × AddCircle (1 : ℝ),
    ∃ g : Circle → ℝ, Continuous g ∧
      (∀ u : ℝ, AnalyticAt ℝ (fun v : ℝ => g (Circle.exp v)) u) ∧
      (∀ p : (C.circleReturnData L R hρ hL hR).closedStrip,
        E ((C.circleReturnData L R hρ hL hR).closedPoint p)=
          (p.val.1*Circle.exp (ω*((p.val.2+g p.val.1)/C.circleRoofMean L)),
           (((p.val.2+g p.val.1)/C.circleRoofMean L : ℝ) : AddCircle (1 : ℝ)))) ∧
      ∀ (t : ℝ) (x : (C.circleReturnData L R hρ hL hR).flowTube),
        E ((C.circleReturnData L R hρ hL hR).tubeFlow t x)=
          ((E x).1*Circle.exp (ω*(t/C.circleRoofMean L)),
           (E x).2+(t/C.circleRoofMean L : ℝ)) := by
  obtain ⟨Q,hm,ha⟩ := C.exists_circle_roof_data L R hρ hL hR hc
  refine ⟨hc.1,Q.tubeCoordinates,Q.transfer,Q.transfer_continuous,ha,?_,?_⟩
  · intro p
    rw [Q.tubeCoordinates_closedPoint]
    simp only [RotationRoofData.coordinates,RotationRoofData.height,hm]
  · intro t x
    rw [Q.tube_equivariance,Q.linearFlow_apply,hm]

end ABCFlow.KAM.NormalFormChartNeighborhood

