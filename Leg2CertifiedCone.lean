/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg2ScalarQuarter0
import Leg2ScalarQuarter1
import Leg2ScalarQuarter2
import Leg2ScalarQuarter3
set_option autoImplicit false
namespace ABCFlow.Leg2CertifiedCone
open Leg2 Leg2ScalarData
theorem actual_derivative_encloses : ConeSecants.Encloses legWindow2.mapDerivative HSet.square hull := by
  intro v hv
  obtain ⟨k, hk⟩ := SourceGrid.exists_cell grid_pos hv
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg2ScalarQuarter0.actual_encloses v hk
  · exact Leg2ScalarQuarter1.actual_encloses v hk
  · exact Leg2ScalarQuarter2.actual_encloses v hk
  · exact Leg2ScalarQuarter3.actual_encloses v hk
theorem actual_secant_cone (u v : HSet.square) :
    ((1/10 : ℚ) : ℝ) * ConeUniqueness.energy ((v : Plane) - u) ≤
      ConeUniqueness.quadratic (legWindow2.map v - legWindow2.map u) -
        ConeUniqueness.quadratic ((v : Plane) - u) :=
  ConeSecants.event_secant_cone legWindow2 hull (1/10) algebra.1 actual_derivative_encloses u v
end ABCFlow.Leg2CertifiedCone
