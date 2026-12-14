/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState75
import ABCFlow.Leg8Data.Q1TangentState74
import ABCFlow.Leg8Trace.Q1Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(221379597801225 : ℚ) / 1152921504606846976, (124821562422823 : ℚ) / 576460752303423488⟩, ⟨(-128774733822449 : ℚ) / 576460752303423488, (-117815544936791 : ℚ) / 576460752303423488⟩, ⟨(-67491111625207 : ℚ) / 1152921504606846976, (-5941146688253 : ℚ) / 288230376151711744⟩], ![⟨(877938127847799 : ℚ) / 1152921504606846976, (260154653210411 : ℚ) / 288230376151711744⟩, ⟨(-331535222068769 : ℚ) / 288230376151711744, (-1174769588410843 : ℚ) / 1152921504606846976⟩, ⟨(134378436655327 : ℚ) / 1152921504606846976, (337902894076963 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg8Trace.Q1.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
