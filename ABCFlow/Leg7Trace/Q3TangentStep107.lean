/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState108
import ABCFlow.Leg7Data.Q3TangentState107
import ABCFlow.Leg7Trace.Q3Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-40090742786013 : ℚ) / 576460752303423488, (-48596646121775 : ℚ) / 1152921504606846976⟩, ⟨(-631772138973133 : ℚ) / 1152921504606846976, (-67682129692783 : ℚ) / 144115188075855872⟩, ⟨(-347314270835335 : ℚ) / 576460752303423488, (-150220606224751 : ℚ) / 288230376151711744⟩], ![⟨(-157878501977699 : ℚ) / 1152921504606846976, (-19766246780857 : ℚ) / 576460752303423488⟩, ⟨(-285651872629241 : ℚ) / 144115188075855872, (-1946552192626851 : ℚ) / 1152921504606846976⟩, ⟨(-2423904785028253 : ℚ) / 1152921504606846976, (-2083340431835349 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg7Trace.Q3.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
