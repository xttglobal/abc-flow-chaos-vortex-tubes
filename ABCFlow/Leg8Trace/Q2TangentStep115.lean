/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState116
import ABCFlow.Leg8Data.Q2TangentState115
import ABCFlow.Leg8Trace.Q2Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(106496254107967 : ℚ) / 1152921504606846976, (129961658036901 : ℚ) / 1152921504606846976⟩, ⟨(-70640066953457 : ℚ) / 576460752303423488, (-99800519437239 : ℚ) / 1152921504606846976⟩, ⟨(-301646625473909 : ℚ) / 1152921504606846976, (-288694025791137 : ℚ) / 1152921504606846976⟩], ![⟨(480572237988531 : ℚ) / 1152921504606846976, (576739712351465 : ℚ) / 1152921504606846976⟩, ⟨(-218583783309569 : ℚ) / 576460752303423488, (-269943569574653 : ℚ) / 1152921504606846976⟩, ⟨(-544787974037609 : ℚ) / 576460752303423488, (-525845106477919 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg8Trace.Q2.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
