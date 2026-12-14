/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg8ScalarQuarter0
import Leg8ScalarQuarter1
import Leg8ScalarQuarter2
import Leg8ScalarQuarter3
set_option autoImplicit false
namespace ABCFlow.Leg8CertifiedCone
open Leg8 Leg8ScalarData
theorem actual_derivative_encloses : ConeSecants.Encloses legWindow8.mapDerivative HSet.square hull := by
  intro v hv
  obtain ⟨k, hk⟩ := SourceGrid.exists_cell grid_pos hv
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg8ScalarQuarter0.actual_encloses v hk
  · exact Leg8ScalarQuarter1.actual_encloses v hk
  · exact Leg8ScalarQuarter2.actual_encloses v hk
  · exact Leg8ScalarQuarter3.actual_encloses v hk
theorem actual_secant_cone (u v : HSet.square) :
    ((1/10 : ℚ) : ℝ) * ConeUniqueness.energy ((v : Plane) - u) ≤
      ConeUniqueness.quadratic (legWindow8.map v - legWindow8.map u) -
        ConeUniqueness.quadratic ((v : Plane) - u) :=
  ConeSecants.event_secant_cone legWindow8 hull (1/10) algebra.1 actual_derivative_encloses u v
end ABCFlow.Leg8CertifiedCone
