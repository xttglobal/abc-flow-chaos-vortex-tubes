/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState137
import ABCFlow.Leg6Data.Q1TangentState136
import ABCFlow.Leg6Trace.Q1Step136

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step136 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step136
  inputBox := box136
  outputBox := box137
  tubeBox := ![![⟨(-324269360243013 : ℚ) / 1152921504606846976, (-145658672219839 : ℚ) / 576460752303423488⟩, ⟨(161977046261351 : ℚ) / 576460752303423488, (342083606607887 : ℚ) / 1152921504606846976⟩, ⟨(68367264686835 : ℚ) / 576460752303423488, (97725910253891 : ℚ) / 576460752303423488⟩], ![⟨(796348492627511 : ℚ) / 1152921504606846976, (969875613306315 : ℚ) / 1152921504606846976⟩, ⟨(-1450661004731903 : ℚ) / 1152921504606846976, (-1301839407170553 : ℚ) / 1152921504606846976⟩, ⟨(6159098440985 : ℚ) / 288230376151711744, (244993265001553 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step136_accepted : step136.check = true := by
  apply step136.check_of_parts ABCFlow.Leg6Trace.Q1.step136_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
