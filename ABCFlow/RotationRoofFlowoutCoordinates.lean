/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationRoofAnalyticCoordinates
import ABCFlow.RotationRoofEquivariance
import ABCFlow.GenericFlowoutNeighborhood

/-! The corrected target coordinates of every physical flowout parameter,
with no restriction on time or angle and with the original tube homeomorphism. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow

def angleProjection (q : ℝ × ℝ) : Circle × AddCircle (1 : ℝ) :=
  (Circle.exp q.1,(q.2 : AddCircle (1 : ℝ)))

namespace RotationRoofData
variable {D : CompactReturnData Circle} {ω : ℝ} (Q : RotationRoofData D ω)

theorem tubeCoordinates_flowout (p : ℝ × ℝ) :
    Q.tubeCoordinates ⟨D.circleFlowout p,D.circleFlowout_mem p⟩=
      angleProjection (Q.parameterCoordinates p) := by
  let b : D.closedStrip := ⟨(Circle.exp p.2,0),le_rfl,(D.roof_pos _).le⟩
  have he : (⟨D.circleFlowout p,D.circleFlowout_mem p⟩ : D.flowTube)=
      D.tubeFlow p.1 (D.closedPoint b) := by
    apply Subtype.ext
    change torusFlow p.1 (D.point (Circle.exp p.2))=
      torusFlow p.1 (torusFlow 0 (D.point (Circle.exp p.2)))
    rw [Flow.map_zero_apply]
  rw [he,Q.tube_equivariance,Q.tubeCoordinates_closedPoint,Q.linearFlow_apply]
  apply Prod.ext
  · change (Circle.exp p.2*Circle.exp (ω*((0+Q.transfer (Circle.exp p.2))/Q.mean)))*
      Circle.exp (ω*(p.1/Q.mean))=
      Circle.exp (p.2+ω*((p.1+Q.transfer (Circle.exp p.2))/Q.mean))
    rw [← Circle.exp_add,← Circle.exp_add]
    congr 1
    ring
  · change (((0+Q.transfer (Circle.exp p.2))/Q.mean : ℝ) : AddCircle (1 : ℝ))+
      (p.1/Q.mean : ℝ)=(((p.1+Q.transfer (Circle.exp p.2))/Q.mean : ℝ) : AddCircle (1 : ℝ))
    rw [← AddCircle.coe_add]
    congr 1
    ring

theorem tubeCoordinates_inverse_flowout (q : ℝ × ℝ) :
    (Q.tubeCoordinates.symm (angleProjection q) : Torus)=
      D.circleFlowout (Q.inverseParameterCoordinates q) := by
  have he := Q.tubeCoordinates_flowout (Q.inverseParameterCoordinates q)
  rw [Q.parameterCoordinates_inverse] at he
  have hi := congrArg Q.tubeCoordinates.symm he
  rw [Homeomorph.symm_apply_apply] at hi
  exact (congrArg Subtype.val hi).symm

end RotationRoofData
end ABCFlow

