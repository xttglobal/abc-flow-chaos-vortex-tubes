/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg6ScalarQuarter0
import Leg6ScalarQuarter1
import Leg6ScalarQuarter2
import Leg6ScalarQuarter3
set_option autoImplicit false
namespace ABCFlow.Leg6CertifiedCone
open Leg6 Leg6ScalarData
theorem actual_derivative_encloses : ConeSecants.Encloses legWindow6.mapDerivative HSet.square hull := by
  intro v hv
  obtain ⟨k, hk⟩ := SourceGrid.exists_cell grid_pos hv
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg6ScalarQuarter0.actual_encloses v hk
  · exact Leg6ScalarQuarter1.actual_encloses v hk
  · exact Leg6ScalarQuarter2.actual_encloses v hk
  · exact Leg6ScalarQuarter3.actual_encloses v hk
theorem actual_secant_cone (u v : HSet.square) :
    ((1/10 : ℚ) : ℝ) * ConeUniqueness.energy ((v : Plane) - u) ≤
      ConeUniqueness.quadratic (legWindow6.map v - legWindow6.map u) -
        ConeUniqueness.quadratic ((v : Plane) - u) :=
  ConeSecants.event_secant_cone legWindow6 hull (1/10) algebra.1 actual_derivative_encloses u v
end ABCFlow.Leg6CertifiedCone
