/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState24
import ABCFlow.Leg3Data.Q3TangentState23
import ABCFlow.Leg3Trace.Q3Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(1577242220651 : ℚ) / 576460752303423488, (3574766214325 : ℚ) / 1152921504606846976⟩, ⟨(-492485276351 : ℚ) / 1152921504606846976, (-391644631323 : ℚ) / 1152921504606846976⟩, ⟨(3061200940725 : ℚ) / 1152921504606846976, (1686621667481 : ℚ) / 576460752303423488⟩], ![⟨(-22000950992397 : ℚ) / 576460752303423488, (-34998879458269 : ℚ) / 1152921504606846976⟩, ⟨(-155458058525273 : ℚ) / 288230376151711744, (-594797609934459 : ℚ) / 1152921504606846976⟩, ⟨(-290939494199761 : ℚ) / 576460752303423488, (-556455602356109 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg3Trace.Q3.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
