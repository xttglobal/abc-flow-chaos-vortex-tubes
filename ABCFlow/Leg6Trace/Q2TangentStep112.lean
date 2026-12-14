/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState113
import ABCFlow.Leg6Data.Q2TangentState112
import ABCFlow.Leg6Trace.Q2Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(-184323594957321 : ℚ) / 576460752303423488, (-19672281695289 : ℚ) / 72057594037927936⟩, ⟨(201794363135621 : ℚ) / 1152921504606846976, (250650658166879 : ℚ) / 1152921504606846976⟩, ⟨(-18401742183451 : ℚ) / 72057594037927936, (-255843546297475 : ℚ) / 1152921504606846976⟩], ![⟨(1351159846492005 : ℚ) / 1152921504606846976, (1598033144712785 : ℚ) / 1152921504606846976⟩, ⟨(-239511848786653 : ℚ) / 144115188075855872, (-1716432632252137 : ℚ) / 1152921504606846976⟩, ⟨(269570685915153 : ℚ) / 576460752303423488, (98393700182749 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg6Trace.Q2.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
