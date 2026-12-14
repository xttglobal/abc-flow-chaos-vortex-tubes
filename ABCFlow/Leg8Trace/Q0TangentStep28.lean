/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState29
import ABCFlow.Leg8Data.Q0TangentState28
import ABCFlow.Leg8Trace.Q0Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(7301169047423 : ℚ) / 1152921504606846976, (8333559517717 : ℚ) / 1152921504606846976⟩, ⟨(-272119818329 : ℚ) / 144115188075855872, (-1693868705093 : ℚ) / 1152921504606846976⟩, ⟨(6165041691109 : ℚ) / 1152921504606846976, (1711706039887 : ℚ) / 288230376151711744⟩], ![⟨(-994957884867 : ℚ) / 288230376151711744, (129601398585 : ℚ) / 36028797018963968⟩, ⟨(-735558742161873 : ℚ) / 1152921504606846976, (-357205121518275 : ℚ) / 576460752303423488⟩, ⟨(-677954181349499 : ℚ) / 1152921504606846976, (-661033938614261 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg8Trace.Q0.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
