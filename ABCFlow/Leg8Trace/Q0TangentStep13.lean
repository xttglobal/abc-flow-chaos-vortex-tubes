/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState14
import ABCFlow.Leg8Data.Q0TangentState13
import ABCFlow.Leg8Trace.Q0Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(422420508383 : ℚ) / 576460752303423488, (266740197799 : ℚ) / 288230376151711744⟩, ⟨(-976538872463 : ℚ) / 1152921504606846976, (-405660114757 : ℚ) / 576460752303423488⟩, ⟨(1634816588449 : ℚ) / 1152921504606846976, (866776059567 : ℚ) / 576460752303423488⟩], ![⟨(-23430000325541 : ℚ) / 144115188075855872, (-40994264526091 : ℚ) / 288230376151711744⟩, ⟨(-351079269110095 : ℚ) / 1152921504606846976, (-40514721511905 : ℚ) / 144115188075855872⟩, ⟨(-79208890460357 : ℚ) / 288230376151711744, (-72146402791205 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg8Trace.Q0.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
