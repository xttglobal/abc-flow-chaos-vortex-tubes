/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState3
import ABCFlow.Leg7Trace.Q0TangentStep1
import ABCFlow.Leg7Trace.Q0Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-203195096179 : ℚ) / 288230376151711744, (-389169593053 : ℚ) / 576460752303423488⟩, ⟨(-2027778780123 : ℚ) / 1152921504606846976, (-965350148877 : ℚ) / 576460752303423488⟩, ⟨(451839782707 : ℚ) / 1152921504606846976, (340551597891 : ℚ) / 576460752303423488⟩], ![⟨(-188361550931213 : ℚ) / 576460752303423488, (-46863883457699 : ℚ) / 144115188075855872⟩, ⟨(41300916049935 : ℚ) / 1152921504606846976, (44810404591691 : ℚ) / 576460752303423488⟩, ⟨(-43338537364715 : ℚ) / 1152921504606846976, (-13993417287883 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg7Trace.Q0.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
