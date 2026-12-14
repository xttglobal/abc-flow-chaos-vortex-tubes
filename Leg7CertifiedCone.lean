/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Leg7ScalarQuarter0
import Leg7ScalarQuarter1
import Leg7ScalarQuarter2
import Leg7ScalarQuarter3
set_option autoImplicit false
namespace ABCFlow.Leg7CertifiedCone
open Leg7 Leg7ScalarData
theorem actual_derivative_encloses : ConeSecants.Encloses legWindow7.mapDerivative HSet.square hull := by
  intro v hv
  obtain ⟨k, hk⟩ := SourceGrid.exists_cell grid_pos hv
  obtain ⟨b, rfl⟩ := SourceGrid.exists_quarterIndex k
  fin_cases b
  · exact Leg7ScalarQuarter0.actual_encloses v hk
  · exact Leg7ScalarQuarter1.actual_encloses v hk
  · exact Leg7ScalarQuarter2.actual_encloses v hk
  · exact Leg7ScalarQuarter3.actual_encloses v hk
theorem actual_secant_cone (u v : HSet.square) :
    ((1/10 : ℚ) : ℝ) * ConeUniqueness.energy ((v : Plane) - u) ≤
      ConeUniqueness.quadratic (legWindow7.map v - legWindow7.map u) -
        ConeUniqueness.quadratic ((v : Plane) - u) :=
  ConeSecants.event_secant_cone legWindow7 hull (1/10) algebra.1 actual_derivative_encloses u v
end ABCFlow.Leg7CertifiedCone
