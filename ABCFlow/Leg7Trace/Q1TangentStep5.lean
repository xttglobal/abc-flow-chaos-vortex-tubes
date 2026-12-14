/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState6
import ABCFlow.Leg7Data.Q1TangentState5
import ABCFlow.Leg7Trace.Q1Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-321588437115 : ℚ) / 576460752303423488, (-264703262435 : ℚ) / 576460752303423488⟩, ⟨(-1023099423325 : ℚ) / 576460752303423488, (-1993478396239 : ℚ) / 1152921504606846976⟩, ⟨(991915392015 : ℚ) / 1152921504606846976, (1145855701867 : ℚ) / 1152921504606846976⟩], ![⟨(-362320316481439 : ℚ) / 1152921504606846976, (-348579958813539 : ℚ) / 1152921504606846976⟩, ⟨(-48473348158023 : ℚ) / 576460752303423488, (-25316067778823 : ℚ) / 576460752303423488⟩, ⟨(-25698947777529 : ℚ) / 288230376151711744, (-80278544252415 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg7Trace.Q1.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
