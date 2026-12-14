/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState103
import ABCFlow.Leg7Data.Q1TangentState102
import ABCFlow.Leg7Trace.Q1Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-14595658805073 : ℚ) / 72057594037927936, (-50141548041645 : ℚ) / 288230376151711744⟩, ⟨(-1119731637450381 : ℚ) / 1152921504606846976, (-501484770701191 : ℚ) / 576460752303423488⟩, ⟨(-597402171091521 : ℚ) / 576460752303423488, (-538606682630851 : ℚ) / 576460752303423488⟩], ![⟨(-360112504625105 : ℚ) / 576460752303423488, (-73467634345319 : ℚ) / 144115188075855872⟩, ⟨(-498090108418117 : ℚ) / 144115188075855872, (-1774914490217043 : ℚ) / 576460752303423488⟩, ⟨(-1030242726317095 : ℚ) / 288230376151711744, (-3688408117961793 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg7Trace.Q1.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
