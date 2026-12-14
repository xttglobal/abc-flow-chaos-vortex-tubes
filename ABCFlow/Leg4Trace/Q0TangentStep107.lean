/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState108
import ABCFlow.Leg4Data.Q0TangentState107
import ABCFlow.Leg4Trace.Q0Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-21453551139667 : ℚ) / 288230376151711744, (-14292647723599 : ℚ) / 288230376151711744⟩, ⟨(-312229019160725 : ℚ) / 576460752303423488, (-268621634382591 : ℚ) / 576460752303423488⟩, ⟨(-170817477041177 : ℚ) / 288230376151711744, (-593290258619161 : ℚ) / 1152921504606846976⟩], ![⟨(-197767745837703 : ℚ) / 1152921504606846976, (-23475471567665 : ℚ) / 288230376151711744⟩, ⟨(-2162047281190265 : ℚ) / 1152921504606846976, (-1847166140375425 : ℚ) / 1152921504606846976⟩, ⟨(-1148785668782599 : ℚ) / 576460752303423488, (-990289878018835 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg4Trace.Q0.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
