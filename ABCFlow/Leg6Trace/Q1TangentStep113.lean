/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState114
import ABCFlow.Leg6Data.Q1TangentState113
import ABCFlow.Leg6Trace.Q1Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(-429438077128877 : ℚ) / 1152921504606846976, (-91901124375101 : ℚ) / 288230376151711744⟩, ⟨(249807659562129 : ℚ) / 1152921504606846976, (306539580229205 : ℚ) / 1152921504606846976⟩, ⟨(-42320295240667 : ℚ) / 144115188075855872, (-36692299833309 : ℚ) / 144115188075855872⟩], ![⟨(1584096473856559 : ℚ) / 1152921504606846976, (1867817828690039 : ℚ) / 1152921504606846976⟩, ⟨(-1071458348180411 : ℚ) / 576460752303423488, (-951738436346999 : ℚ) / 576460752303423488⟩, ⟨(777303515157325 : ℚ) / 1152921504606846976, (33037800176941 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg6Trace.Q1.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
