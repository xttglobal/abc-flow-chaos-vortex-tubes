/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState38
import ABCFlow.Leg6Data.Q1TangentState37
import ABCFlow.Leg6Trace.Q1Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(7891429373483 : ℚ) / 576460752303423488, (2052078556685 : ℚ) / 144115188075855872⟩, ⟨(-30960067233527 : ℚ) / 1152921504606846976, (-14366910324657 : ℚ) / 576460752303423488⟩, ⟨(-523037640503 : ℚ) / 144115188075855872, (-698785540737 : ℚ) / 576460752303423488⟩], ![⟨(14114977936691 : ℚ) / 576460752303423488, (72429684750373 : ℚ) / 1152921504606846976⟩, ⟨(265865910776551 : ℚ) / 576460752303423488, (316152387783155 : ℚ) / 576460752303423488⟩, ⟨(417717182059451 : ℚ) / 576460752303423488, (459636832585285 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg6Trace.Q1.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
