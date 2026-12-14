/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState33
import ABCFlow.Leg8Data.Q0TangentState32
import ABCFlow.Leg8Trace.Q0Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(12518725616057 : ℚ) / 1152921504606846976, (7199947591615 : ℚ) / 576460752303423488⟩, ⟨(-2744510627451 : ℚ) / 576460752303423488, (-4398402304521 : ℚ) / 1152921504606846976⟩, ⟨(2382407715463 : ℚ) / 288230376151711744, (10719294731109 : ℚ) / 1152921504606846976⟩], ![⟨(31421146247061 : ℚ) / 1152921504606846976, (42604248801125 : ℚ) / 1152921504606846976⟩, ⟨(-393973695493943 : ℚ) / 576460752303423488, (-775495441630569 : ℚ) / 1152921504606846976⟩, ⟨(-174238935992663 : ℚ) / 288230376151711744, (-173421954421365 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg8Trace.Q0.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
