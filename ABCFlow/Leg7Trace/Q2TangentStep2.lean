/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState3
import ABCFlow.Leg7Trace.Q2TangentStep1
import ABCFlow.Leg7Trace.Q2Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-812826482169 : ℚ) / 1152921504606846976, (-778390473349 : ℚ) / 1152921504606846976⟩, ⟨(-2027797950737 : ℚ) / 1152921504606846976, (-1930713036035 : ℚ) / 1152921504606846976⟩, ⟨(112946338957 : ℚ) / 288230376151711744, (681023280835 : ℚ) / 1152921504606846976⟩], ![⟨(-376710545288803 : ℚ) / 1152921504606846976, (-374902718522569 : ℚ) / 1152921504606846976⟩, ⟨(10325404367031 : ℚ) / 288230376151711744, (22404817374561 : ℚ) / 288230376151711744⟩, ⟨(-43384341940183 : ℚ) / 1152921504606846976, (-28017626290087 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg7Trace.Q2.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
