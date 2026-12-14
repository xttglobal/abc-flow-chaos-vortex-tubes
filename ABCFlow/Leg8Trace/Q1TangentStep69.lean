/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState70
import ABCFlow.Leg8Data.Q1TangentState69
import ABCFlow.Leg8Trace.Q1Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(383869669793241 : ℚ) / 1152921504606846976, (440748110455107 : ℚ) / 1152921504606846976⟩, ⟨(-426899838992363 : ℚ) / 1152921504606846976, (-372816251526301 : ℚ) / 1152921504606846976⟩, ⟨(83267889004311 : ℚ) / 576460752303423488, (231242157399945 : ℚ) / 1152921504606846976⟩], ![⟨(896247014075063 : ℚ) / 576460752303423488, (2114409244715393 : ℚ) / 1152921504606846976⟩, ⟨(-2380774085195309 : ℚ) / 1152921504606846976, (-1028540494230907 : ℚ) / 576460752303423488⟩, ⟨(1241975438507113 : ℚ) / 1152921504606846976, (1564385382898157 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg8Trace.Q1.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
