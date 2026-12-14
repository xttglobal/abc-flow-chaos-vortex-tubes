/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationRoofFlowoutCoordinates
import ABCFlow.KAMProjectedPatch

/-! Analytic cover lift of the inverse of the existing actual tube
homeomorphism. Analyticity of both chart expressions is handled separately. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)
variable (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
variable (hL : range (L.physicalCircle ρ) ⊆ C.domain)
variable (hR : range (C.sectionCircle L) ⊆ R.domain)
variable (Q : RotationRoofData (C.circleReturnData L R hρ hL hR) ω)

theorem conjugacy_cover_diagram (p : ℝ × ℝ) :
    Q.tubeCoordinates ⟨project (curveFlowout (C.coverSectionParam L) p),
      C.cover_flowout_mem_tube L R hρ hL hR p⟩=
        angleProjection (Q.parameterCoordinates p) := by
  have he := congrFun (C.circleFlowout_eq_projected L R hρ hL hR) p
  have hp : (⟨project (curveFlowout (C.coverSectionParam L) p),
      C.cover_flowout_mem_tube L R hρ hL hR p⟩ :
      (C.circleReturnData L R hρ hL hR).flowTube)=
      ⟨(C.circleReturnData L R hρ hL hR).circleFlowout p,
       (C.circleReturnData L R hρ hL hR).circleFlowout_mem p⟩ := by
    apply Subtype.ext
    exact he.symm
  rw [hp]
  exact Q.tubeCoordinates_flowout p

def conjugacyInverseCover (q : ℝ × ℝ) : Space :=
  curveFlowout (C.coverSectionParam L) (Q.inverseParameterCoordinates q)

theorem conjugacyInverseCover_analytic
    (ha : ∀ u : ℝ, AnalyticAt ℝ (fun v : ℝ => Q.transfer (Circle.exp v)) u)
    (q : ℝ × ℝ) :
    AnalyticAt ℝ (C.conjugacyInverseCover L R hρ hL hR Q) q :=
  (C.cover_flowout_analytic L hL (Q.inverseParameterCoordinates q)).fun_comp
    (Q.inverseParameterCoordinates_analytic ha q)

theorem conjugacyInverseCover_project (q : ℝ × ℝ) :
    project (C.conjugacyInverseCover L R hρ hL hR Q q)=
      (Q.tubeCoordinates.symm (angleProjection q) : Torus) := by
  rw [Q.tubeCoordinates_inverse_flowout]
  exact (congrFun (C.circleFlowout_eq_projected L R hρ hL hR)
    (Q.inverseParameterCoordinates q)).symm

end ABCFlow.KAM.NormalFormChartNeighborhood

