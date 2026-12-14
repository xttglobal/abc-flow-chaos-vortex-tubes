/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg3ScalarQuarter0
import Leg3ScalarQuarter1
import Leg3ScalarQuarter2
import Leg3ScalarQuarter3
set_option autoImplicit false
namespace ABCFlow.Leg3CertifiedCone
open Leg3 Leg3ScalarData
theorem actual_derivative_encloses : ConeSecants.Encloses legWindow3.mapDerivative HSet.square hull := by
  intro v hv
  obtain ⟨k, hk⟩ := SourceGrid.exists_cell grid_pos hv
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg3ScalarQuarter0.actual_encloses v hk
  · exact Leg3ScalarQuarter1.actual_encloses v hk
  · exact Leg3ScalarQuarter2.actual_encloses v hk
  · exact Leg3ScalarQuarter3.actual_encloses v hk
theorem actual_secant_cone (u v : HSet.square) :
    ((1/10 : ℚ) : ℝ) * ConeUniqueness.energy ((v : Plane) - u) ≤
      ConeUniqueness.quadratic (legWindow3.map v - legWindow3.map u) -
        ConeUniqueness.quadratic ((v : Plane) - u) :=
  ConeSecants.event_secant_cone legWindow3 hull (1/10) algebra.1 actual_derivative_encloses u v
end ABCFlow.Leg3CertifiedCone
